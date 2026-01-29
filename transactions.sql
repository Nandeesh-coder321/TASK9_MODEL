 INSERT INTO fact_sales (
    customer_key,
    product_key,
    region_key,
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
    ON sr.region = dr.region;


SELECT COUNT(*) FROM task9_model;
SELECT COUNT(*) FROM fact_sales;

##top sales by region##
SELECT
    dr.region,
    SUM(fs.sales) AS total_sales
FROM fact_sales fs
JOIN dim_region dr
    ON fs.region_key = dr.region_key
GROUP BY dr.region;


