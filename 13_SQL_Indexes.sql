-- SQL Coding Practice
-- Topic: SQL Indexes

-- 1. Create Index on Employee Name
CREATE INDEX idx_employee_name
ON Employees(FirstName);

-- 2. Create Index on Department
CREATE INDEX idx_department
ON Employees(Department);

-- 3. Search Employee using Indexed Column
SELECT *
FROM Employees
WHERE FirstName = 'Siya';

-- 4. Display Employees by Department
SELECT *
FROM Employees
WHERE Department = 'IT';

-- 5. Drop Index
DROP INDEX idx_department;