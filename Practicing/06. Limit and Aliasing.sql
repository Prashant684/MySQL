-- LIMIT & Aliasing
# limit- how many rows you want in your output

Select * 
From employee_demographics
Order by age desc
Limit 3
;

Select * 
From employee_demographics
Order by age desc
Limit 2, 1
;
# start at 2nd position and take 1 tuple after it.

# Aliasing - change the name of the column 

Select gender, Avg(age) As avg_age
from employee_demographics
group by gender
;

Select gender, Avg(age) avg_age
from employee_demographics
group by gender
;
# you could also avoid the keyword 'as' 