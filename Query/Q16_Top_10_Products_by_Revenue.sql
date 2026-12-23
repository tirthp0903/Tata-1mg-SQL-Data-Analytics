-- Q16: Top 10 Products by Sales Revenue
-- Question : Find the top 10 products by sales revenue
--             during September and October 2026.
-- Hint: Use SUM(), GROUP BY and LIMIT.

USE tata1mg_db;

SELECT
    p.product_id,
    p.product_name,
    p.category,
    SUM(oi.quantity) AS total_quantity,
    ROUND(
        SUM(oi.quantity * oi.unit_price), 2
    ) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE
    o.order_status = 'Delivered'
    AND oi.item_status = 'Fulfilled'
    AND o.order_datetime >= '2026-09-01'
    AND o.order_datetime < '2026-11-01'
GROUP BY
    p.product_id,
    p.product_name,
    p.category
ORDER BY total_revenue DESC
LIMIT 10;