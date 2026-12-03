-- SQL Coding Practice
-- Topic: Window Functions

-- 1. Assign Row Numbers
SELECT
    FirstName,
    Department,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum
FROM Employees;

-- 2. Rank Employees by Salary
SELECT
    FirstName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees;

-- 3. Dense Rank
SELECT
    FirstName,
    Salary,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Employees;

-- 4. Department-wise Salary Ranking
SELECT
    FirstName,
    Department,
    Salary,
    RANK() OVER (
        PARTITION BY Department
        ORDER BY Salary DESC
    ) AS DepartmentRank
FROM Employees;

-- 5. Average Salary by Department
SELECT
    FirstName,
    Department,
    Salary,
    AVG(Salary) OVER (
        PARTITION BY Department
    ) AS DepartmentAverage
FROM Employees;