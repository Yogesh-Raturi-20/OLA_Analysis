--QUS1. Retrieve all successful bookings:
CREATE VIEW successful_bookings AS
SELECT * FROM bengaluru_bookings
WHERE booking_status ='Success';

SELECT * FROM successful_bookings;


--QUS2. Find the average ride distance for each vehicle type:
CREATE VIEW avg_ride_distance AS 
SELECT vehicle_type , AVG(ride_distance) AS Avg_Distance FROM bengaluru_bookings
GROUP BY vehicle_type;

SELECT * FROM avg_ride_distance;

--QUS3. Get the total number of cancelled rides by customers:
CREATE VIEW no_of_rides_cancelled_by_customer AS 
SELECT COUNT(*) FROM bengaluru_bookings
WHERE booking_status = 'Cancelled';

SELECT * FROM no_of_rides_cancelled_by_customer;

--QUS4. List the top 5 customers who booked the highest number of rides:
CREATE VIEW Top_5_no_of_bookings_by_customer  AS
SELECT customer_id , COUNT(booking_id) AS No_of_bookings FROM bengaluru_bookings
GROUP BY customer_id,booking_status
ORDER BY No_of_bookings DESC LIMIT 5;

SELECT * FROM Top_5_no_of_bookings_by_customer;

--QUS5. Get the number of rides cancelled by drivers due to personal and car-related issues:
CREATE VIEW no_of_rides_cancelled_by_driver AS 
SELECT COUNT(*) AS No_of_rides FROM bengaluru_bookings
WHERE cancelled_rides_by_driver <> 'No';

SELECT * FROM no_of_rides_cancelled_by_driver;

--QUS6. Find the maximum and minimum driver ratings for Prime Sedan bookings:
CREATE VIEW max_and_min_ratings_for_primesedan AS
SELECT MAX(driver_ratings), MIN(driver_ratings) FROM bengaluru_bookings
WHERE vehicle_type ='Prime Sedan';

SELECT * FROM max_and_min_ratings_for_primesedan;

--QUS8. Find the average customer rating per vehicle type:
CREATE VIEW avg_customer_rating AS
SELECT vehicle_type AS Vehicles, AVG(customer_rating) AS AVG_Customer_rating FROM bengaluru_bookings
GROUP BY vehicle_type ;

SELECT * FROM avg_customer_rating ;

--QUS9. Calculate the total booking value of rides completed successfully:
CREATE VIEW Total_booking_Value AS 
SELECT SUM(booking_value) AS Total_Value
FROM bengaluru_bookings
WHERE booking_status='Success' ;

SELECT * FROM Total_booking_Value ;

--QUS10. List all incomplete rides along with the reason:
SELECT booking_id, incomplete_rides_reason FROM bengaluru_bookings
WHERE incomplete_rides ='Yes';

