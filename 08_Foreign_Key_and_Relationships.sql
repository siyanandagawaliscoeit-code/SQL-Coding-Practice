-- SQL Coding Practice
-- Topic: Foreign Key and Relationships

-- Create Department Table
CREATE TABLE DepartmentDetails (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

-- Insert Departments
INSERT INTO DepartmentDetails VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');

-- Create Employee Table
CREATE TABLE EmployeeDetails (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50) NOT NULL,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID)
    REFERENCES DepartmentDetails(DepartmentID)
);

-- Insert Employees
INSERT INTO EmployeeDetails VALUES
(1, 'Siya', 101),
(2, 'Rahul', 102),
(3, 'Priya', 103);

-- Display Employee Details with Department
SELECT EmployeeDetails.EmployeeName,
       DepartmentDetails.DepartmentName
FROM EmployeeDetails
INNER JOIN DepartmentDetails
ON EmployeeDetails.DepartmentID =
   DepartmentDetails.DepartmentID;