/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================	
Script Purpose:
	This stored procedure loads data into the 'bronze' schema from external CSV files.
	It performs the following actions:
	- Truncates the bronze tables before loading data.
	- Uses the 'COPY' command to load data from csv Files to bronze tables.

Parameters:
	None.
	This procedure does not accept any parameters or return any values.

	Usage Example:
		EXEC bronze.load_bronze;
===============================================================================
*/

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
