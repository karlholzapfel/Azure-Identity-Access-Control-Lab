USE master;
GO

DECLARE @AuditFile NVARCHAR(4000);

SELECT @AuditFile = audit_file_path
FROM sys.dm_server_audit_status
WHERE name = 'NorthstarIAM_Audit';

SELECT
    event_time AS EventTimeUTC,
    action_id AS ActionID,
    succeeded AS PermissionCheckSucceeded,
    database_principal_name AS DatabaseIdentity,
    database_name AS DatabaseName,
    schema_name AS SchemaName,
    object_name AS ObjectName,
    statement AS SQLStatement
FROM sys.fn_get_audit_file(
    @AuditFile,
    DEFAULT,
    DEFAULT
)
WHERE database_name = 'NorthstarIAM'
    AND database_principal_name IN (
        'ns_soc01',
        'ns_finance01'
    )
ORDER BY event_time DESC;