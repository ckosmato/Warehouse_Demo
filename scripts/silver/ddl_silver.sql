/*
===============================================================================
DDL Script: Create silver Tables
===============================================================================	
Script Purpose:
	This scripts creates tables on the silver schema, dropping existing tables
	if they already exist.
	Run this script to re-define the DDL structure of 'silver' Tables
*/

DROP TABLE IF EXISTS silver.customers,silver.usage,silver.billing,silver.support_tickets CASCADE;

CREATE TABLE silver.customers (
    customer_id VARCHAR(50) PRIMARY KEY, 
    name VARCHAR(50),
    region VARCHAR(50),
    age INT,
    plan_type VARCHAR(50),
    signup_date DATE
);

CREATE TABLE silver.usage (
    customer_id VARCHAR(50) REFERENCES silver.customers(customer_id) ,
    usage_month DATE,
    call_minutes INT,
    data_usage_gb NUMERIC,
    num_sms INT
);

CREATE TABLE silver.billing (
    customer_id VARCHAR(50) REFERENCES silver.customers(customer_id) ,
    invoice_date DATE,
    amount NUMERIC,
    payment_status VARCHAR(50)
);

CREATE TABLE silver.support_tickets (
    customer_id VARCHAR(50) REFERENCES silver.customers(customer_id) ,
    ticket_date DATE,
    issue_type VARCHAR(50),
    resolution_time_hrs INT
);