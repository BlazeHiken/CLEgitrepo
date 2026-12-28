-- 9. Order cancellation rate
-- Denominator includes all orders, including orders still in progress.

SELECT
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (WHERE order_status = 'canceled') AS canceled_orders,
    ROUND(
        COUNT(*) FILTER (WHERE order_status = 'canceled')::numeric
        / NULLIF(COUNT(*), 0) * 100,
        2
    ) AS cancellation_rate_percentage
FROM orders;
