-- Q6: Fever & Cold Out-of-Stock Products by City
-- Question : For Sep-Oct 2026, list Fever & Cold products
--             marked Out of Stock, with orders affected
--             and units lost, by city.
-- Hint: Show only combinations with 5 or more affected orders.

USE tata1mg_db;

SELECT
    ci.city_name,
    p.product_name,
    COUNT(DISTINCT o.order_id) AS orders_affected,
    SUM(oi.quantity) AS units_lost
FROM order_items oi
JOIN orders o
    ON oi.order_id = o.order_id
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN cities ci
    ON c.city_id = ci.city_id
JOIN products p
    ON oi.product_id = p.product_id
WHERE
    o.order_datetime >= '2026-09-01'
    AND o.order_datetime < '2026-11-01'
    AND p.category = 'Fever & Cold'
    AND oi.item_status = 'Out of Stock'
GROUP BY
    ci.city_name,
    p.product_id,
    p.product_name
HAVING COUNT(DISTINCT o.order_id) >= 5
ORDER BY
    ci.city_name,
    orders_affected DESC;