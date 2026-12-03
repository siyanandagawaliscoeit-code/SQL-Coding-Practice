-- Create Departments Table
CREATE TABLE Departments (
    DepartmentName VARCHAR(50) PRIMARY KEY,
    Location VARCHAR(50)
);

-- Insert Department Data
INSERT INTO Departments VALUES
('IT', 'Pune'),
('HR', 'Mumbai'),
('Finance', 'Nagpur');

-- INNER JOIN
SELECT Employees.FirstName, Employees.LastName,
       Departments.DepartmentName
FROM Employees
INNER JOIN Departments
ON Employees.Department = Departments.DepartmentName;

-- LEFT JOIN
SELECT Employees.FirstName, Departments.DepartmentName
FROM Employees
LEFT JOIN Departments
ON Employees.Department = Departments.DepartmentName;