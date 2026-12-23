-- Q15: Repeat Customers in October 2026
-- Question : Find customers who placed at least two
--             delivered orders in October 2026.
-- Hint: Use GROUP BY and HAVING.

USE tata1mg_db;

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE
    o.order_status = 'Delivered'
    AND o.order_datetime >= '2026-10-01'
    AND o.order_datetime < '2026-11-01'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 2
ORDER BY total_orders DESC;