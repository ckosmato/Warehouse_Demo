
CREATE OR REPLACE VIEW gold.customer_summary AS
SELECT
    c.customer_id ,
    c.name AS full_Name,
    c.region,
    c.plan_type AS plan_Type,
    (AVG(u.call_minutes) || 'minutes')::interval AS average_call_time,
    CONCAT(CAST(ROUND(AVG(COALESCE(u.data_usage_gb,0)), 2)AS TEXT), ' gb') AS average_data_usage,
    COUNT(b.invoice_date) AS bills_count,
    SUM(b.amount) AS total_billed,
    SUM(CASE WHEN LOWER(b.payment_status) = 'unpaid' THEN 1 ELSE 0 END) AS unpaid_bills,
    COUNT(s.ticket_date) AS support_tickets
FROM silver.customers c
LEFT JOIN silver.usage u ON c.customer_id = u.customer_id
LEFT JOIN silver.billing b ON c.customer_id = b.customer_id
LEFT JOIN silver.support_tickets s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.name, c.region, c.plan_type
ORDER BY c.customer_id;



CREATE OR REPLACE VIEW gold.monthly_kpis AS
SELECT
    TO_CHAR(u.usage_month, 'FMMonth YYYY') AS month,
    COUNT(DISTINCT u.customer_id) AS active_users,
    CONCAT(CAST(ROUND(AVG(u.data_usage_gb),2)AS TEXT), ' gb') AS average_data_usage,
    SUM(b.amount) AS total_revenue
FROM silver.usage u
JOIN silver.billing b ON u.customer_id = b.customer_id AND DATE_TRUNC('month', u.usage_month) = DATE_TRUNC('month', b.invoice_date)
GROUP BY month
ORDER BY month;


CREATE OR REPLACE VIEW gold.churn_risk_indicators AS
SELECT
    c.customer_id,
    c.name,
    c.region,
    COUNT(s.ticket_date) AS recent_tickets,
    SUM(CASE WHEN LOWER(b.payment_status) = 'unpaid' THEN 1 ELSE 0 END) AS unpaid_bills
FROM silver.customers c
LEFT JOIN silver.support_tickets s ON c.customer_id = s.customer_id
LEFT JOIN silver.billing b ON c.customer_id = b.customer_id
WHERE s.ticket_date > CURRENT_DATE - INTERVAL '90 days'
GROUP BY c.customer_id, c.name, c.region
HAVING COUNT(s.ticket_date) > 2 OR SUM(CASE WHEN LOWER(b.payment_status) = 'unpaid' THEN 1 ELSE 0 END) > 1;