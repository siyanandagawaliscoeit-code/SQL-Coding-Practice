
-- SQL Coding Practice
-- Topic: Aggregate Functions

-- Count Total Employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- Calculate Average Salary
SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- Find Maximum Salary
SELECT MAX(Salary) AS HighestSalary
FROM Employees;

-- Find Minimum Salary
SELECT MIN(Salary) AS LowestSalary
FROM Employees;

-- Calculate Total Salary
SELECT SUM(Salary) AS TotalSalary
FROM Employees;

-- Group Employees by Department
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- Average Salary by Department
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- Filter Groups Using HAVING
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;
