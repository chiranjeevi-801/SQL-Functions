
-- LAST_VALUE():--

/*
*] FIRST_VALUE(column) → returns the first value in the ordered window.(Find a starting point)
*] LAST_VALUE(column) → returns the last value in the ordered window.(Find a ending point)
*/

select * from EmployeeSalaries

select*,
LAST_VALUE(EmployeeName) over(order by salary desc)[Emp with Lowest Salary]
from EmployeeSalaries

--Incorrect Query

select*,
LAST_VALUE(EmployeeName) over(order by salary desc) [Emp with Lowest Salary]
from EmployeeSalaries


--correct Query

select*,
LAST_VALUE(EmployeeName)  over(order by salary desc rows between unbounded preceding and unbounded following) [Emp with Lowest Salary]
from EmployeeSalaries


--correct Query
select*,
LAST_VALUE(EmployeeName)  over(order by salary desc rows between unbounded preceding and unbounded following) [Emp with Lowest Salary],
LAST_VALUE(Salary)  over(order by salary desc rows between unbounded preceding and unbounded following) [Lowest Salary]
from EmployeeSalaries



--correct Query
select*,
LAST_VALUE(EmployeeName)  over( partition by department 
order by salary desc rows between unbounded preceding and unbounded following) [Emp with Lowest Salary],
LAST_VALUE(Salary)  over( partition by department order by salary desc rows between unbounded preceding and unbounded following) [Lowest Salary]
from EmployeeSalaries



--correct Query[First value window Fun]
select*,
LAST_VALUE(EmployeeName)  over( partition by department 
order by salary asc rows between unbounded preceding and unbounded following) [Emp with highest Salary],
LAST_VALUE(Salary)  over( partition by department order by salary asc rows between unbounded preceding and unbounded following) [highest Salary]
from EmployeeSalaries



--correct Query[First value window Fun]
select*,
LAST_VALUE(EmployeeName)  over( partition by department 
order by salary desc rows between unbounded preceding and unbounded following) [Emp with highest Salary],
LAST_VALUE(Salary)  over( partition by department order by salary desc rows between unbounded preceding and unbounded following) [highest Salary]
from EmployeeSalaries

