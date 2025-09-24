/*
===============================================================================
Quality Checks for Bronze Layer
===============================================================================
Script Purpose:
    This script performs various quality checks on the bronze layer tables to ensure data integrity and consistency.
    It checks for null values, duplicates, and data validity across all bronze tables.
===============================================================================
*/
SELECT * FROM bronze.customers
WHERE customer_id  IS NULL OR name IS NULL OR region IS NULL OR plan_type IS NULL OR age IS NULL OR signup_date IS NULL;

SELECT customer_id,
COUNT(*) AS count
FROM bronze.customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
name,
region,
plan_type
FROM bronze.customers
WHERE TRIM(name) != name OR TRIM(region) != region OR TRIM(plan_type) != plan_type;

SELECT region,
       COUNT(*) AS cnt
FROM bronze.customers
GROUP BY region
ORDER BY region;


SELECT
customer_id,
invoice_date,
amount,
payment_status,
COUNT(*) AS cnt
FROM bronze.billing
GROUP BY customer_id, invoice_date, amount, payment_status
HAVING COUNT(*) > 1 OR customer_id IS NULL OR invoice_date IS NULL OR amount IS NULL OR payment_status IS NULL;

SELECT 
customer_id,
usage_month,
call_minutes,
data_usage_gb,
num_sms,
COUNT(*) AS cnt
FROM bronze.usage
GROUP BY customer_id, usage_month, call_minutes, data_usage_gb, num_sms
HAVING COUNT(*) > 1 OR customer_id IS NULL OR usage_month IS NULL OR call_minutes IS NULL OR data_usage_gb IS NULL OR num_sms IS NULL;

SELECT
call_minutes,
data_usage_gb,
num_sms
FROM bronze.usage
WHERE call_minutes < 0 OR data_usage_gb < 0 OR num_sms < 0;

SELECT 
customer_id,
ticket_date,
issue_type,
resolution_time_hrs,
COUNT(*) AS cnt
FROM bronze.support_tickets
GROUP BY customer_id, ticket_date, issue_type, resolution_time_hrs
HAVING COUNT(*) > 1 OR customer_id IS NULL OR ticket_date IS NULL OR issue_type IS NULL OR resolution_time_hrs IS NULL;

SELECT DISTINCT issue_type
FROM bronze.support_tickets;

SELECT resolution_time_hrs
FROM bronze.support_tickets
WHERE resolution_time_hrs < 0;