CREATE DATABASE IF NOT EXISTS retail_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE retail_db;
DROP TABLE IF EXISTS online_sales;
CREATE TABLE online_sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);
INSERT INTO online_sales (order_id, order_date, amount, product_id) VALUES
(1, '2023-01-05', 100.00, 1),
(2, '2023-01-20', 200.00, 2),
(3, '2023-02-05', 300.00, 3),
(4, '2023-02-20', 400.00, 1),
(5, '2023-03-14', 150.00, 2),
(6, '2023-03-20', 850.00, 3),
(7, '2023-04-01', 500.00, 2),
(8, '2023-05-10', 1200.00, 4),
(9, '2023-05-20', 300.00, 1),
(10,'2023-06-05', 750.00, 2); 
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    EXTRACT(MONTH FROM order_date) AS month,
    DATE_FORMAT(order_date, '%Y-%m') AS month_label,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
GROUP BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date), month_label
ORDER BY EXTRACT(YEAR FROM order_date), EXTRACT(MONTH FROM order_date);
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_label,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales
WHERE EXTRACT(YEAR FROM order_date) = 2023
GROUP BY month_label
ORDER BY month_label;
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_label,
    SUM(amount) AS total_revenue
FROM online_sales
GROUP BY month_label
ORDER BY total_revenue DESC
LIMIT 3; 
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS month_label,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(amount) / NULLIF(COUNT(DISTINCT order_id),0) AS avg_order_value
FROM online_sales
GROUP BY month_label
ORDER BY month_label;