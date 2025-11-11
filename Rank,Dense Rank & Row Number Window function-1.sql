

CREATE TABLE Students (
    student_name VARCHAR(100),
    subject VARCHAR(100),
    marks INT
);


INSERT INTO Students (student_name, subject, marks)
VALUES 
-- Marks for Alice
('Alice', 'Math', 85),
('Alice', 'Science', 88),
('Alice', 'English', 92),

-- Marks for Bob
('Bob', 'Math', 90),
('Bob', 'Science', 78),
('Bob', 'English', 85),

-- Marks for Charlie
('Charlie', 'Math', 85),
('Charlie', 'Science', 82),
('Charlie', 'English', 80),

-- Marks for David
('David', 'Math', 92),
('David', 'Science', 91),
('David', 'English', 89),

-- Marks for Eve
('Eve', 'Math', 90),
('Eve', 'Science', 85),
('Eve', 'English', 87),

-- Marks for Frank
('Frank', 'Math', 75),
('Frank', 'Science', 72),
('Frank', 'English', 78),

-- Marks for Grace
('Grace', 'Math', 85),
('Grace', 'Science', 89),
('Grace', 'English', 90);
---------------------------------------------------------------------------------------

select * from students


/*
This query adds a new column (named Row Number) to the result set that shows a unique sequential number for each row,
based on the order of marks (highest to lowest).
*/

--Row_number --> In case of tie row numbers are assigned ran
select *,ROW_NUMBER() over(order by marks desc) as [Row Number]
from Students

--Rank --> if there's a tie next rank/tanks will be skipped
select *,rank() over(order by marks desc) as [Rank Function]
from Students
/*
*] The RANK() window function assigns a ranking number to each row based on
   the order you specify (here, by marks DESC).

   WHY WE USE :---
*] Identify positions with gaps after ties (like how sports or competition rankings work).
*] Preserve the true ranking order even when scores tie.
*/



--Dense_Rank--> if there's a tie ranks will not be skipped
select *,DENSE_RANK() over(order by marks desc) as [Dense Rank]
from Students
/*
*] This query assigns a ranking to each student based on their marks, 
   in descending order (highest marks first).
*] It adds a new column called Dense Rank showing each student’s rank.
*] We use DENSE_RANK() when we want to rank rows without skipping ranks 
   if there are ties (equal values).
   */
-----------------------------------------------------------------------

select *,ROW_NUMBER() over(order by marks asc) as [Row Number]
from Students

select *,rank() over(order by marks asc) as [Rank Function]
from Students

select *,DENSE_RANK() over(order by marks asc) as [Dense Rank]
from Students
