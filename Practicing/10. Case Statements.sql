-- Case Statements

Select  first_name, last_name, age,
case
	when age <=30 then 'young'
    when age between 31 and 50 then 'Old'
    when age >=50 then 'Grandie'
end as age_bracket
From employee_demographics
;

-- pay increase and bonus
-- <50000 = 5%
-- > 50000 = 7%
-- Finance = 10% bonus

Select first_name, last_name, salary,
case 
	when salary< 50000 then salary * 1.05
    when salary > 50000 then salary * 1.07
end as new_salary,
case
	when dept_id = 6 then salary * 0.10
end as bonus
from employee_salary
;

Select *
from employee_salary;
Select *
from parks_departments;
