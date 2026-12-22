-- step 1 create a start schema tables
Drop table if exists skills_job_dim;
Drop table if exists job_postings_fact;
Drop table  if exists company_dim;
Drop table if exists skills_dim;


Create table company_dim(
    company_id Integer Primary key,
    name    varchar
);

Create table skills_dim(
    skill_id integer Primary key,
    skills varchar,
    type  varchar
);

create table job_postings_fact(
   job_id                  INTEGER      PRIMARY KEY,
    company_id              INTEGER,
    job_title_short         VARCHAR,
    job_title               VARCHAR,
    job_location            VARCHAR,
    job_via                 VARCHAR,
    job_schedule_type       VARCHAR,
    job_work_from_home      BOOLEAN,
    search_location         VARCHAR,
    job_posted_date         TIMESTAMP,
    job_no_degree_mention   BOOLEAN,
    job_health_insurance    BOOLEAN,
    job_country             VARCHAR,
    salary_rate             VARCHAR,
    salary_year_avg         DOUBLE,
    salary_hour_avg         DOUBLE,
    Foreign key (company_id) references company_dim(company_id)

);

Create table skills_job_dim(
    skill_id Integer,
    job_id   Integer,
    Primary Key(skill_id, job_id),
    Foreign Key(skill_id) references skills_dim(skill_id),
    Foreign Key(job_id) references  job_postings_fact(job_id)

);

select table_name
from information_schema.tables
where table_schema ='main';