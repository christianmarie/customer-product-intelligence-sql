/*
Project: Customer & Product Intelligence
Script: 01_data_validation.sql
Author: Christian Gamble
Database: PostgreSQL 18

Purpose:
Assess data completeness, uniqueness,
referential integrity, and analytical readiness
prior to conducting exploratory analysis.
*/

-- Record Counts 
SELECT 
	'dim_customers' AS table_name,
	COUNT(*) AS record_count
FROM gold.dim_customers

UNION ALL	

SELECT 'dim_products',
	COUNT(*)
FROM gold.dim_products

UNION ALL 	

SELECT
	'fact_sales',
	COUNT(*)
FROM gold.fact_sales;

-- Duplicate Dimension Keys 
SELECT customer_key, COUNT (*) AS record_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1; 

SELECT product_key, COUNT (*) AS record_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- Missing values 
SELECT
	COUNT(*) - COUNT(order_number) AS missing_orders,
	COUNT(*) - COUNT(customer_key) AS missing_customer_key,
	COUNT(*) - COUNT(product_key) AS missing_products,
	COUNT(*) - COUNT(order_date) AS missing_order_dates,
	COUNT(*) - COUNT(sales_amount) AS missing_sales,
	COUNT(*) - COUNT(quantity) AS missing_quantity,
	COUNT(*) - COUNT(price) AS missing_prices
FROM gold.fact_sales;

-- sales records that cannot be matched to a customer 
SELECT COUNT(*) AS unmatched_customers
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_customers AS c
	ON s.customer_key = c.customer_key
WHERE c.customer_key IS NULL; 

-- sale records that cannot be mattached to products 
SELECT COUNT(*) AS unmatched_products
FROM gold.fact_sales AS s
LEFT JOIN gold.dim_products AS p
	ON s.product_key = p.product_key
WHERE p.product_key IS NULL; 

-- scope of sales data 
SELECT 
	MIN(order_date) AS first_order_date,
	MAX(order_date) AS last_order_date,
	COUNT(DISTINCT order_number) AS total_orders,
	COUNT(DISTINCT customer_key) AS unique_customers,
	COUNT(DISTINCT product_key) AS unique_products
FROM gold.fact_sales