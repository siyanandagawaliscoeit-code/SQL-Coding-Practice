-- SQL Coding Practice
-- Topic: Advanced Subqueries

-- 1. Employees earning above average salary
SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- 2. Second Highest Salary
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- 3. Employees earning the highest salary in each department
SELECT E.FirstName, E.Department, E.Salary
FROM Employees E
WHERE E.Salary = (
    SELECT MAX(E2.Salary)
    FROM Employees E2
    WHERE E2.Department = E.Department
);

-- 4. Departments with average salary above 35000
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department
HAVING AVG(Salary) > 35000;