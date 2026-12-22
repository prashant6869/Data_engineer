-- duckdb dw_marts.duckdb -c ".read build_mart.sql"

--Step 1 DW create star schema tables
.read 01_create_tables_DW.sql

-- Step 2 DW load date from CSV files into tables
.read 02_loading_csv_file.sql