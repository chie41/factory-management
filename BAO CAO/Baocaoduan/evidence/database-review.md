# Đối chiếu cơ sở dữ liệu

Nguồn: PostgreSQL được backend cấu hình qua DATABASE_URL, database factory_management, PostgreSQL 18.6. Mốc khảo sát có trong postgres-schema.json. Chỉ truy vấn pg_catalog trong giao dịch REPEATABLE READ READ ONLY; không truy vấn hàng dữ liệu nghiệp vụ, không chạy migration hoặc thay đổi database.

- 64 bảng public; 3 bảng hạ tầng prisma_contract.
- 27 bảng trọng tâm được mô tả đủ cột trong báo cáo; toàn bộ metadata public ở ba file CSV.
- Mỗi đường nối liền trong tám lược đồ đều được kiểm tra với khóa ngoại lấy từ PostgreSQL.
- Đường đứt biểu mẫu → phiên tịnh vàng biểu diễn sao chép JSONB, không phải FK.
- Những yêu cầu phân bổ giữ hàng, thanh toán gộp và lưu tạm kết quả giao hàng được chỉ rõ là cần đồng bộ cấu trúc lưu trữ; không thêm bảng giả vào lược đồ đang có.

Tệp bằng chứng không chứa URL kết nối, mật khẩu hoặc dữ liệu giao dịch của khách hàng.
