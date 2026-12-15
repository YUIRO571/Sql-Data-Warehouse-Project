USE datawarehouse;
GO

SELECT TOP (10) *
FROM gold.dim_customers
ORDER BY customer_key;

SELECT TOP (10) *
FROM gold.dim_products
ORDER BY product_key;

SELECT
    category,
    subcategory,
    COUNT(*) AS product_count,
    MIN(cost) AS lowest_cost,
    MAX(cost) AS highest_cost
FROM gold.dim_products
GROUP BY category, subcategory
ORDER BY category, subcategory;
