
-- Q1: October 2026 Order Performance
-- Question : Find total orders, delivered orders, delivered revenue, 
-- 			and average order value (AOV) for October 2026.
-- Hint: Revenue counts only orders with status Delivered.​

use tata1mg_db;

SELECT 
COUNT(order_id) AS oct_total_orders,
COUNT(CASE WHEN order_status = 'Delivered' THEN order_id END) AS oct_delivered_orders,
SUM(CASE WHEN order_status = 'Delivered' THEN order_value END)  AS revenue,
ROUND(AVG(CASE WHEN order_status = 'Delivered' THEN order_value END),2) AS AOV
FROM orders 
WHERE order_datetime >= '2026-10-01' AND order_datetime < '2026-11-01' ;