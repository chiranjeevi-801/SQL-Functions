
/*

How It Works:---

*] FIRST_VALUE(column_name) tells SQL: “Give me the first value of this column within my window.”
*] OVER defines the window — how rows are grouped and ordered.
*] PARTITION BY divides the result set into groups (optional).
*] ORDER BY specifies the order to determine which value is "first."
*] Frame clause (e.g., ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) can change how the function looks at rows.
*] FIRST_VALUE() doesn’t skip NULLs unless you filter them out manually.
*/

create database [window function]

use [window function]

CREATE TABLE EmployeeSalaries (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Salary INT,
    Department VARCHAR(50)
);


INSERT INTO EmployeeSalaries (EmployeeID, EmployeeName, Salary, Department)
VALUES
(1, 'Alice', 50000, 'HR'),
(2, 'Bob', 60000, 'HR'),
(3, 'Charlie', 55000, 'HR'),
(4, 'David', 75000, 'Finance'),
(5, 'Eve', 80000, 'Finance'),
(6, 'Frank', 72000, 'Finance'),
(7, 'Grace', 90000, 'IT'),
(8, 'Heidi', 95000, 'IT'),
(9, 'Ivan', 87000, 'IT');

-----------------------------------------------------------------------------------------


select * from  EmployeeSalaries

select * ,
FIRST_VALUE(EmployeeName) over(order by salary asc)[minimum Salary]
from EmployeeSalaries



select * ,
FIRST_VALUE(EmployeeName) over(order by salary asc)[ Emp minimum Salary],
FIRST_VALUE(Salary) over(order by salary asc)[minimum Salary]
from EmployeeSalaries



select * ,
FIRST_VALUE(EmployeeID) over(partition by department order by salary)[First value]
from EmployeeSalaries



select * ,
FIRST_VALUE(EmployeeID) over(partition by department order by salary desc)[First value]
from EmployeeSalaries

select * ,
FIRST_VALUE(EmployeeID) over(partition by department order by salary)[First value EID],
FIRST_VALUE(EmployeeID) over(partition by department order by salary desc)[First value EName]
from EmployeeSalaries