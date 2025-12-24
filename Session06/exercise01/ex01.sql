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
VALUES ('Quần áo'),('Trang sức'),('Phụ kiện');

INSERT INTO products(`name`, price, category_id)
VALUES
('Áo sơ mi', 80000,1),
('Vòng cổ', 100000,2),
('Dây nịt', 45000,3);

UPDATE products
SET price = 65000
WHERE id = 3;

DELETE FROM products WHERE id = 3;

SELECT * 
FROM products 
ORDER BY price ASC;

SELECT c.name, COUNT(p.name) AS total_products
FROM categories c
JOIN products p ON c.id = p.category_id
GROUP BY c.id;