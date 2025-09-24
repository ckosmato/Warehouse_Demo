/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================	
Script Purpose:
	This scripts creates tables on the bronze schema, dropping existing tables
	if they already exist.
	Run this script to re-define the DDL structure of 'bronze' Tables
*/


DROP TABLE IF EXISTS bronze.support_tickets, bronze.billing, bronze.usage, bronze.customers CASCADE;

CREATE TABLE bronze.customers (
    customer_id VARCHAR(50),
    name VARCHAR(50),
    region VARCHAR(50),
    age NUMERIC,
    plan_type VARCHAR(50),
    signup_date DATE
);

CREATE TABLE bronze.usage (
    customer_id VARCHAR(50) ,
    usage_month DATE,
    call_minutes NUMERIC(50),
    data_usage_gb NUMERIC,
    num_sms INT
);

CREATE TABLE bronze.billing (
    customer_id VARCHAR(50) ,
    invoice_date DATE,
    amount NUMERIC,
    payment_status VARCHAR(50)
);

CREATE TABLE bronze.support_tickets (
    customer_id VARCHAR(50) ,
    ticket_date DATE,
    issue_type VARCHAR(50),
    resolution_time_hrs INT
);