# Northstar Financial Services — Security Control Assessment

## 1. Executive Summary

The Northstar Identity and Access Control Engineering Lab implemented and evaluated identity governance, role-based access control, least privilege, separation of duties, database authorization, and native audit logging across Microsoft Entra ID, Azure Resource Manager, and Microsoft SQL Server.

All executed authorization tests produced their expected results. A deliberately introduced excessive-permission assignment was identified, remediated, and successfully revalidated.

## 2. Assessment Scope

- Assessment period: December 14–18, 2026
- Microsoft Entra ID security identities and groups
- Azure resource group authorization
- Azure role assignment configuration
- SQL Server database identities and roles
- SQL object-level authorization
- Restricted database views
- Native SQL Server auditing

The Azure and SQL Server environments represent independent authorization boundaries.

## 3. Assessment Results

| Assessment Activity | Executed | Passed | Failed |
|---|---:|---:|---:|
| Azure baseline authorization | 28 | 28 | 0 |
| Azure privilege remediation | 2 | 2 | 0 |
| SQL baseline authorization | 12 | 12 | 0 |
| Native audit validation scenarios | 3 | 3 | 0 |
| Azure final authorization revalidation | 4 | 4 | 0 |
| SQL final authorization revalidation | 4 | 4 | 0 |
| Total | 53 | 53 | 0 |

The results represent executed test scenarios rather than exhaustive authorization coverage.

## 4. NIST SP 800-53 Rev. 5 Control Mapping

| Control | Control Name | Implemented Mechanism | Assessment |
|---|---|---|---|
| AC-2 | Account Management | Dedicated identities, security groups, group memberships, and documented identity lifecycle | Partially demonstrated |
| AC-3 | Access Enforcement | Azure RBAC, SQL database roles, object permissions, and authorization testing | Demonstrated within lab scope |
| AC-5 | Separation of Duties | Distinct business roles, scoped administrative responsibilities, and restricted auditor views | Demonstrated within lab scope |
| AC-6 | Least Privilege | Scoped Reader and Contributor assignments, granular SQL permissions, and excessive-permission remediation | Demonstrated within lab scope |
| AU-2 | Event Logging | Native SQL Server auditing of SELECT, INSERT, UPDATE, and DELETE activity | Partially demonstrated |
| AU-6 | Audit Record Review, Analysis, and Reporting | Native audit record retrieval, permission-check analysis, and documented findings | Partially demonstrated |

These mappings demonstrate technical support for selected security controls. They do not constitute a formal NIST compliance determination.

## 5. Control Evidence

### AC-2 — Account Management

Five dedicated Entra identities and five security groups were provisioned. Group memberships were verified against defined business responsibilities. Identity lifecycle procedures were documented.

Evidence:
- docs/identity-lifecycle.md
- evidence/01-entra-security-groups.txt
- evidence/02-entra-group-memberships.txt

Remaining gaps include automated provisioning, periodic access certification, and independently validated account termination procedures.

### AC-3 — Access Enforcement

Azure and SQL authorization boundaries were evaluated using positive and negative test scenarios. Unauthorized operations were denied by the applicable authorization mechanisms.

Evidence:
- docs/azure-authorization-assessment.md
- docs/sql-authorization-assessment.md
- evidence/05-azure-authorization-tests.txt
- evidence/06-sql-authorization-tests.txt

Remaining gaps include exhaustive permission coverage and independent SQL login authentication testing.

### AC-5 — Separation of Duties

Security, finance, infrastructure, and auditing responsibilities were assigned distinct authorization profiles. Infrastructure administration did not automatically establish access to protected business data.

Auditor access was restricted through designated database views.

Evidence:
- docs/business-roles.md
- docs/access-matrix.md
- sql/03-database-permissions.sql

Remaining gaps include formal dual-approval workflows and organizational enforcement of conflicting-role restrictions.

### AC-6 — Least Privilege

Azure permissions were assigned at resource group scope according to business requirements. SQL permissions were assigned at the object level through custom database roles.

A simulated excessive Contributor assignment was successfully remediated.

Evidence:
- configurations/azure-rbac.md
- evidence/04-azure-rbac-assignments.txt
- evidence/05-azure-authorization-tests.txt
- evidence/06-sql-authorization-tests.txt

Remaining gaps include automated privilege reviews, time-limited privileged access, and comprehensive inherited-permission assessment.

### AU-2 — Event Logging

Native SQL Server auditing was configured to capture SELECT, INSERT, UPDATE, and DELETE activity within NorthstarIAM.

Successful and unsuccessful SELECT permission checks and an unsuccessful UPDATE permission check were observed in native audit records.

Evidence:
- sql/05-database-auditing.sql
- evidence/06-sql-authorization-tests.txt

Remaining gaps include broader event coverage, independent validation of INSERT and DELETE audit capture, and formal organizational logging requirements.

### AU-6 — Audit Record Review, Analysis, and Reporting

Native audit records were retrieved and analyzed to distinguish authorized reads, unauthorized reads, and unauthorized modifications.

An UPDATE statement generated separate SELECT and UPDATE permission checks. Analysis correctly established that successful SELECT authorization did not establish successful modification.

Evidence:
- sql/06-audit-review.sql
- docs/sql-authorization-assessment.md
- evidence/06-sql-authorization-tests.txt

Remaining gaps include automated alerting, centralized SIEM integration, recurring audit review, and formal escalation procedures.

## 6. Security Findings

### RBAC-001 — Excessive SOC Analyst Permissions

Finding type: Deliberately introduced security misconfiguration

Potential severity: High

Description: The SOC Analyst security group received an unnecessary Contributor assignment within the security resource group.

Impact: The additional assignment expanded effective permissions beyond approved read-only responsibilities and permitted unauthorized resource group tag modification.

Remediation: The Contributor assignment was removed while preserving the approved Reader assignment.

Validation: Authorized reads continued to succeed, while unauthorized writes were denied.

Final status: Remediated and revalidated.

## 7. Residual Risks and Limitations

| Risk or Limitation | Recommended Improvement |
|---|---|
| Persistent privileged role assignments | Implement time-limited privileged access |
| Manual identity lifecycle processes | Automate provisioning and deprovisioning |
| Potential inherited permissions | Expand effective-access assessments |
| Representative authorization coverage | Expand automated authorization testing |
| SQL impersonation-based testing | Validate independent authentication |
| Local audit storage | Implement protected centralized collection |
| Audit failure permits continued operations | Establish risk-approved audit failure handling |
| Manual audit analysis | Implement SIEM correlation and alerting |

## 8. Final Assessment

The implemented controls operated as intended within the tested scope. All 53 executed validation scenarios passed, and the deliberately introduced excessive-permission finding was remediated.

The lab demonstrates practical identity governance, authorization engineering, privilege remediation, audit analysis, and security control assessment.

Production deployment would require additional governance, monitoring, operational resilience, and comprehensive security validation.