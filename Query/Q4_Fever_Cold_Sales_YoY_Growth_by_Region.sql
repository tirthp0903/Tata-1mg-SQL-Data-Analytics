
-- Q4: Fever & Cold Sales - YoY Growth by Region
-- Question : Compare Fever & Cold sales in Sep-Oct 2026
--             with Sep-Oct 2025, by region, with YoY growth %.
-- Hint: Count only fulfilled items on delivered orders.


USE tata1mg_db;

WITH sales_2026 AS(
	SELECT s.region, 
	SUM(oi.quantity * oi.unit_price) as sept_oct_2026
	FROM cities s 
	JOIN customers c ON s.city_id = c.city_id
	JOIN orders o ON c.customer_id = o.customer_id
	JOIN order_items oi ON o.order_id = oi.order_id
	JOIN products p ON p.product_id = oi.product_id
	WHERE p.category = 'Fever & Cold' AND oi.item_status = 'Fulfilled' AND o.order_status = 'Delivered' AND 
	o.order_datetime >= '2026-09-01 00:00:00' AND o.order_datetime < '2026-11-01 00:00:00' 
	GROUP BY s.region
),
sales_2025 AS(
	SELECT s.region, 
	SUM(oi.quantity * oi.unit_price) as sept_oct_2025
	FROM cities s 
	JOIN customers c ON s.city_id = c.city_id
	JOIN orders o ON c.customer_id = o.customer_id
	JOIN order_items oi ON o.order_id = oi.order_id
	JOIN products p ON p.product_id = oi.product_id
	WHERE p.category = 'Fever & Cold' AND oi.item_status = 'Fulfilled' AND o.order_status = 'Delivered' AND 
	o.order_datetime >= '2025-09-01 00:00:00' AND order_datetime < '2025-11-01 00:00:00' 
	GROUP BY s.region
)
SELECT 
	c.region , c.sept_oct_2026, p.sept_oct_2025,
	c.sept_oct_2026 - p.sept_oct_2025  AS difference,
    ROUND(((c.sept_oct_2026 - p.sept_oct_2025) / NULLIF(p.sept_oct_2025,0)) * 100.0,2) AS yoy_growth
FROM sales_2026 c 
JOIN sales_2025 p ON c.region = p.region
ORDER BY yoy_growth DESC;