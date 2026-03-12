-- Stored procedures - save your sql code to be reused again and again

Select *
from employee_salary
where salary >= 50000
;

Create Procedure large_sal()
Select *
from employee_salary
where salary >= 50000
;

call large_sal();



Create Procedure large_sal2()
Select *
from employee_salary
where salary >= 50000
Select *
from employee_salary
where salary >= 10000
;
# mostly we include many queries into on procedure and here you will get an error. 
#to solve this we will use a delimiter.

Delimiter $$
Create Procedure large_sal3()
begin
Select *
from employee_salary
where salary >= 50000;
Select *
from employee_salary
where salary >= 10000;
end $$
# here the $$ sign tells us that when the stored procedure ends and not the ; 
Delimiter ;
# remember to change the delimiter back to ; 

Call large_sal3();

-- Paarameters

Delimiter $$
Create Procedure large_sal4(p_emp_id INT)
begin
Select salary
from employee_salary
where employee_id = p_emp_id
;
end $$
# here the $$ sign tells us that when the stored procedure ends and not the ; 
Delimiter ;

Call large_sal4(1)


