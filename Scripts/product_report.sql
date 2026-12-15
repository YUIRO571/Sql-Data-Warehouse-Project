USE datawarehouse;
GO

CREATE OR ALTER VIEW gold.product_report
AS
WITH product_aggregation AS (
    SELECT
        p.product_key,
        p.product_name,
        p.category,
        p.subcategory,
        p.cost,
        COUNT(DISTINCT f.order_number) AS total_orders,
        COALESCE(SUM(f.sales_amount), 0) AS total_sales,
        COALESCE(SUM(f.quantity), 0) AS total_quantity,
        COUNT(DISTINCT f.customer_key) AS total_customers,
        MIN(f.order_date) AS first_sale_date,
        MAX(f.order_date) AS last_sale_date,
        DATEDIFF(MONTH, MIN(f.order_date), MAX(f.order_date)) AS lifespan_months,
        CAST(COALESCE(SUM(f.sales_amount), 0) AS DECIMAL(18, 2))
            / NULLIF(SUM(f.quantity), 0) AS avg_selling_price
    FROM gold.dim_products AS p
    LEFT JOIN gold.fact_sales AS f
        ON f.product_key = p.product_key
        AND f.order_date IS NOT NULL
    GROUP BY
        p.product_key,
        p.product_name,
        p.category,
        p.subcategory,
        p.cost
)
SELECT
    product_key,
    product_name,
    category,
    subcategory,
    cost,
    first_sale_date,
    last_sale_date,
    DATEDIFF(MONTH, last_sale_date, GETDATE()) AS recency_months,
    CASE
        WHEN total_sales >= 50000 THEN 'HIGH'
        WHEN total_sales >= 10000 THEN 'MID'
        ELSE 'LOW'
    END AS product_segment,
    lifespan_months,
    total_orders,
    total_sales,
    total_quantity,
    total_customers,
    avg_selling_price,
    CAST(total_sales AS DECIMAL(18, 2))
        / NULLIF(total_orders, 0) AS avg_order_revenue,
    CASE
        WHEN lifespan_months = 0 THEN total_sales
        ELSE CAST(total_sales AS DECIMAL(18, 2))
            / NULLIF(lifespan_months, 0)
    END AS avg_monthly_revenue
FROM product_aggregation;
GO
