USE datawarehouse;
GO

WITH yearly_product_sales AS (
    SELECT
        p.product_key,
        p.product_name,
        YEAR(f.order_date) AS sales_year,
        SUM(f.sales_amount) AS annual_sales
    FROM gold.dim_products AS p
    JOIN gold.fact_sales AS f
        ON f.product_key = p.product_key
    WHERE f.order_date IS NOT NULL
    GROUP BY p.product_key, p.product_name, YEAR(f.order_date)
),
year_comparison AS (
    SELECT
        product_key,
        product_name,
        sales_year,
        annual_sales,
        LAG(annual_sales) OVER (
            PARTITION BY product_key
            ORDER BY sales_year
        ) AS previous_available_year_sales
    FROM yearly_product_sales
)
SELECT
    product_key,
    product_name,
    sales_year,
    annual_sales,
    previous_available_year_sales,
    annual_sales - previous_available_year_sales AS sales_change,
    CAST(
        100.0 * (annual_sales - previous_available_year_sales)
        / NULLIF(previous_available_year_sales, 0)
        AS DECIMAL(10, 2)
    ) AS sales_change_percent
FROM year_comparison
ORDER BY product_name, sales_year;
