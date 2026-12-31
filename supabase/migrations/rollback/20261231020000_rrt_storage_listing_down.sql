-- Hoàn tác 20261231020000_rrt_storage_listing.sql (mở lại quyền liệt kê tệp như trước 31/12/2026)
BEGIN;
SET LOCAL lock_timeout = '5s';
DO $$
BEGIN
  IF to_regclass('storage.objects') IS NULL THEN RETURN; END IF;
  DROP POLICY IF EXISTS "Users can read their own chat files" ON storage.objects;
  DROP POLICY IF EXISTS "Users can read files from chat bucket" ON storage.objects;
  CREATE POLICY "Users can read files from chat bucket" ON storage.objects FOR SELECT TO authenticated USING (bucket_id = 'chat-files');
  DROP POLICY IF EXISTS "Anyone can read" ON storage.objects;
  CREATE POLICY "Anyone can read" ON storage.objects FOR SELECT TO public USING (bucket_id = 'documents');
END $$;
DROP TRIGGER IF EXISTS rrt_website_stats_guard ON public.website_stats;
DROP FUNCTION IF EXISTS public.rrt_website_stats_guard();
ALTER POLICY "Cho phép tất cả mọi người tăng lượt view" ON public.website_stats USING (true) WITH CHECK (true);
COMMIT;
