// Địa chỉ gốc của giao diện RRT, luôn có đúng một dấu / cuối. Bản tự host đặt biến môi trường
// RRT_WEB_URL; chưa đặt hoặc để trống thì dùng GitHub Pages.
export function rrtWebUrl(value: string | undefined): string {
  return (value?.trim() || "https://hcdc-ap.github.io/HCDC-RRT/").replace(/\/*$/, "/");
}
