/*
===============================================================================
Quality Checks for Gold Layer
===============================================================================
Script Purpose:
    This script performs various quality checks on the gold layer tables to ensure data integrity and consistency.
    It checks data validity across all gold tables.
===============================================================================
*/

SELECT * FROM gold.customer_summary;

SELECT * FROM gold.monthly_kpis;

SELECT * FROM gold.churn_risk_indicators;

SELECT * FROM gold.dim_customers;

SELECT * FROM gold.dim_date;

SELECT * FROM gold.fact_usage;

SELECT
c.customer_id,
d.full_date,
d.month_name,
d.month_number,
d.year,
u.call_minutes,
u.data_usage_gb,
u.num_sms
FROM gold.fact_usage u
JOIN gold.dim_customers c
ON u.customer_key = c.customer_key
JOIN gold.dim_date d
ON u.usage_date_key = d.date_key;

SELECT
c.customer_id,
d.full_date,
b.amount,
b.payment_status
FROM gold.fact_billing b
JOIN gold.dim_customers c
ON b.customer_key = c.customer_key
JOIN gold.dim_date d
ON b.invoice_date_key = d.date_key;

SELECT
c.customer_id,
d.full_date,
s.issue_type,
s.resolution_time_hours
FROM gold.fact_support s
JOIN gold.dim_customers c
ON s.customer_key = c.customer_key
JOIN gold.dim_date d
ON s.ticket_date_key = d.date_key;

SELECT 
customer_key,
COUNT(issue_type) AS counter
FROM gold.fact_support
GROUP BY customer_key
ORDER BY customer_key;


SELECT
customer_key,
SUM(CASE WHEN payment_status = 'Unpaid' THEN 1 ELSE 0 END)
FROM gold.fact_billing
GROUP BY customer_key
ORDER BY customer_key;

