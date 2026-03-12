Select *
FROM employee_salary
where first_name='leslie'
;


Select *
FROM employee_salary
where salary>50000
;

Select *
FROM employee_demographics
where gender != 'Female'
;

Select *
FROM employee_demographics
where birth_date > '1985-01-01'
;


-- AND OR NOT-- Logical Operators

Select *
FROM employee_demographics
where birth_date > '1985-01-01'
AND gender != 'Female'
;


Select *
FROM employee_demographics
where birth_date > '1985-01-01'
OR gender != 'Female'
;


Select *
FROM employee_demographics
where birth_date > '1985-01-01'
OR  NOT gender != 'Female'
;


Select *
FROM employee_demographics
where (first_name='leslie' AND age = 44) OR age >55
;


--   LIKE Statement

Select *
FROM employee_demographics
where first_name LIKE  '%a'
;

Select *
FROM employee_demographics
where first_name LIKE  '%er%'
;


Select *
FROM employee_demographics
where first_name LIKE  'a___'
;

Select *
FROM employee_demographics
where first_name LIKE  'a___%'
;

Select *
FROM employee_demographics
where birth_date LIKE '1989%'
;