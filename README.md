# Tata 1mg Sales & Operations Analysis Using PostgreSQL

## Project Overview
This project focuses on analyzing a simulated e-commerce and healthcare dataset using PostgreSQL. The aim is to explore order performance, revenue, city-wise sales contribution, delivery efficiency, and regional sales growth.

## Tools Used
- PostgreSQL
- pgAdmin 4
- SQL

## Dataset
## Dataset

The project uses a simulated dataset containing information about customers, cities, orders, products, lab bookings, and consultations.

The dataset was obtained from the following educational tutorial:

**Creator:** @analyticswithayushi  
**Source:** https://www.youtube.com/watch?v=bTH7UHtlyOk&t=2402s

*Note: The dataset file is not included in this repository. It is not official Tata 1mg data.*

**Note:** This is a teaching dataset and is not official Tata 1mg data.

**Dataset Credit:** @analyticswithayushi  
**Tutorial Source:** https://www.youtube.com/watch?v=bTH7UHtlyOk&t=2402s

## Analysis Performed
1. **Order Performance:** Analyzed total orders, delivered orders, revenue, and average order value for October 2026.
2. **City-wise Order Analysis:** Identified the top 10 cities based on total orders and calculated their percentage contribution.
3. **Express Delivery Analysis:** Calculated the percentage of express orders delivered after 60 minutes for each city.
4. **Year-over-Year Sales Analysis:** Compared Fever & Cold category sales across regions for September–October 2025 and September–October 2026.

## SQL Concepts Used
- SELECT and WHERE
- JOIN
- GROUP BY and ORDER BY
- Aggregate Functions
- Common Table Expressions (CTEs)
- CASE Statements
- Date Filtering
- Subqueries

## Project Structure
- `SQL_Queries/` – Contains the SQL analysis file.
- `Dataset/` – Contains the dataset SQL file, if redistribution is permitted.
- `README.md` – Project documentation.

  ## Analysis Results

### 1. October 2026 Order Performance

![Total Orders](01-total-orders.webp.png)

![Delivered Orders](02-delivered-orders.webp.png)

![Revenue](03-revenue.webp.png)

![Average Order Value](04-average-order-value.webp.png)

### 2. Top 10 Cities by Orders

![Top 10 Cities](05-top-10-cities.webp.png)

### 3. Express Delivery Performance

![Express Delivery Analysis](06-express-delivery-analysis.webp.png)

### 4. Year-over-Year Sales by Region

![Regional Sales Growth](07-yoy-sales-by-region.webp.png)
