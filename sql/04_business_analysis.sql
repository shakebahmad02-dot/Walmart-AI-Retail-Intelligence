-- Project: Walmart AI-Powered Retail Intelligence
-- Advanced SQL Business Analysis

-- 1. Overall Business KPIs

SELECT
    COUNT(*) AS total_sales_records,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(sales_value), 2) AS estimated_revenue,
    COUNT(DISTINCT item_id) AS total_products,
    COUNT(DISTINCT store_id) AS total_stores,
    COUNT(DISTINCT date) AS total_sales_days,
    ROUND(
        SUM(sales_value) /
        NULLIF(SUM(units_sold), 0), 2
    ) AS avg_revenue_per_unit
FROM fact_sales;

-- 2. State-wise Sales Performance

SELECT
    s.state_id,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2)
        AS estimated_revenue,
    ROUND(
        SUM(f.sales_value) * 100.0 /
        NULLIF(SUM(SUM(f.sales_value)) OVER (), 0),
        2
    ) AS revenue_contribution_pct
FROM fact_sales f
JOIN dim_store s
    ON f.store_id = s.store_id
GROUP BY s.state_id
ORDER BY estimated_revenue DESC;

-- 3. Store Performance and Ranking

SELECT
    f.store_id,
    s.state_id,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2)
        AS estimated_revenue,
    DENSE_RANK() OVER (
        ORDER BY SUM(f.sales_value) DESC
    ) AS store_rank
FROM fact_sales f
JOIN dim_store s
    ON f.store_id = s.store_id
GROUP BY f.store_id, s.state_id
ORDER BY store_rank;

-- 4. Category Performance Analysis

SELECT
    p.cat_id AS category,
    COUNT(DISTINCT f.item_id) AS total_products,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2)
        AS estimated_revenue,
    ROUND(
        SUM(f.sales_value) * 100.0 /
        NULLIF(SUM(SUM(f.sales_value)) OVER (), 0),
        2
    ) AS revenue_contribution_pct
FROM fact_sales f
JOIN dim_product p
    ON f.item_id = p.item_id
GROUP BY p.cat_id
ORDER BY estimated_revenue DESC;

-- 5. Department Performance Analysis

SELECT
    p.cat_id AS category,
    p.dept_id AS department,
    COUNT(DISTINCT f.item_id) AS total_products,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2)
        AS estimated_revenue
FROM fact_sales f
JOIN dim_product p
    ON f.item_id = p.item_id
GROUP BY p.cat_id, p.dept_id
ORDER BY estimated_revenue DESC;

-- 6. Annual Sales Performance

SELECT
    d.year,
    COUNT(DISTINCT f.date) AS days_covered,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2) AS estimated_revenue
FROM fact_sales f
JOIN dim_date d
    ON f.date = d.date
GROUP BY d.year
ORDER BY d.year;

-- 7. Monthly Sales Trends

SELECT
    DATE_TRUNC('month', date)::DATE AS sales_month,
    COUNT(DISTINCT date) AS days_covered,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(sales_value), 2) AS estimated_revenue
FROM fact_sales
GROUP BY DATE_TRUNC('month', date)
ORDER BY sales_month;

-- 8. Year-over-Year Growth Analysis

WITH annual_sales AS (
    SELECT
        EXTRACT(YEAR FROM date)::INT AS sales_year,
        SUM(sales_value) AS estimated_revenue
    FROM fact_sales
    WHERE date >= '2012-01-01'
      AND date < '2016-01-01'
    GROUP BY EXTRACT(YEAR FROM date)
),

previous_year AS (
    SELECT
        sales_year,
        estimated_revenue,
        LAG(estimated_revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue
    FROM annual_sales
)

SELECT
    sales_year,
    ROUND(estimated_revenue, 2) AS estimated_revenue,
    ROUND(previous_year_revenue, 2) AS previous_year_revenue,
    ROUND(
        (estimated_revenue - previous_year_revenue)
        * 100.0 /
        NULLIF(previous_year_revenue, 0),
        2
    ) AS yoy_growth_pct
FROM previous_year
ORDER BY sales_year;

-- 9. Month-over-Month Growth Analysis

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', date)::DATE AS sales_month,
        SUM(sales_value) AS estimated_revenue
    FROM fact_sales
    WHERE date >= '2011-02-01'
      AND date < '2016-05-01'
    GROUP BY DATE_TRUNC('month', date)
),

previous_month AS (
    SELECT
        sales_month,
        estimated_revenue,
        LAG(estimated_revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    sales_month,
    ROUND(estimated_revenue, 2) AS estimated_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        (estimated_revenue - previous_month_revenue)
        * 100.0 /
        NULLIF(previous_month_revenue, 0),
        2
    ) AS mom_growth_pct
FROM previous_month
ORDER BY sales_month;

-- 10. Quarterly Sales Performance

SELECT
    d.year,
    d.quarter,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2) AS estimated_revenue
FROM fact_sales f
JOIN dim_date d
    ON f.date = d.date
WHERE f.date >= '2012-01-01'
  AND f.date < '2016-01-01'
GROUP BY d.year, d.quarter
ORDER BY d.year, d.quarter;

-- 11. Day-of-Week Demand Analysis

SELECT
    d.weekday,
    d.wday,
    COUNT(DISTINCT f.date) AS total_days,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(
        SUM(f.units_sold)::NUMERIC /
        COUNT(DISTINCT f.date), 2
    ) AS avg_daily_units,
    ROUND(
        SUM(f.sales_value) /
        COUNT(DISTINCT f.date), 2
    ) AS avg_daily_revenue
FROM fact_sales f
JOIN dim_date d
    ON f.date = d.date
GROUP BY d.weekday, d.wday
ORDER BY avg_daily_units DESC;

-- 12. Three-Month Rolling Average

WITH monthly_sales AS (
    SELECT
        DATE_TRUNC('month', date)::DATE AS sales_month,
        SUM(sales_value) AS estimated_revenue
    FROM fact_sales
    WHERE date >= '2011-02-01'
      AND date < '2016-05-01'
    GROUP BY DATE_TRUNC('month', date)
)

SELECT
    sales_month,
    ROUND(estimated_revenue, 2) AS estimated_revenue,
    CASE
        WHEN COUNT(*) OVER rolling_window = 3
        THEN ROUND(
            AVG(estimated_revenue) OVER rolling_window,
            2
        )
    END AS rolling_3_month_avg
FROM monthly_sales
WINDOW rolling_window AS (
    ORDER BY sales_month
    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
)
ORDER BY sales_month;

-- 13. Top 10 Products by Revenue

SELECT
    f.item_id,
    p.cat_id AS category,
    p.dept_id AS department,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2) AS estimated_revenue
FROM fact_sales f
JOIN dim_product p
    ON f.item_id = p.item_id
GROUP BY f.item_id, p.cat_id, p.dept_id
ORDER BY estimated_revenue DESC NULLS LAST
LIMIT 10;

-- 14. Top 10 Products by Sales Volume

SELECT
    f.item_id,
    p.cat_id AS category,
    SUM(f.units_sold) AS total_units_sold,
    ROUND(SUM(f.sales_value), 2) AS estimated_revenue
FROM fact_sales f
JOIN dim_product p
    ON f.item_id = p.item_id
GROUP BY f.item_id, p.cat_id
ORDER BY total_units_sold DESC
LIMIT 10;

-- 15. Category-wise Product Ranking

WITH product_sales AS (
    SELECT
        f.item_id,
        p.cat_id AS category,
        SUM(f.units_sold) AS total_units_sold,
        SUM(f.sales_value) AS estimated_revenue
    FROM fact_sales f
    JOIN dim_product p
        ON f.item_id = p.item_id
    GROUP BY f.item_id, p.cat_id
),

ranked_products AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY estimated_revenue DESC NULLS LAST,
                     item_id
        ) AS product_rank
    FROM product_sales
)

SELECT *
FROM ranked_products
WHERE product_rank <= 3
ORDER BY category, product_rank;

-- 16. ABC Product Classification

WITH product_revenue AS (
    SELECT
        item_id,
        COALESCE(SUM(sales_value), 0) AS revenue
    FROM fact_sales
    GROUP BY item_id
),

cumulative_sales AS (
    SELECT
        item_id,
        revenue,
        SUM(revenue) OVER () AS total_revenue,
        SUM(revenue) OVER (
            ORDER BY revenue DESC, item_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_revenue
    FROM product_revenue
),

classified_products AS (
    SELECT
        item_id,
        revenue,
        CASE
            WHEN (cumulative_revenue - revenue)
                 * 100.0 / NULLIF(total_revenue, 0) < 80
                THEN 'A'
            WHEN (cumulative_revenue - revenue)
                 * 100.0 / NULLIF(total_revenue, 0) < 95
                THEN 'B'
            ELSE 'C'
        END AS abc_class
    FROM cumulative_sales
)

SELECT
    abc_class,
    COUNT(*) AS product_count,
    ROUND(SUM(revenue), 2) AS estimated_revenue,
    ROUND(
        SUM(revenue) * 100.0 /
        NULLIF(SUM(SUM(revenue)) OVER (), 0),
        2
    ) AS revenue_contribution_pct
FROM classified_products
GROUP BY abc_class
ORDER BY abc_class;

-- 17. Pareto Analysis

WITH product_sales AS (
    SELECT
        item_id,
        COALESCE(SUM(sales_value), 0) AS revenue
    FROM fact_sales
    GROUP BY item_id
),

pareto AS (
    SELECT
        item_id,
        revenue,
        SUM(revenue) OVER (
            ORDER BY revenue DESC, item_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_revenue,
        SUM(revenue) OVER () AS total_revenue
    FROM product_sales
)

SELECT
    COUNT(*) AS total_products,
    COUNT(*) FILTER (
        WHERE (cumulative_revenue - revenue)
              / NULLIF(total_revenue, 0) < 0.80
    ) AS products_generating_80pct_revenue,
    ROUND(
        COUNT(*) FILTER (
            WHERE (cumulative_revenue - revenue)
                  / NULLIF(total_revenue, 0) < 0.80
        ) * 100.0 / COUNT(*),
        2
    ) AS product_percentage
FROM pareto;

-- 18. Product Demand Variability

WITH daily_demand AS (
    SELECT
        item_id,
        date,
        SUM(units_sold) AS daily_units
    FROM fact_sales
    GROUP BY item_id, date
)

SELECT
    item_id,
    ROUND(AVG(daily_units), 2) AS avg_daily_demand,
    ROUND(STDDEV_POP(daily_units), 2) AS demand_stddev,
    ROUND(
        STDDEV_POP(daily_units) /
        NULLIF(AVG(daily_units), 0),
        4
    ) AS coefficient_of_variation
FROM daily_demand
GROUP BY item_id
HAVING AVG(daily_units) > 0
ORDER BY coefficient_of_variation DESC
LIMIT 20;

-- 19. Holiday and Event Impact Analysis

WITH daily_sales AS (
    SELECT
        date,
        SUM(units_sold) AS daily_units,
        SUM(sales_value) AS daily_revenue
    FROM fact_sales
    GROUP BY date
)

SELECT
    CASE
        WHEN d.event_name_1 = 'No Event'
         AND d.event_name_2 = 'No Event'
        THEN 'Regular Day'
        ELSE 'Event Day'
    END AS day_type,
    COUNT(*) AS total_days,
    ROUND(AVG(s.daily_units), 2) AS avg_daily_units,
    ROUND(AVG(s.daily_revenue), 2) AS avg_daily_revenue
FROM daily_sales s
JOIN dim_date d
    ON s.date = d.date
GROUP BY day_type
ORDER BY avg_daily_revenue DESC;

-- 20. Event-wise Sales Performance

WITH daily_sales AS (
    SELECT
        date,
        SUM(units_sold) AS daily_units,
        SUM(sales_value) AS daily_revenue
    FROM fact_sales
    GROUP BY date
)

SELECT
    d.event_name_1 AS event_name,
    d.event_type_1 AS event_type,
    COUNT(*) AS event_days,
    ROUND(AVG(s.daily_units), 2) AS avg_daily_units,
    ROUND(AVG(s.daily_revenue), 2) AS avg_daily_revenue
FROM daily_sales s
JOIN dim_date d
    ON s.date = d.date
WHERE d.event_name_1 <> 'No Event'
GROUP BY d.event_name_1, d.event_type_1
ORDER BY avg_daily_revenue DESC;

-- 21. SNAP Purchasing Pattern Analysis

WITH daily_state_sales AS (
    SELECT
        s.state_id,
        f.date,
        SUM(f.units_sold) AS daily_units,
        SUM(f.sales_value) AS daily_revenue
    FROM fact_sales f
    JOIN dim_store s
        ON f.store_id = s.store_id
    JOIN dim_product p
        ON f.item_id = p.item_id
    WHERE p.cat_id = 'FOODS'
    GROUP BY s.state_id, f.date
),

snap_analysis AS (
    SELECT
        s.*,
        CASE
            WHEN s.state_id = 'CA' THEN d.snap_ca
            WHEN s.state_id = 'TX' THEN d.snap_tx
            WHEN s.state_id = 'WI' THEN d.snap_wi
        END AS snap_status
    FROM daily_state_sales s
    JOIN dim_date d
        ON s.date = d.date
)

SELECT
    state_id,
    CASE
        WHEN snap_status = 1 THEN 'SNAP Day'
        ELSE 'Non-SNAP Day'
    END AS day_type,
    COUNT(*) AS total_days,
    ROUND(AVG(daily_units), 2) AS avg_daily_units,
    ROUND(AVG(daily_revenue), 2) AS avg_daily_revenue
FROM snap_analysis
GROUP BY state_id, snap_status
ORDER BY state_id, snap_status DESC;

-- 22. Product Price Variability

SELECT
    item_id,
    store_id,
    COUNT(*) AS pricing_weeks,
    MIN(sell_price) AS minimum_price,
    MAX(sell_price) AS maximum_price,
    ROUND(AVG(sell_price), 2) AS average_price,
    ROUND(
        (MAX(sell_price) - MIN(sell_price))
        * 100.0 /
        NULLIF(MIN(sell_price), 0),
        2
    ) AS price_variation_pct
FROM fact_prices
GROUP BY item_id, store_id
HAVING COUNT(*) >= 52
ORDER BY price_variation_pct DESC NULLS LAST
LIMIT 20;

-- 23. Price and Demand Correlation

WITH weekly_sales AS (
    SELECT
        f.item_id,
        f.store_id,
        d.wm_yr_wk,
        AVG(f.sell_price) AS weekly_price,
        SUM(f.units_sold) AS weekly_units
    FROM fact_sales f
    JOIN dim_date d
        ON f.date = d.date
    WHERE f.sell_price IS NOT NULL
    GROUP BY
        f.item_id,
        f.store_id,
        d.wm_yr_wk
    HAVING COUNT(*) = 7
)

SELECT
    item_id,
    store_id,
    COUNT(*) AS weeks_observed,
    ROUND(
        CORR(weekly_price, weekly_units)::NUMERIC,
        4
    ) AS price_demand_correlation
FROM weekly_sales
GROUP BY item_id, store_id
HAVING COUNT(*) >= 52
   AND COUNT(DISTINCT weekly_price) > 1
   AND STDDEV_POP(weekly_units) > 0
ORDER BY price_demand_correlation ASC
LIMIT 20;