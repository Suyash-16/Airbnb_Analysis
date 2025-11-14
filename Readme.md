# Airbnb Analysis Database

This project is a SQL-based analysis of Airbnb listings. It creates a database, defines a table schema for Airbnb listings, and includes queries for extracting insights on pricing, availability, reviews, and host activity.

---

## Database Setup

1. **Create Database**
```sql
CREATE DATABASE IF NOT EXISTS airbnb_analysis;
USE airbnb_analysis;
```

2. **Create Listings Table**
```sql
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
```

---

## Analysis Queries

1. **Average Price by Neighbourhood Group**
   - Shows total listings and average price for each neighbourhood group, ordered by average price.

2. **Top 10 Most Expensive Neighbourhoods**
   - Lists neighbourhoods with the highest average price per listing.

3. **Room Type Distribution**
   - Counts the number of listings per room type and calculates the percentage of total listings.

4. **Hosts with Most Listings**
   - Identifies hosts with the highest number of listings.

5. **Average Price by Room Type and Area**
   - Displays average price for each combination of neighbourhood group and room type.

6. **Most Reviewed Listings**
   - Lists top 10 listings with the highest number of reviews.

7. **Price vs Availability**
   - Categorizes listings based on availability and calculates average price and listing count per category.

8. **Average Minimum Nights by Room Type**
   - Computes the average minimum nights required for different room types.

9. **Superhosts Analysis**
   - Identifies hosts with more than 5 listings and over 100 reviews, ranking them by total reviews.

10. **Top 10 Neighbourhoods by Total Reviews**
    - Lists neighbourhoods with the highest total number of reviews.

---
