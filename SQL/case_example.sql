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

