-- 3. Year-over-year sales growth
-- Compares delivered-order item revenue with the previous calendar year.

WITH yearly_sales AS (
    SELECT
        EXTRACT(YEAR FROM o.order_purchase_timestamp) AS sales_year,
        SUM(oi.price) AS revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY EXTRACT(YEAR FROM o.order_purchase_timestamp)
),
sales_with_previous_year AS (
    SELECT
        sales_year,
        revenue,
        LAG(revenue) OVER (ORDER BY sales_year) AS previous_year_revenue
    FROM yearly_sales
)
SELECT
    sales_year,
    ROUND(revenue::numeric, 2) AS current_revenue,
    ROUND(previous_year_revenue::numeric, 2) AS previous_revenue,
    ROUND(
        (
            (revenue - previous_year_revenue)
            / NULLIF(previous_year_revenue, 0) * 100
        )::numeric,
        2
    ) AS yoy_growth_percentage
FROM sales_with_previous_year
ORDER BY sales_year;
