-- SQL Coding Practice
-- Topic: Common Table Expressions (CTE)

-- 1. Basic CTE
WITH EmployeeCTE AS (
    SELECT FirstName, Department, Salary
    FROM Employees
)
SELECT * FROM EmployeeCTE;

-- 2. Employees earning above average salary
WITH AverageSalary AS (
    SELECT AVG(Salary) AS AvgSalary
    FROM Employees
)
SELECT FirstName, Salary
FROM Employees
WHERE Salary > (SELECT AvgSalary FROM AverageSalary);

-- 3. Department-wise average salary
WITH DepartmentSalary AS (
    SELECT Department, AVG(Salary) AS AvgSalary
    FROM Employees
    GROUP BY Department
)
SELECT *
FROM DepartmentSalary
WHERE AvgSalary > 30000;

-- 4. Highest paid employee
WITH RankedEmployees AS (
    SELECT FirstName, Department, Salary,
           RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE SalaryRank = 1;