CREATE INDEX idx_fact_customer ON fact_sales(customer_key);
CREATE INDEX idx_fact_product ON fact_sales(product_key);
CREATE INDEX idx_fact_region ON fact_sales(region_key);

CREATE INDEX idx_dim_customer_id ON dim_customer(customer_id);
CREATE INDEX idx_dim_product_id ON dim_product(product_id);
CREATE INDEX idx_dim_region_name ON dim_region(region);

SHOW INDEX FROM fact_sales;
SHOW INDEX FROM dim_customer;
SHOW INDEX FROM dim_product;
SHOW INDEX FROM dim_region;



