--  LEAD() → looks forward (next row)

create database [profit DB]

use [profit DB]


create database [Profit DB]

use [profit db]

-- Create a table to store monthly profit data for different products
CREATE  TABLE ProfitData (
    MonthNumber INT,
    MonthName VARCHAR(3),
    Product VARCHAR(50),
    Profit INT
);

-- Insert data into the ProfitData table
INSERT INTO ProfitData (MonthNumber, MonthName, Product, Profit) VALUES
(1, 'Jan', 'Product A', 1000),
(2, 'Feb', 'Product A', 1500),
(3, 'Mar', 'Product A', 1200),
(4, 'Apr', 'Product A', 1700),
(5, 'May', 'Product A', 1300),
(6, 'Jun', 'Product A', 1600),
(1, 'Jan', 'Product B', 2000),
(2, 'Feb', 'Product B', 2500),
(3, 'Mar', 'Product B', 2200),
(4, 'Apr', 'Product B', 2700),
(5, 'May', 'Product B', 2300),
(6, 'Jun', 'Product B', 2600);


------------------------------------------------------

select * from ProfitData

-- To add a new column that shows next month's profit for each product
select *,lead(profit) over(partition by product order by monthnumber) [Next Month's Profit]
from ProfitData

/*
We don't want product cloumn in the output but we want wach month's total profit to be show by
monthnumber & monthname ,Also a new column should be added to show next month's total profit.
*/

select monthnumber,monthname,sum(profit)[Total Profit]
from profitData
group by MonthNumber,MonthName
order by MonthNumber   


select monthnumber,monthname,sum(profit)[Total Profit],
lead(sum(profit)) over(order by monthnumber asc)[Next month's Total Profit]
from profitData
group by MonthNumber,MonthName
order by MonthNumber  

/*
*] First query: just summarizes data.
*] Second query: summarizes data and looks ahead to the next month’s total (using LEAD()).
*/