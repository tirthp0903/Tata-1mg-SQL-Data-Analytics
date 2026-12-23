-- Q14: Revenue Contribution by Product Category
-- Question : Find total sales revenue and fulfilled items
--             for each product category.
-- Hint: Count only Delivered orders and Fulfilled items.

USE tata1mg_db;

SELECT
    p.category,
    COUNT(oi.order_item_id) AS total_items,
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
GROUP BY p.category
ORDER BY total_revenue DESC;