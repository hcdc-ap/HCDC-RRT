-- Sửa lỗi 42P17 "infinite recursion detected in policy for relation profiles": mọi lệnh cập nhật hồ sơ từ web (duyệt tài khoản,
-- tự sửa hồ sơ, gán đội) đều bị từ chối. Nguyên nhân: p_ward_update tự SELECT lại profiles, trong khi các policy đọc của
-- bảng này đã có truy vấn con (SELECT auth.uid()).
-- Bỏ hai truy vấn con mà không nới quyền: đổi vai trò đã bị trigger rrt_profiles_guard chặn; mã xã cũ (USING) và mã xã mới
-- (WITH CHECK) đều phải bằng mã xã của người sửa nên không đổi được. Chạy lại được; không nên hoàn tác.
BEGIN;
SET LOCAL lock_timeout = '5s';
ALTER POLICY p_ward_update ON public.profiles
  WITH CHECK (
    (SELECT public.current_user_role()) = 'ward_admin'
    AND public.row_in_my_ward(workplace_ma_xa, fax)
    AND lower(btrim(coalesce("position", ''))) <> 'leader'  -- cùng cách so với rrt_is_leader()
  );
COMMIT;
