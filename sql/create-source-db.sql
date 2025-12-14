-- Create olist database for staging area using PostgreSQL 16
-- Then, load .csv files into tables in databases

DROP DATABASE IF EXISTS olist_source_db;
CREATE DATABASE olist_source_db;

\c olist_source_db;


create table customers (
    customer_id                 varchar(32),
    customer_unique_id          varchar(32),
    customer_zip_code_prefix    varchar(5),
    customer_city               varchar(100),
    customer_state              char(2)
);

create table geolocation (
    geolocation_zip_code_prefix varchar(5),
    geolocation_lat             decimal(20,17),
    geolocation_lng             decimal(20,17),
    geolocation_city            varchar(100),
    geolocation_state           char(2)
);

create table orders (
    order_id                    varchar(32),
    customer_id                 varchar(32),
    order_status                varchar(20),
    order_purchase_timestamp    timestamp,
    order_approved_at           timestamp,
    order_delivered_carrier_date    timestamp,
    order_delivered_customer_date   timestamp,
    order_estimated_delivery_date   timestamp
);

create table products (
    product_id                  varchar(32),
    product_category_name       varchar(100),
    product_name_lenght         integer,
    product_description_lenght  integer,
    product_photos_qty          integer,
    product_weight_g            integer,
    product_length_cm           integer,
    product_height_cm           integer,
    product_width_cm            integer
);

create table sellers (
    seller_id                   varchar(32),
    seller_zip_code_prefix      varchar(5),
    seller_city                 varchar(100),
    seller_state                char(2)
);

create table order_items (
    order_id                    varchar(32),
    order_item_id               integer,
    product_id                  varchar(32),
    seller_id                   varchar(32),
    shipping_limit_date         timestamp,
    price                       decimal(10,2),
    freight_value               decimal(10,2)
);

create table order_payments (
    order_id                    varchar(32),
    payment_sequential          integer,
    payment_type                varchar(20),
    payment_installments        integer,
    payment_value               decimal(10,2)
);

create table order_reviews (
    review_id                   varchar(32),
    order_id                    varchar(32),
    review_score                integer,
    review_comment_title        text,
    review_comment_message      text,
    review_creation_date        timestamp,
    review_answer_timestamp     timestamp
);

create table product_category_name_translation (
    product_category_name       varchar(100),
    product_category_name_english   varchar(100)
);