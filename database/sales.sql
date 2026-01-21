DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    region_name VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6),
    sales_amount INT,
    growth_percentage DECIMAL(5,2),
    sale_date DATE,
    month_name VARCHAR(20),
    year INT
);


INSERT INTO sales_data
SELECT
    r.region_name,
    r.lat,
    r.lon,
    FLOOR(70000 + RAND()*300000) AS sales_amount,
    ROUND(2 + RAND()*18, 2) AS growth_percentage,
    DATE_ADD('2023-01-01', INTERVAL m.month_offset MONTH) AS sale_date,
    MONTHNAME(DATE_ADD('2023-01-01', INTERVAL m.month_offset MONTH)) AS month_name,
    YEAR(DATE_ADD('2023-01-01', INTERVAL m.month_offset MONTH)) AS year
FROM
(
    SELECT 'North India' region_name, 28.6139 lat, 77.2090 lon UNION
    SELECT 'South India', 12.9716, 77.5946 UNION
    SELECT 'West India', 19.0760, 72.8777 UNION
    SELECT 'East India', 22.5726, 88.3639 UNION
    SELECT 'Central India', 23.2599, 77.4126 UNION
    SELECT 'North-East India', 26.2006, 92.9376 UNION
    SELECT 'North-West India', 30.7333, 76.7794 UNION
    SELECT 'South-East India', 13.0827, 80.2707 UNION
    SELECT 'South-West India', 15.2993, 74.1240 UNION
    SELECT 'Metro Delhi NCR', 28.4595, 77.0266 UNION
    SELECT 'Metro Mumbai', 19.0760, 72.8777 UNION
    SELECT 'Metro Bengaluru', 12.9716, 77.5946
) r
CROSS JOIN
(
    SELECT 0 month_offset UNION SELECT 1 UNION SELECT 2 UNION SELECT 3 UNION
    SELECT 4 UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION
    SELECT 8 UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION
    SELECT 12 UNION SELECT 13 UNION SELECT 14 UNION SELECT 15 UNION
    SELECT 16 UNION SELECT 17 UNION SELECT 18 UNION SELECT 19 UNION
    SELECT 20 UNION SELECT 21 UNION SELECT 22 UNION SELECT 23
) m
CROSS JOIN
(
    SELECT 1 txn UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
) t;





SELECT COUNT(*) FROM sales_data;


SELECT * FROM sales_data;














