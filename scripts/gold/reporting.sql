/*
===============================================================================
Reporting Views
===============================================================================	
Script Purpose:
	This script creates views for reporting purposes in the Gold layer of the data warehouse.
	It combines and transforms data from the Silver layer to provide insights and analytics.

*/


CREATE OR REPLACE VIEW gold.report_customers_summary AS
	WITH ticket_counts AS (
	    SELECT
	        s.customer_key,
	        COUNT(DISTINCT s.ticket_date_key) AS support_tickets
	    FROM gold.fact_support s
	    JOIN gold.dim_date d ON s.ticket_date_key = d.date_key
	    GROUP BY s.customer_key
	),
	bill_counts AS (
    SELECT
        b.customer_key,
		COUNT(DISTINCT b.invoice_date_key) AS bills_count,
		SUM(b.amount) AS total_billed,
        SUM(CASE WHEN b.payment_status = 'Unpaid' THEN 1 ELSE 0 END) AS unpaid_bills
    FROM gold.fact_billing b
    GROUP BY b.customer_key
	),
	customer_usage AS (
	SELECT
		customer_key,
		AVG(data_usage_gb) AS average_data_gb,
        SUM(call_minutes) AS total_call_minutes,
        SUM(num_sms) AS total_sms
	FROM gold.fact_usage
    GROUP BY customer_key
)
SELECT
    c.customer_key,
    c.full_name,
	cu.total_call_minutes,
	ROUND(cu.average_data_gb, 2) AS average_data_gb,
	cu.total_sms,
	bc.bills_count,
	bc.total_billed,
	bc.unpaid_bills,
	COALESCE(tc.support_tickets, 0) AS support_tickets
FROM gold.dim_customers c
LEFT JOIN customer_usage cu ON c.customer_key = cu.customer_key
LEFT JOIN bill_counts bc ON c.customer_key = bc.customer_key
LEFT JOIN ticket_counts tc ON c.customer_key = tc.customer_key
ORDER BY c.customer_key;

CREATE OR REPLACE VIEW gold.report_monthly_kpis AS
	SELECT
 		DATE_TRUNC('month', d.full_date)::DATE AS month_year,
	    COUNT(DISTINCT u.customer_key) AS active_users,
	    ROUND(AVG(u.data_usage_gb),2) AS average_data_usage,
	    SUM(b.amount) AS total_revenue
	FROM gold.fact_usage u
	JOIN gold.dim_date d
	ON u.usage_date_key = d.date_key
	JOIN gold.fact_billing b
	ON u.customer_key = b.customer_key
	GROUP BY month_year
	ORDER BY month_year;

CREATE OR REPLACE VIEW gold.report_churn_risk_indicators AS
	WITH ticket_counts AS (
	    SELECT
	        s.customer_key,
	        COUNT(DISTINCT s.ticket_date_key) AS recent_tickets
	    FROM gold.fact_support s
	    JOIN gold.dim_date d ON s.ticket_date_key = d.date_key
	    WHERE d.full_date > CURRENT_DATE - INTERVAL '90 days'
	    GROUP BY s.customer_key
	),
	bill_counts AS (
    SELECT
        b.customer_key,
        SUM(CASE WHEN b.payment_status = 'Unpaid' THEN 1 ELSE 0 END) AS unpaid_bills
    FROM gold.fact_billing b
    GROUP BY b.customer_key
)
	SELECT
	    c.customer_key,
	    c.full_name,
	    c.region,
	    COALESCE(recent_tickets, 0) AS recent_tickets,
		COALESCE(unpaid_bills, 0) AS unpaid_bills
FROM gold.dim_customers c
LEFT JOIN ticket_counts t ON c.customer_key = t.customer_key
LEFT JOIN bill_counts bc ON c.customer_key = bc.customer_key
WHERE recent_tickets > 2 OR unpaid_bills > 1;

CREATE OR REPLACE VIEW gold.report_region_usage_summary AS
WITH customer_usage AS (
	SELECT
		customer_key,
		SUM(data_usage_gb) AS total_data_gb,
        SUM(call_minutes) AS total_call_minutes,
        SUM(num_sms) AS total_sms
	FROM gold.fact_usage
    GROUP BY customer_key
)
SELECT
    c.region,
    COUNT(DISTINCT c.customer_key) AS total_customers,
    MIN(c.age) AS min_age,
    MAX(c.age) AS max_age,
    ROUND(AVG(c.age),1) AS average_age,
    SUM(COALESCE(cu.total_call_minutes,0)) AS total_call_minutes,
    ROUND(AVG(COALESCE(cu.total_call_minutes,0)),2) AS average_call_minutes,
    SUM(COALESCE(cu.total_data_gb,0)) AS total_data_gb,
    ROUND(AVG(COALESCE(cu.total_data_gb,0)),2) AS average_data_gb,
    SUM(COALESCE(cu.total_sms,0)) AS total_sms,
    ROUND(AVG(COALESCE(cu.total_sms,0)),2) AS average_sms
	FROM gold.dim_customers c
	LEFT JOIN customer_usage cu
	ON c.customer_key = cu.customer_key
	GROUP BY c.region;
	