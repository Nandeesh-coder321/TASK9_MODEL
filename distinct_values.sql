INSERT INTO dim_customer (customer_id, customer_name)
SELECT DISTINCT
    customer_id,
    customer_name
FROM task9_model
WHERE customer_id IS NOT NULL;

INSERT INTO dim_product (product_id, product_name, category)
SELECT DISTINCT
    product_id,
    product_name,
    category
FROM task9_model
WHERE product_id IS NOT NULL;

INSERT INTO dim_region (region)
SELECT DISTINCT
    region
FROM task9_model
WHERE region IS NOT NULL;

SELECT COUNT(*) FROM dim_customer;
SELECT COUNT(*) FROM dim_product;
SELECT COUNT(*) FROM dim_region;



