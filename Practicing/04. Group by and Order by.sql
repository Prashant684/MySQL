-- GROUP BY

Select *
FROM employee_demographicsemployee_demographics
;

Select gender
FROM employee_demographics
group by gender
;

Select gender, AVG(age), max(age), min(age), count(age)
FROM employee_demographics
group by gender
;

Select occupation, salary
FROM employee_salary
group by occupation, salary
;


-- ORDER BY

Select *
FROM employee_demographics
order by first_name
;

Select *
FROM employee_demographics
order by first_name desc
;

Select *
FROM employee_demographics
order by gender, age 
;

Select *
FROM employee_demographics
order by gender, age desc
;


Select *
FROM employee_demographics
order by age, gender
;

Select *
FROM employee_demographics
order by 5,4
;
# position of columns










