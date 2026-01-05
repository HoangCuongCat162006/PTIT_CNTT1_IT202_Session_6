USE ecommerce_join;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id INT PRIMARY KEY,
  product_name VARCHAR(255),
  price DECIMAL(10,2)
);

CREATE TABLE order_items (
  order_id INT,
  product_id INT,
  quantity INT,
  PRIMARY KEY (order_id, product_id),
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO products (product_id, product_name, price) VALUES
(1, 'Laptop', 15000000.00),
(2, 'Mouse', 250000.00),
(3, 'Keyboard', 600000.00),
(4, 'Headphone', 1200000.00),
(5, 'Monitor', 4500000.00);

INSERT INTO order_items (order_id, product_id, quantity) VALUES
(101, 1, 1),
(101, 2, 2),
(102, 2, 1),
(104, 5, 1),
(105, 3, 2);

SELECT
  p.product_id,
  p.product_name,
  SUM(oi.quantity) AS total_sold
FROM products p
INNER JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY p.product_id;

SELECT
  p.product_id,
  p.product_name,
  SUM(oi.quantity * p.price) AS revenue
FROM products p
INNER JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY p.product_id;

SELECT
  p.product_id,
  p.product_name,
  SUM(oi.quantity * p.price) AS revenue
FROM products p
INNER JOIN order_items oi ON oi.product_id = p.product_id
GROUP BY p.product_id, p.product_name
HAVING SUM(oi.quantity * p.price) > 5000000
ORDER BY revenue DESC;
