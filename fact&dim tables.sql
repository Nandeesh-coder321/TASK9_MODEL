SELECT * FROM custom.task9_model;
use custom

CREATE TABLE dim_product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(50),
    product_name VARCHAR(150),
    category VARCHAR(100)
);

INSERT INTO dim_product (product_id, product_name, category)
SELECT DISTINCT product_id, product_name, category
FROM task9_model;

CREATE TABLE dim_customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(50),
    customer_name VARCHAR(100)
);

INSERT INTO dim_customer (customer_id, customer_name)
SELECT DISTINCT customer_id, customer_name
FROM task9_model;

CREATE TABLE dim_region (
    region_key INT AUTO_INCREMENT PRIMARY KEY,
    region VARCHAR(100)
);

INSERT INTO dim_region (region)
SELECT DISTINCT region
FROM task9_model;

CREATE TABLE dim_date (
    date_key INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    year INT,
    month INT,
    month_name VARCHAR(20),
    quarter INT
);

INSERT INTO dim_date (order_date, year, month, month_name, quarter)
SELECT DISTINCT 
    order_date,
    YEAR(order_date),
    MONTH(order_date),
    MONTHNAME(order_date),
    QUARTER(order_date)
FROM task9_model;




