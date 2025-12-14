-- ============================================
-- Drop and Create Database
-- ============================================
DROP DATABASE IF EXISTS olist_warehouse;
CREATE DATABASE olist_warehouse;

\c olist_warehouse;

-- ============================================
-- Create Schema
-- ============================================
CREATE SCHEMA IF NOT EXISTS warehouse;

-- ============================================
-- DIMENSION TABLES
-- ============================================

-- 1. Date Dimension
CREATE TABLE warehouse.dim_date (
    date_key INTEGER PRIMARY KEY,          -- Format: YYYYMMDD
    full_date DATE NOT NULL,
    year INTEGER,
    quarter INTEGER,
    month INTEGER,
    month_name VARCHAR(20),
    day INTEGER,
    day_of_week INTEGER,
    day_name VARCHAR(20),
    week_of_year INTEGER,
    is_weekend BOOLEAN
);

-- 2. Customer Dimension
CREATE TABLE warehouse.dim_customer (
    customer_key SERIAL PRIMARY KEY,
    customer_id VARCHAR(32) UNIQUE NOT NULL,
    customer_unique_id VARCHAR(32),
    customer_city VARCHAR(100),
    customer_state CHAR(2),
    customer_zip_code_prefix VARCHAR(5)
);

-- 3. Product Dimension
CREATE TABLE warehouse.dim_product (
    product_key SERIAL PRIMARY KEY,
    product_id VARCHAR(32) UNIQUE NOT NULL,
    product_category_name VARCHAR(100),
    product_category_english VARCHAR(100),
    product_name_length INTEGER,
    product_description_length INTEGER,
    product_photos_qty INTEGER,
    product_weight_g INTEGER,
    product_length_cm INTEGER,
    product_height_cm INTEGER,
    product_width_cm INTEGER
);

-- 4. Seller Dimension
CREATE TABLE warehouse.dim_seller (
    seller_key SERIAL PRIMARY KEY,
    seller_id VARCHAR(32) UNIQUE NOT NULL,
    seller_city VARCHAR(100),
    seller_state CHAR(2),
    seller_zip_code_prefix VARCHAR(5)
);

-- 5. Geography Dimension (Optional)
CREATE TABLE warehouse.dim_geography (
    geo_key SERIAL PRIMARY KEY,
    zip_code_prefix VARCHAR(5) NOT NULL,
    city VARCHAR(100),
    state CHAR(2),
    latitude DECIMAL(20,17),
    longitude DECIMAL(20,17)
);

-- 6. Review Dimension
CREATE TABLE warehouse.dim_review (
    review_key SERIAL PRIMARY KEY,
    order_id VARCHAR(32),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date DATE,
    review_answer_timestamp TIMESTAMP
);

-- 7. Payment Dimension
CREATE TABLE warehouse.dim_payment (
    payment_key SERIAL PRIMARY KEY,
    order_id VARCHAR(32),
    payment_sequential INTEGER,
    payment_type VARCHAR(32),
    payment_installments INTEGER,
    payment_value DECIMAL(10,2)
);

-- ============================================
-- FACT TABLE
-- ============================================

-- Main Fact Table: Sales
CREATE TABLE warehouse.fact_sales (
    sale_key BIGSERIAL PRIMARY KEY,
    order_id VARCHAR(32) NOT NULL,
    order_item_id INTEGER,

    -- Foreign Keys to Dimensions
    customer_key INTEGER REFERENCES warehouse.dim_customer(customer_key),
    product_key INTEGER REFERENCES warehouse.dim_product(product_key),
    seller_key INTEGER REFERENCES warehouse.dim_seller(seller_key),
    order_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    review_key INTEGER REFERENCES warehouse.dim_review(review_key),
    payment_key INTEGER REFERENCES warehouse.dim_payment(payment_key),

    -- Measures
    quantity INTEGER DEFAULT 1,
    unit_price DECIMAL(10,2),
    freight_value DECIMAL(10,2),
    total_amount DECIMAL(10,2),
    payment_value DECIMAL(10,2)
);

-- ============================================
-- INDEXES
-- ============================================

CREATE INDEX idx_fact_sales_customer_key ON warehouse.fact_sales(customer_key);
CREATE INDEX idx_fact_sales_product_key ON warehouse.fact_sales(product_key);
CREATE INDEX idx_fact_sales_seller_key ON warehouse.fact_sales(seller_key);
CREATE INDEX idx_fact_sales_order_date_key ON warehouse.fact_sales(order_date_key);
CREATE INDEX idx_fact_sales_review_key ON warehouse.fact_sales(review_key);
CREATE INDEX idx_fact_sales_payment_key ON warehouse.fact_sales(payment_key);

-- ============================================
-- COMMIT
-- ============================================
COMMIT;
