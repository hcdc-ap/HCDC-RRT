# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Bốn nhóm, **ưu tiên ngang nhau** (chủ sản phẩm xác nhận 31/12/2026). Khi nhu cầu xung đột trên một màn hình, phải tìm cách đáp ứng cả các nhóm dùng màn hình đó, không mặc định hy sinh nhóm nào.

- **Quản trị RRT (HCDC)**: phạm vi toàn thành phố. Duyệt hồ sơ, xếp lịch trực, kích hoạt khẩn cấp, theo dõi sự kiện, chốt điều phối mẫu xét nghiệm, xem nhật ký truy cập.
- **Quản trị tuyến cơ sở**: cán bộ Trạm Y tế hoặc UBND phường/xã/đặc khu. Làm việc với nhân sự và sự kiện trong đơn vị mình; với mẫu xét nghiệm chỉ đề xuất lên điều phối, không tự chốt.
- **Nhân viên RRT**: khai hồ sơ năng lực, nhận lịch trực, phản hồi lệnh kích hoạt, làm nhiệm vụ hiện trường. **Đội trưởng** là nhân viên có thêm trách nhiệm trong đội, không phải loại tài khoản riêng.
- **Phòng xét nghiệm (PXN)**: nhận yêu cầu tiếp nhận mẫu qua email hoặc Telegram và phản hồi bằng liên kết, không cần đăng nhập.

## Product Purpose

Webapp điều phối Đội phản ứng nhanh (Rapid Response Team, RRT) của Trung tâm Kiểm soát Bệnh tật TP.HCM (HCDC). Sản phẩm thay cách vận hành rời rạc bằng điện thoại, email, Zalo và Excel bằng một nơi quản lý chu trình ứng phó sự kiện y tế công cộng: huy động, xác nhận, hiện trường, mẫu xét nghiệm, báo cáo và rút kinh nghiệm.

Thành công được đo bằng (chủ sản phẩm xác nhận):

1. **Thời gian huy động** ngắn hơn, từ lúc kích hoạt đến khi thành viên phản hồi.
2. **Hồ sơ sự kiện đầy đủ**: nhân lực, nhật ký, SITREP, IAP, mẫu xét nghiệm, AAR ở một nơi.
3. **Tuyến cơ sở sử dụng**: phường/xã tự vận hành lịch trực và sự kiện của mình.
4. **Nhân rộng** được cho đơn vị y tế dự phòng khác.
5. **Bảo mật dữ liệu** nhân sự và y tế.

## Positioning

Số hóa quy trình vận hành của đội, không chỉ danh sách nhân sự: mỗi sự kiện là một hồ sơ độc lập, đi theo mô hình IAP – SITREP – AAR. Lệnh kích hoạt đi cùng lúc qua ứng dụng, email và Telegram (nếu người nhận đã liên kết); người nhận phản hồi ở kênh nào cũng được ghi vào cùng một hồ sơ.

## Operating Context

- **Chu trình**: phát hiện → huy động → xác nhận → hiện trường → mẫu xét nghiệm → báo cáo, AAR.
- **Tình huống khẩn**: người nhận có thể phản hồi từ nút trong email hoặc Telegram mà không mở ứng dụng. Lệnh có thể đến ngoài giờ hành chính.
- **Việc thường ngày**: hồ sơ, lịch trực, đào tạo, vật tư, thư viện, bản đồ, tin nhắn.
- **Diễn tập**: kịch bản tại `rehearsal.html`; nhiều thay đổi đã đến từ góp ý sau diễn tập.
- **Tài khoản mới** ở trạng thái Chờ duyệt, chỉ xem/sửa hồ sơ của chính mình đến khi được duyệt. Đây là trạng thái bình thường, không phải lỗi.

## Capabilities and Constraints

**Kỹ thuật**
- HTML/CSS/JavaScript không có bước build; **không thêm framework ứng dụng hay bước build**. Đang dùng sẵn thư viện qua CDN (Bootstrap, jQuery, DataTables, Leaflet, Highcharts...), cố định phiên bản. Backend là Supabase.
- Script là classic script dùng chung phạm vi toàn cục, thứ tự nạp trong `index.html` là quan trọng (`js/app/README.md`).
- Phân quyền dữ liệu đặt ở database (RLS); ẩn/hiện trên giao diện không thay thế phân quyền.
- Xác thực 2 bước (MFA) là tùy chọn, không bắt buộc.

**Thuật ngữ** (giữ nguyên, dùng tiếng Việt, theo menu và Hướng dẫn sử dụng)
- Vai trò: Quản trị RRT (HCDC), Quản trị tuyến cơ sở, Nhân viên RRT.
- Trang: Dashboard, Biểu mẫu RRT, Lịch trực, Kích hoạt khẩn cấp, Theo dõi sự kiện, Thành viên, Đào tạo, Vật tư, Thư viện, Bản đồ, Phòng Xét nghiệm, Nhật ký truy cập, Tin nhắn.
- Viết tắt nghiệp vụ: RRT, PXN, IAP, SITREP, AAR, SOS.

**Chưa quyết định**
- Mục tiêu định lượng cho thời gian huy động (hiện chỉ có mốc cơ sở).
- Đơn vị nào sẽ áp dụng khi nhân rộng, và phần nhận diện nào được phép thay đổi khi đó.

## Brand Commitments

- Tên: **RRT-HCDC**. Logo HCDC chưa có trong repo.
- Màu nhận diện lấy từ logo: teal `#00707F`, cam `#F07D0A`. Chủ sản phẩm đã chốt teal logo `#00707F` làm màu hành động chính (31/12/2026) và nút chính đã dùng màu này; khung menu, email và các trang phản hồi còn dùng `#006a75` và `#fd7e14`.
- Yêu cầu của chủ sản phẩm: "Giao diện hiện đại, mượt mà, sinh động".

## Evidence on Hand

- Đã có một lần kích hoạt thực tế dùng làm mốc cơ sở cho thời gian huy động. Số liệu lưu ngoài repo vì repo công khai. **Chưa có đối chứng trước – sau**, nên không được viết là "đã rút ngắn thời gian".
- Nội dung thật cho giao diện: `huong-dan-data.js`.
- Chưa có trong repo: lời chứng thực, khảo sát hài lòng, số liệu so sánh với đơn vị khác. Không tự tạo.

## Product Principles

1. **Phản hồi trước, chi tiết sau.** Khi khẩn cấp, việc xác nhận hoặc từ chối phải làm được ngay, ở kênh người nhận đang dùng.
2. **Một sự kiện, một hồ sơ.** Thông tin mới gắn vào hồ sơ sự kiện, không tạo thêm nơi lưu rời rạc.
3. **Đúng người, đúng quyền, đúng lúc.** Mỗi vai trò chỉ thấy phạm vi của mình, và hiểu được vì sao một phần đang trống hoặc bị khóa.
4. **Bốn nhóm ngang nhau.** Cải tiến cho nhóm này không được làm khó nhóm khác.
5. **Dữ liệu thật phải được bảo vệ.** Không đưa họ tên, liên hệ hay dữ liệu sự kiện chưa che vào ảnh chụp, bản mẫu hoặc tài liệu.

## Accessibility & Inclusion

- Mục tiêu: **WCAG 2.1 AA**. Đây là đích cần đạt; ứng dụng chưa được kiểm tra đầy đủ theo chuẩn này.
- Chuyển động phải có phương án giảm khi người dùng bật `prefers-reduced-motion`; `styles.css` hiện chưa có quy tắc này.
- Giao diện tiếng Việt, đủ dấu; dùng được trên cả điện thoại và máy tính.
