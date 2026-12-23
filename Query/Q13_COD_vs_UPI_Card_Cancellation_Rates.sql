USE tata1mg_db;

-- Q13: COD vs UPI/Card Cancellation Rates
-- Question : Determine whether Cash on Delivery orders are
--             cancelled more often than UPI or card orders.
-- Hint: Group COD separately and combine UPI and Card orders.

SELECT
    CASE
        WHEN payment_mode = 'COD' THEN 'COD'
        ELSE 'UPI/Card'
    END AS payment_type,

    COUNT(order_id) AS total_orders,

    COUNT(
        CASE
            WHEN order_status = 'Cancelled' THEN order_id
        END
    ) AS cancelled_orders,

    ROUND(
        COUNT(
            CASE
                WHEN order_status = 'Cancelled' THEN order_id
            END
        ) * 100.0 / COUNT(order_id),
        2
    ) AS cancellation_rate

FROM orders

WHERE payment_mode IN ('COD', 'UPI', 'Card')

GROUP BY
    CASE
        WHEN payment_mode = 'COD' THEN 'COD'
        ELSE 'UPI/Card'
    END

ORDER BY cancellation_rate DESC;