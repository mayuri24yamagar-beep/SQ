# SQL Project: Superstore 
# 1. Introduction
# In this project the Dataset containing Sales & Profits of a Superstore. To understand which products, regions, categories and customer segments they should target or avoid. 
# Various SQL operations are performed, including CRUD operations, joins, aggregations, constraints, and advanced queries.

#2.Data Description
--  The dataset downloaded from kaggle website(https://www.kaggle.com/datasets).

#3.SQL Queries
-- To import a database into MySQL Workbench
-- Show the Table
select * from superstore;
select * from Product;
select * from Order1;

# 4. SQL Queries for Various Concepts
# 🔹 Select query
-- Display any Customer name
select CustomerName from superstore;

# 🔹 Desc query
-- Describe the column attributes and values.
desc superstore;
# 🔹 Where Clause by Using AND, OR and NOT Operators
-- select Category name Who's sales is greater then 20 and Profit is greater than 50
select Category from superstore
where Sales>20 and Profit>50;

-- select Category name Who's sales is greater then 20 or Profit is greater than 50
select Category from superstore
where Sales>20 or Profit>50;

--  write an sql query where Region is not West
select * from superstore
where Region!='West';


# 🔹IN and NOT IN operator
-- Write Query to find segment are consumer and Home office
select * from superstore
where Segment in ('Consumer','Home Office');

-- Write Query to find segment are  not consumer and Home office
select * from superstore
where Segment  not in ('Consumer','Home Office');

# 🔹BETWEEN and NOT BETWEEN Operator
-- Filter out data for which Row id is in range 50 t0 100
select * from superstore
where RowID between 50 and 100;

-- Filter out data for which sales is not in range 20 to 40
select * from superstore
where Sales  not between 20 and 40;

# 🔹Like operator
-- find all Customers names which starts with 'C'
select CustomerName  from superstore
where CustomerName like 'C%';

# 🔹Count
-- count  total number of Customer
select Count(CustomerName) from superstore;

# 🔹select distinct 
-- Write an sql query to find distinct segment
select distinct(Segment) from superstore;

-- Count of distinct values in a column
select  count(distinct Segment) from superstore;

# 🔹delete,truncate,drop
# delete
select * from superstore;
delete from superstore where RowId=1;
set sql_safe_updates=0;

#Truncate the Superstore table (removes all data but keeps structure)
TRUNCATE TABLE superstore;

# Drop the entire Superstore table
DROP TABLE superstore;

-- 🔹 ALTER & UPDATE
-- add new address column into table
alter table superstore
ADD COLUMN Address VARCHAR(255);

-- Update a Customer Name
set SQL_SAFE_UPDATES=0;
UPDATE superstore set CustomerName='Clarie' WHERE CustomerID='CG-12520';

# 🔹LIMIT & ORDER BY
-- Display top 10 Products of the superstore table
 select distinct( Sub_Category) from superstore
 order by Sub_Category desc
 limit 10;
 
 
# 🔹Arithematic Expressions/Aggregation operation
 select max(Profit) from superstore;
 select min(Sales) from superstore;

# 🔹 JOINS
-- Inner join to get customerName buy product
select CustomerName,ProductName from superstore s
inner join product p on s.CustomerID=p.ProductID;

# 🔹Constraints Example
 ALTER TABLE superstore MODIFY CustomerID varchar(1000) NOT NULL;
 select * from superstore;
 
# 🔹GROUP BY & HAVING
-- Write an sql query to fetch number ofcustomer in every catrgory from superstore
select Category,count(CustomerID) as Number_of_Customer from superstore
group by Category
having count(CustomerID);

# 🔹 UNION & UNION ALL
-- Union
create table Begin_10 as (select * from superstore limit 10);
create table Last_10 as (select * from superstore limit 990,10);
  
select * from Begin_10
 union
select * from Last_10;

-- Union All
select * from Begin_10
 union all
select * from Last_10;

# 🔹 SQL Views
--  create a Customer join view, display the view
create view Customer as 
select CustomerName,ProductName from superstore s
inner join product p on s.CustomerID=p.ProductID;
select * from Customer;

-- 🔹 CASE Statement
-- Use Case Statement
SELECT CustomerName, Quantity,
CASE
    WHEN Quantity >5 THEN 'More Quantity'
    WHEN Quantity = 5 THEN 'Same Quantity'
    ELSE 'Less Quantity'
END AS QuantityText
FROM superstore;

-- 🔹 String Functions
-- Convert Customer name in Uppercase
select upper(CustomerName)  as UpperCase from superstore;

-- Get the length of Category names
select Category, length(Category) from superstore;


-- 🔹 Subqueries
-- Find number of customer in every region
select * from superstore;
select Region,count(CustomerID) as Number_of_customer from superstore
where Region  In(select Region from superstore)
group by Region
having count(CustomerID)>100;

-- Find the Subcategory  with most sale
SELECT Sub_Category 
FROM superstore
WHERE RowID = (SELECT RowID FROM superstore GROUP BY RowID ORDER BY COUNT(RowID) DESC LIMIT 1);

-- 5. Conclusion
-- This superstore database now supports: ✅ Storing and managing customer info,sales profit
-- ✅ Performing CRUD operations (Insert, Update, Delete)
-- ✅ Using JOINS, GROUP BY, HAVING, ORDER BY, LIMIT, CASE, STRING FUNCTIONS, UNION, and SUBQUERIES
-- ✅ Applying constraints, aggregations, and modifications 