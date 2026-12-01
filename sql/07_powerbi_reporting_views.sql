-- Power BI Reporting Layer
-- Daily retail sales aggregation

CREATE OR REPLACE VIEW vw_powerbi_daily_sales AS

SELECT
    fs.date,
    fs.store_id,
    dp.cat_id AS category,
    dp.dept_id AS department,
    SUM(fs.units_sold) AS total_units_sold,
    SUM(fs.sales_value) AS estimated_revenue

FROM fact_sales fs

JOIN dim_product dp
    ON fs.item_id = dp.item_id

GROUP BY
    fs.date,
    fs.store_id,
    dp.cat_id,
    dp.dept_id;


SELECT *
FROM vw_powerbi_daily_sales
LIMIT 10;

— Validate the reporting view

SELECT
    COUNT(*) AS total_records,
    SUM(total_units_sold) AS total_units,
    ROUND(SUM(estimated_revenue)::numeric, 2)
        AS total_estimated_revenue
FROM vw_powerbi_daily_sales;


-- Materialized view for Power BI performance

CREATE MATERIALIZED VIEW mv_powerbi_daily_sales AS

SELECT *
FROM vw_powerbi_daily_sales;


-- Unique index on aggregated sales

CREATE UNIQUE INDEX idx_mv_daily_sales
ON mv_powerbi_daily_sales
(date, store_id, department);

-- Department dimension for Power BI

CREATE OR REPLACE VIEW vw_dim_department AS

SELECT DISTINCT
    dept_id AS department,
    cat_id AS category
FROM dim_product;

SELECT
    COUNT(*) AS total_records,
    SUM(total_units_sold) AS total_units,
    ROUND(SUM(estimated_revenue)::numeric, 2)
        AS total_estimated_revenue
FROM mv_powerbi_daily_sales;