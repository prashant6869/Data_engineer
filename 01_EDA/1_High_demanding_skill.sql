/*
Question: 
 What are the most in-demand skills for data engineers? 
• Identify the top 10 in-demand skills for data engineers 
• Focus on remote job postings 
• Why? 
    • Retrieves the top 10 skills with the highest demand in the remote 
    job market, providing insights into the most valuable skills for 
    data engineers seeking remote work

*/

select  sd.skills, count(*) as demanded_skill
from job_postings_fact as jpf
inner join skills_job_dim as sjd 
on jpf.job_id=sjd.job_id
inner join skills_dim as sd 
on sjd.skill_id=sd.skill_id
where jpf.job_title_short = 'Data Engineer' 
and jpf.job_work_from_home = True
group by  sd.skills
order by demanded_skill desc
limit 10;

/* 
by this we can see that the most in-demand skills for data engineers are:
- sql
- python
- aws
- azure
- spark
- airflow
- snowflake
- databricks
- java
- gcp


┌────────────┬────────────────┐
│   skills   │ demanded_skill │
│  varchar   │     int64      │
├────────────┼────────────────┤
│ sql        │          29221 │
│ python     │          28776 │
│ aws        │          17823 │
│ azure      │          14143 │
│ spark      │          12799 │
│ airflow    │           9996 │
│ snowflake  │           8639 │
│ databricks │           8183 │
│ java       │           7267 │
│ gcp        │           6446 │
└────────────┴────────────────┘

*/