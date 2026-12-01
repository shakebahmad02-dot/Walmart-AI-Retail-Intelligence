-- Project: Walmart AI-Powered Retail Intelligence
-- SQL Query Performance Optimisation

-- 1. Indexed Query Execution Plan

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    SUM(units_sold) AS total_units,
    SUM(sales_value) AS estimated_revenue
FROM fact_sales
WHERE store_id = 'CA_1'
  AND date BETWEEN '2015-01-01' AND '2015-01-07';

  -- 2. Sequential Scan Performance Test

BEGIN;

SET LOCAL enable_indexscan = OFF;
SET LOCAL enable_indexonlyscan = OFF;
SET LOCAL enable_bitmapscan = OFF;

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    SUM(units_sold) AS total_units,
    SUM(sales_value) AS estimated_revenue
FROM fact_sales
WHERE store_id = 'CA_1'
  AND date BETWEEN '2015-01-01' AND '2015-01-07';

ROLLBACK;