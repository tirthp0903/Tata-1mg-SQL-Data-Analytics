-- Q8: Generic Substitution Rate and Customer Savings by Category
-- Question : By category, find items switched to a cheaper generic,
--             the percentage switched, and total customer savings.
-- Hint: substituted_from_product_id holds the original branded item.

USE tata1mg_db;

SELECT
    bought.category,
    COUNT(*) AS total_items,
    SUM(oi.substituted_from_product_id IS NOT NULL) AS switched_items,
    ROUND(
        100 * SUM(oi.substituted_from_product_id IS NOT NULL) / COUNT(*), 2
    ) AS switched_pct,
    ROUND(
        SUM((original.selling_price - oi.unit_price) * oi.quantity),
        2
    ) AS customer_savings
FROM order_items oi
JOIN orders o ON o.order_id = oi.order_id
JOIN products bought
    ON bought.product_id = oi.product_id
LEFT JOIN products original
    ON original.product_id = oi.substituted_from_product_id
WHERE oi.item_status = 'Fulfilled' AND o.order_status = 'Delivered'
GROUP BY bought.category
HAVING SUM(oi.substituted_from_product_id IS NOT NULL) > 0
ORDER BY customer_savings DESC;