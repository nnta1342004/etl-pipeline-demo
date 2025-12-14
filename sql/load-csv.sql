-- Load all CSV files using PostgreSQL COPY command (directed bulk insert)

\c olist_source_db;

-- Load customers
\COPY customers FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_customers_dataset.csv' CSV HEADER;

-- Load geolocation  
\COPY geolocation FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_geolocation_dataset.csv' CSV HEADER;

-- Load orders
\COPY orders FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_orders_dataset.csv' CSV HEADER;

-- Load products
\COPY products FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_products_dataset.csv' CSV HEADER;

-- Load sellers
\COPY sellers FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_sellers_dataset.csv' CSV HEADER;

-- Load order_items
\COPY order_items FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_order_items_dataset.csv' CSV HEADER;

-- Load order_payments
\COPY order_payments FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_order_payments_dataset.csv' CSV HEADER;

-- Load order_reviews
\COPY order_reviews FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/olist_order_reviews_dataset.csv' CSV HEADER;

-- Load product category translation
\COPY product_category_name_translation FROM '/home/ldduc/D/data_engineer/ecommerce-etl-pipeline/data/product_category_name_translation.csv' CSV HEADER;

-- Show table counts
SELECT 'customers' as table_name, COUNT(*) as row_count FROM customers
UNION ALL
SELECT 'geolocation', COUNT(*) FROM geolocation  
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL
SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL
SELECT 'translations', COUNT(*) FROM product_category_name_translation;