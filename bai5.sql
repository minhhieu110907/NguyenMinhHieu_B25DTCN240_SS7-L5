CREATE DATABASE COURSE_MANAGEMENT;
USE COURSE_MANAGEMENT;

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100),
    price DECIMAL(10,2)
);

INSERT INTO courses (title, price) VALUES
('SQL Cơ Bản', 300000),
('SQL Nâng Cao', 500000),
('JavaScript Cơ Bản', 400000),
('Python cho người mới', 450000),
('Data Analysis', 600000);


SELECT title AS 'Tên khoá học', price AS Price, price - (SELECT AVG(price) FROM courses) AS Price_Difference
FROM courses;