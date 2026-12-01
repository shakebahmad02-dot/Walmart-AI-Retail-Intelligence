-- Project: Walmart AI-Powered Retail Intelligence
-- Database Constraints and Optimisation

-- 1. Sales Fact Primary Key

ALTER TABLE fact_sales
ADD CONSTRAINT pk_fact_sales
PRIMARY KEY (item_id, store_id, date);

-- 2. Pricing Fact Primary Key

ALTER TABLE fact_prices
ADD CONSTRAINT pk_fact_prices
PRIMARY KEY (store_id, item_id, wm_yr_wk);

-- Sales and product relationship

ALTER TABLE fact_sales
ADD CONSTRAINT fk_sales_product
FOREIGN KEY (item_id)
REFERENCES dim_product(item_id);

-- Sales and store relationship

ALTER TABLE fact_sales
ADD CONSTRAINT fk_sales_store
FOREIGN KEY (store_id)
REFERENCES dim_store(store_id);

-- Sales and date relationship

ALTER TABLE fact_sales
ADD CONSTRAINT fk_sales_date
FOREIGN KEY (date)
REFERENCES dim_date(date);

-- Pricing and product relationship

ALTER TABLE fact_prices
ADD CONSTRAINT fk_prices_product
FOREIGN KEY (item_id)
REFERENCES dim_product(item_id);

-- Pricing and store relationship

ALTER TABLE fact_prices
ADD CONSTRAINT fk_prices_store
FOREIGN KEY (store_id)
REFERENCES dim_store(store_id);

-- Date-based analysis index

CREATE INDEX idx_sales_date
ON fact_sales(date);

-- Store and date analysis index

CREATE INDEX idx_sales_store_date
ON fact_sales(store_id, date);




ANALYZE dim_product;
ANALYZE dim_store;
ANALYZE dim_date;
ANALYZE fact_sales;
ANALYZE fact_prices;



SELECT
    table_name,
    constraint_name,
    constraint_type
FROM information_schema.table_constraints
WHERE table_schema = 'public'
AND constraint_type IN (
    'PRIMARY KEY',
    'FOREIGN KEY'
)
ORDER BY table_name, constraint_type;

