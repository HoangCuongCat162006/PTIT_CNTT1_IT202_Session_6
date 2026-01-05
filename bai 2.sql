USE ecommerce_join;

ALTER TABLE orders
ADD COLUMN total_amount DECIMAL(10,2);

UPDATE orders SET total_amount = 1500000.00 WHERE order_id = 101;
UPDATE orders SET total_amount = 320000.00  WHERE order_id = 102;
UPDATE orders SET total_amount = 450000.00  WHERE order_id = 103;
UPDATE orders SET total_amount = 2100000.00 WHERE order_id = 104;
UPDATE orders SET total_amount = 980000.00  WHERE order_id = 105;

SELECT
  c.customer_id,
  c.full_name,
  SUM(o.total_amount) AS total_spent
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;

SELECT
  c.customer_id,
  c.full_name,
  MAX(o.total_amount) AS max_order_amount
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY c.customer_id;

SELECT
  c.customer_id,
  c.full_name,
  SUM(o.total_amount) AS total_spent
FROM customers c
INNER JOIN orders o ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;
