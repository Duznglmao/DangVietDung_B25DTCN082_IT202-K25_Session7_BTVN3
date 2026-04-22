/*
BTVN3:
- NOT EXISTS hoạt động theo cơ chế "short-circuit" (dừng sớm):
    + Với mỗi học viên (Students), DB sẽ kiểm tra trong Payments
    + Chỉ cần tìm thấy 1 dòng thỏa mãn -> dừng ngay
    + Không cần quét hết toàn bộ dữ liệu
- NOT IN:
    + Thường phải lấy toàn bộ tập kết quả trước
    + So sánh từng phần tử → tốn RAM + chậm hơn

Với 5 triệu users: NOT EXISTS giảm số lần quét dữ liệu, tránh xử lý tập dữ liệu lớn không cần thiết
*/

DROP DATABASE IF EXISTS BTVN3;
CREATE DATABASE BTVN3;
USE BTVN3;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    email VARCHAR(100) NOT NULL
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(15,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);

INSERT INTO Students (student_id, email)
VALUES
    (1, 'a@gmail.com'),
    (2, 'b@gmail.com'),
    (3, 'c@gmail.com'),
    (4, 'd@gmail.com'),
    (5, 'e@gmail.com');

INSERT INTO Payments (payment_id, student_id, amount, payment_date)
VALUES
    (1, 1, 500000, '2024-03-10'),
    (2, 2, 700000, '2023-08-15'),
    (3, 3, 1000000, '2024-01-20'),
    (4, 5, 300000, '2022-11-11');

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT *
    FROM Payments p
    WHERE p.student_id = s.student_id AND YEAR(p.payment_date) = 2024
);