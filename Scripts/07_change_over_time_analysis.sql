USE datawarehouse;
GO

WITH monthly_sales AS (
    SELECT
        DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1) AS month_start,
        SUM(sales_amount) AS total_sales,
        COUNT(DISTINCT order_number) AS total_orders,
        COUNT(DISTINCT customer_key) AS active_customers
    FROM gold.fact_sales
    WHERE order_date IS NOT NULL
    GROUP BY DATEFROMPARTS(YEAR(order_date), MONTH(order_date), 1)
),
month_comparison AS (
    SELECT
        month_start,
        total_sales,
        total_orders,
        active_customers,
        LAG(total_sales) OVER (ORDER BY month_start) AS previous_period_sales
    FROM monthly_sales
)
SELECT
    month_start,
    total_sales,
    total_orders,
    active_customers,
    previous_period_sales,
    CAST(
        100.0 * (total_sales - previous_period_sales)
        / NULLIF(previous_period_sales, 0)
        AS DECIMAL(10, 2)
    ) AS sales_change_percent
FROM month_comparison
ORDER BY month_start;
