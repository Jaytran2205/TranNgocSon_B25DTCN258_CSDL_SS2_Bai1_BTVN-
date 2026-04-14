/*
BÀI 1: KIỂM TRA HỆ THỐNG - BẢNG PRODUCTS
1. Lỗi Hụt Tiền Bạc: Kế toán thường nhân chia tính thuế/chiết khấu. Kiểu DECIMAL(18,2) gây lọt các số thập phân siêu nhỏ. Việc cắt cụt ngay ở mức 2 số thập phân sinh ra tích tụ sai số vài đồng lẻ.
>> Khắc phục: Hệ thống thường đổi lên mức chuẩn DECIMAL(19,4) lưu 4 số phẩy, hoặc lưu số nguyên lớn nhất (BIGINT đối với loại tiền VNĐ ko có lẻ xu).
2. Lỗi Lãng Phí Bộ Nhớ Máy Chủ: Kiểu TEXT khiến DB phải lưu vùng nhớ phân mảnh (out-of-row), phải cấp phát page block rất lãng phí với dữ liệu mô tả lại "rất ngắn".
>> Khắc phục: Đổi thành VARCHAR/NVARCHAR để lưu trực tiếp inline, cải thiện rõ rệt tốc độ quét và sử dụng dung lượng.

*CÂU LỆNH SQL THỰC THI CHUẨN XÁC: *
*/
CREATE TABLE PRODUCTS (
    ID INT AUTO_INCREMENT PRIMARY KEY, -- Thêm chức năng tự động tăng ID (hoặc IDENTITY tuỳ SQL Server)
    ProductName VARCHAR(255) CHARACTER SET utf8mb4 NOT NULL,
    Price DECIMAL(19, 4) NOT NULL, -- Sửa thành độ sâu 4 số thập phân chống vỡ sai số cộng dồn
    Description VARCHAR(1000) CHARACTER SET utf8mb4 -- Thay thế TEXT thành biến Varchar có giới hạn
);
