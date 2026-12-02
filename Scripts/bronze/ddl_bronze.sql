/*
===============================================================================
DDL Script: Create Bronze Tables
===============================================================================
Script Purpose:
    This script creates tables in the 'bronze' schema, dropping existing tables 
    if they already exist.
    Run this script to re-define the DDL structure of 'bronze' Tables
===============================================================================
*/

USE datawarehouse;
GO

if object_id('bronze.crm_cust_info', 'U') is not null
    drop table bronze.crm_cust_info;

create table bronze.crm_cust_info
(
    cust_id INT,
    cst_key	varchar(50),
    cst_firstname nvarchar(50),
    cst_lastname nvarchar(50),
    cst_marital_status nvarchar(50),
    cst_gndr nvarchar(50),
    cst_create_date date );

/* another table for ERP */

if object_id('bronze.crm_prd_info', 'U') is not null
    drop table bronze.crm_prd_info;

CREATE TABLE bronze.crm_prd_info
(
    prd_id	INT,
    prd_key	VARCHAR(50),
    prd_nm	nvarchar(50),
    prd_cost INT,
    prd_line nvarchar(50),
    prd_start_dt DATE,
    prd_end_dt DATE);


/* another for sales details */

if object_id('bronze.crm_sales_details', 'U') is not null
    drop table bronze.crm_sales_details;

CREATE TABLE bronze.crm_sales_details 
(
    sls_ord_num	varchar(50),
    sls_prd_key	VARCHAR(50),
    sls_cust_id	INT,
    sls_order_dt	DATE,
    sls_ship_dt	DATE,
    sls_due_dt	DATE,
    sls_sales	INT,
    sls_quantity	INT,
    sls_price	DECIMAL(10,2)
);

/* now for ERP cust data */

if object_id('bronze.erp_CUST_AZ12', 'U') is not null
    drop table bronze.erp_CUST_AZ12;

create table bronze.erp_CUST_AZ12
(
    CID	nvarchar(50),
    BDATE	date,
    GEN nvarchar(50)
);


/* ERP location data */

USE datawarehouse;
GO
if object_id('bronze.erp_LOC_A101', 'U') is not null
    drop table bronze.erp_LOC_A101;
CREATE TABLE bronze.erp_LOC_A101

(
    CID nvarchar(50),	
    CNTRY nvarchar(50)
);

/* ERP PX_CAT_G1V2 */

if object_id('bronze.erp_PX_CAT_G1V2', 'U') is not null
    drop table bronze.erp_PX_CAT_G1V2;
CREATE TABLE bronze.erp_PX_CAT_G1V2
(
    ID	nvarchar(50),
    CAT	nvarchar(50),
    SUBCAT	nvarchar(50),
    MAINTENANCE	nvarchar(50)
);



