-- SQL Coding Practice
-- Topic: SQL Constraints

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    ProjectCode VARCHAR(20) UNIQUE,
    Budget DECIMAL(10,2) CHECK (Budget > 0),
    Status VARCHAR(20) DEFAULT 'Pending'
);

-- Insert Records
INSERT INTO Projects
(ProjectID, ProjectName, ProjectCode, Budget)
VALUES
(1, 'Website Development', 'WEB101', 50000),
(2, 'Data Analysis', 'DATA102', 35000);

-- Display Records
SELECT * FROM Projects;

-- Test DEFAULT constraint
INSERT INTO Projects
(ProjectID, ProjectName, ProjectCode, Budget)
VALUES
(3, 'AI Project', 'AI103', 60000);

SELECT * FROM Projects;