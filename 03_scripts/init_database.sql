/*
===============================================================================
Create Database and Schemas
===============================================================================
Script Purpose:
    This script creates a new database named 'DataWarehouse' and sets up
    three schemas (bronze, silver, and gold) to implement the
    Medallion Architecture.

Warning:
    Run this script only during the initial project setup.
    It does not drop or overwrite an existing database.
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

-- Create the Bronze schema (Raw Data)
CREATE SCHEMA bronze;
GO

-- Create the Silver schema (Cleaned and Standardized Data)
CREATE SCHEMA silver;
GO

-- Create the Gold schema (Business-Ready Data)
CREATE SCHEMA gold;
GO