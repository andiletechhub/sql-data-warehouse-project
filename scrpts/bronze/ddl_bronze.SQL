
/*
===============================================================================
    Script:         Create Bronze Layer Tables
    Database:       DataWarehouse
    Schema:         bronze
    Description:    Creates the Bronze Layer tables for CRM and ERP source data.

    Source Systems:
        - CRM (Customer Relationship Management)
        - ERP (Enterprise Resource Planning)

    Tables Created:
        CRM:
            1. crm_cust_info
            2. crm_prd_info
            3. crm_sales_details

        ERP:
            4. erp_loc_a101
            5. erp_cust_az12
            6. erp_px_cat_g1v2
===============================================================================
*/

USE DataWarehouse;
GO


-- =============================================================================
-- CRM TABLES
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: bronze.crm_cust_info
-- Description: Stores customer demographic and registration information.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.crm_cust_info (
    cst_id              INT,
    cst_key             NVARCHAR(50),
    cst_firstname       NVARCHAR(50),
    cst_lastname        NVARCHAR(50),
    cst_material_status NVARCHAR(50),
    cst_gndr            NVARCHAR(50),
    cst_create_date     DATE
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.crm_prd_info
-- Description: Stores product details, costs, categories and validity dates.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.crm_prd_info (
    prd_id       INT,
    prd_key      NVARCHAR(50),
    prd_nm       NVARCHAR(50),
    prd_cost     INT,
    prd_line     NVARCHAR(50),
    prd_start_dt DATETIME,
    prd_end_dt   DATETIME
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.crm_sales_details
-- Description: Stores sales transaction, order, shipping and pricing details.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.crm_sales_details (
    sls_ord_num  NVARCHAR(50),
    sls_prd_key  NVARCHAR(50),
    sls_cus_id   INT,
    sls_order_dt INT,
    sls_ship_dt  INT,
    sls_due_dt   INT,
    sls_sales    INT,
    sls_quantity INT,
    sls_price    INT
);
GO


-- =============================================================================
-- ERP TABLES
-- =============================================================================

-- -----------------------------------------------------------------------------
-- Table: bronze.erp_loc_a101
-- Description: Stores customer location and country information.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.erp_loc_a101 (
    cid   NVARCHAR(50),
    cntry NVARCHAR(50)
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.erp_cust_az12
-- Description: Stores ERP customer birth date and gender information.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.erp_cust_az12 (
    cid   NVARCHAR(50),
    bdate DATE,
    gen   NVARCHAR(50)
);
GO


-- -----------------------------------------------------------------------------
-- Table: bronze.erp_px_cat_g1v2
-- Description: Stores product category, subcategory and maintenance details.
-- -----------------------------------------------------------------------------

CREATE TABLE bronze.erp_px_cat_g1v2 (
    id          NVARCHAR(50),
    cat         NVARCHAR(50),
    subcat      NVARCHAR(50),
    maintenance NVARCHAR(50)
);
GO


-- =============================================================================
-- BRONZE LAYER TABLE CREATION COMPLETED
-- =============================================================================

PRINT '================================================';
PRINT '       BRONZE LAYER TABLES CREATED              ';
PRINT '================================================';
PRINT 'Total Tables Created: 6';
PRINT 'CRM Tables: 3';
PRINT 'ERP Tables: 3';
PRINT '================================================';
GO
