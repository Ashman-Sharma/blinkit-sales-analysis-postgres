
DROP TABLE IF EXISTS blinkit_sales ;

CREATE TABLE blinkit_sales (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(255),
    category VARCHAR(100),
    brand VARCHAR(100),
    price NUMERIC(10,2),
    discount_pct NUMERIC(5,2),
    final_price NUMERIC(10,2),
    rating NUMERIC(3,2),
    num_reviews INT,
    delivery_time_min INT,
    city VARCHAR(100),
    seller VARCHAR(150),
    stock INT,
    sold_quantity INT,
    profit_margin_pct NUMERIC(5,2),
    is_organic BOOLEAN,
    packaging_type VARCHAR(50),
    weight_g INT,
    shelf_life_days INT,
    reorder_level INT,
    demand_index NUMERIC(5,2),
    date_added DATE,
    expiry_date DATE,
    offer_type VARCHAR(100),
    delivery_status VARCHAR(50)
);


---- DATA EXPLORATION


SELECT * FROM blinkit_sales;

SELECT COUNT(*) FROM blinkit_sales;

SELECT DISTINCT CATEGORY FROM BLINKIT_SALES;

SELECT DISTINCT BRAND FROM BLINKIT_SALES;

SELECT brand,COUNT(sold_quantity) 
AS item_sold from blinkit_sales
GROUP BY brand;


----SALES & PROFIT ANALYSIS


--Total Revenue

SELECT
SUM(final_price * sold_quantity) AS total_revenue
FROM blinkit_sales;

--Total Profit

SELECT SUM((final_price*profit_margin_pct/100)*sold_quantity) as Total_Profit
FROM blinkit_sales;



---PRODUCT PERFORMANCE ANALYSIS


--Top 10 selling products

SELECT product_name,SUM(sold_quantity) 
AS product_sold FROM blinkit_sales
GROUP BY product_name
ORDER BY product_sold DESC 
LIMIT 10 ;

--Highest Rated Products (Minimum 100 Reviews)

SELECT product_name,rating,num_reviews FROM blinkit_sales
WHERE num_reviews>=100 
ORDER BY rating DESC LIMIT 10;


---BRAND  ANALYSIS


--Top revenue generating brands 

SELECT brand,SUM(final_price * sold_quantity) AS Revenue
FROM blinkit_sales
GROUP BY brand
ORDER BY Revenue DESC;

--Most Profitable Brands

SELECT brand,ROUND(
       SUM((final_price * profit_margin_pct / 100) * sold_quantity), 2
       ) 
	   AS profit
FROM blinkit_sales
GROUP BY brand
ORDER BY profit DESC;

--Best Selling Brands by Quantity

SELECT brand, COUNT(sold_quantity) AS items_sold
FROM blinkit_sales
GROUP BY brand
ORDER BY items_sold DESC;


---CATEGORY ANALYSIS


--Revenue by Category

SELECT category,SUM(final_price * sold_quantity) AS ITEMS_SOLD
FROM blinkit_sales
GROUP BY category
ORDER BY ITEMS_SOLD DESC ;

--AVG rating by category 

SELECT category,ROUND(AVG(rating),2) AS avg_rating
FROM blinkit_sales
GROUP BY category
ORDER BY avg_rating DESC;

--Categories Giving Highest Discounts

SELECT category,AVG(discount_pct) as Discount
FROM blinkit_Sales
GROUP BY CATEGORY
ORDER BY Discount DESC ;


---GEOGRAPHICAL ANALYSIS


--Which cities generate most revenue 

SELECT city,SUM(final_price * sold_quantity) AS Revenue
FROM blinkit_sales
GROUP BY city 
ORDER BY Revenue DESC;

-- Cities with Highest Demand

SELECT city, ROUND(AVG(demand_index),2) AS Avg_Demand
FROM blinkit_sales
GROUP BY city
ORDER BY  Avg_Demand DESC;

--Top Selling Category in Each City

SELECT city, category AS top_category, items_sold
FROM (
    SELECT city,category,
           SUM(sold_quantity) AS items_sold,
           ROW_NUMBER() OVER (
           PARTITION BY city
           ORDER BY SUM(sold_quantity) DESC
           ) 
		   AS rn
    FROM blinkit_sales
    GROUP BY city, category
) t
WHERE rn = 1
ORDER BY city;


---SELLER PERFORMANCE ANALYSIS


--Which sellers generate most revenue --

SELECT seller,SUM(final_price * sold_quantity) AS revenue
FROM blinkit_sales
GROUP BY seller
ORDER BY revenue DESC;

-- Sellers with most products

SELECT seller, COUNT(*) AS total_products
FROM blinkit_sales
GROUP BY seller
ORDER BY total_products DESC;


---INVENTORY ANALYSIS


-- Inventory Available by Category

SELECT category,
       SUM(stock) AS total_stock
FROM blinkit_sales
GROUP BY category
ORDER BY total_stock DESC;

--Products that Need Restocking

SELECT product_name,stock,reorder_level FROM blinkit_sales
WHERE stock<=reorder_level
ORDER BY stock;



--- ORGANIC VS INORGANIC 


SELECT Is_organic, COUNT(*) AS total_products,
ROUND(AVG(final_price * sold_quantity), 2) AS avg_sales,
ROUND(SUM(final_price * sold_quantity), 2) AS total_sales,
ROUND(

SUM(final_price * sold_quantity) * 100.0 /
(SELECT SUM(final_price * sold_quantity)
FROM blinkit_sales),
2 ) AS sales_percentage,

ROUND(AVG(rating), 2) AS avg_rating
FROM blinkit_sales
GROUP BY is_organic;




