-- Subqueries

Select * 
from employee_demographics
where employee_id IN (
	Select employee_id
    from employee_salary
    where dept_id = 1
)
;

Select first_name, salary, 
 (select avg(salary) 
	from employee_salary)
from employee_salary
group  by first_name, salary
;


Select gender, avg(age), max(age), min(age), count(age) 
from employee_demographics
group by gender;

Select gender, avg(`max(age)`)
from 
(Select gender, avg(age), max(age), min(age), count(age) 
from employee_demographics
group by gender) as agg_table
group by gender
;