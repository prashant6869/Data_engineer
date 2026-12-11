/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


select sd.skills,count(jpf.salary_year_avg) as demand, Round(median(jpf.salary_year_avg),0) as median_salary,
Round(ln(count(jpf.salary_year_avg)),1) as ln_demand, Round(median(jpf.salary_year_avg)* ln_demand)/1_000_000 as optimal_score
from job_postings_fact as jpf
inner join skills_job_dim as sjd
on jpf.job_id=sjd.job_id
inner join skills_dim as sd
on sjd.skill_id=sd.skill_id
where jpf.job_title_short='Data Engineer' and jpf.job_work_from_home=True and jpf.salary_year_avg is not null
group by sd.skills
having count(sd.skills)>=100
order by optimal_score desc
limit 10; /* change the value from 45 to 10*/

/*

┌────────────┬────────┬───────────────┬───────────┬───────────────┐
│   skills   │ demand │ median_salary │ ln_demand │ optimal_score │
│  varchar   │ int64  │    double     │  double   │    double     │
├────────────┼────────┼───────────────┼───────────┼───────────────┤
│ terraform  │    193 │      184000.0 │       5.3 │        0.9752 │
│ python     │   1133 │      135000.0 │       7.0 │         0.945 │
│ aws        │    783 │      137320.0 │       6.7 │      0.920046 │
│ sql        │   1128 │      130000.0 │       7.0 │          0.91 │
│ airflow    │    386 │      150000.0 │       6.0 │           0.9 │
│ spark      │    503 │      140000.0 │       6.2 │         0.868 │
│ snowflake  │    438 │      135500.0 │       6.1 │       0.82655 │
│ kafka      │    292 │      145000.0 │       5.7 │        0.8265 │
│ azure      │    475 │      128000.0 │       6.2 │        0.7936 │
│ java       │    303 │      135000.0 │       5.7 │        0.7695 │
│ scala      │    247 │      137290.0 │       5.5 │      0.755098 │
│ kubernetes │    147 │      150500.0 │       5.0 │        0.7525 │
│ databricks │    266 │      132750.0 │       5.6 │        0.7434 │
│ git        │    208 │      140000.0 │       5.3 │         0.742 │
│ redshift   │    274 │      130000.0 │       5.6 │         0.728 │
│ gcp        │    196 │      136000.0 │       5.3 │        0.7208 │
│ hadoop     │    198 │      135000.0 │       5.3 │        0.7155 │
│ nosql      │    193 │      134415.0 │       5.3 │        0.7124 │
│ pyspark    │    152 │      140000.0 │       5.0 │           0.7 │
│ docker     │    144 │      135000.0 │       5.0 │         0.675 │
│ mongodb    │    136 │      135750.0 │       4.9 │      0.665175 │
│ r          │    133 │      134775.0 │       4.9 │      0.660398 │
│ go         │    113 │      140000.0 │       4.7 │         0.658 │
│ bigquery   │    123 │      135000.0 │       4.8 │         0.648 │
│ github     │    127 │      135000.0 │       4.8 │         0.648 │
│ mysql      │    101 │      130500.0 │       4.6 │        0.6003 │
│ postgresql │    129 │      122500.0 │       4.9 │       0.60025 │
│ flow       │    107 │      125500.0 │       4.7 │       0.58985 │
│ power bi   │    129 │      120000.0 │       4.9 │         0.588 │
│ sql server │    139 │      120000.0 │       4.9 │         0.588 │
│ tableau    │    164 │      115000.0 │       5.1 │        0.5865 │
│ oracle     │    109 │      124500.0 │       4.7 │       0.58515 │
└────────────┴────────┴───────────────┴───────────┴───────────────┘
  32 rows                                               5 columns
*/