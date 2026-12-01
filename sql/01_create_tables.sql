-- Database Schema Development

-- 1. Product Dimension

CREATE TABLE dim_product (
    item_id VARCHAR(30) PRIMARY KEY,
    dept_id VARCHAR(30) NOT NULL,
    cat_id VARCHAR(30) NOT NULL
);

-- 2. Store Dimension

CREATE TABLE dim_store (
    store_id VARCHAR(10) PRIMARY KEY,
    state_id VARCHAR(10) NOT NULL
);

-- 3. Date Dimension

CREATE TABLE dim_date (
    date DATE PRIMARY KEY,
    wm_yr_wk INTEGER NOT NULL,
    weekday VARCHAR(15),
    wday SMALLINT,
    month SMALLINT,
    year SMALLINT,
    d VARCHAR(10) UNIQUE NOT NULL,
    event_name_1 VARCHAR(50),
    event_type_1 VARCHAR(30),
    event_name_2 VARCHAR(50),
    event_type_2 VARCHAR(30),
    snap_ca SMALLINT,
    snap_tx SMALLINT,
    snap_wi SMALLINT,
    quarter SMALLINT,
    month_name VARCHAR(15),
    year_month VARCHAR(7)
);

-- 4. Sales Fact Table

CREATE TABLE fact_sales (
    item_id VARCHAR(30) NOT NULL,
    store_id VARCHAR(10) NOT NULL,
    date DATE NOT NULL,
    units_sold SMALLINT NOT NULL
        CHECK (units_sold >= 0),
    sell_price NUMERIC(10, 2),
    sales_value NUMERIC(14, 2)
);

-- 5. Pricing Fact Table

CREATE TABLE fact_prices (
    store_id VARCHAR(10) NOT NULL,
    item_id VARCHAR(30) NOT NULL,
    wm_yr_wk INTEGER NOT NULL,
    sell_price NUMERIC(10, 2) NOT NULL
);

-- verify all 5 table 

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;