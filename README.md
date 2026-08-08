# Blinkit Sales Analysis using PostgreSQL

SQL-based analysis of Blinkit retail sales data using PostgreSQL, covering revenue, profit, inventory, seller, brand, and category performance insights.


## Overview

This project analyzes Blinkit retail sales data using PostgreSQL. The objective is to extract meaningful business insights related to sales performance, profitability, product trends, inventory management, seller performance, and customer preferences through SQL queries.


## Dataset Description

Source : Kaggle
Link   : https://www.kaggle.com/datasets/rohiteng/blinkit-dataset-by-rohit

Attributes : 

- product_id
- product_name
- category
- brand
- price
- discount_pct
- final_price
- rating
- num_reviews
- delivery_time_min
- city
- seller
- stock
- sold_quantity
- profit_margin_pct
- is_organic
- packaging_type
- weight_g
- shelf_life_days
- reorder_level
- demand_index
- date_added
- expiry_date
- offer_type
- delivery_status


## Loading Dataset in PostgreSQL

### Method 1: Using pgAdmin Import

Import the CSV file using the Import/Export option in pgAdmin.

### Method 2: Using COPY Command

```sql
COPY blinkit_sales
FROM 'path_to_dataset/blinkit_sales.csv'
DELIMITER ','
CSV HEADER;
```

## SQL Concepts Used

- Data Exploration
- Aggregate Functions : SUM(),AVG(), COUNT()
- GROUP BY
- ORDER BY
- DISTINCT
- Window Functions : ROW_NUMBER()
- Subqueries
- Filtering using WHERE


## Business Questions Solved

### Data Exploration

- Total number of records
- Available product categories
- Available brands

### Sales & Profit Analysis

- Total Revenue
- Total Profit

### Product Performance Analysis

- Top 10 Selling Products
- Highest Rated Products

### Brand Analysis

- Top Revenue Generating Brands
- Most Profitable Brands
- Best Selling Brands by Quantity

### Category Analysis

- Revenue by Category
- Average Rating by Category
- Categories Offering Highest Discounts

### Geographical Analysis

- Revenue by City
- Cities with Highest Demand
- Top Selling Category in Each City

### Seller Performance Analysis

- Sellers Generating Highest Revenue
- Sellers Offering Most Products

### Inventory Analysis

- Inventory Available by Category
- Products Requiring Restocking

### Organic vs Non-Organic Analysis

- Sales Comparison
- Revenue Contribution
- Average Ratings
- Product Distribution


## Key Insights

- Identified top-performing products and brands based on revenue and sales volume.
- Evaluated category-wise performance using revenue and customer ratings.
- Analyzed city-wise demand and revenue distribution.
- Determined inventory replenishment requirements using stock and reorder levels.
- Compared sales performance between organic and non-organic products.
- Assessed seller performance based on revenue generation and product availability

  
