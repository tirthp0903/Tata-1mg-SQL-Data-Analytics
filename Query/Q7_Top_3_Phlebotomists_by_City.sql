-- Q7: Top 3 Phlebotomists by Completed Collections in Each City
-- Question : Rank phlebotomists within each city by completed
--             collections. Return ranks 1 to 3, including ties.
-- Hint: Completed = collection_status 'Collected'.

USE tata1mg_db;

WITH total_per_phlebotomist AS(
	SELECT 
		c.city_id, c.city_name, p.phlebotomist_id, p.phlebotomist_name,
		COUNT(booking_amount) AS collected
    FROM phlebotomists p 
    JOIN lab_bookings l  ON p.phlebotomist_id = l.phlebotomist_id
    JOIN cities c ON c.city_id = p.city_id
	WHERE collection_status = 'Collected'
	GROUP BY p.phlebotomist_id, p.phlebotomist_name, c.city_id, c.city_name
),
rank_phlebotomist AS(
	SELECT city_id, city_name, phlebotomist_id, phlebotomist_name, collected,
    DENSE_RANK() OVER(
		PARTITION BY city_id
        ORDER BY collected DESC
    ) AS phlebotomist_rank
    FROM total_per_phlebotomist
)
SELECT * FROM rank_phlebotomist
WHERE phlebotomist_rank <= 3
ORDER BY city_id, phlebotomist_rank;