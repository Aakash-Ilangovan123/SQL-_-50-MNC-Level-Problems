CREATE TABLE travel_history (date DATE, start_city VARCHAR(50), end_city VARCHAR(50), traveler VARCHAR(50));

INSERT INTO travel_history (date, start_city, end_city, traveler) VALUES ('2024-01-01', 'Delhi', 'Dubai', 'Amit'), ('2024-01-05', 'Dubai', 'London', 'Amit'), ('2024-01-10', 'London', 'Delhi', 'Amit'), ('2024-02-01', 'Mumbai', 'Singapore', 'Priya'), ('2024-02-05', 'Singapore', 'Sydney', 'Priya'), ('2024-02-10', 'Sydney', 'New York', 'Priya'), ('2024-03-01', 'Kolkata', 'Bangkok', 'Raj'), ('2024-03-03', 'Bangkok', 'Tokyo', 'Raj'), ('2024-03-07', 'Tokyo', 'Kolkata', 'Raj'), ('2024-04-01', 'Bangalore', 'Paris', 'Neha'), ('2024-04-05', 'Paris', 'Rome', 'Neha'), ('2024-04-10', 'Rome', 'Berlin', 'Neha'), ('2024-05-01', 'Chennai', 'Dubai', 'Arjun'), ('2024-05-03', 'Dubai', 'Amsterdam', 'Arjun'), ('2024-05-06', 'Amsterdam', 'Chennai', 'Arjun'); 

WITH cte AS (
    SELECT traveler, start_city, end_city, `date`,
	ROW_NUMBER() OVER (PARTITION BY traveler ORDER BY `date` ASC) AS trip_start,
	ROW_NUMBER() OVER (PARTITION BY traveler ORDER BY `date` DESC) AS trip_end
    FROM travel_history),
first_last_cities AS (
    SELECT traveler,
	MAX(CASE WHEN trip_start = 1 THEN start_city END) AS home_city,
	MAX(CASE WHEN trip_end = 1 THEN end_city END) AS final_city
    FROM cte
    GROUP BY traveler)
SELECT COUNT(*) AS travelers_back_home
FROM first_last_cities
WHERE home_city = final_city;