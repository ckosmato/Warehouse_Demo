/*
================================================================================
DDL Script: Create Gold Views
================================================================================
Script Purpose:
  This script creates views and tables for the Gold layer in the data warehouse.
  The Gold layer represents the final dimension and fact tables (Star Schema)

  Each view and table performs transformation and combines data from the Silver layer
  to produce a clean, enriched, and business-ready dataset.

Usage:
  - These views can be quaried directy for analytics and reporting.
================================================================================
*/

CREATE TABLE gold.dim_customers AS
SELECT
	ROW_NUMBER() OVER (ORDER BY customer_id) AS customer_key,
	c.customer_id ,
	c.name AS full_name,
	c.age,
	c.region,
	c.plan_type,
	c.signup_date
FROM silver.customers as c;

CREATE TABLE gold.dim_date AS
SELECT
    ROW_NUMBER() OVER (ORDER BY full_date) AS date_key,
    full_date
FROM (
    SELECT signup_date AS full_date FROM silver.customers
    UNION
    SELECT usage_month AS full_date FROM silver.usage
    UNION
    SELECT invoice_date AS full_date FROM silver.billing
    UNION
    SELECT ticket_date AS full_date FROM silver.support_tickets
) AS all_dates;

CREATE OR REPLACE VIEW gold.fact_billing AS 
SELECT
	c.customer_key,
	d.date_key AS invoice_date_key,
	b.amount,
	b.payment_status
FROM silver.billing b
JOIN gold.dim_customers c
ON b.customer_id = c.customer_id
JOIN gold.dim_date d
ON b.invoice_date = d.full_date;

CREATE OR REPLACE VIEW gold.fact_usage AS
SELECT
	c.customer_key,
	d.date_key AS usage_date_key,
	u.call_minutes,
	ROUND(COALESCE(u.data_usage_gb,0),2) AS  data_usage_gb,
	u.num_sms
FROM silver.usage u
JOIN gold.dim_customers c
ON u.customer_id = c.customer_id
JOIN gold.dim_date d
ON u.usage_month = d.full_date;

CREATE OR REPLACE VIEW gold.fact_support AS
SELECT
	c.customer_key,
	d.date_key AS ticket_date_key,
	s.issue_type,
	s.resolution_time_hrs AS resolution_time_hours
FROM silver.support_tickets s
JOIN gold.dim_customers c
ON s.customer_id = c.customer_id
JOIN gold.dim_date d
ON s.ticket_date = d.full_date;
