---
name: RRT-HCDC
description: Bàn trực điều phối của Đội phản ứng nhanh HCDC
colors:
  teal-hcdc: "#00707F"
  cam-hcdc: "#F07D0A"
  teal-khung: "#006a75"
  cam-khung: "#f26522"
  xanh-bootstrap: "#0d6efd"
  nen-trang: "#f5f5f5"
  nen-khung: "#f9f9f9"
  nen-the: "#ffffff"
  nen-chim: "#f8f9fa"
  vien: "#dee2e6"
  muc-dam: "#342e37"
  muc-tieu-de: "#1a3b5d"
  muc-phu: "#6c757d"
  do-kich-hoat: "#dc3545"
  xanh-xac-nhan: "#198754"
  vang-cho: "#ffc107"
  do-dang-xuat: "#a30000"
typography:
  headline:
    fontFamily: "Ubuntu, sans-serif"
    fontSize: "36px"
    fontWeight: 600
  title:
    fontFamily: "Ubuntu, sans-serif"
    fontSize: "20px"
    fontWeight: 700
    lineHeight: 1.2
  body:
    fontFamily: "Ubuntu, sans-serif"
    fontSize: "16px"
    fontWeight: 400
    lineHeight: 1.5
  table:
    fontFamily: "Ubuntu, sans-serif"
    fontSize: "13px"
    fontWeight: 400
  label:
    fontFamily: "Ubuntu, sans-serif"
    fontSize: "11px"
    fontWeight: 700
    letterSpacing: "0.5px"
rounded:
  control: "6px"
  item: "8px"
  card: "12px"
  bubble: "15px"
  pill: "20px"
  nav: "48px"
spacing:
  xs: "8px"
  sm: "12px"
  md: "15px"
  lg: "20px"
  xl: "24px"
components:
  button-primary:
    backgroundColor: "{colors.teal-hcdc}"
    textColor: "{colors.nen-the}"
    typography: "{typography.body}"
    rounded: "{rounded.control}"
    padding: "6px 12px"
  button-secondary:
    backgroundColor: "{colors.muc-phu}"
    textColor: "{colors.nen-the}"
    rounded: "{rounded.control}"
    padding: "6px 12px"
  button-danger:
    backgroundColor: "{colors.do-kich-hoat}"
    textColor: "{colors.nen-the}"
    rounded: "{rounded.control}"
    padding: "6px 12px"
  input:
    backgroundColor: "{colors.nen-the}"
    rounded: "{rounded.control}"
    padding: "10px"
  card:
    backgroundColor: "{colors.nen-the}"
    rounded: "{rounded.card}"
    padding: "20px"
  nav-item-active:
    backgroundColor: "{colors.nen-khung}"
    textColor: "{colors.teal-khung}"
    rounded: "{rounded.nav}"
    height: "48px"
---

# Design System: RRT-HCDC

## Overview

**Creative North Star: "Bàn trực điều phối"**

Giao diện là một bàn trực sáng đèn. Người trực liếc qua là biết ai đã nhận, ai từ chối, ai còn chờ. Nền xám nhạt và thẻ trắng giữ yên lặng; màu mạnh chỉ lên tiếng khi có trạng thái cần đọc hoặc việc cần làm.

"Hiện đại, mượt mà, sinh động" ở đây nghĩa là nổi nhẹ và phản hồi nhanh: thẻ nâng lên một chút khi rê chuột, thao tác đáp lại trong 0,2–0,3 giây, và chỉ sự kiện đang kích hoạt mới được nhấp nháy.

**Hiện trạng cần biết.** `styles.css` nạp trước Bootstrap trong `index.html`, nên Bootstrap thắng ở các selector cùng độ ưu tiên. Muốn đổi kiểu của Bootstrap phải dùng selector mạnh hơn (`html:root`, `.btn.btn-primary`), không dùng `.btn-primary` đơn lẻ. Chủ sản phẩm đã chọn teal logo `#00707F` làm màu hành động chính (31/12/2026); nút chính, nút viền và các lớp `*-primary` của Bootstrap đã dùng màu này.

**Key Characteristics:**
- Khung menu và thanh trên cùng nền `#f9f9f9` ôm lấy vùng làm việc `#f5f5f5`.
- Thẻ trắng, bo góc mềm, bóng nhẹ.
- Vạch màu ở cạnh trái cho biết trạng thái của sự kiện, ca trực và số liệu.
- Một họ chữ duy nhất: Ubuntu.
- Biểu tượng Boxicons đi kèm chữ.

## Colors

Nền trung tính, teal dẫn đường, ba màu trạng thái mang nghĩa cố định.

### Primary
- **Teal HCDC** (#00707F): màu hành động chính đã chốt: nút chính, nút viền, chữ và nền `*-primary`, tab IAP đang mở. Tương phản 5,79:1 trên trắng.
- **Teal khung** (#006a75, biến `--blue`): đang dùng cho logo, mục menu đang mở, ô tìm kiếm, breadcrumb, email và các trang phản hồi. Sẽ gộp vào Teal HCDC.
- **Xanh Bootstrap** (#0d6efd): còn sót ở vòng focus của ô nhập và liên kết mặc định. Là màu cần thay, không dùng cho phần mới.

### Secondary
- **Cam HCDC** (#F07D0A): màu nhấn nhận diện. Chỉ đạt 2,75:1 trên trắng, nên dùng cho mảng, biểu tượng trang trí hoặc nền có chữ `#342e37` (4,80:1).
- **Cam khung** (#f26522, biến `--orange`): đang dùng cho huy hiệu số thông báo và biểu tượng mặt trời.

### Tertiary
- **Đỏ kích hoạt** (#dc3545): đang kích hoạt, từ chối, hành động nguy hiểm.
- **Xanh xác nhận** (#198754): đã xác nhận, hoàn thành. CSS cũ còn dùng `#28a745`, chỉ đạt 3,13:1 với chữ trắng.
- **Vàng chờ** (#ffc107): chưa phản hồi, cần chú ý. Luôn đi với chữ tối.
- **Đỏ đăng xuất** (#a30000): chỉ cho mục Đăng xuất.

### Neutral
- **Nền trang** (#f5f5f5): phía sau mọi thẻ.
- **Nền khung** (#f9f9f9): menu và thanh trên cùng.
- **Nền thẻ** (#ffffff): thẻ, bảng, hộp thoại.
- **Nền chìm** (#f8f9fa): thanh tab, ô lịch, phần đầu thẻ.
- **Viền** (#dee2e6): ô nhập và nút viền.
- **Mực đậm** (#342e37): tiêu đề trang và menu.
- **Mực tiêu đề** (#1a3b5d): tiêu đề trong hồ sơ, lịch trực, đào tạo.
- **Mực phụ** (#6c757d): thông tin phụ; đây là mức nhạt nhất được dùng cho chữ trên nền trắng (4,69:1).

### Named Rules
**The Đèn Báo Rule.** Đỏ, xanh lá và vàng chỉ dùng để báo trạng thái hoặc mức nguy hiểm, không dùng để trang trí. Trạng thái luôn có chữ đi kèm, không chỉ có màu.

**The Một Màu Hành Động Rule.** Mỗi màn hình chỉ có một màu cho hành động chính: teal HCDC. Không thêm sắc xanh dương mới.

## Typography

**Display Font:** Ubuntu (dự phòng sans-serif)
**Body Font:** Ubuntu (dự phòng sans-serif)

Ubuntu tròn, dễ đọc và hiển thị tốt dấu tiếng Việt. Chỉ hai độ đậm 400 và 700 được tải, nên khai báo 500 hiển thị như 400, còn 600 và 800 hiển thị như 700. Poppins cũng được tải nhưng biến `--poppins` đang trỏ về Ubuntu.

### Hierarchy
- **Headline** (600, 36px): tiêu đề trang, một lần mỗi trang.
- **Title** (700, 20px, 1.2): tiêu đề hồ sơ, khối và hộp thoại. Tiêu đề bảng và số liệu lớn dùng 24px.
- **Body** (400, 16px, 1.5): nội dung, nút, ô nhập, menu. Tin nhắn dùng 14px.
- **Table** (400, 13px): ô trong bảng dữ liệu; đầu bảng 14px.
- **Label** (700, 11px, 0.5px, in hoa): huy hiệu trạng thái ngắn.

### Named Rules
**The Đọc Được Ngoài Hiện Trường Rule.** Nội dung cần đọc để hành động không nhỏ hơn 13px. Cỡ 10–11px hiện có chỉ dành cho nhãn ngắn, không dùng cho câu.

## Layout

Khung ứng dụng gồm menu trái cố định rộng 220px (thu gọn còn 60px, chỉ còn biểu tượng) và thanh trên cùng cao 56px. Vùng nội dung có lề `40px 20px 20px 10px` và tự cuộn.

- **Lưới thẻ:** cột tự lấp, tối thiểu 300px, khoảng cách 20px (sự kiện, khóa đào tạo).
- **Hai cột làm việc:** cột trái 320px, cột phải co giãn, khoảng cách 20px (hồ sơ sự kiện, lịch trực).
- **SITREP:** cột trái 340px, dồn thành một cột dưới 992px.
- **Lịch trực:** 7 cột, khoảng cách 8px, ô cao tối thiểu 100px.
- **Nhịp khoảng cách:** 8, 12, 15, 20 và 24px. 20px là khoảng đệm thẻ mặc định.
- **Điểm ngắt chính:** 576px, 768px, 992px.

## Elevation & Depth

Thẻ nổi nhẹ trên nền xám. Bóng lúc nghỉ gần như không thấy, đậm hơn khi rê chuột để báo rằng thẻ bấm được. Hộp thoại nằm ở lớp cao nhất.

### Shadow Vocabulary
- **Nghỉ** (`box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05)`): thẻ sự kiện, lịch trực, khối điều khiển.
- **Nâng** (`box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1)`): thẻ bấm được khi rê chuột, kèm `translateY(-5px)`.
- **Hộp thoại** (`box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3)`): modal trên nền tối.

### Named Rules
**The Nâng Là Bấm Được Rule.** Chỉ phần tử bấm được mới nâng lên khi rê chuột. Khối tĩnh giữ nguyên bóng lúc nghỉ.

**The Một Nhịp Đập Rule.** Chuyển động lặp chỉ dành cho sự kiện đang kích hoạt. Thao tác thường đáp lại trong 0,2–0,3 giây rồi dừng. Mọi chuyển động phải có phương án cho `prefers-reduced-motion`; hiện `styles.css` chưa có.

## Shapes

Bo góc mềm và tăng theo kích thước phần tử: ô nhập và nút 6px, mục danh sách 8px, thẻ 12px, tin nhắn 15px, huy hiệu 20px. Avatar tròn hoàn toàn.

Hai hình đặc trưng:
- **Mục menu đang mở** nối liền vào vùng nội dung bằng hai góc lõm 40px.
- **Vạch trạng thái bên trái** dày 4–6px trên thẻ sự kiện, thẻ số liệu, thẻ gợi ý đội và nhãn ca trực. Màu vạch luôn là màu trạng thái.

## Components

### Buttons
Gọn, rõ, đáp lại ngay.
- **Hình dạng:** bo góc nhẹ (6px), đệm `6px 12px`, chữ 16px. Bản nhỏ `btn-sm`: đệm `4px 8px`, chữ 14px, bo góc 4px.
- **Chính:** nền teal HCDC, chữ trắng, rê chuột đậm thành `#005f6c`. Mỗi khối một nút chính.
- **Phụ:** nền `#6c757d` chữ trắng, hoặc nút viền cho hành động nhẹ hơn.
- **Nguy hiểm:** nền `#dc3545` chữ trắng, dành cho kích hoạt và xóa.
- **Rê chuột / Focus:** nền đậm hơn, độ mờ 0,9; focus có vòng 4px quanh nút.

### Chips
Huy hiệu trạng thái: chữ in hoa đậm 11px, đệm `4px 10px`, bo 20px.
- **Đang kích hoạt:** chữ `#721c24` trên `#ffe2e5`, nhấp nháy 1,5 giây.
- **Đã kết thúc:** chữ `#155724` trên `#e6f9ec`.
- Cả hai cặp màu đạt trên 7:1.

### Cards / Containers
Thẻ trắng yên tĩnh, để nội dung lên tiếng.
- **Góc:** 12px. **Nền:** trắng. **Đệm:** 20px. **Bóng:** mức Nghỉ.
- **Thẻ sự kiện:** vạch trái 6px, đỏ khi đang kích hoạt, xanh khi đã kết thúc.
- **Thẻ số liệu (Dashboard):** vạch trái 4px theo trạng thái, số 24px đậm, nhãn bên dưới.

### Inputs / Fields
- **Kiểu:** nền trắng, viền 1px `#dee2e6`, bo 6px, đệm 10px. Nhãn đậm `#333` đặt phía trên, cách 5px.
- **Focus:** viền sáng và vòng 4px. Vòng của ô nhập hiện chỉ có độ đậm 10%, khó thấy.
- **Không dùng được:** nền `#f5f5f5`, độ mờ 0,7, con trỏ cấm.

### Navigation
- **Menu trái:** mục cao 48px, chữ 16px kèm biểu tượng; mục đang mở chữ teal và nối vào vùng nội dung. Đăng xuất màu `#a30000`, tách ở cuối.
- **Tab hồ sơ:** chữ đậm 600, đệm 15px; tab đang mở nền trắng, gạch dưới 3px (hiện là `#03396c`).
- **Điện thoại:** menu thu còn dải biểu tượng 60px.

### Hồ sơ sự kiện (đặc trưng)
Màn hình trung tâm của sản phẩm. Phần đầu là thẻ trắng chứa trạng thái, tên sự kiện, thời gian, địa điểm và các hành động. Bên dưới, cột trái 320px liệt kê nhân sự điều động kèm phản hồi; cột phải là các tab nhật ký, AAR và điều phối mẫu. Trong nhật ký, tin của người khác nền `#f0f2f5`, tin của mình màu xanh `#0084ff`, thông báo hệ thống nền `#fff3cd`, báo cáo là thẻ có vạch vàng.

### Đăng nhập (ngoại lệ hiện có)
Màn hình đăng nhập dùng ảnh toàn màn hình và tám chủ đề màu tự chọn, mặc định là Hoa anh đào. Bộ màu này nằm trong phạm vi `#view-login` và **không phải** màu của hệ thống. Chủ sản phẩm quyết định giữ nguyên (31/12/2026).

### Chế độ tối (chỉ phần khung)
`body.dark` chỉ đổi menu và thanh trên cùng sang nền `#1e1e4a`; vùng nội dung giữ bộ màu sáng vì thẻ và chữ ghi màu cứng. Trên nền tối, mục đang mở dùng `#5cc4cf`, Đăng xuất dùng `#ff8a8a`. Chế độ này tự bật khi hệ điều hành ở chế độ tối và người dùng chưa chọn.

### Hộp thoại
Nền trắng, bo 8px, đệm 30px. Hộp thoại nằm trong trang được căn giữa vùng nội dung, chừa menu trái. Hộp thoại chung căn giữa màn hình khi hẹp hơn 1440px, và dịch phải 110px từ 1440px trở lên. Không đặt `left` riêng cho từng hộp thoại.

## Do's and Don'ts

### Do:
- **Do** dùng teal HCDC (#00707F) cho hành động chính ở mọi phần mới.
- **Do** kèm chữ cho mọi trạng thái: "Xác nhận", "Không tham gia", "Chờ".
- **Do** đặt vạch trái 4–6px chỉ khi nó mang màu trạng thái.
- **Do** giữ thẻ trắng, bo 12px, đệm 20px trên nền `#f5f5f5`.
- **Do** kiểm tra giá trị hiển thị trong trình duyệt khi sửa `.btn`, `.form-control` hoặc `.modal`, vì Bootstrap nạp sau `styles.css`.
- **Do** thử bố cục ở 390px với menu 60px đang hiện.

### Don't:
- **Don't** dùng cam HCDC (#F07D0A) cho chữ trên nền trắng; chỉ đạt 2,75:1.
- **Don't** dùng chữ xám nhạt hơn `#6c757d` trên nền trắng; trên nền `#f5f5f5` dùng `#666`.
- **Don't** thêm sắc xanh dương mới; `#007bff`, `#0084ff` và `#03396c` hiện có là màu cũ cần gộp dần.
- **Don't** dùng nhấp nháy cho nội dung không khẩn cấp.
- **Don't** mang màu của các chủ đề đăng nhập vào trong ứng dụng.
