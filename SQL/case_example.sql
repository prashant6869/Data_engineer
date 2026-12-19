SELECT 
    job_title_short, 
    salary_hour_avg,
    CASE 
        WHEN salary_hour_avg <25 THEN 'low salary'
        WHEN salary_hour_avg>25 THEN 'Median salary'
        else 'High salary'
    END as salary_categories
    FROM data_jobs.job_postings_fact
    WHERE salary_hour_avg is not NULL
    LIMIT 10;

-- To filter null values

SELECT 
    job_title_short, 
    salary_hour_avg,
    CASE 
        WHEN salary_hour_avg is NULL THEN 'missing'
        WHEN salary_hour_avg <25 THEN 'low salary'
        WHEN salary_hour_avg>25 THEN 'Median salary'
        else 'High salary'
    END as salary_categories
    FROM data_jobs.job_postings_fact
    LIMIT 10;


-- To filter as per the role

SELECT 
    job_title_short, 
    salary_hour_avg,
    CASE 
        WHEN job_title_short Like '%Data%' AND job_title_short Like '%Analyst%' THEN 'Data Analyst'
        WHEN job_title_short Like '%Software%' AND job_title_short Like '%Engineer%' THEN 'Software Engineer'
        WHEN job_title_short Like '%Data%' AND job_title_short Like '%Scientist%' THEN 'Data Scientist'
        else 'No match'
    END as salary_categories
    FROM data_jobs.job_postings_fact
    ORDER BY RANDOM()
    LIMIT 10;


-- According to the median pay

SELECT 
    job_title_short, 
    Median(
    CASE 
        WHEN salary_year_avg>100_000 Then salary_year_avg
    END) as median_high_salary
     ,
     Median(
    CASE 
        WHEN salary_year_avg<100_000 Then salary_year_avg
    END) as median_low_salary
     
    FROM data_jobs.job_postings_fact
    GROUP BY job_title_short
    LIMIT 10;