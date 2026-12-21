-- Array function

select [1,2,3] ;

 -- or we can use List() instead of array_agg()
with skills as(
    Select 'pyhton' as skill
    Union all
    select 'sql'
    Union all
    select 'java'
), skilled as(
select array_agg(skill) as skills 
from skills   
) 
select skills[1] from skilled;


-- STRUCT
Select {skill:'python', type:'programming'} as skill_struct;
-------------------------------

with skill_struct as(
Select STRUCT_PACK(
    skill:='python',
    type:='programming'
) as s
)
select 
    s.skill,
    s.type
from skill_struct;
-------------------------------
with skills_table as(
 Select 'python' as skills, 'programming' as types
    Union all
    select 'sql', 'querylanguage'
    Union all
    select 'java', 'programming'

)
select STRUCT_PACK(
    skill:=skills,
    type:=types
)
from skills_table;

-- Array of structs

Select [
    {skill:'python', type:'programming'},
    {skill:'sql', type:'querry language'}

] as skill_array_of_structs;


with skills_table as(
 Select 'python' as skills, 'programming' as types
    Union all
    select 'sql', 'querylanguage'
    Union all
    select 'java', 'programming'

), skills_array_struct as(
select Array_agg(STRUCT_PACK(
    skill:=skills,
    type:=types
)) as array_struct
from skills_table
)
select  array_struct[1],
        array_struct[1].skill,
        array_struct[1].type,
from skills_array_struct;


-- MAP 
 -- Skill is key and python is value

with skill_map as(
    select MAP{'skill':'python', 'type':'programming'} as skill_type
) 
select
 skill_type['skill'],
 skill_type['type']
 
 from 
 skill_map;


 --JSON
Select
    '{"skill":"python", "type":"programming"}'::JSON as skill_json;

with raw_skill_json as(
Select
    '{"skill":"python", "type":"programming"}'::JSON as skill_json
)
select
    STRUCT_PACK(
        skill:= json_extract_string(skill_json,'$.skill'),
        type:= json_extract_string(skill_json,'$.type')
    )
from raw_skill_json;


--------------------------------------------------------------------------

-- Array _final Example
--Build a flat skill table for co-workers to access job titles, salary info and skills
-- one table 

CREATE OR REPLACE TEMP TABLE job_skills_array AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(sd.skills) AS skills_array
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL;


-- From the perspective of a data analyst analyze the median salary per skill

WITH flat_skills AS (
    SELECT
        job_id,
        job_title_short,
        salary_year_avg,
        UNNEST(skills_array) AS skill
    FROM
        job_skills_array
)
SELECT
    skill,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill
Limit 40;

-- SELECT
  
--     median(jpf.salary_year_avg) as median_salary_of_data_analyst,
--     sd.skills
-- from job_postings_fact as jpf
-- inner join skills_job_dim as sjd
--         on jpf.job_id=sjd.job_id
-- inner join skills_dim as sd
--         on sd.skill_id=sjd.skill_id
-- where jpf.job_title_short='Data Analyst'
-- group by   sd.skills
-- order by median_salary_of_data_analyst DESc
-- Limit 20;


-- Array of Structs - Final Example
-- Build a flat skill & type table for co-workers to access job titles, salary info, skills, and type in one table

CREATE OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
    jpf.job_id,
    jpf.job_title_short,
    jpf.salary_year_avg,
    ARRAY_AGG(
        STRUCT_PACK(
            skill_type := sd.type,
            skill_name := sd.skills
        )
    ) AS skills_type
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
LEFT JOIN skills_dim AS sd
    ON sd.skill_id = sjd.skill_id
GROUP BY ALL;

-- From the perspective of a Data Analyst, analyze the median salary per type of skill

WITH flat_skills AS (
    SELECT
        job_id,
        job_title_short,
        salary_year_avg,
        UNNEST(skills_type).skill_type AS skill_type,
        UNNEST(skills_type).skill_name AS skill_name
    FROM
        job_skills_array_struct
)
SELECT
    skill_type,
    MEDIAN(salary_year_avg) AS median_salary
FROM flat_skills
GROUP BY skill_type;