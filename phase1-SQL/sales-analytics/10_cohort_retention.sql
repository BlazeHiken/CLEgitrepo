-- 10. Monthly cohort retention
-- Cohort month = month of each customer's first delivered order.
-- Retention counts customers with a delivered order in each later month.
-- Month 0 is the original cohort and should be 100%.

WITH customer_monthly_orders AS (
    SELECT DISTINCT
        c.customer_unique_id,
        DATE_TRUNC('month', o.order_purchase_timestamp) AS order_month
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
),
customer_cohorts AS (
    SELECT
        customer_unique_id,
        MIN(order_month) AS cohort_month
    FROM customer_monthly_orders
    GROUP BY customer_unique_id
),
cohort_activity AS (
    SELECT
        cm.customer_unique_id,
        cc.cohort_month,
        cm.order_month,
        (
            EXTRACT(YEAR FROM cm.order_month)
            - EXTRACT(YEAR FROM cc.cohort_month)
        ) * 12
        + (
            EXTRACT(MONTH FROM cm.order_month)
            - EXTRACT(MONTH FROM cc.cohort_month)
        ) AS months_since_first_order
    FROM customer_monthly_orders cm
    JOIN customer_cohorts cc
        ON cm.customer_unique_id = cc.customer_unique_id
),
cohort_sizes AS (
    SELECT
        cohort_month,
        COUNT(*) AS cohort_size
    FROM customer_cohorts
    GROUP BY cohort_month
),
retention AS (
    SELECT
        cohort_month,
        months_since_first_order,
        COUNT(DISTINCT customer_unique_id) AS active_customers
    FROM cohort_activity
    GROUP BY cohort_month, months_since_first_order
)
SELECT
    r.cohort_month,
    r.months_since_first_order,
    cs.cohort_size,
    r.active_customers,
    ROUND(
        r.active_customers::numeric / NULLIF(cs.cohort_size, 0) * 100,
        2
    ) AS retention_percentage
FROM retention r
JOIN cohort_sizes cs
    ON r.cohort_month = cs.cohort_month
ORDER BY r.cohort_month, r.months_since_first_order;
