-- ============================================================
-- WALMART AI RETAIL INTELLIGENCE
-- PostgreSQL Data Import
-- ============================================================
--
-- SETUP INSTRUCTIONS:
-- 1. Download the Walmart M5 dataset from Kaggle.
-- 2. Run the data transformation notebook.
-- 3. Generate the processed CSV files.
-- 4. Replace the absolute file paths in the COPY statements
--    with the corresponding paths on your own system.
-- 5. Ensure PostgreSQL has permission to read these files.
-- 6. Execute this script after 01_create_tables.sql.
--
-- The paths below reflect the original development environment.
-- Update them before running this script on another machine.
--
-- ============================================================
-- Project: Walmart AI-Powered Retail Intelligence

-- 1. Import Product Dimension

COPY dim_product (item_id, dept_id, cat_id)
FROM 'D:/Walmart-AI-Retail-Intelligence/data/processed/dim_product.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

-- 2. Import Store Dimension

COPY dim_store (store_id, state_id)
FROM 'D:/Walmart-AI-Retail-Intelligence/data/processed/dim_store.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

-- 3. Import Date Dimension

COPY dim_date (
    date,
    wm_yr_wk,
    weekday,
    wday,
    month,
    year,
    d,
    event_name_1,
    event_type_1,
    event_name_2,
    event_type_2,
    snap_ca,
    snap_tx,
    snap_wi,
    quarter,
    month_name,
    year_month
)
FROM 'D:/Walmart-AI-Retail-Intelligence/data/processed/dim_date.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

-- Validate Dimension Record Counts

SELECT 'dim_product' AS table_name,
       COUNT(*) AS total_records
FROM dim_product

UNION ALL

SELECT 'dim_store',
       COUNT(*)
FROM dim_store

UNION ALL

SELECT 'dim_date',
       COUNT(*)
FROM dim_date;


-- 4. Import Pricing Fact Table

COPY fact_prices (
    store_id,
    item_id,
    wm_yr_wk,
    sell_price
)
FROM 'D:/Walmart-AI-Retail-Intelligence/data/processed/fact_prices.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);

-- 5. Import Sales Fact Table

COPY fact_sales (
    item_id,
    store_id,
    date,
    units_sold,
    sell_price,
    sales_value
)
FROM 'D:/Walmart-AI-Retail-Intelligence/data/processed/fact_sales.csv'
WITH (
    FORMAT CSV,
    HEADER TRUE,
    DELIMITER ','
);


-- Sales Data Reconciliation

SELECT
    COUNT(*) AS total_records,
    SUM(units_sold) AS total_units_sold,
    COUNT(*) FILTER (
        WHERE sell_price IS NULL
    ) AS missing_prices,
    COUNT(*) FILTER (
        WHERE units_sold > 0
        AND sell_price IS NULL
    ) AS positive_sales_missing_price,
    MIN(date) AS start_date,
    MAX(date) AS end_date
FROM fact_sales;