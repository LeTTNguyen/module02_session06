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
('Laptop DELL',25000000,2),
('Laptop ACER',25000000,2);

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

SELECT c.customer_id, c.customer_name, COUNT(o.order_id) AS total_orders
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;

SELECT c.customer_id, c.customer_name, SUM(od.quantity * od.price) AS total_revenue
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_details od ON o.order_id = od.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT *
FROM products p
LEFT JOIN Order_details od ON p.id = od.product_id
WHERE od.product_id IS NULL;

SELECT c.customer_id, c.customer_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN Order_details od ON o.order_id = od.order_id
JOIN products p ON od.product_id = p.id
WHERE p.category_id = (
	SELECT category_id
    FROM Products 
    GROUP BY category_id
    HAVING COUNT(*) = (
		SELECT MAX(count_products)
        FROM (
			SELECT COUNT(*) AS count_products
            FROM products
            GROUP BY category_id
        ) t
    ) 
);


