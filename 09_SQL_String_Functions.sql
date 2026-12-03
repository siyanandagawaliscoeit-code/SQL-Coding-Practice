-- SQL Coding Practice
-- Topic: String Functions

-- 1. Convert names to uppercase
SELECT UPPER(FirstName) AS UppercaseName
FROM Employees;

-- 2. Convert names to lowercase
SELECT LOWER(FirstName) AS LowercaseName
FROM Employees;

-- 3. Find length of names
SELECT FirstName, LENGTH(FirstName) AS NameLength
FROM Employees;

-- 4. Combine first and last names
SELECT FirstName || ' ' || LastName AS FullName
FROM Employees;

-- 5. Extract first three characters
SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS ShortName
FROM Employees;

-- 6. Remove extra spaces
SELECT TRIM('  SQL Practice  ') AS CleanText;