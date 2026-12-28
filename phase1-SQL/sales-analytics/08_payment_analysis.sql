-- 8. Payment method analysis
-- An order may have multiple payment records or payment types,
-- so order counts across payment types can overlap.

SELECT
    op.payment_type,
    COUNT(DISTINCT op.order_id) AS total_orders,
    ROUND(SUM(op.payment_value)::numeric, 2) AS total_payment_value,
    ROUND(AVG(op.payment_value)::numeric, 2) AS average_payment_record_value
FROM order_payments op
JOIN orders o
    ON op.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY op.payment_type
ORDER BY total_payment_value DESC;
