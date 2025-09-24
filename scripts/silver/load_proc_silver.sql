/*
===============================================================================
Stored Procedure: Load Silver Layer (Bronze -> Silver)
===============================================================================	
Script Purpose:
	This stored procedure perform the ETL (Extract, Transform, Load) process to
  populate the 'silver' schema tables from the 'bronze' schema.
It performs the following actions:
	- Truncates the silver tables before.
	- Inserts transformed and cleansed data from Bronze into Silver tables.

Parameters:
	None.
	This procedure does not accept any parameters or return any values.

	Usage Example:
		EXEC silver.load_bronze;
===============================================================================
*/

CREATE OR REPLACE PROCEDURE silver.load_silver()
LANGUAGE plpgsql
AS $$
BEGIN

	TRUNCATE TABLE silver.customers CASCADE;

	INSERT INTO silver.customers (
	customer_id,
	name,
	region,
	age,
	plan_type,
	signup_date
	)
	SELECT
	customer_id,
	TRIM(name) AS name,
	INITCAP(TRIM(region)) AS region,
	CAST(age AS INTEGER) AS age,
	INITCAP(TRIM(plan_type)) AS plan_type,
	signup_date
	FROM (
		SELECT
		*,
		ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY signup_date DESC) AS flag_last
		FROM bronze.customers
		WHERE customer_id IS NOT NULL
		)t WHERE flag_last = 1;



	INSERT INTO silver.usage (
	customer_id,
	usage_month,
	call_minutes,
	data_usage_gb,
	num_sms
	)
	SELECT
	customer_id,
	usage_month,
	call_minutes,
	data_usage_gb,
	num_sms
	FROM bronze.usage;


	INSERT INTO silver.billing (
	customer_id,
	invoice_date,
	amount,
	payment_status
	)
	SELECT
	customer_id,
	invoice_date,
	amount,
	INITCAP(TRIM(payment_status)) AS region
	FROM bronze.billing;


	INSERT INTO silver.support_tickets (
	customer_id,
	ticket_date,
	issue_type,
	resolution_time_hrs
	)
	SELECT
	customer_id,
	ticket_date,
	INITCAP(TRIM(issue_type)) AS issue_type,
	resolution_time_hrs
	FROM (
		SELECT
		*,
		ROW_NUMBER() OVER (PARTITION BY customer_id, ticket_date, issue_type, resolution_time_hrs ORDER BY ticket_date DESC) AS flag_last
		FROM bronze.support_tickets
		WHERE customer_id IS NOT NULL
		)t WHERE flag_last = 1 AND resolution_time_hrs IS NOT NULL;
END;
$$;