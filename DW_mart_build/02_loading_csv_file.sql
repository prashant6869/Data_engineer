-- Reading the csv 
Select '===Loading comapany_dim tables===' as info;

Insert Into company_dim(company_id, name)
select company_id, name
From read_csv('https://storage.googleapis.com/sql_de/company_dim.csv', AUTO_DETECT=true);

Select '===Loading skills_dim tables===' as info;

Insert into skills_dim(skill_id, skills, type)
select skill_id, skills, type
From read_csv('https://storage.googleapis.com/sql_de/skills_dim.csv', AUTO_DETECT=true);


Select '===Loading job_postings_fact tables===' as info;

Insert Into job_postings_fact(
    job_id,
    company_id,
    job_title_short ,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    job_work_from_home ,
    search_location,
    job_posted_date,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg )
select     
    job_id,
    company_id,
    job_title_short ,
    job_title,
    job_location,
    job_via,
    job_schedule_type,
    job_work_from_home ,
    search_location,
    job_posted_date,
    job_no_degree_mention,
    job_health_insurance,
    job_country,
    salary_rate,
    salary_year_avg,
    salary_hour_avg 

FROM read_csv('https://storage.googleapis.com/sql_de/job_postings_fact.csv',
    AUTO_DETECT=true);

Select '===Loading skills_job_dim tables===' as info;
Insert into skills_job_dim(skill_id, job_id)
select skill_id, job_id 
From read_csv('https://storage.googleapis.com/sql_de/skills_job_dim.csv', AUTO_DETECT=true);


Select 'Company Dim' AS table_name, Count(*) AS record_count from company_dim
union all 
Select 'Skills Dim' ,Count(*) from skills_dim
union all 
select 'job postings fact', Count(*) from job_postings_fact
union all 
select 'skills Job dim', count(*) from skills_job_dim;

Select '====first five of company dim table====' as info;
Select * from company_dim Limit 5;

Select '====first five of skills dim dim table====' as info;
Select * from skills_dim Limit 5;

Select '====first five of job postings fact table====' as info;
Select * from job_postings_fact Limit 5;

Select '====first five of skills job dim dim table====' as info;
Select * from skills_job_dim Limit 5;
