
-- Q2: Top 10 Cities by Number of Orders
-- Question : List the top 10 cities by number of orders,
--             with each city's percentage share of all orders.
-- Hint: An order's city comes through its customer.

USE tata1mg_db;

SELECT
    ci.city_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(
        COUNT(o.order_id) * 100.0 /
        (SELECT COUNT(*) FROM orders),
        2 ) AS order_percentage
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN cities ci
    ON c.city_id = ci.city_id
GROUP BY ci.city_id, ci.city_name
ORDER BY total_orders DESC
LIMIT 10;