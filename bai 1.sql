CREATE DATABASE IF NOT EXISTS ecommerce_join;
USE ecommerce_join;

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  full_name VARCHAR(255),
  city VARCHAR(255)
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  status ENUM('pending','completed','cancelled'),
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers (customer_id, full_name, city) VALUES
(1, 'Nguyen Van An', 'Ha Noi'),
(2, 'Tran Thi Binh', 'Da Nang'),
(3, 'Le Van Cuong', 'Ho Chi Minh'),
(4, 'Pham Thi Dung', 'Can Tho'),
(5, 'Hoang Thi Lan', 'Hai Phong');

INSERT INTO orders (order_id, customer_id, order_date, status) VALUES
(101, 1, '2024-01-10', 'completed'),
(102, 2, '2024-01-15', 'pending'),
(103, 1, '2024-02-02', 'cancelled'),
(104, 4, '2024-02-20', 'completed'),
(105, 2, '2024-03-05', 'completed');

SELECT
  o.order_id,
  c.full_name,
  o.order_date,
  o.status
FROM orders o
INNER JOIN customers c ON c.customer_id = o.customer_id
ORDER BY o.order_id;

SELECT
  c.customer_id,
  c.full_name,
  COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;

SELECT
  c.customer_id,
  c.full_name,
  COUNT(o.order_id) AS total_orders
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
HAVING COUNT(o.order_id) >= 1
ORDER BY c.customer_id;
