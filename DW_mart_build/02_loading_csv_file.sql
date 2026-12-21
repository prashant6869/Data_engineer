-- Reading the csv 
Select '===Loading comapany_dim tables===' as info;

Insert Into company_dim(company_id, name)
select company_id, name
From read_csv('https://storage.googleapis.com/sql_de/company_dim.csv', AUTO_DETECT=true);

Select '===Loading skills_dim tables===' as info;

Insert into skills_dim(skill_id, skills, type)
select skill_id, skills, type
From read_csv('https://storage.googleapis.com/sql_de/skills_dim.csv', AUTO_DETECT=true);


Select '===Loading job_posting_fact tables===' as info;

Insert Into job_posting_fact(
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

