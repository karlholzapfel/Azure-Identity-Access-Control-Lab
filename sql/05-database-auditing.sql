USE master;
GO

-- Determine the SQL Server log directory

DECLARE @ErrorLog NVARCHAR(4000);
DECLARE @AuditPath NVARCHAR(4000);
DECLARE @SQL NVARCHAR(MAX);

SET @ErrorLog =
    CONVERT(NVARCHAR(4000),
    SERVERPROPERTY('ErrorLogFileName'));

SET @AuditPath = LEFT(
    @ErrorLog,
    LEN(@ErrorLog) - CHARINDEX('\', REVERSE(@ErrorLog)) + 1
);

-- Create a dedicated file-based server audit

SET @SQL = N'
CREATE SERVER AUDIT NorthstarIAM_Audit
TO FILE (
    FILEPATH = N''' + REPLACE(@AuditPath, '''', '''''') + N''',
    MAXSIZE = 10 MB,
    MAX_ROLLOVER_FILES = 5,
    RESERVE_DISK_SPACE = OFF
)
WITH (
    QUEUE_DELAY = 1000,
    ON_FAILURE = CONTINUE
);';

EXEC sys.sp_executesql @SQL;
GO

ALTER SERVER AUDIT NorthstarIAM_Audit
WITH (STATE = ON);
GO

-- Configure database-specific auditing

USE NorthstarIAM;
GO

CREATE DATABASE AUDIT SPECIFICATION NorthstarIAM_DataAccess
FOR SERVER AUDIT NorthstarIAM_Audit
    ADD (SELECT ON DATABASE::NorthstarIAM BY public),
    ADD (INSERT ON DATABASE::NorthstarIAM BY public),
    ADD (UPDATE ON DATABASE::NorthstarIAM BY public),
    ADD (DELETE ON DATABASE::NorthstarIAM BY public)
WITH (STATE = ON);
GO
USE NorthstarIAM;
GO

EXECUTE AS USER = 'ns_soc01';

SELECT USER_NAME() AS EffectiveIdentity;

-- Authorized read

SELECT * FROM dbo.SecurityEvents;

-- Unauthorized read

BEGIN TRY
    SELECT * FROM dbo.FinancialTransactions;
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;

REVERT;
GO

EXECUTE AS USER = 'ns_finance01';

SELECT USER_NAME() AS EffectiveIdentity;

-- Unauthorized modification

BEGIN TRANSACTION;

BEGIN TRY
    UPDATE dbo.FinancialTransactions
    SET Amount = 1.00
    WHERE TransactionID = 2001;
END TRY
BEGIN CATCH
    PRINT ERROR_MESSAGE();
END CATCH;

IF @@TRANCOUNT > 0
    ROLLBACK TRANSACTION;

REVERT;
GO

-- Allow asynchronous audit delivery

WAITFOR DELAY '00:00:03';

SELECT
    USER_NAME() AS RestoredIdentity,
    @@TRANCOUNT AS OpenTransactions;