-- Hoàn tác 20261231000000_rrt_supabase_advisor.sql: trả lại đúng quyền, chỉ mục và ràng buộc như trước.
BEGIN;
SET LOCAL lock_timeout = '5s';

-- Bảng spatial_ref_sys thuộc supabase_admin: tạo trigger được nhưng không gỡ được, nên cho hàm thành không làm gì.
CREATE OR REPLACE FUNCTION public.rrt_block_api_write()
RETURNS trigger LANGUAGE plpgsql SET search_path = '' AS $$ BEGIN RETURN NULL; END $$;

DROP INDEX IF EXISTS public.idx_deployment_history_profile_id;
DROP INDEX IF EXISTS public.idx_deployment_history_replaced_by;
DROP INDEX IF EXISTS public.idx_incident_activities_completed_by;
DROP INDEX IF EXISTS public.idx_incident_assessments_author_id;
DROP INDEX IF EXISTS public.idx_incident_logs_user_id;
DROP INDEX IF EXISTS public.idx_incidents_admin_activate;
DROP INDEX IF EXISTS public.idx_lab_dispatch_log_dispatched_by;
DROP INDEX IF EXISTS public.idx_lab_dispatch_log_test_type_id;
DROP INDEX IF EXISTS public.idx_library_docs_updated_by;
DROP INDEX IF EXISTS public.idx_logistics_logs_admin_id;
DROP INDEX IF EXISTS public.idx_logistics_logs_incident_id;
DROP INDEX IF EXISTS public.idx_logistics_logs_item_id;
DROP INDEX IF EXISTS public.idx_logistics_logs_recipient_id;
DROP INDEX IF EXISTS public.idx_roster_assignments_user_id;
DROP INDEX IF EXISTS public.idx_roster_schedules_created_by;
DROP INDEX IF EXISTS public.idx_training_records_profile_id;
DROP INDEX IF EXISTS public.idx_training_records_user_id;

CREATE INDEX IF NOT EXISTS idx_activities_incident_id ON public.incident_activities (incident_id);
CREATE INDEX IF NOT EXISTS idx_assessments_incident_id ON public.incident_assessments (incident_id);
CREATE INDEX IF NOT EXISTS idx_deployments_incident_id ON public.deployment_history (incident_id);
CREATE INDEX IF NOT EXISTS idx_logs_incident_id ON public.incident_logs (incident_id);
CREATE INDEX IF NOT EXISTS idx_objectives_incident_id ON public.incident_objectives (incident_id);
ALTER TABLE public.incident_assessments DROP CONSTRAINT IF EXISTS incident_assessments_id_key, ADD CONSTRAINT incident_assessments_id_key UNIQUE (id);
ALTER TABLE public.incident_plans DROP CONSTRAINT IF EXISTS incident_plans_id_key, ADD CONSTRAINT incident_plans_id_key UNIQUE (id);

ALTER FUNCTION public.rrt_access_log_immutable() RESET search_path;
ALTER FUNCTION public.rrt_email_in_list(text, text) RESET search_path;
ALTER FUNCTION public.rrt_ward_team_name_ok(text, text) RESET search_path;

GRANT EXECUTE ON FUNCTION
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
  public.trg_recompute_tier_on_qsm(),
  public.current_user_fax(),
  public.current_user_role(),
  public.current_user_workplace_ma_xa(),
  public.current_user_workplace_ward(),
  public.is_admin(),
  public.is_team_leader(),
  public.is_ward_admin(),
  public.row_in_my_ward(text,text),
  public.rrt_can_manage_incident(uuid),
  public.rrt_can_manage_schedule(uuid),
  public.rrt_can_view_incident(uuid),
  public.rrt_can_view_schedule(uuid),
  public.rrt_can_view_schedule_row(uuid,text,uuid),
  public.rrt_email_in_managed_incident(text,uuid),
  public.rrt_email_in_my_ward(text),
  public.rrt_is_admin(),
  public.rrt_is_approved(),
  public.rrt_is_leader(),
  public.rrt_is_me(text),
  public.rrt_is_ward_admin(),
  public.rrt_my_email(),
  public.rrt_profile_in_my_ward(uuid)
TO PUBLIC, anon, authenticated, service_role;

NOTIFY pgrst, 'reload schema';
COMMIT;
