--DDL DML commands  
-- We can use if not exits and if exists as if condition to check if the database was already exits when creating/drop one as below
-- .read commands.sql
use data_jobs;
Drop database  if exists job_mart;

create database if not exists Job_mart;

--drop database if exists Job_mart;


select *
from information_schema.schemata;


Use Job_mart;
create schema if not exists staging;

-- Drop schema staging

Create table if not exists staging.preferred_roles (
    role_id Integer Primary key, 
    role_name VARCHAR
);

-- drop table staging.preferred_roles;

select * 
from information_schema.tables
where table_catalog='Job_mart';


insert into staging.preferred_roles(role_id, role_name)
values (1, 'Data engineer'), (2, 'Data analyst'), (3, 'software engineer');

select * from staging.preferred_roles;

-- Alter

Alter table staging.preferred_roles
add column preferred_role boolean;

--Alter table staging.preferred_roles
--drop column preferred_role;

-- update

Update staging.preferred_roles
set preferred_role ='True'
where role_id=1 or role_id=2;

update staging.preferred_roles
set preferred_role='False'
where role_id=3;

-- Alter rename

Alter table staging.preferred_roles
rename to priority_roles;

select * from staging.priority_roles;

Alter table staging.priority_roles
rename column preferred_role to priority_lvl;

Alter table staging.priority_roles
alter column priority_lvl type Integer;

Update staging.priority_roles
set priority_lvl=3
where role_id=3;

select * from staging.priority_roles;