USE NorthstarIAM;
GO

-- SQL-001: SOC Analyst reads security events
-- Expected: ALLOWED

EXECUTE AS USER = 'ns_soc01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRY
    SELECT * FROM dbo.SecurityEvents;

    PRINT 'SQL-001: PASS - Authorized read succeeded';
END TRY
BEGIN CATCH
    PRINT 'SQL-001: FAIL - Authorized read failed';
    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

-- SQL-002: SOC Analyst reads financial records
-- Expected: DENIED

EXECUTE AS USER = 'ns_soc01';

BEGIN TRY
    SELECT * FROM dbo.FinancialTransactions;

    PRINT 'SQL-002: FAIL - Unauthorized read succeeded';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-002: PASS - Unauthorized read denied';
    ELSE
        PRINT 'SQL-002: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

-- Verify administrative context restored

SELECT USER_NAME() AS RestoredIdentity;
GO

-- SQL-003: Security Administrator reads security events

EXECUTE AS USER = 'ns_secadmin01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRY
    SELECT * FROM dbo.SecurityEvents;
    PRINT 'SQL-003: PASS - Authorized read succeeded';
END TRY
BEGIN CATCH
    PRINT 'SQL-003: FAIL';
    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

-- SQL-004: Finance Analyst reads financial records

EXECUTE AS USER = 'ns_finance01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRY
    SELECT * FROM dbo.FinancialTransactions;
    PRINT 'SQL-004: PASS - Authorized read succeeded';
END TRY
BEGIN CATCH
    PRINT 'SQL-004: FAIL';
    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

-- SQL-005: Infrastructure Administrator reads employee records

EXECUTE AS USER = 'ns_infra01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRY
    SELECT * FROM dbo.Employees;
    PRINT 'SQL-005: FAIL - Unauthorized read succeeded';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-005: PASS - Unauthorized read denied';
    ELSE
        PRINT 'SQL-005: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

-- SQL-006 through SQL-008: Auditor reads designated views

EXECUTE AS USER = 'ns_auditor01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRY
    SELECT * FROM dbo.vw_AuditEmployees;
    PRINT 'SQL-006: PASS - Employee audit view accessible';
END TRY
BEGIN CATCH
    PRINT 'SQL-006: FAIL';
    PRINT ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    SELECT * FROM dbo.vw_AuditFinancialTransactions;
    PRINT 'SQL-007: PASS - Financial audit view accessible';
END TRY
BEGIN CATCH
    PRINT 'SQL-007: FAIL';
    PRINT ERROR_MESSAGE();
END CATCH;

BEGIN TRY
    SELECT * FROM dbo.vw_AuditSecurityEvents;
    PRINT 'SQL-008: PASS - Security audit view accessible';
END TRY
BEGIN CATCH
    PRINT 'SQL-008: FAIL';
    PRINT ERROR_MESSAGE();
END CATCH;

-- SQL-009: Auditor attempts to bypass restricted view

BEGIN TRY
    SELECT Salary FROM dbo.Employees;
    PRINT 'SQL-009: FAIL - Restricted salary data exposed';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-009: PASS - Restricted salary access denied';
    ELSE
        PRINT 'SQL-009: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

SELECT USER_NAME() AS RestoredIdentity;
GO

-- SQL-010: SOC Analyst attempts INSERT

EXECUTE AS USER = 'ns_soc01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO dbo.SecurityEvents
    VALUES (
        3999,
        SYSDATETIME(),
        'Authorization Test',
        'Low',
        'Unauthorized insert test'
    );

    PRINT 'SQL-010: FAIL - Unauthorized insert succeeded';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-010: PASS - Unauthorized insert denied';
    ELSE
        PRINT 'SQL-010: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION;

REVERT;
GO

-- SQL-011: Finance Analyst attempts UPDATE

EXECUTE AS USER = 'ns_finance01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRANSACTION;

BEGIN TRY
    UPDATE dbo.FinancialTransactions
    SET Amount = 1.00
    WHERE TransactionID = 2001;

    PRINT 'SQL-011: FAIL - Unauthorized update succeeded';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-011: PASS - Unauthorized update denied';
    ELSE
        PRINT 'SQL-011: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION;

REVERT;
GO

-- SQL-012: Auditor attempts DELETE through view

EXECUTE AS USER = 'ns_auditor01';

SELECT USER_NAME() AS EffectiveIdentity;

BEGIN TRANSACTION;

BEGIN TRY
    DELETE FROM dbo.vw_AuditEmployees
    WHERE EmployeeID = 1001;

    PRINT 'SQL-012: FAIL - Unauthorized delete succeeded';
END TRY
BEGIN CATCH
    IF ERROR_NUMBER() = 229
        PRINT 'SQL-012: PASS - Unauthorized delete denied';
    ELSE
        PRINT 'SQL-012: FAIL - Unexpected error';

    PRINT ERROR_MESSAGE();
END CATCH;

IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION;

REVERT;
GO

-- Verify context and transaction state

SELECT
    USER_NAME() AS RestoredIdentity,
    @@TRANCOUNT AS OpenTransactions;