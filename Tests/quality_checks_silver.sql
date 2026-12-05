/*
===============================================================================
Quality Checks
===============================================================================
Script Purpose:
    This script performs various quality checks for data consistency, accuracy, 
    and standardization across the 'silver' schema. It includes checks for:
    - Null or duplicate primary keys.
    - Unwanted spaces in string fields.
    - Data standardization and consistency.
    - Invalid date ranges and orders.
    - Data consistency between related fields.

Usage Notes:
    - Run these checks after data loading Silver Layer.
    - Investigate and resolve any discrepancies found during the checks.
===============================================================================
*/

insert into Silver.erp_LOC_A101
(
    cid,
    CNTRY
)

SELECT
    REPLACE(CID, '-', '') AS CID,
case when trim(cntry) = 'DE' then 'Germany'
     When trim(cntry) in ('US', 'USA') then 'United states'
     when trim(cntry) = ' ' or cntry is null then 'n/a'
     else trim(cntry)
End as cntry     
FROM bronze.erp_LOC_A101


/* data standardisation and consistency */

select distinct cntry
from silver.erp_LOC_a101
order by cntry

select * from Silver.erp_LOC_A101

insert into Silver.erp_PX_CAT_G1V2
(
    id,
    cat,
    subcat,
    maintenance
)

select 
id,
cat,
subcat,
maintenance
from bronze.erp_PX_CAT_G1V2


/* check for unwanted spaces */

select * from bronze.erp_PX_CAT_G1V2
where cat != trim(CAT) or SUBCAT!= trim(SUBCAT) or SUBCAT != trim(SUBCAT)

/* data standardisation and consistency */

select distinct 
MAINTENANCE
from bronze.erp_PX_CAT_G1V2

/* checking the quality of the data in the bronze layer */

use datawarehouse

select 
cust_id,
count(*)
from bronze.crm_cust_info
GROUP BY cust_id
HAvING count(*) > 1 or cust_id is null


/* check for the unwanted spaces in the firstname
   expectation: firstname should not have leading or trailing spaces */
   
select
cst_lastname
FROM bronze.crm_cust_info
where cst_lastname != trim(cst_lastname)



/* we gonnaa check the standadization of the gender column, we expect it to be either M or F */

select distinct cst_marital_status
FROM bronze.crm_cust_info
