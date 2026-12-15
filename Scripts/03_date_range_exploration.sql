USE datawarehouse;
GO

SELECT
    'gold.fact_sales.order_date' AS date_source,
    MIN(order_date) AS first_date,
    MAX(order_date) AS last_date,
    COUNT_BIG(*) AS row_count,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS null_date_rows
FROM gold.fact_sales

UNION ALL

SELECT
    'gold.dim_products.start_date',
    MIN(start_date),
    MAX(start_date),
    COUNT_BIG(*),
    SUM(CASE WHEN start_date IS NULL THEN 1 ELSE 0 END)
FROM gold.dim_products;
