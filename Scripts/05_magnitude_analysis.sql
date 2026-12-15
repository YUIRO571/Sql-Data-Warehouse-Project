USE datawarehouse;
GO

SELECT
    p.category,
    p.subcategory,
    COUNT(DISTINCT f.order_number) AS total_orders,
    SUM(f.quantity) AS total_quantity,
    COALESCE(SUM(f.sales_amount), 0) AS total_sales
FROM gold.dim_products AS p
LEFT JOIN gold.fact_sales AS f
    ON f.product_key = p.product_key
    AND f.order_date IS NOT NULL
GROUP BY p.category, p.subcategory
ORDER BY total_sales DESC;

SELECT
    c.country,
    COUNT(DISTINCT c.customer_key) AS customer_count,
    COUNT(DISTINCT f.order_number) AS total_orders,
    COALESCE(SUM(f.sales_amount), 0) AS total_sales
FROM gold.dim_customers AS c
LEFT JOIN gold.fact_sales AS f
    ON f.customer_key = c.customer_key
    AND f.order_date IS NOT NULL
GROUP BY c.country
ORDER BY total_sales DESC;
