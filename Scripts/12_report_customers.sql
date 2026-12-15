USE datawarehouse;
GO

WITH customer_metrics AS (
    SELECT
        c.customer_key,
        c.customer_number,
        c.first_name,
        c.last_name,
        c.country,
        c.gender,
        c.birthdate,
        CASE
            WHEN c.birthdate IS NULL THEN NULL
            ELSE DATEDIFF(YEAR, c.birthdate, GETDATE())
                - CASE
                    WHEN DATEADD(
                        YEAR,
                        DATEDIFF(YEAR, c.birthdate, GETDATE()),
                        c.birthdate
                    ) > CAST(GETDATE() AS DATE) THEN 1
                    ELSE 0
                  END
        END AS age,
        COUNT(DISTINCT f.order_number) AS total_orders,
        COALESCE(SUM(f.sales_amount), 0) AS total_sales,
        COALESCE(SUM(f.quantity), 0) AS total_quantity,
        COUNT(DISTINCT f.product_key) AS total_products,
        MIN(f.order_date) AS first_order_date,
        MAX(f.order_date) AS last_order_date,
        DATEDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan_months
    FROM gold.dim_customers AS c
    LEFT JOIN gold.fact_sales AS f
        ON f.customer_key = c.customer_key
        AND f.order_date IS NOT NULL
    GROUP BY
        c.customer_key,
        c.customer_number,
        c.first_name,
        c.last_name,
        c.country,
        c.gender,
        c.birthdate
)
SELECT
    customer_key,
    customer_number,
    CONCAT(first_name, ' ', last_name) AS customer_name,
    country,
    gender,
    age,
    CASE
        WHEN age IS NULL THEN 'Unknown'
        WHEN age < 20 THEN 'Under 20'
        WHEN age < 30 THEN '20-29'
        WHEN age < 40 THEN '30-39'
        WHEN age < 50 THEN '40-49'
        ELSE '50 and above'
    END AS age_group,
    CASE
        WHEN lifespan_months >= 12 AND total_sales > 5000 THEN 'VIP'
        WHEN lifespan_months >= 12 THEN 'Regular'
        ELSE 'New'
    END AS customer_segment,
    first_order_date,
    last_order_date,
    DATEDIFF(MONTH, last_order_date, GETDATE()) AS recency_months,
    total_orders,
    total_sales,
    total_quantity,
    total_products,
    lifespan_months,
    CAST(total_sales AS DECIMAL(18, 2))
        / NULLIF(total_orders, 0) AS average_order_value,
    CASE
        WHEN lifespan_months = 0 THEN total_sales
        ELSE CAST(total_sales AS DECIMAL(18, 2))
            / NULLIF(lifespan_months, 0)
    END AS average_monthly_spend
FROM customer_metrics
ORDER BY total_sales DESC;
