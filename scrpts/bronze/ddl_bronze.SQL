
/*
===============================================================================
    Stored Procedure: bronze.load_bronze
    Description:      Loads CRM and ERP data into the Bronze Layer.
                      Tracks individual table loading durations and total
                      Bronze Layer execution duration.

    Source Systems:   CRM and ERP
    Target Layer:    Bronze
    Tables:           6
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
    BEGIN TRY

        DECLARE @StartTime DATETIME2;
        DECLARE @EndTime DATETIME2;
        DECLARE @DurationSeconds INT;

        DECLARE @BatchStartTime DATETIME2 = SYSDATETIME();
        DECLARE @BatchEndTime DATETIME2;
        DECLARE @BatchDurationSeconds INT;

        PRINT '================================================';
        PRINT '              BRONZE LAYER LOAD                 ';
        PRINT '================================================';

        PRINT 'Batch Load Started At: '
              + CONVERT(NVARCHAR(30), @BatchStartTime, 121);

        PRINT '------------------------------------------------';
        PRINT '              LOADING CRM TABLES                ';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.crm_cust_info
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.crm_cust_info';

        TRUNCATE TABLE bronze.crm_cust_info;

        PRINT '>> Inserting Data Into: bronze.crm_cust_info';

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.crm_cust_info';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.crm_prd_info
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.crm_prd_info';

        TRUNCATE TABLE bronze.crm_prd_info;

        PRINT '>> Inserting Data Into: bronze.crm_prd_info';

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.crm_prd_info';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.crm_sales_details
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.crm_sales_details';

        TRUNCATE TABLE bronze.crm_sales_details;

        PRINT '>> Inserting Data Into: bronze.crm_sales_details';

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.crm_sales_details';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        PRINT '              LOADING ERP TABLES                ';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.erp_loc_a101
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.erp_loc_a101';

        TRUNCATE TABLE bronze.erp_loc_a101;

        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_erp\loc_a101.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.erp_loc_a101';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.erp_cust_az12
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.erp_cust_az12';

        TRUNCATE TABLE bronze.erp_cust_az12;

        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_erp\cust_az12.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.erp_cust_az12';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        -- =============================================
        -- LOAD TABLE: bronze.erp_px_cat_g1v2
        -- =============================================

        SET @StartTime = SYSDATETIME();

        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Data Academy\sql-data-warehouse-project\datasets\source_erp\px_cat_g1v2.csv'
        WITH (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @EndTime = SYSDATETIME();

        SET @DurationSeconds = DATEDIFF(SECOND, @StartTime, @EndTime);

        PRINT '>> Successfully Loaded: bronze.erp_px_cat_g1v2';
        PRINT '>> Load Duration: '
              + CAST(@DurationSeconds AS NVARCHAR(20)) + ' Seconds';
        PRINT '------------------------------------------------';


        -- =============================================
        -- TOTAL BRONZE LAYER EXECUTION SUMMARY
        -- =============================================

        SET @BatchEndTime = SYSDATETIME();

        SET @BatchDurationSeconds =
            DATEDIFF(SECOND, @BatchStartTime, @BatchEndTime);

        PRINT '================================================';
        PRINT '       BRONZE LAYER LOADED SUCCESSFULLY         ';
        PRINT '================================================';

        PRINT '--------------- EXECUTION SUMMARY -------------';

        PRINT 'Start Time: '
              + CONVERT(NVARCHAR(30), @BatchStartTime, 121);

        PRINT 'End Time:   '
              + CONVERT(NVARCHAR(30), @BatchEndTime, 121);

        PRINT 'Total Load Duration: '
              + CAST(@BatchDurationSeconds AS NVARCHAR(20))
              + ' Seconds';

        PRINT '================================================';


    END TRY

    BEGIN CATCH

        SET @BatchEndTime = SYSDATETIME();

        PRINT '================================================';
        PRINT '          ERROR LOADING BRONZE LAYER            ';
        PRINT '================================================';

        PRINT 'Error Message: ' + ERROR_MESSAGE();

        PRINT 'Error Number: '
              + CAST(ERROR_NUMBER() AS NVARCHAR(10));

        PRINT 'Error State: '
              + CAST(ERROR_STATE() AS NVARCHAR(10));

        PRINT 'Error Line: '
              + CAST(ERROR_LINE() AS NVARCHAR(10));

        PRINT '-----------------------------------------------';

        PRINT 'Batch Start Time: '
              + CONVERT(NVARCHAR(30), @BatchStartTime, 121);

        PRINT 'Batch End Time: '
              + CONVERT(NVARCHAR(30), @BatchEndTime, 121);

        PRINT 'Total Duration: '
              + CAST(
                    DATEDIFF(SECOND, @BatchStartTime, @BatchEndTime)
                    AS NVARCHAR(20)
                ) + ' Seconds';

        PRINT '================================================';

        THROW;

    END CATCH
END;
GO


-- Execute Bronze Layer Loading Procedure
EXEC bronze.load_bronze;
GO
