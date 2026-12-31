-- Bỏ quyền liệt kê tệp của hai kho công khai và chặn sửa tuỳ ý bộ đếm lượt xem (Supabase Advisor 0024, 0025).
-- Mở tệp bằng liên kết công khai không qua policy nên vẫn chạy; kho "maps" giữ nguyên vì bản đồ tải qua policy.
-- Hoàn tác: rollback/20261231020000_rrt_storage_listing_down.sql. Chạy lại được.
BEGIN;
SET LOCAL lock_timeout = '5s';

DO $$
BEGIN
  IF to_regclass('storage.objects') IS NULL THEN RETURN; END IF;  -- Postgres dùng cho test không có Storage
  -- documents: Quản trị vẫn đọc được qua "Admin Full Access flreew_0"
  DROP POLICY IF EXISTS "Anyone can read" ON storage.objects;
  -- chat-files: chỉ thấy tệp của mình (cần cho quyền tự sửa, tự xoá)
  DROP POLICY IF EXISTS "Users can read files from chat bucket" ON storage.objects;
  DROP POLICY IF EXISTS "Users can read their own chat files" ON storage.objects;
  CREATE POLICY "Users can read their own chat files" ON storage.objects FOR SELECT TO authenticated
    USING (bucket_id = 'chat-files' AND owner = (SELECT auth.uid()));
END $$;

-- Người gọi từ web cập nhật kiểu gì thì bộ đếm cũng chỉ tăng đúng 1 (increment_page_view chạy bằng quyền người gọi)
CREATE OR REPLACE FUNCTION public.rrt_website_stats_guard() RETURNS trigger
LANGUAGE plpgsql SET search_path = '' AS $$
BEGIN
  IF current_user IN ('anon', 'authenticated') THEN
    NEW := OLD;
    NEW.total_views := OLD.total_views + 1;
  END IF;
  RETURN NEW;
END $$;
REVOKE ALL ON FUNCTION public.rrt_website_stats_guard() FROM PUBLIC, anon, authenticated;
DROP TRIGGER IF EXISTS rrt_website_stats_guard ON public.website_stats;
CREATE TRIGGER rrt_website_stats_guard BEFORE UPDATE ON public.website_stats
  FOR EACH ROW EXECUTE FUNCTION public.rrt_website_stats_guard();
ALTER POLICY "Cho phép tất cả mọi người tăng lượt view" ON public.website_stats USING (id = 1) WITH CHECK (id = 1);
COMMIT;
