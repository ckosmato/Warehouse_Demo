CREATE OR REPLACE PROCEDURE silver.load_silver()
LANGUAGE plpgsql
AS $$
BEGIN

	TRUNCATE TABLE silver.customers CASCADE;

	INSERT INTO silver.customers (
	id,
	full_name,
	region,
	age,
	plan_type_flag,
	signup_date
	)
	SELECT
	customer_id AS id,
	TRIM(name) AS fullname,
	CONCAT(
		TRIM(UPPER(SUBSTRING(region, 1, 1))),
		TRIM(LOWER(SUBSTRING(region, 2, LENGTH(region))))
	) AS region,
	CAST(age AS INTEGER) AS age,
	CASE WHEN UPPER(TRIM(plan_type)) = 'PREPAID' THEN 0
		WHEN UPPER(TRIM(plan_type)) = 'POSTPAID' THEN 1
		ELSE NULL
	END AS plan_type_flag,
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
	call_time,
	data_usage_gb,
	sms_number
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
	payment_status_flag
	)
	SELECT
	customer_id,
	invoice_date,
	amount,
	CASE WHEN UPPER(TRIM(payment_status)) = 'UNPAID' THEN 0
		WHEN UPPER(TRIM(payment_status)) = 'PAID' THEN 1
		ELSE NULL
	END AS payment_status_flag
	FROM bronze.billing;


	INSERT INTO silver.support_tickets (
	customer_id,
	ticket_date,
	issue_type_flag,
	resolution_time_hours
	)
	SELECT
	customer_id,
	ticket_date,
	CASE WHEN UPPER(TRIM(issue_type)) = 'OTHER' THEN 0
		WHEN UPPER(TRIM(issue_type)) = 'APP' THEN 1
		WHEN UPPER(TRIM(issue_type)) = 'BILLING' THEN 2
		WHEN UPPER(TRIM(issue_type)) = 'NETWORK' THEN 3
		ELSE NULL
	END AS issue_type_flag,
	resolution_time_hrs
	FROM (
		SELECT
		*,
		ROW_NUMBER() OVER (PARTITION BY customer_id, ticket_date, issue_type, resolution_time_hrs ORDER BY ticket_date DESC) AS flag_last
		FROM bronze.support_tickets
		WHERE customer_id IS NOT NULL
		)t WHERE flag_last = 1;
END;
$$;