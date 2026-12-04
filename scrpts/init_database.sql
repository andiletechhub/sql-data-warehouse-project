/*
===============================================================================
    Script:         Create Data Warehouse Database
    Database:       DataWarehouse
    Description:    Creates the DataWarehouse database and its three schemas:
                    Bronze, Silver, and Gold.

    Schemas:
        - Bronze: Raw data layer
        - Silver: Cleaned and transformed data layer
        - Gold:   Business-ready data layer

===============================================================================
*/

USE master;
GO

-- Create the DataWarehouse database
CREATE DATABASE DataWarehouse;
GO

-- Switch to the DataWarehouse database
USE DataWarehouse;
GO

-- Create the Bronze, Silver, and Gold schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
