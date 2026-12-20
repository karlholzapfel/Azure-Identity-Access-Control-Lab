-- Northstar Financial Services
-- IAM Engineering Lab
-- Synthetic database initialization

USE master;
GO

IF DB_ID(N'NorthstarIAM') IS NULL
BEGIN
    CREATE DATABASE NorthstarIAM;
END;
GO

USE NorthstarIAM;
GO

-- Personnel records

CREATE TABLE dbo.Employees (
    EmployeeID INT PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Department NVARCHAR(50) NOT NULL,
    Salary DECIMAL(12,2) NOT NULL
);

-- Financial records

CREATE TABLE dbo.FinancialTransactions (
    TransactionID INT PRIMARY KEY,
    TransactionDate DATE NOT NULL,
    Description NVARCHAR(200) NOT NULL,
    Amount DECIMAL(12,2) NOT NULL
);

-- Security monitoring records

CREATE TABLE dbo.SecurityEvents (
    EventID INT PRIMARY KEY,
    EventTime DATETIME2 NOT NULL,
    EventType NVARCHAR(100) NOT NULL,
    Severity NVARCHAR(20) NOT NULL,
    Description NVARCHAR(200) NOT NULL
);

-- Synthetic personnel data

INSERT INTO dbo.Employees
VALUES
    (1001, 'Alex Morgan', 'Finance', 75000),
    (1002, 'Jordan Reed', 'Security', 85000),
    (1003, 'Taylor Brooks', 'Infrastructure', 90000);

-- Synthetic financial data

INSERT INTO dbo.FinancialTransactions
VALUES
    (2001, '2026-12-14', 'Equipment purchase', 4500),
    (2002, '2026-12-15', 'Software licensing', 1200),
    (2003, '2026-12-16', 'Consulting services', 7500);

-- Synthetic security data

INSERT INTO dbo.SecurityEvents
VALUES
    (3001, '2026-12-14T08:30:00',
     'Failed Authentication', 'Medium',
     'Repeated failed login attempts'),

    (3002, '2026-12-15T10:15:00',
     'Privilege Modification', 'High',
     'Unexpected role assignment'),

    (3003, '2026-12-16T14:45:00',
     'Malware Detection', 'High',
     'Endpoint threat detected');
GO