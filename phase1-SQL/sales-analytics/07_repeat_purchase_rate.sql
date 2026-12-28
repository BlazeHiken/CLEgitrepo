-- 7. Repeat purchase rate
-- Percentage of unique customers with at least two delivered orders.

WITH customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE total_orders >= 2) AS repeat_customers,
    ROUND(
        COUNT(*) FILTER (WHERE total_orders >= 2)::numeric
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS repeat_purchase_rate_percentage
FROM customer_orders;
