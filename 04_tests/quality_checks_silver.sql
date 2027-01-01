/*
========================================================
Silver Layer: Data Quality Checks
========================================================
Purpose:
    Validate data accuracy, consistency and quality
    after loading the Silver Layer.
========================================================
*/

USE DataWarehouse;
GO

-- ========================================
-- CRM Customer Information
-- ========================================

-- Check duplicate or missing IDs
SELECT cst_id, COUNT(*) AS total
FROM silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 OR cst_id IS NULL;

-- Check unwanted spaces
SELECT *
FROM silver.crm_cust_info
WHERE DATALENGTH(cst_firstname) <> DATALENGTH(TRIM(cst_firstname))
   OR DATALENGTH(cst_lastname) <> DATALENGTH(TRIM(cst_lastname))
   OR DATALENGTH(cst_key) <> DATALENGTH(TRIM(cst_key));

-- Check standardized values
SELECT DISTINCT cst_gndr
FROM silver.crm_cust_info;

SELECT DISTINCT cst_marital_status
FROM silver.crm_cust_info;


-- ========================================
-- CRM Product Information
-- ========================================

-- Check duplicate or missing IDs
SELECT prd_id, COUNT(*) AS total
FROM silver.crm_prd_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL;

-- Check unwanted spaces
SELECT prd_nm
FROM silver.crm_prd_info
WHERE DATALENGTH(prd_nm) <> DATALENGTH(TRIM(prd_nm));

-- Check invalid costs
SELECT *
FROM silver.crm_prd_info
WHERE prd_cost < 0 OR prd_cost IS NULL;

-- Check product line
SELECT DISTINCT prd_line
FROM silver.crm_prd_info;

-- Check invalid date ranges
SELECT *
FROM silver.crm_prd_info
WHERE prd_end_dt < prd_start_dt;


-- ========================================
-- CRM Sales Details
-- ========================================

-- Inspect invalid source dates
SELECT NULLIF(sls_due_dt, 0) AS sls_due_dt
FROM bronze.crm_sales_details
WHERE sls_due_dt <= 0
   OR LEN(sls_due_dt) <> 8
   OR sls_due_dt > 20500101
   OR sls_due_dt < 19000101;

-- Check invalid date orders
SELECT *
FROM silver.crm_sales_details
WHERE sls_order_dt > sls_ship_dt
   OR sls_order_dt > sls_due_dt;

-- Check sales calculations
SELECT DISTINCT
    sls_sales,
    sls_quantity,
    sls_price
FROM silver.crm_sales_details
WHERE sls_sales <> sls_quantity * sls_price
   OR sls_sales IS NULL
   OR sls_quantity IS NULL
   OR sls_price IS NULL
   OR sls_sales <= 0
   OR sls_quantity <= 0
   OR sls_price <= 0;


-- ========================================
-- ERP Customer Information
-- ========================================

-- Check out-of-range birth dates
SELECT DISTINCT bdate
FROM silver.erp_cust_az12
WHERE bdate < '1924-01-01'
   OR bdate > GETDATE();

SELECT DISTINCT gen
FROM silver.erp_cust_az12;


-- ========================================
-- ERP Customer Location
-- ========================================

SELECT DISTINCT cntry
FROM silver.erp_loc_a101
ORDER BY cntry;


-- ========================================
-- ERP Product Categories
-- ========================================

-- Check unwanted spaces
SELECT *
FROM silver.erp_px_cat_g1v2
WHERE DATALENGTH(cat) <> DATALENGTH(TRIM(cat))
   OR DATALENGTH(subcat) <> DATALENGTH(TRIM(subcat))
   OR DATALENGTH(maintenance) <> DATALENGTH(TRIM(maintenance));

SELECT DISTINCT maintenance
FROM silver.erp_px_cat_g1v2;