-- 1. Xóa và tạo mới Database để đảm bảo môi trường sạch mỗi khi chạy lại
DROP DATABASE IF EXISTS db_bai1_sale;
CREATE DATABASE db_bai1_sale;
USE db_bai1_sale;

-- 2. Thiết lập cấu trúc bảng
CREATE TABLE products (
    -- pro_id dùng PRIMARY KEY để định danh duy nhất, AUTO_INCREMENT để máy tự điền số thứ tự
    pro_id INT PRIMARY KEY AUTO_INCREMENT,
    -- NOT NULL bắt buộc phải nhập tên sản phẩm
    pro_name VARCHAR(150) NOT NULL,
    -- DECIMAL(10,2) giúp lưu trữ giá tiền chính xác đến 2 chữ số thập phân
    pro_price DECIMAL(10,2),
    cat_name VARCHAR(100)
);

-- 3. Đổ dữ liệu mẫu vào (Chỉ liệt kê 3 cột, máy sẽ tự nhảy số ID)
INSERT INTO products (pro_name, pro_price, cat_name)
VALUES ('Iphone 15', 25000000, 'Electronics'),
       ('Tủ lạnh LG', 15000000, 'Electronics'),
       ('Áo sơ mi', 500000, 'Fashion');

-- 4. PHÂN TÍCH LOGIC UPDATE:
-- SET: Lấy giá hiện tại nhân 0.9 (tương đương giảm 10%).
-- WHERE: Chỉ lọc những dòng có danh mục là 'Electronics'.
-- MẸO: Thêm 'AND pro_id > 0' để MySQL Workbench hiểu là mình đang dùng Khóa chính, giúp vượt lỗi Safe Update.
UPDATE products
SET pro_price = pro_price * 0.9
WHERE cat_name = 'Electronics' AND pro_id > 0;

-- 5. Xuất bảng để kiểm chứng: Đồ điện tử sẽ giảm giá, quần áo giữ nguyên.
SELECT * FROM products;