USE NorthstarIAM;
GO

-- SOC Analyst permissions

GRANT SELECT ON OBJECT::dbo.SecurityEvents
TO role_soc_analysts;

-- Security Administrator permissions

GRANT SELECT ON OBJECT::dbo.SecurityEvents
TO role_security_admins;

-- Finance Analyst permissions

GRANT SELECT ON OBJECT::dbo.FinancialTransactions
TO role_finance_analysts;

-- Infrastructure Administrators receive
-- no business-data permissions.
GO

-- Create restricted auditor views

CREATE VIEW dbo.vw_AuditEmployees
AS
SELECT
    EmployeeID,
    Department
FROM dbo.Employees;
GO

CREATE VIEW dbo.vw_AuditFinancialTransactions
AS
SELECT
    TransactionID,
    TransactionDate,
    Amount
FROM dbo.FinancialTransactions;
GO

CREATE VIEW dbo.vw_AuditSecurityEvents
AS
SELECT
    EventID,
    EventTime,
    EventType,
    Severity
FROM dbo.SecurityEvents;
GO

-- Grant auditors access only to designated views

GRANT SELECT ON OBJECT::dbo.vw_AuditEmployees
TO role_auditors;

GRANT SELECT ON OBJECT::dbo.vw_AuditFinancialTransactions
TO role_auditors;

GRANT SELECT ON OBJECT::dbo.vw_AuditSecurityEvents
TO role_auditors;
GO