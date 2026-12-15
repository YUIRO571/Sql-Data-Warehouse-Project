USE datawarehouse;
GO

WITH customer_metrics AS (
    SELECT
        c.customer_key,
        COUNT(DISTINCT f.order_number) AS total_orders,
        COALESCE(SUM(f.sales_amount), 0) AS total_spending,
        MIN(f.order_date) AS first_order_date,
        MAX(f.order_date) AS last_order_date,
        DATEDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan_months
    FROM gold.dim_customers AS c
    LEFT JOIN gold.fact_sales AS f
        ON f.customer_key = c.customer_key
        AND f.order_date IS NOT NULL
    GROUP BY c.customer_key
),
customer_segments AS (
    SELECT
        customer_key,
        total_orders,
        total_spending,
        lifespan_months,
        CASE
            WHEN lifespan_months >= 12 AND total_spending > 5000 THEN 'VIP'
            WHEN lifespan_months >= 12 THEN 'Regular'
            ELSE 'New'
        END AS customer_segment
    FROM customer_metrics
)
SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    SUM(total_orders) AS total_orders,
    SUM(total_spending) AS total_spending
FROM customer_segments
GROUP BY customer_segment
ORDER BY customer_count DESC;
