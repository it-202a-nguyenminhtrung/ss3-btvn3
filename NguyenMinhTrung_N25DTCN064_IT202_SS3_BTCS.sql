-- Input cần quét vào bảng là LastPurchaseDate và output cần trả ra là cột FullName và Email.
-- Việc sử dụng select * trong trường hợp này là một sai lầm làm nghẽn cổ chai hệ thống là vì trong hệ thống đang chứa hàng triệu bảng ghi
-- trong khi chỉ cần lấy ra tên và email khách hàng hợp lệ thì chúng ta lại lấy hết tất cả các cột điều này làm hệ thống đọc lâu hơn
-- và làm giảm hiệu suất hệ thống gây nghẽn nặng nề 

-- Thiết kế giải pháp: 
-- Dùng lệnh SELECT Fullname, Email FROM CUSTOMERS WHERE TIMESTAMPDIFF(MONTH, lastPurchaseDate, '2026-04-01') > 6;

-- Triển khai code:
CREATE DATABASE customers_management_db;
USE customers_management_db;

CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status ENUM('Active', 'Locked', 'Inactive') DEFAULT 'Active',
    Gender ENUM('Male', 'Female', 'Other'),
    DateOfBirth DATE,
    Points INT DEFAULT 0,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) 
VALUES 
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); 

SELECT FullName, Email FROM CUSTOMERS 
WHERE City = 'Hà Nội' AND Email is not null AND Status = 'Active' AND TIMESTAMPDIFF(MONTH, lastPurchaseDate, '2026-04-01') > 6;
