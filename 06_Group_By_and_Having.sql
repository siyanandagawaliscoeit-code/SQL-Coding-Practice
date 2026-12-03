-- SQL Coding Practice
-- Topic: GROUP BY and HAVING

-- 1. Count employees in each department
SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department;

-- 2. Average salary by department
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- 3. Total salary by department
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department;

-- 4. Highest salary by department
SELECT Department, MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY Department;

-- 5. Lowest salary by department
SELECT Department, MIN(Salary) AS LowestSalary
FROM Employees
GROUP BY Department;

-- 6. Departments having more than one employee
SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 1;