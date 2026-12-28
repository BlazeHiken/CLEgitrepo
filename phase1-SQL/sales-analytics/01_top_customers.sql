-- 1. Top 10 customers by spending
-- Revenue = item price only; freight excluded.
-- Customer identity uses customer_unique_id.

WITH customer_spending AS (
    SELECT
        c.customer_unique_id,
        SUM(oi.price) AS total_spent,
        COUNT(DISTINCT o.order_id) AS total_orders
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    customer_unique_id,
    ROUND(total_spent::numeric, 2) AS total_spent,
    total_orders
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 10;
