DROP TABLE IF EXISTS silver.customers,silver.usage,silver.billing,silver.support_tickets CASCADE;
CREATE TABLE silver.customers (
    id VARCHAR(50) PRIMARY KEY, 
    full_name VARCHAR(50),
    region VARCHAR(50),
    age INT,
    plan_type VARCHAR(50),
    signup_date DATE
);

CREATE TABLE silver.usage (
    customer_id VARCHAR(50) REFERENCES silver.customers(id) ,
    usage_month DATE,
    call_time INT,
    data_usage_gb NUMERIC,
    sms_number INT
);

CREATE TABLE silver.billing (
    customer_id VARCHAR(50) REFERENCES silver.customers(id) ,
    invoice_date DATE,
    amount NUMERIC,
    payment_status VARCHAR(50)
);

CREATE TABLE silver.support_tickets (
    customer_id VARCHAR(50) REFERENCES silver.customers(id) ,
    ticket_date DATE,
    issue_type VARCHAR(50),
    resolution_time_hours INT
);