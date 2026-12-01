-- Project: Walmart AI-Powered Retail Intelligence
-- Excel Reporting

-- 1. Monthly Sales Reporting Dataset

SELECT
    d.year,
    d.month,
    d.month_name,
    d.quarter,
    d.year_month,
    s.state_id,
    f.store_id,
    p.cat_id AS category,
    p.dept_id AS department,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2) AS estimated_revenue
FROM fact_sales f
JOIN dim_date d
    ON f.date = d.date
JOIN dim_store s
    ON f.store_id = s.store_id
JOIN dim_product p
    ON f.item_id = p.item_id
GROUP BY
    d.year,
    d.month,
    d.month_name,
    d.quarter,
    d.year_month,
    s.state_id,
    f.store_id,
    p.cat_id,
    p.dept_id
ORDER BY
    d.year,
    d.month,
    f.store_id,
    p.dept_id;

    