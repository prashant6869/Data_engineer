-- Agregator fucntion

Select Count(*) from job_postings_fact;

--Window function 

Select job_title_short, count(*) over()
from job_postings_fact;

-- Use of partition in window function

Select job_title_short, salary_hour_avg, company_id,
        Avg(salary_hour_avg) over(
            partition by job_title_short, company_id
        ) 

from job_postings_fact
where salary_hour_avg is not null
order by random()
Limit 10;

-- Using Rank() to order the salary in desc

Select job_title_short, salary_hour_avg,
        Rank() over(
            order by salary_hour_avg desc
        ) as rank_of_salary
from job_postings_fact
where salary_hour_avg is not null
order by salary_hour_avg desc
limit 10;

-- Running average hourly salary using partition and order by

SELECT
    job_posted_date,
    job_title_short,
    salary_hour_avg,
    AVG(salary_hour_avg) OVER (
        PARTITION BY job_title_short
        ORDER BY job_posted_date
    ) AS running_avg_hourly_by_title
FROM
    job_postings_fact
WHERE 
    salary_hour_avg IS NOT NULL AND
    job_title_short = 'Data Engineer'
ORDER BY
    job_title_short,
    job_posted_date
LIMIT 10;


-- Rank() and DENSE_RANK() function 

Select job_title_short, salary_hour_avg,
        DENSE_RANK() over(
            order by salary_hour_avg desc
        ) as rank_of_salary
from job_postings_fact
where salary_hour_avg is not null
order by salary_hour_avg desc
limit 150;

-- ROW_Number() to provide new id column

Select *, ROW_Number() over(
    order by job_posted_date 
) 
 from job_postings_fact
order by job_posted_date
Limit 20;



Select job_title_short, salary_hour_avg,
        ROW_Number() over(
            order by salary_hour_avg desc
        ) as rank_of_salary
from job_postings_fact
where salary_hour_avg is not null
order by rank_of_salary, salary_hour_avg desc, 
limit 150;



-- Navigation function LAG() time based comparision

Select job_id,
        company_id,
        job_title,
        job_title_short,
        job_posted_date,
        salary_year_avg,
        LAG(salary_year_avg) over(
            partition by company_id
            order by job_posted_date
        ) as salary_year_lag

from job_postings_fact
where salary_year_avg is not null
order by company_id, job_posted_date
Limit 60;

