-- Joins 
-- Allow combine 2 or more tables if they have any common column. 
-- The column name need not be the same but the data should be the same

Select * 
from employee_demographics;

Select *
From employee_salary;

-- 1. Inner Join- Intersection of all the tables

Select *
from employee_demographics
Inner Join employee_salary
	ON employee_id = employee_id
;
# gives an error as we dont know which employee_id is which. 

Select *
from employee_demographics
Inner Join employee_salary
	ON employee_demographics.employee_id = employee_salary.employee_id
;

Select *
from employee_demographics as dem
Inner Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
;

Select employee_id, age, occupation
from employee_demographics as dem
Inner Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
;
# error as we have not specified employee id from which table. 

Select dem.employee_id, age, occupation
from employee_demographics as dem
Inner Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
;

-- 2. Outer Joins- It can be Left outer join or Right outer Join

Select *
from employee_demographics as dem
Left Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
;

Select *
from employee_demographics as dem
Right Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
;

-- 3. Self Join- 

Select *
from employee_salary as emp1
join employee_salary as emp2
	on emp1.employee_id = emp2.employee_id
;

#now suppose we want to assign a secret santa to every employee this is where self join comes in action.

Select *
from employee_salary as emp1
join employee_salary as emp2
	on emp1.employee_id +1 = emp2.employee_id
;

# now we want to just view some of the details.
Select emp1.employee_id as emp_santa,
	emp1.first_name as first_name_santa,
	emp1.last_name as last_name_santa,
    emp2.employee_id as emp_name,
	emp2.first_name as first_name_santa,
	emp2.last_name as last_name_santa
from employee_salary as emp1
join employee_salary as emp2
	on emp1.employee_id +1 = emp2.employee_id
;

-- 4. Joining multiple tables

select *
from parks_departments
;


Select *
from employee_demographics as dem
Inner Join employee_salary as sal
	ON dem.employee_id = sal.employee_id
Inner Join parks_departments as pd
	on sal.dept_id= pd.department_id
;




