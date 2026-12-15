USE datawarehouse;
GO

-- Run Scripts/product_report.sql first to create this report view.
SELECT
    product_key,
    product_name,
    category,
    subcategory,
    cost,
    first_sale_date,
    last_sale_date,
    recency_months,
    product_segment,
    lifespan_months,
    total_orders,
    total_sales,
    total_quantity,
    total_customers,
    avg_selling_price,
    avg_order_revenue,
    avg_monthly_revenue
FROM gold.product_report
ORDER BY total_sales DESC;
