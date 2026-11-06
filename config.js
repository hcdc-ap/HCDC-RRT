// Cấu hình kết nối Supabase của giao diện RRT. Đây là MỘT nơi duy nhất ghi địa chỉ và khoá anon.
// - Khóa anon là khóa công khai theo thiết kế (quyền dữ liệu do RLS quyết định), không phải bí mật.
// - GitHub Pages dùng giá trị mặc định bên dưới (Supabase cloud).
// - Bản tự host (VPS): máy chủ web phục vụ file config.js RIÊNG (xem hcdc-lims/deploy) trỏ về tên miền mới;
//   tệp đó thay cho tệp này, không cần sửa mã giao diện.
window.RRT_CONFIG = {
  supabaseUrl: 'https://sxzjbygiowpscyhiffqc.supabase.co',
  supabaseAnonKey:
    'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InN4empieWdpb3dwc2N5aGlmZnFjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzkyMTI4MjEsImV4cCI6MjA5NDc4ODgyMX0.Qfz4b4GBDAQV4aO-ca1WFKUM1lbCWqjhItkm1YCnm1k',
};
