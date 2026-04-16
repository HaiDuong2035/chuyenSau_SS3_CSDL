-- input quét bảng customers và trả ra tên và email của các khách hàng chưa mua gì từ 1-4-2026
--  vì chỉ cần trả về tên và email nên khi dùng select * khiến cho chương trình tiêu tốn nhiều tài nguyên
create database chuyenSau;
use chuyenSau;
CREATE TABLE CUSTOMERS (
	CustomerID INT PRIMARY KEY auto_increment,
	FullName VARCHAR(100),
	Email VARCHAR(100),
	City VARCHAR(50),
	LastPurchaseDate DATE,
	StatusCus VARCHAR(20),
	Gender VARCHAR(10),
	DateOfBirth DATE,
	Points INT,
	Address VARCHAR(255)
);
INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, StatusCus)
VALUES ('Nguyen Văn A', 'anv@gmail.com', 'Hà Noi', '2025-05-20', 'Active' ),
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active' ),
('Le Van C', NULL, 'Ha Noi', '2025-01-15', 'Active' ),
('Pham Minh D', 'dpm@gmail.com', 'Ha Noi', '2024-12-01', 'Locked' ),
('Hoang An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active' );
select Fullname, Email
from CUSTOMERS
where StatusCus = "Active" and LastPurchaseDate <= "2026-04-01" and City like '%Ha%Noi%' and Email is not null;