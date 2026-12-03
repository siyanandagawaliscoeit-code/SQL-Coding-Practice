-- SQL Coding Practice
-- Topic: Employee Data Analysis

-- 1. Total Employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 2. Department-wise Employee Count
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- 3. Average Salary
SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- 4. Highest Paid Employee
SELECT FirstName, LastName, Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 1;

-- 5. Lowest Paid Employee
SELECT FirstName, LastName, Salary
FROM Employees
ORDER BY Salary ASC
LIMIT 1;

-- 6. Total Salary by Department
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;

-- 7. Employees Earning Above 35000
SELECT *
FROM Employees
WHERE Salary > 35000;

-- 8. Department with More Than One Employee
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;