
-- Data Base Company_DB
CREATE DATABASE Company_DB;
USE Company_DB;

-- 2CREATE TABLES
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY AUTO_INCREMENT,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2),
    JoinDate DATE,
    PerformanceRating INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- INSERT SAMPLE DATA
INSERT INTO Departments (DeptName, Location) VALUES
('HR', 'Chennai'),
('Finance', 'Bangalore'),
('IT', 'Hyderabad'),
('Marketing', 'Pune');

INSERT INTO Employees (EmpName, DeptID, Salary, JoinDate, PerformanceRating) VALUES
('Aarav', 3, 75000, '2022-06-15', 5),
('Diya', 2, 60000, '2023-02-01', 4),
('Ravi', 1, 45000, '2024-03-20', 3),
('Meena', 3, 82000, '2021-11-10', 5),
('Karan', 4, 50000, '2022-12-25', 2),
('Sneha', 2, 70000, '2023-07-05', 4),
('Vikram', 3, 65000, '2024-01-12', 3);

Select * From Departments;
Select * From Employees;
-----------------------------------------------------------------------------------------------

-- Single Row Subquery Questions 
---------------------------------
-- 1 --
Select Avg(salary) From Employees; -- 63857.142857

Select * 
From Employees 
Where Salary > (
			   Select Avg(salary) 
               From Employees
               );

-- 2 --
Select Salary
From Employees
Where Empname = 'Ravi'; -- 45000.00

Select *
From Employees
Where Salary > (
			    Select Salary
				From Employees
				Where Empname = 'Ravi'); 
                
-- 3 --
Select JoinDate
From Employees
Where Empname = 'Meena'; -- 2021-11-10

Select * From Employees
Where Joindate > (
					Select JoinDate
					From Employees
					Where Empname = 'Meena');

-- 4 --

Select Avg(salary) 
From Employees
Where Deptid = 3; -- 74000.00

Select * From Employees
Where Salary > 
			(
            Select Avg(salary) 
			From Employees
			Where Deptid = 3
            );

-- 5 --

Select Avg(PerformanceRating) 
From Employees; -- 3.7143

Select * 
from Employees
Where PerformanceRating > (
						  Select Avg(PerformanceRating) 
						  From Employees
                          );

-------------------------------------------------------------------------
Select * From Departments;
Select * From Employees;

-- Multi Row Subquery Questions 
--------------------------------
-- 1 --

Select Location From departments
Where Location in ('Chennai','Bangalore');

Select * from Employees
Where DeptID IN (Select DeptID From departments
Where Location in ('Chennai','Bangalore'));

-- 2 --

Select DeptID 
From departments
Where Location = 'Pune'; -- DeptID- 4,Null

Select * from Employees
Where DeptID IN (Select DeptID From departments
Where Location = 'Pune'); 

-- 3 --
Select salary 
FROM Employees
WHERE DeptID = 4 ; -- 50000

SELECT *
FROM employees
WHERE Salary > ANY (Select 
					salary 
                    FROM Employees
			WHERE DeptID = 4); -- 50000.00 - single row result
    
-- 4 --

Select salary 
FROM Employees
WHERE DeptID = 1;
-----------------
SELECT *
FROM employees
WHERE Salary > ALL (Select 
					salary 
                    FROM Employees
					WHERE DeptID = 1); -- 45000
--------------------------------------------------                    
SELECT *
FROM employees
WHERE Salary > ALL
(
select e.salary
from 
employees e
Join 
Departments d
ON e.Deptid = d.Deptid
Where d.Deptname = 'HR'
);

-------------------------------------------------

-- 5 --
Select PerformanceRating = 5
From Employees; -- (1,0,0,1,0,0,0)

Select * 
from Employees
Where PerformanceRating IN (
						  Select Deptid 
						  From Employees
                          Where PerformanceRating = 5 -- Aarav , Meena - 3
                          );
---------------------------------------------------------------------------------

-- Correlated Subquery Questions
-- 1 --
SELECT 
EmpName,
Salary,
DeptID
FROM Employees AS E1
WHERE 
	Salary >
			 (
             SELECT Avg(Salary)  -- 63857.142857
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
--------------------------------------------------------
-- 2 --

SELECT 
EmpName,
Salary,
DeptID
FROM Employees AS E1
WHERE 
	Salary =
			 (
             SELECT Max(Salary)  -- 82000.00
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
 --------------------------------------------------      
 -- 3 --
SELECT 
EmpName,
Salary,
PerformanceRating,
DeptID
FROM Employees AS E1
WHERE 
	PerformanceRating >
			 (
             SELECT AVG(PerformanceRating)  -- 3.7143
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
---------------------------------------------------------------------
-- 4 --
SELECT 
EmpName,
Salary,
JoinDate
FROM Employees AS E1
WHERE 
	JoinDate >
			 (
             SELECT min(JoinDate)  --2021-11-10
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
------------------------------------------------------------------

-- 5 --
SELECT 
EmpName,
Salary
FROM Employees AS E1
WHERE 
	Salary <
			 (
             SELECT Max(Salary)  -- 82000.00
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
---------------------------------------------------------

-- 6 --

SELECT 
EmpName,
Salary,
DeptID
FROM Employees AS E1
WHERE 
	Salary =
			 (
             SELECT MIN(Salary)  -- 45000.00
             FROM Employees AS E2  
             WHERE 
             E2.DeptID = E1.DeptID
             );
------------------------------------------------------------------
-- 7 --
SELECT 
DeptID, 
DeptName
FROM departments
WHERE DeptID IN
			 (
             SELECT DeptID
             FROM Employees
             WHERE Salary = '70000' 
             );
---------------------------------------------------------
-- 8 --

SELECT *
FROM Employees E1
WHERE Salary > ANY 
(
    SELECT Salary
    FROM Employees E2
    WHERE E2.DeptID = E1.DeptID
      AND E2.EmpID <> E1.EmpID
);

---------------------------------------------------
-- 9 --
SELECT *
FROM Employees E1
WHERE 1 =
(
 SELECT COUNT(*)
    FROM Employees E2
    WHERE E2.DeptID = E1.DeptID
);

-----------------------------------------------------
-- 10 --

SELECT *
FROM Employees E1
WHERE Salary >
(
    SELECT AVG(E2.Salary)
    FROM Employees E2
    WHERE E2.JoinDate > E1.JoinDate
);