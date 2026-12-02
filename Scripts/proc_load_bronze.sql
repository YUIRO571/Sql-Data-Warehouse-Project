/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files. 
    It performs the following actions:
    - Truncates the bronze tables before loading data.
    - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

Parameters:
    None. 
	  This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;
===============================================================================
*/
  
/* now inserting the data into the tables */

create or alter procedure bronze.load_bronze as
begin
    DECLARE  @start_time datetime, @end_time datetime, @batch_start_time datetime, @batch_end_time datetime; 
    begin try
        
        set @batch_start_time = getdate();
        PRINT '========================================';
        PRINT 'Loading data into bronze layer tables...';
        print '========================================';

        PRINT '----------------------------------------';
        PRINT 'Loading CRM tables...';
        print '----------------------------------------';
        
        SET @start_time = getdate();
        PRINT'>>> TRUNCATING TABLES: bronze.crm_cust_info <<<';
        TRUNCATE TABLE bronze.crm_cust_info; /*to remove the duplicates from the table before inserting the new data*/
    
        PRINT'>>> INSERTING DATA INTO : bronze.crm_cust_info <<<';
        BULK INSERT bronze.crm_cust_info
        FROM '/var/opt/mssql/import/cust_info.csv'
        WITH
        (
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK
        );
        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';



        select count(*) from bronze.crm_cust_info


        /* for the next table, we will use the same approach as above */
        
        SET @start_time = getdate();

        PRINT'>>> TRUNCATING TABLES: bronze.crm_prd_info <<<';
        TRUNCATE TABLE bronze.crm_prd_info; /*to remove the duplicates from the table before inserting the new data*/
        
        PRINT'>>> INSERTING DATA INTO : bronze.crm_prd_info <<<';
        BULK INSERT bronze.crm_prd_info
        FROM '/var/opt/mssql/import/prd_info.csv'
        WITH
        (
            FIELDTERMINATOR = ',',
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK
        );
        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';


        /* for the next table, we will use the same approach as above */

        SET @start_time = getdate();

        PRINT'>>> TRUNCATING TABLES: bronze.crm_sales_details <<<';
        TRUNCATE TABLE bronze.crm_sales_details; /*to remove the duplicates from the table before inserting the new data*/
        
        
        PRINT'>>> INSERTING DATA INTO : bronze.crm_sales_details <<<';
        BULK INSERT bronze.crm_sales_details
        FROM '/var/opt/mssql/import/sales_details.csv'
        WITH
        (
            FIELDTERMINATOR = ',',                  
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK     );
        

        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';

        /* for the next table, we will use the same approach as above */
       
        SET @start_time = getdate();
        PRINT '----------------------------------------';
        PRINT 'Loading ERP tables...';
        print '----------------------------------------';

        SET @start_time = getdate();

        PRINT'>>> TRUNCATING TABLES: bronze.erp_CUST_AZ12 <<<';
        TRUNCATE TABLE bronze.erp_CUST_AZ12; /*to remove the duplicates from the table before inserting the new data*/
    
        PRINT'>>> INSERTING DATA INTO : bronze.erp_CUST_AZ12 <<<';
        BULK INSERT bronze.erp_CUST_AZ12
        FROM '/var/opt/mssql/import/CUST_AZ12.csv'
        WITH
        (
            FIELDTERMINATOR = ',',                  
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK     );
        
        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';

        /* for the next table, we will use the same approach as above */

        SET @start_time = getdate();

        PRINT'>>> TRUNCATING TABLES: bronze.erp_LOC_A101 <<<';
        TRUNCATE TABLE bronze.erp_LOC_A101; /*to remove the duplicates from the table before inserting the new data*/
        
        PRINT'>>> INSERTING DATA INTO : bronze.erp_LOC_A101 <<<';
        BULK INSERT bronze.erp_LOC_A101
        FROM '/var/opt/mssql/import/LOC_A101.csv'
        WITH
        (
            FIELDTERMINATOR = ',',                  
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK     );

        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';

        /* for the next table, we will use the same approach as above */

        SET @start_time = getdate();
        PRINT'>>> TRUNCATING TABLES: bronze.erp_PX_CAT_G1V2 <<<';
        TRUNCATE TABLE bronze.erp_PX_CAT_G1V2; /*to remove the duplicates from the table before inserting the new data*/
        
        PRINT'>>> INSERTING DATA INTO : bronze.erp_PX_CAT_G1V2 <<<';
        BULK INSERT bronze.erp_PX_CAT_G1V2
        FROM '/var/opt/mssql/import/PX_CAT_G1V2.csv'
        WITH
        (
            FIELDTERMINATOR = ',',                  
            ROWTERMINATOR = '0x0a',
            FIRSTROW = 2,
            TABLOCK     );

        SET @end_time = getdate();
        PRINT'>> LOAD DURATION:' + cast(DATEDIFF(SECOND, @start_time, @end_time) AS VARCHAR(10)) + ' seconds'; 
        PRINT'>> -------------------------------------';
        
        SET @batch_end_time = GETDATE();
        PRINT '==========================================';
        PRINT 'Loading Bronze Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '==========================================';

        END TRY
        BEGIN CATCH
            PRINT '========================================';
            PRINT 'ERROR OCCURRED WHILE LOADING BRONZE LAYER';
            PRINT 'ERROR MESSAGE: ' + ERROR_MESSAGE();
            PRINT 'ERROR NUMBER: ' + CAST(ERROR_NUMBER() AS VARCHAR(10));
            PRINT 'ERROR STATE: ' + CAST(ERROR_STATE() AS VARCHAR(10));
        END CATCH;
END;




