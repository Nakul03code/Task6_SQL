CREATE DATABASE sales_db;
USE sales_db;
SELECT DATABASE();
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);
SHOW TABLES;
INSERT INTO orders VALUES
(1, '2024-01-05', 1200.50, 101),
(2, '2024-01-15', 800.00, 102),
(3, '2024-02-10', 1500.75, 103),
(4, '2024-02-20', 600.00, 104),
(5, '2024-03-05', 2000.00, 105),
(6, '2024-03-18', 1750.25, 106),
(7, '2024-03-25', NULL, 107);
SELECT * FROM orders;
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) AS total_revenue
FROM orders
WHERE amount IS NOT NULL
GROUP BY year, month
ORDER BY year, month;

SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY year, month
ORDER BY total_revenue DESC
LIMIT 3;

