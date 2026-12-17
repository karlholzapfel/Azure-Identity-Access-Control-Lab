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