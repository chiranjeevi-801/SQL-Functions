/*
isnull,coalesce functions:---
Both ISNULL() and COALESCE() are used in SQL to replace NULL values with something
else — so your result doesn’t show blanks or nulls.
*/
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address VARCHAR(255)
);


INSERT INTO Customers (CustomerID, FirstName, LastName, Email, PhoneNumber, Address)
VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@example.com', '555-1234', '123 Elm St'),
(2, 'Bob', 'Smith', NULL, '555-5678', NULL),
(3, 'Charlie', 'Williams', 'charlie.williams@example.com', NULL, '456 Oak St'),
(4, 'Diana', 'Brown', NULL, NULL, '789 Pine St'),
(5, 'Eve', 'Davis', 'eve.davis@example.com', '555-8765', NULL);


---------------------------------------------------------------

select* from Customers

/*
 Isnull:--
 Used to replace one NULL value with a default value.
 */

select isnull(null,'1st value null')

select isnull('abx',null)

select isnull(null,null)


/*
 coalesce:---
 Used to return the first non-NULL value from a list of values.

 */


select coalesce('A','B','C')

select coalesce(null,'B','C')

select coalesce(null,null,'C')

------------------------------------------------------------------------

select * from Customers

select CustomerID,email,phonenumber from Customers

select Customerid,isnull(email,'Email NA'),isnull(phonenumber,'Ph No NA')from Customers

select Customerid,coalesce(email,phonenumber,'Contact NA')[Coalesce Function] from Customers

/*

Function	Purpose	                Works with	          Example
ISNULL()	Replace one NULL	    2 values only	     ISNULL(bonus, 0)
COALESCE()	Pick first non-NULL	    Multiple values	     COALESCE(phone1, phone2, 'No phone')

*/