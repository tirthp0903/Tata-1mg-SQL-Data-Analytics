-- Q12: Diabetes Customers with No October Orders
-- Question : Find customers with at least three delivered orders
--             containing Diabetes products and no orders in October 2026.
-- Hint: Use HAVING to check at least 3 orders and NOT EXISTS
--       to exclude customers who ordered in October 2026.

USE tata1mg_db;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS diabetes_delivered_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id 
WHERE
    o.order_status = 'Delivered'
    AND p.category = 'Diabetes' 
    AND oi.item_status = 'Fulfilled'
    AND NOT EXISTS (
        SELECT 1
        FROM orders oct
        WHERE oct.customer_id = c.customer_id
          AND oct.order_datetime >= '2026-10-01'
          AND oct.order_datetime < '2026-11-01'
    )
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(DISTINCT o.order_id) >= 3
ORDER BY diabetes_delivered_orders DESC;