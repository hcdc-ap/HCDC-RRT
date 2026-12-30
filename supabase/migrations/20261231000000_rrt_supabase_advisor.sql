-- Xử lý cảnh báo Supabase Advisor cho phần RRT (đo ngày 31/12/2026; phần LIMS đã xử lý ở hcdc-lims sql/34, sql/35).
-- Không đổi dữ liệu, không đổi policy. Chạy lại được. Hoàn tác: rollback/20261231000000_rrt_supabase_advisor_down.sql
BEGIN;
SET LOCAL lock_timeout = '5s';

-- 1. Hàm trigger: Postgres không kiểm tra quyền EXECUTE khi trigger chạy, nên không cần ai gọi trực tiếp (lint 0028, 0029).
REVOKE EXECUTE ON FUNCTION
  public.handle_new_incident(),
  public.handle_new_user(),
  public.rrt_incidents_guard(),
  public.rrt_log_account_approved(),
  public.rrt_log_mfa_factor(),
  public.rrt_log_password_changed(),
  public.rrt_notifications_guard(),
  public.rrt_profiles_guard(),
  public.rrt_roster_assignments_guard(),
  public.sync_workplace_ma_xa(),
  public.trg_recompute_tier_on_cap(),
  public.trg_recompute_tier_on_qsm()
FROM PUBLIC, anon, authenticated;

-- 2. Hàm kiểm tra quyền dùng trong RLS (và hai hàm nghiệp vụ mà production đã thu quyền anon từ trước): mọi policy gọi chúng đều chỉ dành cho authenticated, nên bỏ quyền của anon (lint 0028).
--    GRANT trước để người đã đăng nhập và Edge Function không phụ thuộc vào quyền PUBLIC bị thu.
DO $$
DECLARE f regprocedure;
BEGIN
  FOREACH f IN ARRAY ARRAY[
    'public.activate_emergency(text,uuid,text[],uuid,text,text,text,numeric,numeric)',
    'public.compute_capability_tier(uuid)',
    'public.current_user_fax()',
    'public.current_user_role()',
    'public.current_user_workplace_ma_xa()',
    'public.current_user_workplace_ward()',
    'public.is_admin()',
    'public.is_team_leader()',
    'public.is_ward_admin()',
    'public.row_in_my_ward(text,text)',
    'public.rrt_can_manage_incident(uuid)',
    'public.rrt_can_manage_schedule(uuid)',
    'public.rrt_can_view_incident(uuid)',
    'public.rrt_can_view_schedule(uuid)',
    'public.rrt_can_view_schedule_row(uuid,text,uuid)',
    'public.rrt_email_in_managed_incident(text,uuid)',
    'public.rrt_email_in_my_ward(text)',
    'public.rrt_is_admin()',
    'public.rrt_is_approved()',
    'public.rrt_is_leader()',
    'public.rrt_is_me(text)',
    'public.rrt_is_ward_admin()',
    'public.rrt_my_email()',
    'public.rrt_profile_in_my_ward(uuid)'
  ]::regprocedure[] LOOP
    EXECUTE format('GRANT EXECUTE ON FUNCTION %s TO authenticated, service_role', f);
    EXECUTE format('REVOKE EXECUTE ON FUNCTION %s FROM PUBLIC, anon', f);
  END LOOP;
END $$;

-- 3. Cố định search_path (lint 0011); ba hàm chỉ dùng hàm dựng sẵn của Postgres.
ALTER FUNCTION public.rrt_access_log_immutable() SET search_path = '';
ALTER FUNCTION public.rrt_email_in_list(text, text) SET search_path = '';
ALTER FUNCTION public.rrt_ward_team_name_ok(text, text) SET search_path = '';

-- 4. Chỉ mục trùng hệt nhau (lint 0009): giữ một bản. Hai UNIQUE (id) trùng khoá chính, không khoá ngoại nào dựa vào.
DROP INDEX IF EXISTS public.idx_activities_incident_id;
DROP INDEX IF EXISTS public.idx_assessments_incident_id;
DROP INDEX IF EXISTS public.idx_deployments_incident_id;
DROP INDEX IF EXISTS public.idx_logs_incident_id;
DROP INDEX IF EXISTS public.idx_objectives_incident_id;
ALTER TABLE public.incident_assessments DROP CONSTRAINT IF EXISTS incident_assessments_id_key;
ALTER TABLE public.incident_plans DROP CONSTRAINT IF EXISTS incident_plans_id_key;

-- 5. Khoá ngoại chưa có chỉ mục (lint 0001): xoá tài khoản/sự kiện không phải quét cả bảng.
CREATE INDEX IF NOT EXISTS idx_deployment_history_profile_id ON public.deployment_history (profile_id);
CREATE INDEX IF NOT EXISTS idx_deployment_history_replaced_by ON public.deployment_history (replaced_by);
CREATE INDEX IF NOT EXISTS idx_incident_activities_completed_by ON public.incident_activities (completed_by);
CREATE INDEX IF NOT EXISTS idx_incident_assessments_author_id ON public.incident_assessments (author_id);
CREATE INDEX IF NOT EXISTS idx_incident_logs_user_id ON public.incident_logs (user_id);
CREATE INDEX IF NOT EXISTS idx_incidents_admin_activate ON public.incidents (admin_activate);
CREATE INDEX IF NOT EXISTS idx_lab_dispatch_log_dispatched_by ON public.lab_dispatch_log (dispatched_by);
CREATE INDEX IF NOT EXISTS idx_lab_dispatch_log_test_type_id ON public.lab_dispatch_log (test_type_id);
CREATE INDEX IF NOT EXISTS idx_library_docs_updated_by ON public.library_docs (updated_by);
CREATE INDEX IF NOT EXISTS idx_logistics_logs_admin_id ON public.logistics_logs (admin_id);
CREATE INDEX IF NOT EXISTS idx_logistics_logs_incident_id ON public.logistics_logs (incident_id);
CREATE INDEX IF NOT EXISTS idx_logistics_logs_item_id ON public.logistics_logs (item_id);
CREATE INDEX IF NOT EXISTS idx_logistics_logs_recipient_id ON public.logistics_logs (recipient_id);
CREATE INDEX IF NOT EXISTS idx_roster_assignments_user_id ON public.roster_assignments (user_id);
CREATE INDEX IF NOT EXISTS idx_roster_schedules_created_by ON public.roster_schedules (created_by);
CREATE INDEX IF NOT EXISTS idx_training_records_profile_id ON public.training_records (profile_id);
CREATE INDEX IF NOT EXISTS idx_training_records_user_id ON public.training_records (user_id);

-- 6. spatial_ref_sys (bảng hệ toạ độ của PostGIS) đang cho cả người chưa đăng nhập sửa/xoá. Bảng thuộc supabase_admin nên
--    không bật RLS hay REVOKE được; chặn ghi bằng trigger. Đọc vẫn như cũ. Advisor vẫn báo lint 0013 vì chỉ nhìn cờ RLS.
CREATE OR REPLACE FUNCTION public.rrt_block_api_write()
RETURNS trigger LANGUAGE plpgsql SET search_path = '' AS $$
BEGIN
  IF current_user IN ('anon', 'authenticated') THEN
    RAISE EXCEPTION 'Không được sửa bảng hệ thống' USING ERRCODE = '42501';
  END IF;
  RETURN NULL;
END $$;
REVOKE EXECUTE ON FUNCTION public.rrt_block_api_write() FROM PUBLIC, anon, authenticated;

DO $$
BEGIN
  IF to_regclass('public.spatial_ref_sys') IS NOT NULL THEN  -- Postgres cục bộ dùng để test không có PostGIS
    CREATE OR REPLACE TRIGGER rrt_block_api_write
      BEFORE INSERT OR UPDATE OR DELETE OR TRUNCATE ON public.spatial_ref_sys
      FOR EACH STATEMENT EXECUTE FUNCTION public.rrt_block_api_write();
  END IF;
END $$;

NOTIFY pgrst, 'reload schema';
COMMIT;
