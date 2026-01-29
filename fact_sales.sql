CREATE TABLE fact_sales (
    sales_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_key INT,
    product_key INT,
    region_key INT,
    sales DECIMAL(10,2),
    quantity INT,
    profit DECIMAL(10,2),

    FOREIGN KEY (customer_key) REFERENCES dim_customer(customer_key),
    FOREIGN KEY (product_key) REFERENCES dim_product(product_key),
    FOREIGN KEY (region_key) REFERENCES dim_region(region_key)
);


INSERT INTO fact_sales (
    customer_key,
    product_key,
    region_key,
    date_key,
    sales,
    quantity,
    profit
)
SELECT
    dc.customer_key,
    dp.product_key,
    dr.region_key,
    sr.sales,
    sr.quantity,
    sr.profit
FROM task9_model sr
JOIN dim_customer dc 
    ON sr.customer_id = dc.customer_id
JOIN dim_product dp 
    ON sr.product_id = dp.product_id
JOIN dim_region dr 
    ON sr.region = dr.region

