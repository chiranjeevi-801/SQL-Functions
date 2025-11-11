

select * from Students

select *,ROW_NUMBER() over(partition by subject order by marks desc)[Row Number]
from students
/*
*] ROW_NUMBER() assigns a unique sequential integer starting at 1 to each row within its partition, 
   following the sort order.
*/

select *,row_number() over(partition by subject order by marks) [Row Number Asc]
from students

select *,row_number() over(partition by student_name order by marks desc) [Row Number Asc]
from students

select *,rank() over(partition by student_name order by marks desc) [Rank Desc]
from students


select *,rank() over(partition by subject order by marks desc) [Rank Desc]
from students

select*,DENSE_RANK() over(partition by subject order by marks desc)[Dense Rank Desc]
from students

select*,DENSE_RANK() over(partition by subject order by marks asc)[Dense Rank Desc]
from students