-- SQL Coding Practice
-- Topic: SQL Views

-- 1. Create a View
CREATE VIEW IT_Employees AS
SELECT EmployeeID, FirstName, LastName, Salary
FROM Employees
WHERE Department = 'IT';

-- 2. Display View
SELECT * FROM IT_Employees;

-- 3. Create High Salary View
CREATE VIEW High_Salary_Employees AS
SELECT FirstName, Department, Salary
FROM Employees
WHERE Salary > 35000;

-- 4. Display High Salary View
SELECT * FROM High_Salary_Employees;