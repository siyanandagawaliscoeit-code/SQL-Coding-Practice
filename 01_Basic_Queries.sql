
-- SQL Coding Practice
-- Topic: Basic SQL Queries

-- Create Database
CREATE DATABASE CompanyDB;

-- Select Database
USE CompanyDB;

-- Create Employee Table
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Insert Records
INSERT INTO Employees VALUES
(1, 'Siya', 'Nandagawali', 'IT', 35000),
(2, 'Rahul', 'Sharma', 'HR', 30000),
(3, 'Priya', 'Patil', 'Finance', 40000),
(4, 'Amit', 'Verma', 'IT', 45000);

-- Display All Employees
SELECT * FROM Employees;

-- Select Specific Columns
SELECT FirstName, Department FROM Employees;

-- Filter Employees
SELECT * FROM Employees
WHERE Department = 'IT';

-- Sort Employees by Salary
SELECT * FROM Employees
ORDER BY Salary DESC;

-- Update Employee Salary
UPDATE Employees
SET Salary = 38000
WHERE EmployeeID = 1;

-- Delete Employee Record
DELETE FROM Employees
WHERE EmployeeID = 4;
