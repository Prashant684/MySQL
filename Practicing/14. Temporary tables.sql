-- Temporary Tables - Store intermediate queries for complex queries

 -- 2 ways
 
 #1. 
 Create Temporary table temp_table
 ( first_name varchar(50),
 last_name varchar(50),
 favourite_movie varchar(100)
 );

Select *
from temp_table
;

Insert Into temp_table
values( 'Alex' , 'Freberg' , 'Lord of the rings')
;

select *
from temp_table;

# 2. 
Select * 
from employee_salary
;

Create temporary table salary_over_50k
Select * 
from employee_salary
where salary >= 50000
;

Select *
from salary_over_50k;

# temp tables last for a session, even if you create a new sql file and write your query. 
# they only vanish when you logout the session and then reopen it

































