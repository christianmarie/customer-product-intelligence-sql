-- Understandin the tables 
SELECT *
FROM information_schema.tables 
WHERE table_schema ='gold'
ORDER BY table_name;

-- Understand the column name 
SELECT
	table_name,
	column_name,
	data_type,
	is_nullable,
	ordinal_position
FROM information_schema.columns
WHERE table_schema = 'gold'
ORDER BY table_name, ordinal_position;

-- Understanding the unique dimensions 
-- table: dim_customers 

SELECT
    'Customer ID' AS variable,
    COUNT(DISTINCT customer_id) AS unique_values,
    NULL::TEXT AS variable_profile
FROM gold.dim_customers

UNION ALL

SELECT
    'Customer Key',
    COUNT(DISTINCT customer_key),
    NULL::TEXT
FROM gold.dim_customers

UNION ALL

SELECT
    'Country',
    COUNT(DISTINCT country),
    STRING_AGG(DISTINCT country, ', ' ORDER BY country)
FROM gold.dim_customers

UNION ALL

SELECT
    'Marital Status',
    COUNT(DISTINCT marital_status),
    STRING_AGG(DISTINCT marital_status, ', ')
FROM gold.dim_customers

UNION ALL

SELECT
    'Gender',
    COUNT(DISTINCT gender),
    STRING_AGG(DISTINCT gender, ', ')
FROM gold.dim_customers

UNION ALL

SELECT
    'Birthdate',
    COUNT(DISTINCT birthdate),
    CONCAT(MIN(birthdate), ' to ', MAX(birthdate))
FROM gold.dim_customers

UNION ALL

SELECT
    'Create Date',
    COUNT(DISTINCT create_date),
    CONCAT(MIN(create_date), ' to ', MAX(create_date))
FROM gold.dim_customers;

-- table: dim_products 

SELECT
    'Product ID' AS variable,
    COUNT(DISTINCT product_id) AS unique_values,
    NULL::TEXT AS variable_profile
FROM gold.dim_products

UNION ALL

SELECT
    'Product Key',
    COUNT(DISTINCT product_key),
    NULL::TEXT
FROM gold.dim_products

UNION ALL

SELECT
    'Category ID',
    COUNT(DISTINCT category_id),
    STRING_AGG(
        DISTINCT category_id::TEXT, ', ' ORDER BY category_id::TEXT)
FROM gold.dim_products

UNION ALL 

SELECT
    'Category',
    COUNT(DISTINCT category),
    STRING_AGG(DISTINCT category, ', ' ORDER BY category)
FROM gold.dim_products

UNION ALL

SELECT
    'Sub-Category',
    COUNT(DISTINCT subcategory),
    STRING_AGG(DISTINCT subcategory, ', ' ORDER BY subcategory)
FROM gold.dim_products

UNION ALL

SELECT
    'Maintenance',
    COUNT(DISTINCT maintenance),
    STRING_AGG(DISTINCT maintenance, ', ' ORDER BY maintenance)
FROM gold.dim_products

UNION ALL

SELECT
    'Product Line',
    COUNT(DISTINCT product_line),
    STRING_AGG(DISTINCT product_line, ', ' ORDER BY product_line)
FROM gold.dim_products

UNION ALL

SELECT
    'Product Number',
    COUNT(DISTINCT product_number),
    NULL:: TEXT
FROM gold.dim_products

UNION ALL

SELECT
    'Product Name',
    COUNT(DISTINCT product_name),
    NULL:: TEXT
FROM gold.dim_products

UNION ALL

SELECT
    'Cost',
    COUNT(DISTINCT cost),
    CONCAT(
        'Min: ', MIN(cost),
        ' | Max: ', MAX(cost),
        ' | Avg: ', ROUND(AVG(cost)::NUMERIC, 2)
    )
FROM gold.dim_products

UNION ALL

SELECT
    'Start Date',
    COUNT(DISTINCT start_date),
    CONCAT(
        MIN(start_date), ' to ', MAX(start_date)
    )
FROM gold.dim_products;

-- table: fact_sales
SELECT
    'Customer Key' AS variable,
    COUNT(DISTINCT customer_key) AS unique_values,
    NULL::TEXT AS variable_profile
FROM gold.fact_sales

UNION ALL

SELECT
    'Product Key',
    COUNT(DISTINCT product_key),
    NULL::TEXT
FROM gold.fact_sales

UNION ALL

SELECT
    'Order Date',
    COUNT(DISTINCT order_date),
    CONCAT(MIN(order_date), ' to ', MAX(order_date))
FROM gold.fact_sales

UNION ALL

SELECT
    'Shipping Date',
    COUNT(DISTINCT shipping_date),
    CONCAT(MIN(shipping_date), ' to ', MAX(shipping_date))
FROM gold.fact_sales

UNION ALL

SELECT
    'Due Date',
    COUNT(DISTINCT due_date),
    CONCAT(MIN(due_date), ' to ', MAX(due_date))
FROM gold.fact_sales

UNION ALL 

SELECT
    'Sales Amount',
    COUNT(DISTINCT sales_amount),
    CONCAT(
        'Min: ', MIN(sales_amount),
        ' | Max: ', MAX(sales_amount),
        ' | Avg: ', ROUND(AVG(sales_amount)::NUMERIC, 2)
    )
FROM gold.fact_sales

UNION ALL 

SELECT
    'Price',
    COUNT(DISTINCT price),
    CONCAT(
        'Min: ', MIN(price),
        ' | Max: ', MAX(price),
        ' | Avg: ', ROUND(AVG(price)::NUMERIC, 2)
    )
FROM gold.fact_sales

UNION ALL

SELECT
    'Quantity',
    COUNT(DISTINCT quantity),
    CONCAT(
        'Min: ', MIN(quantity),
        ' | Max: ', MAX(quantity),
        ' | Avg: ', ROUND(AVG(quantity)::NUMERIC,2)
    )
FROM gold.fact_sales

UNION ALL 

SELECT
    'Order Number',
    COUNT(DISTINCT order_number),
    NULL::TEXT
FROM gold.fact_sales;

-- Measures 

-- Total Revenue
SELECT 
	'Total Revenue' AS business_metric, 
	SUM(sales_amount) AS metric_value
FROM gold.fact_sales

UNION ALL 

-- Number of items sold
SELECT 
	'Total Quantity',
	SUM(quantity)
FROM gold.fact_sales

UNION ALL 

-- Average selling price 
SELECT 
	'Average Price',
	ROUND(AVG(price):: NUMERIC,2)
FROM gold.fact_sales

UNION ALL 

-- Revenue per unit 
SELECT 
	'Revenue Per Unit',
	ROUND(
	SUM(sales_amount) /
        NULLIF(SUM(quantity), 0), 2
	)
FROM gold.fact_sales

UNION ALL 

-- total number of orders 
SELECT 
	'Total Orders',
	COUNT(DISTINCT order_number)
FROM gold.fact_sales

UNION ALL

-- total number of products 
SELECT 
	'Total Products',
	COUNT(DISTINCT product_key)
FROM gold.dim_products

UNION ALL 

-- total products sold 
SELECT 
	'Total Products Sold', 
	COUNT(DISTINCT product_key)
FROM gold.fact_sales
WHERE quantity > 0

UNION ALL

-- total number of customers 
SELECT 
	'Total Customers',
	COUNT(DISTINCT customer_key)
FROM gold.dim_customers

UNION ALL

-- total number of customers that placed an order 
SELECT 
	'Total Customers that Placed an Order',
	COUNT(DISTINCT customer_key)
FROM gold.fact_sales

UNION ALL 

-- revenue per customers 
SELECT 
	'Revenue Per Customer',
	ROUND(
	SUM(sales_amount)/
	COUNT(DISTINCT customer_key), 2
	)
FROM gold.fact_sales

UNION ALL

-- average order value 
SELECT 
	'Average Order Value',
	ROUND(
	SUM(sales_amount)/
	COUNT(DISTINCT order_number) ,2
	)
FROM gold.fact_sales

UNION ALL 

--average unit per order 
SELECT 
	'Average Units Per Order', 
	ROUND(SUM(quantity):: NUMERIC /
	COUNT(DISTINCT order_number),2
	)
FROM gold.fact_sales

UNION ALL 

--Avergae orders per customers 
SELECT 
	'Average Orders Per Customers',
	ROUND(
	COUNT(DISTINCT order_number)::NUMERIC/
	COUNT(DISTINCT customer_key), 2
	)
FROM gold.fact_sales;


-- Magnitude Analysis

-- Geographic Peformance
-- Total revenue generated by each country 
SELECT
	CASE
		WHEN c.country IS NULL
			OR TRIM(c.country) = ''
			OR LOWER(TRIM(c.country)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(c.country)
	END AS country,
	SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c 
	ON f.customer_key = c.customer_key
GROUP BY 1
ORDER BY total_revenue DESC;

-- Total customers by country
SELECT 
	CASE
		WHEN country IS NULL
			OR TRIM(country) = ''
			OR LOWER(TRIM(country)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(country)
	END AS country,
	COUNT(customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY 1
ORDER BY total_customers DESC;

-- Orders by country 
SELECT 
	CASE
		WHEN c.country IS NULL
			OR TRIM(c.country) = ''
			OR LOWER(TRIM(c.country)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(c.country)
	END AS country,
	COUNT(DISTINCT f.order_number) AS total_orders
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
	ON c.customer_key = f.customer_key
GROUP BY 1
ORDER BY total_orders DESC;


-- Distribuion of sold items across countries
SELECT 
	CASE
		WHEN c.country IS NULL
			OR TRIM(c.country) = ''
			OR LOWER(TRIM(c.country)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(c.country)
	END AS country, 
	SUM(f.quantity) AS total_sold_items
FROM gold.fact_sales AS f
LEFT JOIn gold.dim_customers AS c
ON c.customer_key = f.customer_key
GROUP BY 1
ORDER BY total_sold_items DESC;


-- Customer Demographics 
-- Total customers by gender 
SELECT
	CASE
		WHEN gender IS NULL
			OR TRIM(gender) = ''
			OR LOWER(TRIM(gender)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(gender)
	END AS gender, 
	COUNT(customer_key) AS total_customers
FROM gold.dim_customers 
GROUP BY 1
ORDER by total_customers DESC;

-- Product Category Performance
-- Products by category
SELECT
	CASE
		WHEN category IS NULL
			OR TRIM(category) = ''
			OR LOWER(TRIM(category)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(category)
	END AS category,
	COUNT(product_key) AS total_products 
FROM gold.dim_products 
GROUP BY 1
ORDER BY total_products DESC;

-- Avergae costs in each category 
SELECT
	CASE
		WHEN category IS NULL
			OR TRIM(category) = ''
			OR LOWER(TRIM(category)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(category)
	END AS category,
	ROUND(
	AVG(cost), 2
	) AS average_cost
FROM gold.dim_products
GROUP BY 1
ORDER BY average_cost DESC;

-- Total revenue generated for each category
SELECT
	CASE
		WHEN p.category IS NULL
			OR TRIM(p.category) = ''
			OR LOWER(TRIM(p.category)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.category)
	END AS category,
	SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key
GROUP BY 1
ORDER BY total_revenue DESC; 

-- Total units sold by category 
SELECT
	CASE
		WHEN p.category IS NULL
			OR TRIM(p.category) = ''
			OR LOWER(TRIM(p.category)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.category)
	END AS category,
	SUM(f.quantity) AS total_quantity
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key
GROUP BY 1
ORDER BY total_quantity DESC; 

-- Average Price by Product Category
SELECT
	CASE
		WHEN p.category IS NULL
			OR TRIM(p.category) = ''
			OR LOWER(TRIM(p.category)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.category)
	END AS category,
	ROUND(AVG(f.price):: NUMERIC,2) AS average_price
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key 
GROUP BY 1
ORDER BY average_price DESC;

-- Product Subcategory Performance 
-- Total revenue generated by each subcategory
SELECT
	CASE
		WHEN p.subcategory IS NULL
			OR TRIM(p.subcategory) = ''
			OR LOWER(TRIM(p.subcategory)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.subcategory)
	END AS subcategory,
	SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key
GROUP BY 1
ORDER BY total_revenue DESC; 

-- Customer Revenue (top 10)
-- Total revenue generated by each customer 
SELECT 
	c.customer_key,
	SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIn gold.dim_customers AS c
ON c.customer_key = f.customer_key
GROUP BY 1
ORDER BY total_revenue DESC
LIMIT 10;

-- Ranking Analysis
-- Top 5 products with highest revenue 
SELECT * 
FROM(
	SELECT
		CASE
			WHEN p.product_name IS NULL
				OR TRIM(p.product_name) = ''
				OR LOWER(TRIM(p.product_name)) = 'n/a'
			THEN 'Unspecified'
			ELSE TRIM(p.product_name)
		END AS product_name,
		
		SUM(f.sales_amount) AS total_revenue,
		
		ROW_NUMBER() OVER (
			ORDER BY SUM(f.sales_amount) DESC, MIN(p.product_key)) 
			AS rank_products
			
	FROM gold.fact_sales AS f
	LEFT JOIN gold.dim_products AS p
		ON p.product_key = f.product_key
	GROUP BY 1)t

	WHERE rank_products <= 5
	ORDER BY rank_products;
 	
-- Bottom 5 products by revenue with recorded sales 
SELECT* 
FROM(
	SELECT
		CASE
			WHEN p.product_name IS NULL
				OR TRIM(p.product_name) = ''
				OR LOWER(TRIM(p.product_name)) = 'n/a'
			THEN 'Unspecified'
			ELSE TRIM(p.product_name)
		END AS product_name,
		
		SUM(f.sales_amount) AS total_revenue,
	
		ROW_NUMBER() OVER (
			ORDER BY SUM(f.sales_amount) ASC, MIN(p.product_key)) 
			AS rank_products
		
	FROM gold.fact_sales AS f
	LEFT JOIN gold.dim_products AS p
		ON p.product_key = f.product_key
	GROUP BY 1)t 
WHERE rank_products <= 5
ORDER BY rank_products;

-- Rank countries by total sales
SELECT * 
FROM(
SELECT
	CASE
		WHEN c.country IS NULL
			OR TRIM(c.country) = ''
			OR LOWER(TRIM(c.country)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(c.country)
	END AS country,
	SUM(f.sales_amount) AS total_revenue,

		ROW_NUMBER() OVER (
			ORDER BY SUM(f.sales_amount) DESC) 
			AS rank_country
			
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c 
	ON f.customer_key = c.customer_key
GROUP BY 1)t; 

-- Top 5 products by quantity 
SELECT *
FROM(
SELECT
	CASE
		WHEN p.product_name IS NULL
			OR TRIM(p.product_name) = ''
			OR LOWER(TRIM(p.product_name)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.product_name)
	END AS product_name,
	SUM(f.quantity) AS total_quantity, 

	ROW_NUMBER() OVER (
			ORDER BY SUM(f.quantity) DESC) 
			AS rank_quantity
			
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key
GROUP BY 1)t
WHERE rank_quantity <= 5
ORDER BY rank_quantity;

-- Bottom 5 products by quantity 
SELECT *
FROM(
SELECT
	CASE
		WHEN p.product_name IS NULL
			OR TRIM(p.product_name) = ''
			OR LOWER(TRIM(p.product_name)) = 'n/a'
		THEN 'Unspecified'
		ELSE TRIM(p.product_name)
	END AS product_name,
	SUM(f.quantity) AS total_quantity, 

	ROW_NUMBER() OVER (
			ORDER BY SUM(f.quantity) ASC) 
			AS rank_quantity
			
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_products AS p
	ON p.product_key = f.product_key
GROUP BY 1)t
WHERE rank_quantity <= 5
ORDER BY rank_quantity;

-- Top 5 customers by number of orders 
SELECT *
FROM(
SELECT 
	c.customer_key,
	COUNT(DISTINCT f.order_number) AS total_orders,

	ROW_NUMBER() OVER (
			ORDER BY COUNT(DISTINCT f.order_number) DESC, c.customer_key) 
			AS rank_order
FROM gold.fact_sales AS f
LEFT JOIn gold.dim_customers AS c
ON c.customer_key = f.customer_key
GROUP BY 1)t
WHERE rank_order<= 5
ORDER BY rank_order;



