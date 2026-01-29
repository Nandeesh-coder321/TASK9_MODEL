SELECT
    SUM(fs.sales)   AS total_sales,
    SUM(fs.profit)  AS total_profit,
    SUM(fs.quantity) AS total_quantity
FROM fact_sales fs;

SELECT
    dr.region,
    ROUND(SUM(fs.sales), 2)  AS total_sales,
    ROUND(SUM(fs.profit), 2) AS total_profit
FROM fact_sales fs
JOIN dim_region dr
    ON fs.region_key = dr.region_key
GROUP BY dr.region
ORDER BY total_sales DESC;

SELECT
    dp.product_name,
    ROUND(SUM(fs.sales), 2) AS total_sales
FROM fact_sales fs
JOIN dim_product dp
    ON fs.product_key = dp.product_key
GROUP BY dp.product_name
ORDER BY total_sales DESC
LIMIT 10;

