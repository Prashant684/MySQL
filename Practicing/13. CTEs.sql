-- CTEs - Common Table Expression : make a sub query block that you can reference later.

Select gender, avg(salary), max(salary), min(salary), count(salary)
from employee_demographics as dem
Join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
;

# create this with CTE
with CTE_Example as 
(
Select gender, avg(salary) avg_sal, max(salary) max, min(salary) min, count(salary) count
from employee_demographics as dem
Join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
)
Select avg(avg_sal)
from CTE_Example
;

# another way of naming without aliasing
with CTE_Example (Gender, Avg_sal, Max, Min, Count) as 
(
Select gender, avg(salary) avg_sal, max(salary) max, min(salary) min, count(salary) count
from employee_demographics as dem
Join employee_salary as sal
	on dem.employee_id = sal.employee_id
group by gender
)
Select *
from CTE_Example
;


# creating using subquery
Select avg(avg_sal)
from (
	Select gender, avg(salary) avg_sal, max(salary) max, min(salary) min, count(salary) count
	from employee_demographics as dem
	Join employee_salary as sal
		on dem.employee_id = sal.employee_id
	group by gender
) example_subquery
;




# cte can be used only right after it is created and not later on, as CTE doesnt create a table


with CTE_Example as 
(
Select employee_id, gender, birth_date
from employee_demographics 
where birth_date >'1985-01-01'
),
CTE_Example2 as
(
Select employee_id, salary
from employee_salary
where salary > 50000
)
Select *
from CTE_Example
join CTE_Example2 
	on CTE_Example.employee_id = CTE_Example2.employee_id
;
























