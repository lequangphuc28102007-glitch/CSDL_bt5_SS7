-- Scalar Subquery là truy vấn con trả về đúng 1 giá trị.

-- Khi đặt nó trong SELECT, giá trị đó sẽ được gắn vào mọi dòng dữ liệu của truy vấn chính.

-- Nhờ vậy:

-- Query chính vẫn hiển thị chi tiết từng khóa học (title, price)
-- Đồng thời vẫn lấy được thông tin tổng quan (AVG(price) của toàn hệ thống)

-- => Giải quyết bài toán “xem chi tiết từng dòng nhưng vẫn dùng số liệu tổng hợp”.

-- Tạo Database
CREATE DATABASE elearning_platform;
USE elearning_platform;

-- Tạo bảng Courses
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    price DECIMAL(10,2)
);

-- Dữ liệu test
INSERT INTO courses (title, price) VALUES
('SQL Cơ Bản', 300000),
('Python Backend', 450000),
('ReactJS Masterclass', 700000),
('Data Analyst Bootcamp', 550000),
('Java Spring Boot', 900000);

-- Query báo cáo Độ Lệch Học Phí
SELECT 
    title,
    price,
    price - (
        SELECT AVG(price)
        FROM courses
    ) AS Price_Difference
FROM courses;