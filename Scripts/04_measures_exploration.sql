USE datawarehouse;
GO

SELECT
    COUNT_BIG(*) AS sales_line_count,
    COUNT(DISTINCT order_number) AS order_count,
    COUNT(DISTINCT customer_key) AS customer_count,
    COUNT(DISTINCT product_key) AS product_count,
    SUM(sales_amount) AS total_sales,
    AVG(CAST(sales_amount AS DECIMAL(18, 2))) AS average_sales_per_line,
    SUM(quantity) AS total_quantity,
    AVG(CAST(quantity AS DECIMAL(18, 2))) AS average_quantity_per_line,
    MIN(unit_price) AS lowest_unit_price,
    MAX(unit_price) AS highest_unit_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL;
