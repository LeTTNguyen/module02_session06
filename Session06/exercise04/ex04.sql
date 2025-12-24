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

CREATE TABLE Customers(
	customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100)
);

CREATE TABLE Orders (
	order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    FOREIGN KEY (customer_id) REFERENCES Customers (customer_id)
);

CREATE TABLE Order_details(
	order_id INT ,
    product_id INT,
    quantity INT,
    price DOUBLE,
    FOREIGN KEY (order_id) REFERENCES Orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (id)
);

INSERT INTO categories (`name`)
VALUES ('Tablet'),('Laptop'),('Iphone');

INSERT INTO products(`name`, price, category_id)
VALUES
('Tablet 1600',8000000,1),
('Iphone 18',18000000,3),
('Laptop DELL',25000000,2);

INSERT INTO Customers (customer_name)
VALUES 
('Nguyễn Văn An'),('Trần Ngọc Như Ý'),('Võ Minh Dương'),('Lê Trường An');

INSERT INTO Orders (order_date, customer_id)
VALUES 
('2025-12-12',1),
('2025-12-13',2),
('2025-12-14',3),
('2025-12-18',3);

INSERT INTO Order_details (order_id,product_id,quantity,price)
VALUES 
(1,1,2,8000000),
(1,2,1,18000000),
(2,3,1,25000000),
(3,1,1,8000000);


SELECT SUM(quantity * price) AS total
FROM order_details;

SELECT AVG(order_total) AS avg_order
FROM (
	SELECT order_id, SUM(quantity * price) AS order_total
    FROM order_details
    GROUP BY order_id
) t;

SELECT o.order_id, SUM(od.quantity * od.price) AS order_total
FROM Orders o
JOIN Order_details od ON o.order_id = od.order_id
GROUP BY o.order_id
ORDER BY order_total DESC
LIMIT 1;

SELECT p.id, p.name, SUM(od.quantity) AS total_sold
FROM Products p
JOIN Order_details od ON p.id = od.product_id
GROUP BY p.id, p.name
ORDER BY total_sold DESC
LIMIT 3;