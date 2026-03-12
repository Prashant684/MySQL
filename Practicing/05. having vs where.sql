-- Having vs Where

Select gender, AVG(age)
FROM employee_demographics
Where avg(age) > 40
group by gender
;
/* Why this causes an error
SQL execution order (simplified):
FROM
WHERE
GROUP BY
HAVING
SELECT
ORDER BY
Since WHERE runs before GROUP BY, the database is still looking at individual rows, not grouped results.
But AVG(age) only exists after grouping, so SQL throws an error.*/

Select gender, AVG(age)
FROM employee_demographics
group by gender
having avg(age) >40
;


select occupation, avg(salary)
from employee_salary
where occupation like '%manager%'
group by occupation
having avg(salary) > 75000
;






