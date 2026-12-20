-- SQLite: one record per calendar hour
CREATE VIEW hourly AS
SELECT substr(date,7,4)||'-'||substr(date,4,2)||'-'||substr(date,1,2) AS day,
       CAST(hour AS INTEGER) AS hour, functioning_day AS service,
       CAST(rented_bike_count AS INTEGER) AS rentals
FROM raw;

SELECT day, hour, COUNT(*) AS records FROM hourly
GROUP BY day, hour HAVING COUNT(*) <> 1;

SELECT service, COUNT(*) AS hours, SUM(rentals=0) AS zero_hours,
       ROUND(AVG(rentals),2) AS mean_rentals
FROM hourly GROUP BY service
UNION ALL SELECT 'All', COUNT(*), SUM(rentals=0), ROUND(AVG(rentals),2) FROM hourly;
