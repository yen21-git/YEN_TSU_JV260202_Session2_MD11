-- Tạo database
CREATE DATABASE shop_db;
USE shop_db;

-- Tạo bảng products
CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT
);

-- Tạo bảng orders
CREATE TABLE orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (product_id) REFERENCES products(id)
);

-- Thêm dữ liệu mẫu
INSERT INTO products(product_name, price, stock)
VALUES ('Laptop Gaming', 20000000, 10);

-- Tạo Stored Procedure place_order
DELIMITER //

CREATE PROCEDURE place_order(
    IN p_product_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_stock INT;
    DECLARE v_price DECIMAL(10,2);

    -- Xử lý lỗi SQL tự động rollback
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Có lỗi xảy ra - Đã rollback' AS message;
    END;

    START TRANSACTION;

    -- Lấy tồn kho và giá sản phẩm
    SELECT stock, price
    INTO v_stock, v_price
    FROM products
    WHERE id = p_product_id;

    -- Kiểm tra tồn kho
    IF v_stock >= p_quantity THEN

        -- Trừ tồn kho
        UPDATE products
        SET stock = stock - p_quantity
        WHERE id = p_product_id;

        -- Tạo đơn hàng
        INSERT INTO orders(product_id, quantity, total_price)
        VALUES (
            p_product_id,
            p_quantity,
            v_price * p_quantity
        );

        COMMIT;

        SELECT 'Đặt hàng thành công' AS message;

    ELSE

        ROLLBACK;

        SELECT 'Số lượng hàng không đủ' AS message;

    END IF;

END //

DELIMITER ;

-- Kiểm thử thành công
CALL place_order(1, 2);

-- Kiểm tra tồn kho còn lại
SELECT * FROM products;

-- Kiểm tra đơn hàng
SELECT * FROM orders;