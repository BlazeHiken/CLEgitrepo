-- 6. Average order value (AOV)
-- AOV = total delivered-order item revenue / number of delivered orders.
-- Freight excluded.

WITH order_revenue AS (
    SELECT
        o.order_id,
        SUM(oi.price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
)
SELECT
    COUNT(*) AS total_orders,
    ROUND(SUM(order_total)::numeric, 2) AS total_revenue,
    ROUND(AVG(order_total)::numeric, 2) AS average_order_value
FROM order_revenue;
