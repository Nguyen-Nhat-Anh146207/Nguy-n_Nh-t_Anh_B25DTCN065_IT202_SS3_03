CREATE DATABASE lession3;
USE lession3;
-- 1. Tạo bảng khách hàng với hàng chục cột (mô phỏng bảng lớn)
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),    -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

-- 2. Dữ liệu mẫu với các "Bẫy dữ liệu"
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status)
VALUES 
    (N'Nguyễn Văn A', 'anv@gmail.com', N'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
    (N'Trần Thị B', 'btt@gmail.com', N'Hà Nội', '2026-02-10', 'Active'),    -- Mới mua (loại)
    (N'Lê Văn C', NULL, N'Hà Nội', '2025-01-15', 'Active'),                -- Lỗi: Không có Email
    (N'Phạm Minh D', 'dpm@gmail.com', N'Hà Nội', '2024-12-01', 'Locked'),  -- Lỗi: Tài khoản bị khóa
    (N'Hoàng An E', 'eha@gmail.com', N'TP HCM', '2025-03-01', 'Active');   -- Lỗi: Sai thành phố
    
/*
Input: Bảng CUSTOMERS với hàng triệu bản ghi, chứa nhiều cột (FullName, Email, City, LastPurchaseDate, Status, …)
Output: Chỉ cần Tên và Email của khách hàng thỏa mãn điều kiện
Vì nếu dùng SELECT * sẽ:
Lấy toàn bộ hàng chục cột không cần thiết
Làm chậm truy vấn khi dữ liệu rất lớn : hàng triệu bản ghi
Tăng nguy cơ lỗi khi hệ thống gửi dữ liệu thừa
GIẢI PHÁP 
Chỉ lấy khách hàng ở Hà Nội.
Không mua hàng hơn 6 tháng tính đến ngày 01/04/2026: LastPurchaseDate < '2025-10-01'
Loại bỏ bẫy dữ liệu:
Email phải khác NULL.
Status phải là 'Active'
*/
SELECT FullName, Email FROM CUSTOMERS
WHERE City = N'Hà Nội' AND LastPurchaseDate < '2025-10-01' AND Email IS NOT NULL AND Status = 'Active';
