/*
Project: Customer & Product Intelligence
Script: 01_database_setup.sql
Author: Christian Gamble
Database: PostgreSQL 18

Purpose:
Setup database and tables. 
*/

CREATE SCHEMA IF NOT EXISTS gold;

CREATE TABLE gold.dim_customers (
    customer_key INTEGER,
    customer_id INTEGER,
    customer_number VARCHAR(50),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    country VARCHAR(50),
    marital_status VARCHAR(50),
    gender VARCHAR(50),
    birthdate DATE,
    create_date DATE
);

CREATE TABLE gold.dim_products (
    product_key INTEGER,
    product_id INTEGER,
    product_number VARCHAR(50),
    product_name VARCHAR(50),
    category_id VARCHAR(50),
    category VARCHAR(50),
    subcategory VARCHAR(50),
    maintenance VARCHAR(50),
    cost NUMERIC(12,2),
    product_line VARCHAR(50),
    start_date DATE
);

CREATE TABLE gold.fact_sales (
    order_number VARCHAR(50),
    product_key INTEGER,
    customer_key INTEGER,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount NUMERIC(12,2),
    quantity INTEGER,
    price NUMERIC(12,2)
);

SELECT table_schema, table_name
FROM information_schema.tables 
WHERE table_schema ='gold'
ORDER BY table_name;