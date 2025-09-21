CREATE OR REPLACE PROCEDURE bronze.load_bronze()
LANGUAGE plpgsql
AS $$
BEGIN
    
    TRUNCATE TABLE bronze.customers;

    COPY bronze.customers
    FROM '/datasets/customers.csv'
    WITH (FORMAT csv, HEADER true);

    TRUNCATE TABLE bronze.billing;

	COPY bronze.billing
    FROM '/datasets/billing.csv'
    WITH (FORMAT csv, HEADER true);

    TRUNCATE TABLE bronze.usage;

	COPY bronze.usage
    FROM '/datasets/usage.csv'
    WITH (FORMAT csv, HEADER true);

    TRUNCATE bronze.support_tickets;

	COPY bronze.support_tickets
    FROM '/datasets/support_tickets.csv'
    WITH (FORMAT csv, HEADER true);
	
END;
$$;

CALL bronze.load_bronze()