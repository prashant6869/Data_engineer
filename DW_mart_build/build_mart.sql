-- duckdb dw_marts.duckdb -c ".read build_mart.sql"

--Step 1 DW create star schema tables
.read 01_create_tables_DW.sql

-- Step 2 DW load date from CSV files into tables
.read 02_loading_csv_file.sql

-- Step 3 create flat mart
.read 03_create_flat_mart.sql

<<<<<<< HEAD
-- Step 4 created skill mart
.read 04_create_skill_mart.sql
=======
-- Step 4 create skill mart
.read 04_create_skill_mart.sql

-- step 5 create priority mart
.read 05_create_priority_mart.sql
>>>>>>> feature/priority_mart
