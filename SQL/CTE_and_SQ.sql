--Subquery

select * 
from (
    select * from 
    job_postings_fact
    where salary_year_avg is not null or salary_hour_avg is not null

) as vaild_salary
Limit 10;

--CTE common table expression

with vaild_salary as(
    select * 
    from job_postings_fact
    where salary_hour_avg is not null or salary_year_avg is not null
)
select * from vaild_salary limit 10;

-- 🧩 Scenario 1 – Subquery in `SELECT`
-- Show each job’s salary next to the overall market median:

SELECT *,job_title_short, salary_year_avg, (select median(salary_year_avg) from job_postings_fact) as median_year_salary
from job_postings_fact
where salary_year_avg is not null
limit 10;




-- 🧩 Scenario 2 – Subquery in FROM
-- Stage only jobs that are remote before aggregating to determine the remote median salary per job

SELECT
  job_title_short,
  MEDIAN(salary_year_avg) AS median_salary,
  (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
  ) AS market_remote_median_salary
FROM (
  SELECT
    job_title_short,
    salary_year_avg
  FROM job_postings_fact
  WHERE job_work_from_home = TRUE
) AS clean_jobs
GROUP BY job_title_short
LIMIT 10;



-- 🧩 Scenario 3 – Subquery in HAVING
-- Keep only job titles whose median salary is above the overall median:

SELECT
  job_title_short,
  MEDIAN(salary_year_avg) AS median_salary,
  (
    SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE
  ) AS market_remote_median_salary
FROM (
  SELECT
    job_title_short,
    salary_year_avg
  FROM job_postings_fact
  WHERE job_work_from_home = TRUE
) AS clean_jobs
GROUP BY job_title_short
Having median(salary_year_avg)>(SELECT MEDIAN(salary_year_avg)
    FROM job_postings_fact
    WHERE job_work_from_home = TRUE)
LIMIT 10;



-- CTE Example
-- Compare how much more (or less) remote roles pay compared to onsite roles for each job title.
-- Use a CTE to calculate the median salary by title and work arrangement, then compare those medians.

with title_median AS(
    select job_title_short, job_work_from_home, median(salary_year_avg)::int as median_salary
    from job_postings_fact
    where job_country='United States'
    group by job_title_short, job_work_from_home

)

select r.job_title_short, r.median_salary as remote_salary, o.median_salary as onsite_salary, (r.median_salary- o.median_salary) as remote_premium
from title_median as r
inner join title_median as o on 
r.job_title_short=o.job_title_short
where r.job_work_from_home=True and o.job_work_from_home= False
order by remote_premium DESC;


-- using source and target

select * from range(4) as src;

select * from range(2) as tgt;

select * from range(4) as src
where exists(
    select 1 from range(2) as tgt
    where tgt=src
);

-- 🎬 Final Example
-- Identify job postings that have no associated skills before loading them into a data mart

SELECT *
FROM job_postings_fact
ORDER BY job_id
LIMIT 10;

SELECT * 
FROM skills_job_dim
ORDER BY job_id
LIMIT 40;


select * from job_postings_fact as tgt
where exists(
    select 1 from skills_job_dim as src
    where tgt.job_id=src.job_id

)
order by job_id;

SELECT *
FROM job_postings_fact AS tgt
WHERE EXISTS (
  SELECT 1 
  FROM skills_job_dim AS src
  WHERE tgt.job_id = src.job_id 
)
ORDER BY job_id
limit 20;