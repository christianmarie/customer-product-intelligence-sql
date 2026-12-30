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

-- 01. Record Count Validation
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

-- 02. Key Uniqueness
SELECT customer_key, COUNT (*) AS record_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1; 

SELECT product_key, COUNT (*) AS record_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- 03. NULL Value Assessment
-- Customer numeric and data variables 
SELECT
    COUNT(*) - COUNT(customer_id) AS missing_customer_id,
    COUNT(*) - COUNT(customer_key) AS missing_customer_key,
    COUNT(*) - COUNT(birthdate) AS missing_birthdate,
    COUNT(*) - COUNT(create_date) AS missing_create_date
FROM gold.dim_customers;

-- Product numeric and data variables 
SELECT
    COUNT(*) - COUNT(product_id) AS missing_product_id,
    COUNT(*) - COUNT(product_key) AS missing_product_key,
    COUNT(*) - COUNT(cost) AS missing_cost,
    COUNT(*) - COUNT(start_date) AS missing_start_date
FROM gold.dim_products;

-- Sales numeric and data variables 
SELECT
    COUNT(*) - COUNT(product_key) AS missing_product_key,
    COUNT(*) - COUNT(customer_key) AS missing_customer_key,
    COUNT(*) - COUNT(order_date) AS missing_order_date,
    COUNT(*) - COUNT(shipping_date) AS missing_shipping_date,
    COUNT(*) - COUNT(due_date) AS missing_due_date,
    COUNT(*) - COUNT(sales_amount) AS missing_sales_amount,
    COUNT(*) - COUNT(quantity) AS missing_quantity,
    COUNT(*) - COUNT(price) AS missing_price
FROM gold.fact_sales;

-- 04. Text Completeness and Formatting 
-- dim_customers
WITH text_values AS (
    SELECT
        v.variable,
        v.field_value,
        REGEXP_REPLACE(
            v.field_value,
            '^[[:space:]]+|[[:space:]]+$',
            '',
            'g'
        ) AS trimmed_value

    FROM gold.dim_customers AS c

    CROSS JOIN LATERAL (
        VALUES
            ('Customer Number', c.customer_number),
            ('First Name', c.first_name),
            ('Last Name', c.last_name),
            ('Country', c.country),
            ('Marital Status', c.marital_status),
            ('Gender', c.gender)
    ) AS v(variable, field_value)
)

SELECT
    variable,

    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
    ) AS null_values,

    COUNT(*) FILTER (
        WHERE field_value = ''
    ) AS empty_values,

    COUNT(*) FILTER (
        WHERE field_value <> ''
        AND trimmed_value = ''
    ) AS whitespace_only,

    COUNT(*) FILTER (
        WHERE LOWER(trimmed_value) = 'n/a'
    ) AS na_values,

    COUNT(*) FILTER (
        WHERE field_value <> trimmed_value
        AND trimmed_value <> ''
    ) AS padded_values,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
        OR trimmed_value = ''
        OR LOWER(trimmed_value) = 'n/a'
    ) AS total_potentially_missing

FROM text_values
GROUP BY variable
ORDER BY variable;

-- dim_products
WITH text_values AS (
    SELECT
        v.variable,
        v.field_value,
        REGEXP_REPLACE(
            v.field_value,
            '^[[:space:]]+|[[:space:]]+$',
            '',
            'g'
        ) AS trimmed_value

    FROM gold.dim_products AS p

    CROSS JOIN LATERAL (
        VALUES
            ('Category ID', p.category_id),
       	    ('Category', p.category),
            ('Subcategory', p.subcategory),
            ('Maintenance', p.maintenance),
            ('Product Line', p.product_line),
            ('Product Number', p.product_number),
            ('Product Name', p.product_name)
    ) AS v(variable, field_value)
)

SELECT
    variable,

    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
    ) AS null_values,

    COUNT(*) FILTER (
        WHERE field_value = ''
    ) AS empty_values,

    COUNT(*) FILTER (
        WHERE field_value <> ''
        AND trimmed_value = ''
    ) AS whitespace_only,

    COUNT(*) FILTER (
        WHERE LOWER(trimmed_value) = 'n/a'
    ) AS na_values,

    COUNT(*) FILTER (
        WHERE field_value <> trimmed_value
        AND trimmed_value <> ''
    ) AS padded_values,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
        OR trimmed_value = ''
        OR LOWER(trimmed_value) = 'n/a'
    ) AS total_potentially_missing

FROM text_values
GROUP BY variable
ORDER BY variable;

-- fact_sales
WITH text_values AS (
    SELECT
        v.variable,
        v.field_value,
        REGEXP_REPLACE(
            v.field_value,
            '^[[:space:]]+|[[:space:]]+$',
            '',
            'g'
        ) AS trimmed_value

    FROM gold.fact_sales AS s

    CROSS JOIN LATERAL (
        VALUES
            ('Order number', s.order_number)
    ) AS v(variable, field_value)
)

SELECT
    variable,

    COUNT(*) AS total_records,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
    ) AS null_values,

    COUNT(*) FILTER (
        WHERE field_value = ''
    ) AS empty_values,

    COUNT(*) FILTER (
        WHERE field_value <> ''
        AND trimmed_value = ''
    ) AS whitespace_only,

    COUNT(*) FILTER (
        WHERE LOWER(trimmed_value) = 'n/a'
    ) AS na_values,

    COUNT(*) FILTER (
        WHERE field_value <> trimmed_value
        AND trimmed_value <> ''
    ) AS padded_values,

    COUNT(*) FILTER (
        WHERE field_value IS NULL
        OR trimmed_value = ''
        OR LOWER(trimmed_value) = 'n/a'
    ) AS total_potentially_missing

FROM text_values
GROUP BY variable
ORDER BY variable;

-- 05. Referential Integrity 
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


-- 06. Numerical Validity

-- Costs

SELECT
    COUNT(*) FILTER (WHERE cost = 0)
        AS zero_cost,

    COUNT(*) FILTER (WHERE cost < 0)
        AS negative_cost

FROM gold.dim_products;

-- Price, Quantity, and Sales Amount 

SELECT
    COUNT(*) FILTER (WHERE price <= 0)
        AS nonpositive_price,

    COUNT(*) FILTER (WHERE quantity <= 0)
        AS nonpositive_quantity,

    COUNT(*) FILTER (WHERE sales_amount <= 0)
        AS nonpositive_sales

FROM gold.fact_sales;

-- 07. Temporal Consistency
SELECT
    COUNT(*) FILTER (
        WHERE shipping_date < order_date
    ) AS shipping_before_order,

    COUNT(*) FILTER (
        WHERE due_date < order_date
    ) AS due_before_order,

    COUNT(*) FILTER (
        WHERE shipping_date > due_date
    ) AS shipped_after_due_date

FROM gold.fact_sales;

-- 08. Sales Calculation Consistency
SELECT
    COUNT(*) AS inconsistent_sales_records
FROM gold.fact_sales
WHERE sales_amount <> (price * quantity);

-- 09. Data Scope 
SELECT 
	MIN(order_date) AS first_order_date,
	MAX(order_date) AS last_order_date,
	COUNT(DISTINCT order_number) AS total_orders,
	COUNT(DISTINCT customer_key) AS unique_customers,
	COUNT(DISTINCT product_key) AS unique_products
FROM gold.fact_sales;

