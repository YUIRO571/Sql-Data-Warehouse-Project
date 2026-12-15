USE datawarehouse;
GO

WITH category_sales AS (
    SELECT
        p.category,
        COALESCE(SUM(f.sales_amount), 0) AS total_sales
    FROM gold.dim_products AS p
    LEFT JOIN gold.fact_sales AS f
        ON f.product_key = p.product_key
        AND f.order_date IS NOT NULL
    GROUP BY p.category
)
SELECT
    category,
    total_sales,
    CAST(
        100.0 * total_sales / NULLIF(SUM(total_sales) OVER (), 0)
        AS DECIMAL(10, 2)
    ) AS sales_share_percent
FROM category_sales
ORDER BY sales_share_percent DESC;
