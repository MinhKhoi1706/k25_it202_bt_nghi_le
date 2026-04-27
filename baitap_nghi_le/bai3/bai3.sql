CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT CHECK (birth_year > 0),
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(100),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT CHECK (publish_year > 0),
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyen Nhat Anh', 1955, 'Vietnam'),
('Agatha Christie', 1890, 'UK'),
('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mat biec', 'Van hoc', 1, 80000, 1990),
('Cho toi xin mot ve di tuoi tho', 'Van hoc', 1, 90000, 2008),
('Then there were none', 'Trinh tham', 2, 120000, 1939),
('Murder on the Orient Express', 'Trinh tham', 2, 9000, 1934),
('How to win friends', 'Ky nang', 3, 150000, 1936),
('Public speaking', 'Ky nang', 3, 130000, 1926),
('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 95000, 2010),
('The ABC murders', 'Trinh tham', 2, 100000, 1936);

INSERT INTO customers (full_name, email, phone) VALUES
('Tran Van A', 'a@gmail.com', '0901111111'),
('Le Thi B', 'b@gmail.com', '0902222222'),
('Pham Van C', 'c@gmail.com', '0903333333'),
('Hoang Thi D', 'd@gmail.com', '0904444444'),
('Nguyen Van E', 'e@gmail.com', '0905555555');

SELECT *
FROM books
WHERE category = 'Trinh tham' AND price < 100000;

SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

SET SQL_SAFE_UPDATES = 0;

UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;

drop database book_worm;