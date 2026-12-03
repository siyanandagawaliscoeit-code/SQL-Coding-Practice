-- SQL Coding Practice
-- Topic: UNION and UNION ALL

-- 1. UNION
SELECT FirstName AS EmployeeName
FROM Employees
WHERE Department = 'IT'

UNION

SELECT FirstName
FROM Employees
WHERE Department = 'HR';

-- 2. UNION ALL
SELECT FirstName AS EmployeeName
FROM Employees
WHERE Department = 'IT'

UNION ALL

SELECT FirstName
FROM Employees
WHERE Department = 'HR';

-- 3. UNION with Department
SELECT FirstName, Department
FROM Employees
WHERE Salary >= 35000

UNION

SELECT FirstName, Department
FROM Employees
WHERE Department = 'HR';