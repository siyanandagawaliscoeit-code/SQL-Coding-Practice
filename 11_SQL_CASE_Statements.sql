-- SQL Coding Practice
-- Topic: CASE Statements

-- 1. Categorize Employees by Salary
SELECT FirstName, Salary,
CASE
    WHEN Salary >= 40000 THEN 'High Salary'
    WHEN Salary >= 30000 THEN 'Medium Salary'
    ELSE 'Low Salary'
END AS SalaryCategory
FROM Employees;

-- 2. Department Classification
SELECT FirstName, Department,
CASE
    WHEN Department = 'IT' THEN 'Technology'
    WHEN Department = 'HR' THEN 'Human Resources'
    WHEN Department = 'Finance' THEN 'Finance Team'
    ELSE 'Other Department'
END AS DepartmentCategory
FROM Employees;

-- 3. Salary Status
SELECT FirstName, Salary,
CASE
    WHEN Salary > 35000 THEN 'Above 35000'
    WHEN Salary = 35000 THEN 'Equal to 35000'
    ELSE 'Below 35000'
END AS SalaryStatus
FROM Employees;