drop table airbnb_search_details; 
CREATE TABLE airbnb_search_details ( id INT PRIMARY KEY, price FLOAT, property_type VARCHAR(100), room_type VARCHAR(100), amenities VARCHAR(255), accommodates INT, bathrooms INT, bed_type VARCHAR(50), cancellation_policy VARCHAR(50), cleaning_fee BIT, city VARCHAR(100), host_identity_verified VARCHAR(10), host_response_rate VARCHAR(10), host_since DATETIME, neighbourhood VARCHAR(100), number_of_reviews INT, review_scores_rating FLOAT, zipcode INT, bedrooms INT, beds INT);

INSERT INTO airbnb_search_details VALUES
(7, 150, 'House', 'Entire home/apt', 'WiFi, Kitchen', 5, 2, 'Queen Bed', 'Flexible', 1, 'Seattle', 'Yes', '90%', '2019-05-30', 'Capitol Hill', 200, 4.6, 98102, 2, 3),

(8, 60, 'Apartment', 'Shared room', 'WiFi', 1, 1, 'Single Bed', 'Moderate', 0, 'Boston', 'Yes', '80%', '2018-04-18', 'Beacon Hill', 50, 4.2, 2108, 1, 1),

(9, 90, 'House', 'Private room', 'WiFi, Parking', 3, 2, 'King Bed', 'Strict', 1, 'Denver', 'No', '85%', '2021-02-10', 'Downtown', 75, 4.0, 80202, 1, 2),

(10, 250, 'Villa', 'Entire home/apt', 'Pool, WiFi, Kitchen', 8, 4, 'King Bed', 'Flexible', 1, 'Las Vegas', 'Yes', '95%', '2022-06-15', 'The Strip', 400, 4.9, 89109, 4, 5);

select * from airbnb_search_details;

WITH YearlyHostCount AS (
    SELECT YEAR(host_since) AS year, COUNT(DISTINCT id) AS hosts_in_current_year FROM airbnb_search_details
    WHERE host_since IS NOT NULL
    GROUP BY YEAR(host_since)
),

GrowthCalculation AS (
    SELECT yc1.year AS current_year, yc1.hosts_in_current_year, yc2.hosts_in_current_year AS hosts_in_previous_year,
        ROUND(
            CASE
                WHEN yc2.hosts_in_current_year = 0 THEN NULL
                ELSE ((yc1.hosts_in_current_year - yc2.hosts_in_current_year) * 100.0) / yc2.hosts_in_current_year END, 2) AS growth_rate
    FROM YearlyHostCount yc1
    LEFT JOIN YearlyHostCount yc2 ON yc1.year = yc2.year + 1
)

SELECT current_year, hosts_in_current_year, hosts_in_previous_year, growth_rate
FROM GrowthCalculation
ORDER BY current_year ASC;