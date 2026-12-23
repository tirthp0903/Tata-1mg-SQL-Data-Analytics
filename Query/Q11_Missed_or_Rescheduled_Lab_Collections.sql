-- Q11: Missed or Rescheduled Lab Collections
-- Question : Identify lab tests with the highest percentage
--             of missed or rescheduled collections.

USE tata1mg_db;

SELECT 
	t.test_id, t.test_name,
    COUNT(b.booking_id) AS total_tests,
    COUNT(
		CASE 
			WHEN collection_status IN('Missed', 'Rescheduled') THEN b.booking_id
        END
    ) AS missed_rescheduled_tests,
    ROUND(COUNT(CASE WHEN collection_status IN('Missed', 'Rescheduled') THEN b.booking_id END) / COUNT(b.booking_id) * 100.0,2) AS pct
FROM lab_tests t 
JOIN lab_bookings b ON t.test_id = b.test_id
GROUP BY t.test_id, t.test_name;