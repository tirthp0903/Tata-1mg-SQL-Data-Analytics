
-- Q5: Weekly Fever Panel Bookings by City
-- Question : Count Fever Panel test bookings per city per week
--             since August 2026.
--             Flag weeks that jumped more than 50% over
--             the previous week.
-- Hint: Ignore tiny weeks: at least 15 bookings.

USE tata1mg_db;

WITH weekly AS (
    SELECT ci.city_id, ci.city_name,
           DATE_SUB(DATE(lb.booking_datetime), INTERVAL WEEKDAY(lb.booking_datetime) DAY) AS week_start,
           COUNT(*) AS bookings
    FROM cities ci
    JOIN customers c ON c.city_id = ci.city_id
    JOIN lab_bookings lb  ON lb.customer_id = c.customer_id
    JOIN lab_tests lt ON lt.test_id = lb.test_id
    WHERE lt.test_category = 'Fever Panel'
      AND lb.booking_datetime >= '2026-08-01'
    GROUP BY ci.city_id, ci.city_name, week_start
)
SELECT 
	cur.city_id, cur.city_name, cur.week_start,
	prev.bookings AS prev_week_bookings,
	cur.bookings  AS this_week_bookings,
	ROUND(100.0 * (cur.bookings - prev.bookings) / prev.bookings, 1) AS wow_growth_pct
FROM weekly cur
JOIN weekly prev
  ON  prev.city_id = cur.city_id
  AND prev.week_start = DATE_SUB(cur.week_start, INTERVAL 7 DAY)
WHERE cur.bookings >= 15
  AND (cur.bookings - prev.bookings) * 100.0 / prev.bookings > 50
ORDER BY cur.city_name, cur.week_start;