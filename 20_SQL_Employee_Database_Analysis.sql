-- SQL Coding Practice
-- Mini Project: Employee Database Analysis

-- 1. Display all employees
SELECT * FROM Employees;

-- 2. Total number of employees
SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 3. Department-wise employee count
SELECT Department, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY Department;

-- 4. Average salary by department
SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- 5. Highest paid employee
SELECT FirstName, LastName, Salary
FROM Employees
ORDER BY Salary DESC
LIMIT 1;

-- 6. Second highest salary
SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- 7. Employees earning above average salary
SELECT FirstName, LastName, Salary
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- 8. Department with highest total salary
SELECT Department, SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY Department
ORDER BY TotalSalary DESC
LIMIT 1;

-- 9. Salary classification
SELECT FirstName, Salary,
CASE
    WHEN Salary >= 40000 THEN 'High'
    WHEN Salary >= 30000 THEN 'Medium'
    ELSE 'Low'
END AS SalaryCategory
FROM Employees;

-- 10. Final employee summary
SELECT Department,
       COUNT(*) AS TotalEmployees,
       AVG(Salary) AS AverageSalary,
       MAX(Salary) AS HighestSalary,
       MIN(Salary) AS LowestSalary
FROM Employees
GROUP BY Department;