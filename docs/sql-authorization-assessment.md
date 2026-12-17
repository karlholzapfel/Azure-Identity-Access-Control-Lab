# SQL Server Authorization and Auditing Assessment

## 1. Objective

Implement and validate database-level access controls for Northstar Financial Services using Microsoft SQL Server Express. The assessment demonstrates least privilege, separation of duties, restricted data exposure, authorization enforcement, and native database auditing.

## 2. Environment

| Component | Configuration |
|---|---|
| Database engine | Microsoft SQL Server Express (64-bit) |
| Product version | 17.0.1000.7 |
| Database | NorthstarIAM |
| Authentication configuration | Windows Authentication |
| Authorization model | Custom database roles |
| Testing method | Controlled database user impersonation |
| Data classification | Synthetic business records |
| Audit mechanism | Native SQL Server Audit |

The database operates independently of Microsoft Entra ID and Azure RBAC. No existing databases or server authentication settings were modified.

## 3. Database Architecture

The NorthstarIAM database contains three protected tables and nine synthetic business records.

| Table | Classification | Records |
|---|---|---:|
| Employees | Restricted | 3 |
| FinancialTransactions | Restricted | 3 |
| SecurityEvents | Confidential | 3 |

Five dedicated database users and five custom database roles were created to represent Northstar business responsibilities.

## 4. Database Access Matrix

| Business Role | Employees | FinancialTransactions | SecurityEvents | Write Access |
|---|---|---|---|---|
| SOC Analyst | None | None | SELECT | None |
| Security Administrator | None | None | SELECT | None |
| Finance Analyst | None | SELECT | None | None |
| Infrastructure Administrator | None | None | None | None |
| Auditor | Restricted view | Restricted view | Restricted view | None |

Permissions were assigned to custom database roles rather than directly to individual users. Broad built-in database roles were avoided.

Infrastructure administrators received no business-data permissions because infrastructure management responsibilities do not establish a business requirement for data access.

## 5. Restricted Auditor Access

Auditor access was implemented through three database views.

| View | Exposed Columns |
|---|---|
| vw_AuditEmployees | EmployeeID, Department |
| vw_AuditFinancialTransactions | TransactionID, TransactionDate, Amount |
| vw_AuditSecurityEvents | EventID, EventTime, EventType, Severity |

Same-owner ownership chaining permits authorized queries through the views without granting direct access to the underlying tables.

Employee names, salaries, transaction descriptions, and detailed security event descriptions are excluded from the designated audit views.

## 6. Authorization Testing Methodology

Dedicated database users were created without server logins. EXECUTE AS USER established controlled database security contexts, USER_NAME verified effective identities, and REVERT restored the administrative context.

Expected denials were validated using SQL Server error 229 rather than treating arbitrary execution failures as successful security tests.

Modification tests used transaction rollback protection to prevent persistent changes if unauthorized operations unexpectedly succeeded.

## 7. Authorization Test Results

| Test ID | Identity | Operation | Target | Expected | Actual | Result |
|---|---|---|---|---|---|---|
| SQL-001 | SOC | SELECT | SecurityEvents | Allow | Allow | PASS |
| SQL-002 | SOC | SELECT | FinancialTransactions | Deny | Deny | PASS |
| SQL-003 | Security Admin | SELECT | SecurityEvents | Allow | Allow | PASS |
| SQL-004 | Finance | SELECT | FinancialTransactions | Allow | Allow | PASS |
| SQL-005 | Infrastructure | SELECT | Employees | Deny | Deny | PASS |
| SQL-006 | Auditor | SELECT | vw_AuditEmployees | Allow | Allow | PASS |
| SQL-007 | Auditor | SELECT | vw_AuditFinancialTransactions | Allow | Allow | PASS |
| SQL-008 | Auditor | SELECT | vw_AuditSecurityEvents | Allow | Allow | PASS |
| SQL-009 | Auditor | SELECT Salary | Employees | Deny | Deny | PASS |
| SQL-010 | SOC | INSERT | SecurityEvents | Deny | Deny | PASS |
| SQL-011 | Finance | UPDATE | FinancialTransactions | Deny | Deny | PASS |
| SQL-012 | Auditor | DELETE | vw_AuditEmployees | Deny | Deny | PASS |

All 12 executed authorization tests passed. Six authorized operations succeeded and six unauthorized operations were denied.

The administrative context was restored to dbo, and zero open transactions were confirmed.

## 8. Native Database Auditing

A dedicated server audit named NorthstarIAM_Audit and database audit specification named NorthstarIAM_DataAccess were implemented and successfully activated.

The audit specification monitors SELECT, INSERT, UPDATE, and DELETE activity within NorthstarIAM.

| Setting | Configuration |
|---|---|
| Audit target | File |
| Maximum file size | 10 MB |
| Maximum rollover files | 5 |
| Queue delay | 1000 milliseconds |
| Failure behavior | CONTINUE |
| Audited principals | public |
| Verified audit status | STARTED |

Native audit records were retrieved using sys.fn_get_audit_file.

## 9. Audit Validation Results

| Identity | Action ID | Target | Permission Check Succeeded |
|---|---|---|---:|
| ns_soc01 | SL | SecurityEvents | 1 |
| ns_soc01 | SL | FinancialTransactions | 0 |
| ns_finance01 | SL | FinancialTransactions | 1 |
| ns_finance01 | UP | FinancialTransactions | 0 |

All three intended audit scenarios were captured, producing four relevant audit records.

## 10. Security Monitoring Observation

The unauthorized UPDATE statement executed under the Finance Analyst context generated both a successful SELECT permission check and a failed UPDATE permission check.

The SELECT permission was required to evaluate the record-selection predicate, while the UPDATE permission was required to modify the protected record.

The successful SELECT audit record did not indicate a successful modification.

This demonstrates the importance of interpreting audit action identifiers, permission-check results, and statement context together when developing security monitoring and detection logic.

## 11. Separation-of-Duties Assessment

The implemented role model separates financial operations, security monitoring, infrastructure administration, and independent auditing.

Representative authorization tests confirmed that business users could access designated data while unauthorized access and modification attempts were denied.

Auditors could retrieve designated evidence without obtaining unrestricted access to personnel records or modification privileges.

## 12. Limitations

- Database users were tested through impersonation rather than independent server authentication.
- Microsoft Entra ID integration was not implemented.
- Authorization testing was representative rather than exhaustive.
- Native audit capture was validated for SELECT and UPDATE permission checks. INSERT and DELETE auditing were configured but not independently validated through native audit records.
- Audit review examined the current audit file rather than all historical rollover files.
- Audit failure behavior permits database operations to continue if auditing fails.
- Centralized SIEM ingestion, immutable audit storage, and automated alerting were not implemented.
- The assessment demonstrates lab control effectiveness and does not establish organizational compliance.

## 13. Assessment Conclusion

The NorthstarIAM database successfully demonstrated business-aligned role-based authorization, restricted data exposure, least-privilege enforcement, representative protection against unauthorized modifications, and native database audit collection.

All 12 authorization tests and all three intended audit validation scenarios passed.