SELECT trip_id, rider_name, fare, city 
FROM quickride.trips 
WHERE city = 'Lagos';

SELECT rider_name, city, fare 
FROM trips ORDER BY fare DESC LIMIT 5;

SELECT DISTINCT city FROM trips;

SELECT * FROM quickride.trips 
WHERE payment_method = 'Card' and fare > 5000; 

SELECT * FROM trips 
WHERE distance_km 
BETWEEN 5 AND 10;

SELECT *
FROM quickride.trips 
WHERE rider_name 
LIKE 'A%';

SELECT * 
FROM quickride.trips 
WHERE payment_method 
IN ('Card', 'Wallet');

SELECT *
FROM quickride.trips 
WHERE rating IS NULL;

SELECT city, max(fare) as highest_fare FROM quickride.trips 
WHERE status = 'Completed' GROUP BY city ORDER BY highest_fare DESC;

SELECT * FROM quickride.trips 
WHERE status = 'Completed' 
ORDER BY city ASC, fare DESC;

	




