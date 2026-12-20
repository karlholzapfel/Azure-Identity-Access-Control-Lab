# Azure Identity & Access Control Engineering Lab

## Northstar Financial Services

**Project Type:** Cloud Security Engineering / Identity and Access Management  
**Environment:** Microsoft Entra ID, Azure RBAC, SQL Server Express  
**Project Period:** December 14–18, 2026  
**Author:** Karl Holzapfel  
**Implementation Status:** Completed and validated  
**Azure Environment Status:** Decommissioned

## 1. Project Overview

This project demonstrates the design, implementation, testing, troubleshooting, and assessment of enterprise identity and access controls across Microsoft Azure and a local SQL Server environment.

Northstar Financial Services is a fictional enterprise used to establish realistic business requirements, security responsibilities, resource boundaries, and data-access restrictions.

All business data is synthetic. Azure authorization tests were performed against a live Azure environment.

## 2. Security Objectives

- Implement group-based identity and access management.
- Enforce least privilege through scoped Azure RBAC assignments.
- Validate authorized and unauthorized resource operations.
- Identify and remediate excessive permissions.
- Implement database-level access restrictions.
- Demonstrate separation of duties.
- Collect and review native database audit records.
- Map technical controls to relevant NIST SP 800-53 controls.
- Preserve administrative access and securely decommission temporary resources.

## 3. Identity Architecture

```mermaid
flowchart TD
    A[Microsoft Entra ID] --> B[Dedicated Test Users]
    B --> C[Business Security Groups]
    C --> D[Azure RBAC Assignments]
    D --> E[Security Resource Group]
    D --> F[Infrastructure Resource Group]
    D --> G[Finance Resource Group]

    H[Local SQL Server] --> I[Database Users]
    I --> J[Database Roles]
    J --> K[Object-Level Permissions]
    K --> L[Protected Tables and Audit Views]
```

Azure and SQL Server represent separate authorization boundaries. The local SQL database does not authenticate through Microsoft Entra ID.

Detailed architecture: [Identity Architecture](architecture/identity-architecture.md)

## 4. Azure Resource Hierarchy

```text
Azure Subscription
├── rg-northstar-security
├── rg-northstar-infrastructure
└── rg-northstar-finance
```

All resource groups were deployed in East US and remained empty throughout the project. Resource-group metadata and reversible tag modifications were used to validate authorization without deploying billable infrastructure.

## 5. Business Roles and Access Matrix

| Business Role | Security RG | Infrastructure RG | Finance RG | SQL Access |
|---|---|---|---|---|
| SOC Analyst | Reader | None | None | SecurityEvents |
| Security Administrator | Contributor | Reader | None | SecurityEvents |
| Infrastructure Administrator | None | Contributor | None | None |
| Finance Analyst | None | None | Reader | FinancialTransactions |
| Auditor | Reader | Reader | Reader | Restricted audit views |

Five dedicated Entra users and five security groups were created. Eight resource-group-level RBAC assignments were implemented and verified.

No business test identity was assigned Owner or a role granting Azure RBAC administration.

- [Business Role Definitions](docs/business-roles.md)
- [Access-Control Matrix](docs/access-matrix.md)
- [Identity Lifecycle Management](docs/identity-lifecycle.md)
- [Azure RBAC Configuration](configurations/azure-rbac.md)

## 6. Database Access Control

A local SQL Server Express database named NorthstarIAM was created using synthetic business records.

### Protected Tables

| Table | Classification |
|---|---|
| Employees | Restricted |
| FinancialTransactions | Restricted |
| SecurityEvents | Confidential |

Five database users and five custom database roles were configured.

Permissions were granted at the object level rather than through broad database roles.

Auditors received access to designated views exposing only approved fields. Direct access to restricted employee salary information was denied.

Database authorization was tested using controlled EXECUTE AS USER contexts.

Native SQL Server Audit was configured to capture SELECT, INSERT, UPDATE, and DELETE permission checks.

[SQL Authorization Assessment](docs/sql-authorization-assessment.md)

## 7. Testing Methodology

Authorization testing was performed using dedicated identities and isolated authentication contexts.

Each test compared an expected authorization decision with an observed result.

Azure testing included resource-group reads and reversible tag modifications. SQL testing included authorized reads, restricted reads, and unauthorized data modification attempts.

Expected access-denied responses were recorded as successful security tests. Authentication failures, malformed requests, and unrelated execution errors were not accepted as evidence of authorization enforcement.

## 8. Validation Results

| Validation Category | Passed | Executed |
|---|---:|---:|
| Azure baseline authorization | 28 | 28 |
| Azure remediation regression | 2 | 2 |
| SQL authorization | 12 | 12 |
| SQL audit validation scenarios | 3 | 3 |
| Final Azure authorization | 4 | 4 |
| Final SQL authorization | 4 | 4 |
| Total | 53 | 53 |

All 53 counted validation scenarios met their expected outcomes.

The total includes 50 authorization and regression tests and three database audit validation scenarios. It does not represent exhaustive testing of every possible permission combination.

Two additional SOC cross-resource-group write scenarios were not executed.

### Supporting Evidence

- [Azure Authorization Tests](evidence/05-azure-authorization-tests.txt)
- [SQL Authorization and Audit Tests](evidence/06-sql-authorization-tests.txt)
- [Final Control Validation](evidence/07-final-control-validation.txt)

## 9. Excessive-Permission Assessment

### Finding RBAC-001: Excessive SOC Analyst Permissions

A controlled misconfiguration was introduced by assigning Contributor to the SOC Analyst security group at the security resource-group scope.

The existing Reader assignment remained in place.

The overlapping role assignment allowed the SOC Analyst to modify resource-group tags, demonstrating the additive nature of Azure RBAC permissions.

### Remediation

The unnecessary Contributor assignment was removed.

The SOC Analyst authenticated again using a refreshed context. Authorized read access remained available, while unauthorized write access was denied.

Temporary test tags were subsequently removed.

**Finding Status:** Remediated and validated.

This finding was deliberately introduced for testing and does not represent a discovered production vulnerability.

[Azure Authorization Assessment](docs/azure-authorization-assessment.md)

## 10. Security Control Mapping

The project was assessed against selected NIST SP 800-53 controls.

| Control | Description | Lab Assessment |
|---|---|---|
| AC-2 | Account Management | Partially demonstrated |
| AC-3 | Access Enforcement | Demonstrated |
| AC-5 | Separation of Duties | Demonstrated |
| AC-6 | Least Privilege | Demonstrated |
| AU-2 | Event Logging | Partially demonstrated |
| AU-6 | Audit Record Review, Analysis, and Reporting | Partially demonstrated |

Assessment results apply only to the implemented lab scope. They do not establish organizational compliance or certification.

[Security Control Assessment](docs/security-control-assessment.md)

## 11. Repository Structure

```text
Azure-Identity-Access-Control-Lab/
├── architecture/
├── configurations/
├── docs/
├── evidence/
├── scripts/
├── sql/
└── README.md
```

- architecture: Identity architecture and authorization diagrams.
- configurations: Azure RBAC configuration and design.
- docs: Business requirements, access matrices, and security assessments.
- evidence: Sanitized implementation, testing, and cleanup results.
- scripts: Reusable Azure authorization validation utility.
- sql: Database setup, permissions, authorization tests, and auditing.

## 12. Reproduction Instructions

### Prerequisites

- Active Azure subscription and Microsoft Entra tenant.
- Authorized administrative account.
- Azure PowerShell with Az.Accounts and Az.Resources.
- Local SQL Server Express instance.
- SQL Server Management Studio.
- Git and a suitable code editor.

### Azure Implementation

1. Review the business-role definitions and identity architecture.
2. Create the five dedicated Entra test users and security groups.
3. Assign each user to the corresponding business security group.
4. Create the three designated resource groups.
5. Apply the eight group-based role assignments documented in the Azure RBAC configuration.
6. Verify the role assignments against the access-control matrix.
7. Authenticate separately as each test identity.
8. Execute the documented authorization tests.
9. Perform the controlled excessive-permission scenario and verify remediation.

Do not modify existing administrative permissions or deploy unnecessary billable resources.

The reusable read-only authorization utility is available at scripts/Test-NorthstarAuthorization.ps1.

Example invocation from an authorized PowerShell environment:

```powershell
.\scripts\Test-NorthstarAuthorization.ps1 `
    -ExpectedIdentity "ns-soc01@example.onmicrosoft.com" `
    -SubscriptionId $subscriptionId `
    -TenantId $tenantId
```

Use trusted environment-specific identifiers and authenticate as the intended test identity before execution.

Follow applicable script-signing and execution policies.

The underlying API operations were runtime-validated. The final parameterized script was prepared for reuse but was not independently executed as a complete script file.

### SQL Server Implementation

Connect to an isolated SQL Server instance using an authorized administrative account.

Run the following scripts in order against a fresh lab database:

1. sql/01-database-setup.sql
2. sql/02-database-identities.sql
3. sql/03-database-permissions.sql
4. sql/04-authorization-tests.sql
5. sql/05-database-auditing.sql
6. sql/06-audit-review.sql

The setup scripts are intended for a fresh lab environment and are not fully idempotent.

Review the resulting permission checks and native audit records against the documented expected results.

## 13. Known Limitations

- Azure testing was limited to resource-group control-plane operations.
- Azure data-plane authorization was not tested.
- SQL database users were tested through impersonation rather than independent login sessions.
- Microsoft Entra integration with SQL Server was not implemented.
- Conditional Access and Privileged Identity Management were not implemented.
- Unauthorized role-assignment attempts were not independently tested.
- Identity lifecycle processes were documented but not comprehensively exercised.
- Database audit records were reviewed locally rather than forwarded to a centralized SIEM.
- SQL auditing was configured to continue database operations if audit logging fails.
- The final packaged PowerShell utility was not independently runtime-tested.
- Evidence represents sanitized summaries rather than complete raw execution transcripts.

## 14. Resource Cleanup

All temporary Azure resources and active lab identities were removed following validation.

| Object | Removed | Remaining |
|---|---:|---:|
| Azure resource groups | 3 | 0 |
| Entra test users | 5 | 0 |
| Entra security groups | 5 | 0 |

All resource groups were verified as empty before deletion.

Subscription-level administrative access was outside the deletion scope.

No billable Azure resources were deployed. Final billing balance was not independently verified.

The local SQL Server environment was excluded from Azure decommissioning.

[Cleanup Verification](evidence/08-cleanup-verification.txt)

## 15. Future Enhancements

- Microsoft Entra-integrated database authentication.
- Managed identities and workload identity security.
- Conditional Access and Privileged Identity Management.
- Automated access reviews and permission drift detection.
- Azure data-plane authorization testing.
- Centralized audit ingestion and SIEM correlation.
- Infrastructure-as-code deployment and validation.
- Expanded governance and compliance evidence collection.

## Author

Karl Holzapfel

Cybersecurity | Cloud Security Engineering | Identity and Access Management

[GitHub](https://github.com/karlholzapfel) | [LinkedIn](https://www.linkedin.com/in/karl-holzapfel-72a7bb153)