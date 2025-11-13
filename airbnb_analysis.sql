CREATE DATABASE IF NOT EXISTS airbnb_analysis;
USE airbnb_analysis;

DROP TABLE IF EXISTS Listings;

CREATE TABLE Listings (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    host_id INT,
    host_name VARCHAR(255),
    neighbourhood_group VARCHAR(100),
    neighbourhood VARCHAR(100),
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),
    room_type VARCHAR(100),
    price INT,
    minimum_nights INT,
    number_of_reviews INT,
    last_review DATE,
    reviews_per_month DECIMAL(4,2),
    calculated_host_listings_count INT,
    availability_365 INT
);

--Average price by neighbourhood group
SELECT neighbourhood_group, COUNT(*) AS total_listings, ROUND(AVG(price), 2) AS avg_price
FROM Listings
GROUP BY neighbourhood_group
ORDER BY avg_price DESC;

--Top 10 most expensive neighbourhoods
SELECT neighbourhood, ROUND(AVG(price), 2) AS avg_price
FROM Listings
GROUP BY neighbourhood
ORDER BY avg_price DESC
LIMIT 10;

--Room type distribution
SELECT room_type, COUNT(*) AS total,
ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM Listings), 2) AS percentage
FROM Listings
GROUP BY room_type;

--Hosts with most listings
SELECT host_id, host_name, COUNT(*) AS listings_count
FROM Listings
GROUP BY host_id, host_name
ORDER BY listings_count DESC
LIMIT 10;

--Average price by room type and area
SELECT neighbourhood_group, room_type, ROUND(AVG(price), 2) AS avg_price
FROM Listings
GROUP BY neighbourhood_group, room_type
ORDER BY neighbourhood_group, avg_price DESC;

--Most reviewed listings
SELECT id, name, host_name, number_of_reviews, price, neighbourhood
FROM Listings
ORDER BY number_of_reviews DESC
LIMIT 10;

--Price vs Availability
SELECT 
    CASE 
        WHEN availability_365 > 250 THEN 'High Availability'
        WHEN availability_365 BETWEEN 100 AND 250 THEN 'Moderate Availability'
        ELSE 'Low Availability'
    END AS availability_category,
    ROUND(AVG(price), 2) AS avg_price,
    COUNT(*) AS listings_count
FROM Listings
GROUP BY availability_category;

-- Average minimum nights by room type
SELECT room_type, ROUND(AVG(minimum_nights), 1) AS avg_minimum_nights
FROM Listings
GROUP BY room_type;

-- Superhosts (More than 5 listings and 100+ reviews)
SELECT host_id, host_name, COUNT(*) AS listings_count, SUM(number_of_reviews) AS total_reviews
FROM Listings
GROUP BY host_id, host_name
HAVING listings_count > 5 AND total_reviews > 100
ORDER BY total_reviews DESC;

-- Top 10 neighbourhoods by total reviews
SELECT neighbourhood, SUM(number_of_reviews) AS total_reviews
FROM Listings
GROUP BY neighbourhood
ORDER BY total_reviews DESC
LIMIT 10;====================================================
