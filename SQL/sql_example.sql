select job_title_short
from job_postings_fact
GROUP BY job_title_short;

select * from information_schema.table_constraints
where table_catalog='data_jobs';

PRAGMA show_tables_expanded;

Describe job_postings_fact;

Describe company_dim;

Explain
select jpf.job_title_short, cd.name as company_name 
from job_postings_fact as jpf
full outer join company_dim as cd
on jpf.company_id = cd.company_id
Limit 10;

Describe table_constraints;


select * from 
information_schema.table_constraints;

explain
select jpf.job_title as company_name,
count(jpf.job_title) as company_count
from job_postings_fact as jpf
left join company_dim as cd
on jpf.company_id = cd.company_id
group by jpf.job_title;
