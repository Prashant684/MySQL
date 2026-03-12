-- Window Function

Select gender, avg(salary) as avg_salary
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
group by gender
;

Select gender, avg(salary) over(partition by gender)
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
;

Select  dem.first_name, dem.last_name, gender, avg(salary) over(partition by gender)
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
;

Select  dem.first_name, dem.last_name, gender, avg(salary) as avg_salary
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
group by dem.first_name, dem.last_name, gender
;

Select  dem.first_name, dem.last_name, gender, sum(salary) over(partition by gender order by dem.employee_id) as rolling_total
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
;

Select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
row_number() over()
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
;

Select dem.employee_id, dem.first_name, dem.last_name, gender, salary,
row_number() over(partition by gender order by salary desc) as row_num, 
Rank()  over(partition by gender order by salary desc) as rank_num,
dense_rank() over(partition by gender order by salary desc) as dense_rank_num 
from employee_demographics dem
Join employee_salary sal
	on dem.employee_id = sal.employee_id
;


















