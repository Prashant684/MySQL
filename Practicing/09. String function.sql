-- String Function - Build in functions in SQL that  help to deal with strings

-- 1. Length

Select Length('skyfall');

Select first_name, length(first_name)
from employee_demographics
Order by 2
;

-- 2. Upper - all upper case

Select Upper('sky');

-- 3. Lower- all lower case
Select lower('SKy');

Select first_name, upper(first_name)
from employee_demographics
;

-- 4. Trim - remove the whitespace

Select ('     sky     ');
Select Trim('     sky     ');
Select ltrim('     sky     ');
Select rtrim('     sky     ');

-- 5. Selection- select particular number of characters from either side.

Select first_name, 
	left(first_name,4),
	right(first_name,4)	
from employee_demographics
;

-- 6. Substring - 

Select first_name, 
	substring(first_name,3,2),
	birth_date,
    substring(birth_date,6,2) as birth_month
from employee_demographics
order by birth_month
;

-- 7. Replace - replace some character

Select first_name, Replace(first_name, 'a', '8')
from employee_demographics
;

-- 8. Locate

Select Locate('s', 'Prashant')
;

Select first_name, last_name,
concat(first_name, last_name)
from employee_demographics
;

Select first_name, last_name,
concat(first_name, ' ', last_name)
from employee_demographics
;

