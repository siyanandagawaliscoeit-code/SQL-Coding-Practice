-- SQL Coding Practice
-- Topic: Subqueries

-- 1. Employees earning above average salary
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- 2. Employee with highest salary
SELECT *
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);

-- 3. Employees working in IT or HR
SELECT *
FROM Employees
WHERE Department IN (
    SELECT Department
    FROM Employees
    WHERE Department IN ('IT', 'HR')
);

-- 4. Employees earning below 40000
SELECT *
FROM Employees
WHERE Salary < 40000;

-- 5. Department-wise average salary
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;