
--LAG() → looks backward (previous row)

select * from ProfitData

-- To add a new column that shows previous month's profit for each product 
select *,
lag(Profit) over(partition by product order by monthnumber) [Lag Function]
from ProfitData

/*
We don't want product column in  the output but w want each month's to profit to be show by monthnumber 
and monthname,Also a new column should be added to show previous month's total profoit
*/

select MonthNumber,MonthName,Sum(profit)[Total Profit for Month]
from ProfitData
group by monthNumber,MonthName 
order by MonthNumber


select MonthNumber,MonthName,Sum(profit)[Total Profit for Month],
lag(sum(profit)) over(order by monthnumber) [Previous Month's Total Profit]
from ProfitData
group by monthNumber,MonthName 
order by MonthNumber