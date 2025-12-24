DROP DATABASE IF EXISTS QLCH;
CREATE DATABASE QLCH;
USE QLCH;

CREATE TABLE categories (
	id INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100)
);

CREATE TABLE products(
	id INT AUTO_INCREMENT PRIMARY KEY,
    `name` VARCHAR(100),
    price DOUBLE,
    category_id INT,
    FOREIGN KEY (category_id) REFERENCES categories (id) 
);

INSERT INTO categories (`name`)
VALUES ('Tablet'),('Laptop'),('Iphone');

INSERT INTO products(`name`, price, category_id)
VALUES
('Tablet 1600',8000000,1),
('Tablet 3000',10000000,1),
('Iphone 18',18000000,3),
('Laptop DELL',25000000,2);

SELECT  `name`, price
FROM products
WHERE price BETWEEN 5000000 AND 10000000;

SELECT  p.name, p.price
FROM products p
WHERE p.name LIKE '%top%';

SELECT c.id AS category_id, c.name AS category_name, AVG(p.price) AS avg_price
FROM categories c
JOIN products p ON c.id = p.category_id
GROUP BY c.id, c.name;

SELECT * 
FROM products
WHERE price > (
	SELECT AVG(price)
    FROM products
);

SELECT *
FROM categories c
JOIN products p ON c.id = p.category_id
WHERE p.price = (
	SELECT MIN(p2.price)
    FROM products p2
    WHERE p2.category_id = c.id
);