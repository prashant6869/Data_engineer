select job_posted_date,
job_posted_date:: DATE as date,
job_posted_date:: TIME as time,
job_posted_date:: Timestamp as Timestamp,
job_posted_date:: Timestamptz as Timestamptz
from job_postings_fact
Limit 10;


-- Extract

SELECT 
    job_posted_date,
    EXTRACT(YEAR from job_posted_date)
FROM 
    job_postings_fact
LIMIT 10;


SELECT 
    COUNT(*) as number_of_jobs,
    EXTRACT(YEAR from job_posted_date) as year,
    EXTRACT(MONTH from job_posted_date) as MONTH
FROM 
    job_postings_fact
WHERE 
    job_title_short = 'Data Analyst'
GROUP BY 
    EXTRACT(YEAR from job_posted_date) ,
    EXTRACT(MONTH from job_posted_date)
ORDER BY 
    COUNT(job_id) 
LIMIT 10;

-- Date trunc

select
    date_trunc('month', job_posted_date)
from job_postings_fact
order by random()
limit 10;


-- Time conversion

Select 
    count(*) as frequency,
    Extract(hour from job_posted_date at time zone 'UTC' at time zone 'IST') as time_of_upload
from job_postings_fact
GROUP by Extract(hour from job_posted_date at time zone 'UTC' at time zone 'IST')
order by Extract(hour from job_posted_date at time zone 'UTC' at time zone 'IST') desc
limit 50;


-- Set operator
Create Temp table jobs_2023 as
Select * exclude(job_id, job_posted_date)
from job_postings_fact
where Extract(year from job_posted_date)=2023;

Create Temp table jobs_2024 as
Select * exclude(job_id, job_posted_date)
from job_postings_fact
where Extract(year from job_posted_date)=2024;


-- Job across both and witout duplicates
Select * from jobs_2023
Union
Select * from jobs_2024;

-- Jobs across both tables and with duplicates  (keeps all records)
Select * from jobs_2023
Union all
Select * from jobs_2024;

--Job postings appears in 2023 but not in 2024

Select * from jobs_2023
Except
Select * from jobs_2024;

-- Which job postings from 2023 remain after subtracting matching 2024 postings, one-for-one?"
Select * from jobs_2023
Except all
Select * from jobs_2024;

-- jobs appears in both 2023 and 2024  (common records duplicate remove)

Select * from jobs_2023
intersect
Select * from jobs_2024;

-- Jobs that appears in both preserving duplicates  (common records duplicate preserved)

Select * from jobs_2023
intersect all
Select * from jobs_2024;


-- Text functions 
-- Text functions

Select length('sql');

Select Char_length('sql');

Select upper('sql');

Select lower('SQL');

-- Substring extractions

Select Left('SQL', 1);

SELECT Right('sql',1);

Select substring('sql', 1, 1);

Select concat('sql', '-', 'function');  
Select 'sql'|| '-'|| 'function';  

Select Trim(' SQL ');

Select LTrim(' SQL ');

Select RTrim(' SQL ');

Select Replace('SQL', 'Q', ' ');

SELECT regexp_replace('2024-03-15','(\d{4})-(\d{2})-(\d{2})','\3/\2/\1');


-- NULLIF and COALESCE

Select NULLIF(Null, 2);



Select salary_hour_avg, salary_year_avg, COALESCE(salary_year_avg, salary_hour_avg*2080)
from job_postings_fact
Where salary_hour_avg is not null or salary_year_avg is not null;

