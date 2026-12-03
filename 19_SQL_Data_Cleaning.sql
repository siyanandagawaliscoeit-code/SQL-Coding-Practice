-- SQL Coding Practice
-- Topic: SQL Data Cleaning

-- 1. Find duplicate employee names
SELECT FirstName, LastName, COUNT(*) AS DuplicateCount
FROM Employees
GROUP BY FirstName, LastName
HAVING COUNT(*) > 1;

-- 2. Find NULL values
SELECT *
FROM Employees
WHERE FirstName IS NULL
   OR LastName IS NULL
   OR Department IS NULL
   OR Salary IS NULL;

-- 3. Remove extra spaces
SELECT TRIM(FirstName) AS CleanFirstName
FROM Employees;

-- 4. Convert names to uppercase
SELECT UPPER(FirstName) AS EmployeeName
FROM Employees;

-- 5. Find employees with salary below 35000
SELECT *
FROM Employees
WHERE Salary < 35000;

-- 6. Replace NULL salary with zero in output
SELECT FirstName,
       COALESCE(Salary, 0) AS CleanSalary
FROM Employees;