/*
	=======================================================================================
    This file loads data into the bronze layer tables from csv files
    Actions:
		- Truncates the bronze layer tables before loading data
        - Uses the 'bulk insert' command to load data from csv files to tables
    =======================================================================================
*/

	TRUNCATE TABLE DataWareHouse.bronze_crm_cust_info;

	SELECT '>> Inserting Data Into: bronze_crm_cust_info' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_crm/cust_info.csv'
	INTO TABLE DataWareHouse.bronze_crm_cust_info
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(cst_id, cst_key, cst_firstname, cst_lastname, cst_marital_status, cst_gndr, cst_create_date);



	TRUNCATE TABLE DataWareHouse.bronze_crm_prd_info;

	SELECT '>> Inserting Data Into: bronze_crm_prd_info' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_crm/prd_info.csv'
	INTO TABLE DataWareHouse.bronze_crm_prd_info
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(prd_id, prd_key, prd_nm, prd_cost, prd_line, prd_start_dt, prd_end_dt);



	TRUNCATE TABLE DataWareHouse.bronze_crm_sales_details;

	SELECT '>> Inserting Data Into: bronze_crm_sales_details' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_crm/sales_details.csv'
	INTO TABLE DataWareHouse.bronze_crm_sales_details
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(sls_ord_num, sls_prd_key, sls_cust_id, sls_order_dt, sls_ship_dt, sls_due_dt, sls_sales, sls_quantity, sls_price);



	TRUNCATE TABLE DataWareHouse.bronze_erp_cust_az12;

	SELECT '>> Inserting Data Into: bronze_erp_cust_az12' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_erp/CUST_AZ12.csv'
	INTO TABLE DataWareHouse.bronze_erp_cust_az12
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(cid, bdate, gen);



	TRUNCATE TABLE DataWareHouse.bronze_erp_loc_a101;

	SELECT '>> Inserting Data Into: bronze_erp_loc_a101' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_erp/LOC_A101.csv'
	INTO TABLE DataWareHouse.bronze_erp_loc_a101
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(cid, cntry);



	TRUNCATE TABLE DataWareHouse.bronze_erp_px_cat_g1v2;

	SELECT '>> Inserting Data Into: bronze_erp_px_cat_g1v2' AS '';

	LOAD DATA LOCAL INFILE '/Users/suryakumar/Desktop/sql-data-warehouse-project-main/01_datasets/source_erp/PX_CAT_G1V2.csv'
	INTO TABLE DataWareHouse.bronze_erp_px_cat_g1v2
	FIELDS TERMINATED BY ',' 
	ENCLOSED BY '"'
	LINES TERMINATED BY '\r\n'
	IGNORE 1 LINES
	(id, cat, subcat, maintenance);



