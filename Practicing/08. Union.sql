-- Union 

Select age, gender
From employee_demographics
Union
Select first_name, last_name
From employee_salary
;
# never combine any random data together. Always Make a Union of the similar columns.

Select first_name, last_name
From employee_demographics
Union
Select first_name, last_name
From employee_salary
;
# this will not generate any repeated data


Select first_name, last_name
From employee_demographics
Union all
Select first_name, last_name
From employee_salary
;
# this will combine all the data and you will see repeating data

-- use case

Select first_name, last_name, 'old-male' as label
From employee_demographics
Where age >40 and gender ='male' 
Union 
Select first_name, last_name, 'old-female' as label
From employee_demographics
Where age >40 and gender = 'female'
Union 
Select first_name, last_name, 'Highly paid ' as label
From employee_salary
Where salary > 70000 
Order by first_name, last_name
;