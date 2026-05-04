CREATE TABLE car_launches(year int, company_name varchar(15), product_name varchar(30));

INSERT INTO car_launches VALUES(2019,'Toyota','Avalon'),
(2019,'Toyota','Camry'),
(2020,'Toyota','Corolla'),
(2019,'Honda','Accord'),
(2019,'Honda','Passport'),
(2019,'Honda','CR-V'),
(2020,'Honda','Pilot'),
(2019,'Honda','Civic'),
(2020,'Chevrolet','Trailblazer'),
(2020,'Chevrolet','Trax'),
(2019,'Chevrolet','Traverse'),
(2020,'Chevrolet','Blazer'),
(2019,'Ford','Figo'),
(2020,'Ford','Aspire'),
(2019,'Ford','Endeavour'),
(2020,'Jeep','Wrangler');

  WITH prod_count AS (
    SELECT 
        company_name,
        COUNT(CASE WHEN `year` = 2020 THEN 1 END) AS prod_2020,
        COUNT(CASE WHEN `year` = 2019 THEN 1 END) AS prod_2019
    FROM car_launches 
    GROUP BY company_name
)
	SELECT 
    company_name, (prod_2020 - prod_2019) AS net_diff 
	FROM prod_count
	ORDER BY net_diff DESC;