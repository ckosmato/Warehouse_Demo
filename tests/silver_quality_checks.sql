/*
===============================================================================
Quality Checks for Silver Layer
===============================================================================
Script Purpose:
    This script performs various quality checks on the silver layer tables to ensure data integrity and consistency.
    It checks for null values, duplicates, and data validity across all silver tables.
===============================================================================
*/
SELECT customer_id,
COUNT(*) AS countnb
FROM silver.customers
GROUP BY customer_id
HAVING COUNT(*) > 1 OR customer_id IS NULL;

SELECT 
name,
region
FROM silver.customers
WHERE TRIM(full_name) != full_name OR TRIM(region) != region;

SELECT customer_id, age
FROM silver.customers
WHERE age > 80 AND age < 18 OR age IS NULL;

SELECT DISTINCT plan_type
FROM silver.customers;

SELECT
  customer_id,
  usage_month,
  call_minutes,
  data_usage_gb,
  num_sms,
  COUNT(*)
FROM silver.usage
GROUP BY customer_id, usage_month, call_minutes, data_usage_gb,num_sms
HAVING COUNT(*) > 1 OR customer_id IS NULL OR usage_month IS NULL OR call_minutes IS NULL OR data_usage_gb IS NULL OR num_sms IS NULL;

SELECT DISTINCT issue_type
FROM silver.support_tickets;

SELECT 
customer_id,
ticket_date,
issue_type,
resolution_time_hours,
COUNT(*) AS cnt
FROM silver.support_tickets
GROUP BY customer_id, ticket_date, issue_type, resolution_time_hours
HAVING COUNT(*) > 1 OR customer_id IS NULL OR ticket_date IS NULL OR issue_type IS NULL OR resolution_time_hours IS NULL;
