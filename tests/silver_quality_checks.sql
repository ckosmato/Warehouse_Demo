SELECT id,
COUNT(*) AS countnb
FROM silver.customers
GROUP BY id
HAVING COUNT(*) > 1 OR id IS NULL;

SELECT 
full_name,
region
FROM silver.customers
WHERE TRIM(full_name) != full_name OR TRIM(region) != region;

SELECT age
FROM silver.customers
WHERE age > 80 AND age < 18;

SELECT DISTINCT plan_type_flag
FROM silver.customers
WHERE plan_type_flag NOT IN (0, 1);

SELECT
  customer_id,
  usage_month,
  call_time,
  data_usage_gb,
  sms_number,
  COUNT(*)
FROM silver.usage
GROUP BY customer_id, usage_month,call_time,data_usage_gb,sms_number
HAVING COUNT(*) > 1 OR customer_id IS NULL OR usage_month IS NULL OR call_time IS NULL OR data_usage_gb IS NULL OR sms_number IS NULL;

SELECT DISTINCT issue_type_flag
FROM silver.support_tickets
WHERE issue_type_flag NOT IN (0, 1, 2, 3);

SELECT 
customer_id,
ticket_date,
issue_type_flag,
resolution_time_hours,
COUNT(*) AS cnt
FROM silver.support_tickets
GROUP BY customer_id, ticket_date, issue_type_flag, resolution_time_hours
HAVING COUNT(*) > 1 OR customer_id IS NULL OR ticket_date IS NULL OR issue_type_flag IS NULL OR resolution_time_hours IS NULL;
