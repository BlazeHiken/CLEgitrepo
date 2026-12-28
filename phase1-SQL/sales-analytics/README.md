# Sales Analytics — SQL Report

Database: `olist_ecommerce`
SQL dialect: PostgreSQL
Dataset: Olist Brazilian E-Commerce

## Metric definitions
- Sales revenue is the sum of `order_items.price`; freight is excluded.
- Completed sales use orders with `order_status = 'delivered'`.
- Customer identity uses `customer_unique_id`.
- Repeat purchasers have at least two delivered orders.
- Cohort month is the month of a customer's first delivered order.
- Cohort retention counts customers with a delivered order in each cohort-relative month.

## Query files
1. `01_top_customers.sql` — Top 10 customers by spending
2. `02_monthly_sales.sql` — Monthly sales and order trends
3. `03_yoy_growth.sql` — Year-over-year revenue growth
4. `04_product_categories.sql` — Best-performing product categories
5. `05_top_sellers.sql` — Top-performing sellers
6. `06_average_order_value.sql` — Average order value
7. `07_repeat_purchase_rate.sql` — Repeat purchase rate
8. `08_payment_analysis.sql` — Payment method analysis
9. `09_cancellation_rate.sql` — Order cancellation rate
10. `10_cohort_retention.sql` — Monthly cohort retention

Run each file against the `olist_ecommerce` database in PostgreSQL.
