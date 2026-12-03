
-- SQL Coding Practice
-- Topic: Filtering and Sorting

-- 1. Display Employees from IT Department
SELECT *
FROM Employees
WHERE Department = 'IT';

-- 2. Employees with Salary Greater Than 30000
SELECT *
FROM Employees
WHERE Salary > 30000;

-- 3. Employees with Salary Between 30000 and 40000
SELECT *
FROM Employees
WHERE Salary BETWEEN 30000 AND 40000;

-- 4. Employees from IT or HR Department
SELECT *
FROM Employees
WHERE Department IN ('IT', 'HR');

-- 5. Employees Whose First Name Starts with 'S'
SELECT *
FROM Employees
WHERE FirstName LIKE 'S%';

-- 6. Employees Whose Salary is Not Equal to 35000
SELECT *
FROM Employees
WHERE Salary <> 35000;

-- 7. Sort Employees by Salary (Ascending)
SELECT *
FROM Employees
ORDER BY Salary ASC;

-- 8. Sort Employees by Salary (Descending)
SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 9. Sort Employees by Department
SELECT *
FROM Employees
ORDER BY Department ASC;

-- 10. Display Top 2 Employees by Salary
SELECT *
FROM Employees
ORDER BY Salary DESC
LIMIT 2;
