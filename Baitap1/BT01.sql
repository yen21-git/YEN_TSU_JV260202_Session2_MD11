-- Tạo mới database 

create database tsubasa_session11 ;

use tsubasa_session11 ;
-- 1. Tạo bảng accounts nếu chưa có
DROP TABLE IF EXISTS accounts;
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    balance DECIMAL(15, 2) -- Số dư tài khoản
);

-- 2. Thêm một tài khoản mẫu với số dư ban đầu là 5.000.000
INSERT INTO accounts (customer_name, balance) 
VALUES ('Nguyễn Văn Mão', 30000),
('Nguyễn Văn An', 0),
('Nguyễn Văn Tam', 2000000),
('Nguyễn Văn Tứ', 0),
('Nguyễn Văn Ngũ', 3000000),
('Nguyễn Văn Tèo', 4000000),
('Nguyễn Văn Tý', 6000000),
('Nguyễn Văn Sửu', 7000000),
('Nguyễn Văn Tỵ', 8000000),
('Nguyễn Văn Dần', 9000000)
;

-- Bước 1: Kiểm tra số dư TRƯỚC khi gửi tiền
-- Mong đợi: 5,000,000
SELECT * FROM accounts WHERE account_id = 1;

-- Bước 2: Bắt đầu giao dịch
START TRANSACTION;

    -- Bước 3: Cộng thêm 1.000.000 vào tài khoản
    UPDATE accounts 
    SET balance = balance + 1000000 
    WHERE account_id = 1;

-- Bước 4: Lưu thay đổi (Xác nhận giao dịch thành công)
COMMIT;

-- Bước 5: Kiểm tra số dư SAU khi gửi tiền
-- Mong đợi: 6,000,000
SELECT * FROM accounts WHERE account_id = 1;