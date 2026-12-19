# Báo cáo dự án quản lý xưởng trang sức

Đây là báo cáo độc lập với bản khóa luận trong `../KhoaLuan_Moi`.

- `main.pdf`: bản đọc hoàn chỉnh.
- `main.tex`, `chapters/`: mã nguồn báo cáo; biên dịch bằng pdfLaTeX/MiKTeX.
- `diagrams/`: mã nguồn và ảnh PlantUML; kèm JAR đang dùng trong dự án.
- `evidence/`: bản trích báo cáo tuần và kết quả kiểm tra ngày 19/12/2026.
- Chạy `powershell -ExecutionPolicy Bypass -File build.ps1` tại thư mục này để tạo lại hình và PDF; cần Java và MiKTeX.

Phạm vi kết quả lấy từ báo cáo hằng tuần, đối chiếu mã nguồn hiện tại. Prototype không đồng nghĩa đã triển khai. Sổ giao dịch có ghi nhận dùng thử; lô sản xuất được phát triển và giới thiệu nhưng còn vướng cách vận hành; tịnh vàng và nhập lịch sử mới hoàn thành một phần. Không đưa phân bổ AI, giữ tồn kho, lương, vật tư hoặc thanh toán nhiều đơn chưa triển khai vào kết quả đã hoàn thành.

Các kiểm tra được chọn hiện còn lỗi: frontend 24/25 đạt; backend 27/39 đạt. Chi tiết và giới hạn được trình bày trong mục kiểm thử của Chương 4. Báo cáo không thay đổi mã nguồn ứng dụng để làm các kiểm tra này đạt.

Danh sách và biểu đồ ca sử dụng ở Chương 3 trình bày khung nghiệp vụ đầy đủ theo bảng vai trò đã thống nhất, gồm cả kho vật dụng, lương thợ và bảng tổng quan. Đây là phạm vi yêu cầu; kết quả đã cài đặt và dùng thử vẫn được phân biệt ở Chương 5. Nhập Excel là cách hỗ trợ ghi nhận giao dịch, không có ID ca sử dụng chính riêng.
`diagrams/usecase-*.puml` và các ảnh cùng tên là sáu biểu đồ ca sử dụng hiện hành. Bảng 3.2 có 32 ca sử dụng, mã và nhóm được lưu tại `evidence/usecase-map.json`.

Nhóm chuyến giao hàng (lập chuyến, ghi nhận và duyệt kết quả chuyến) đã được bỏ khỏi phạm vi báo cáo. Các giao dịch giao sản phẩm và giao/nhận vàng trong sổ khách hàng vẫn được giữ.

Phần 3.4 theo khung mẫu gồm tổ chức component/package, sơ đồ lớp của năm nhóm nghiệp vụ và luồng tương tác. Chương 4 gồm cài đặt, sản phẩm với sáu ảnh giao diện, kiểm thử chức năng và các vấn đề kỹ thuật. Bảng cấu trúc mã nguồn và API được đặt trong phụ lục.

Bố cục PDF hiện tại: tạm ẩn chương cơ sở lý thuyết; các chương còn lại được đánh số liên tục 1--4; bỏ phần kiểm thử và kịch bản đối chiếu; Chương 5 chỉ gồm kết quả đạt được, hạn chế và hướng phát triển. Chương kết luận riêng không được đưa vào PDF. Các tệp kiểm thử gốc vẫn được giữ trong evidence.

Bản PDF đã bỏ mục 4.3, phụ lục và tài liệu tham khảo; không còn trích dẫn trong nội dung. Abstract được bỏ; Tóm tắt và Lời cảm ơn được viết lại theo mẫu, cảm ơn thầy Nguyễn Trí Thành.

Danh sách, tám đặc tả và sáu biểu đồ ca sử dụng đã được đồng bộ mã/tên theo `evidence/usecase-map.json`. Bản đối chiếu thay đổi nằm trong `evidence/usecase-sync-review.json`. Bìa có giảng viên hướng dẫn PGS.TS. Nguyễn Trí Thành; PDF không có trang Lời mở đầu.

Đánh số hiện hành: 1 Đặt vấn đề; 2 Phân tích và thiết kế; 3 Cài đặt và triển khai; 4 Kết luận. Các tên tệp chapter3/chapter4/chapter5 được giữ để bảo toàn cấu trúc mã nguồn, số chương trong PDF do LaTeX tự cập nhật.
