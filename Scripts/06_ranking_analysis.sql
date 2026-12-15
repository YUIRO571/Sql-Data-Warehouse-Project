USE datawarehouse;
GO

WITH product_sales AS (
    SELECT
        p.product_key,
        p.product_name,
        p.category,
        SUM(f.sales_amount) AS total_sales
    FROM gold.dim_products AS p
    JOIN gold.fact_sales AS f
        ON f.product_key = p.product_key
    WHERE f.order_date IS NOT NULL
    GROUP BY p.product_key, p.product_name, p.category
)
SELECT
    product_key,
    product_name,
    category,
    total_sales,
    DENSE_RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM product_sales
ORDER BY sales_rank, product_name;
GO

WITH customer_sales AS (
    SELECT
        c.customer_key,
        c.customer_number,
        CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
        SUM(f.sales_amount) AS total_sales
    FROM gold.dim_customers AS c
    JOIN gold.fact_sales AS f
        ON f.customer_key = c.customer_key
    WHERE f.order_date IS NOT NULL
    GROUP BY c.customer_key, c.customer_number, c.first_name, c.last_name
)
SELECT TOP (10)
    customer_key,
    customer_number,
    customer_name,
    total_sales,
    DENSE_RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
FROM customer_sales
ORDER BY sales_rank, customer_name;
