
-- Q3: Express Order Delivery Performance by City
-- Question : For each express city, find the percentage of
--             express orders delivered after 60 minutes.
-- Hint: Minutes taken = order time to delivered time.


USE tata1mg_db;

SELECT
    ci.city_name,
    COUNT(o.order_id) AS total_express_delivered_orders,
    SUM(
        CASE WHEN o.delivered_datetime > DATE_ADD(o.order_datetime, INTERVAL 60 MINUTE) THEN 1 ELSE 0 END
    ) AS orders_after_60_minutes,
    ROUND(
        SUM( 
			CASE WHEN o.delivered_datetime > DATE_ADD(o.order_datetime, INTERVAL 60 MINUTE) THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(o.order_id),
        2 ) AS percentage_after_60_minutes
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN cities ci
    ON c.city_id = ci.city_id
    
WHERE ci.has_express = 1
  AND o.delivery_type = 'Express'
  AND o.order_status = 'Delivered'
  
GROUP BY ci.city_id, ci.city_name
ORDER BY percentage_after_60_minutes DESC;