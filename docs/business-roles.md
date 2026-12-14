# Business Roles

## SOC Analyst

### Responsibilities

Monitor and investigate security events.
Triage security findings based on severity levels.
Escalate events when necessary.

### Required Azure Access

rg-northstar-security - Read only

### Required Database Access

SQL: SecurityEvents - Read only

### Restrictions

Read-only acess.
Prohibit infrastructure modification.
Prohibit role assignments.
Prohibit modification of security event records.


## Security Administrator

### Responsibilities

Maintain security infrastructure

### Required Azure Access

rg-northstar-security - Manage
rg-northstar-infrastructure - Read only

### Required Database Access

SQL: SecurityEvents - Read only

### Restrictions

Changes must be tested and verified prior to deployment.
All changes must be documented, with what changed, when, why, and by whom. Including the approving authority.
Modification access to general infrastructure requires additional justification.
Privileged access should be time-limited and auditable.
Read-only visibility into general infrastructure.
Prohibit role assignments.
Prohibit directory identity management.


## Finance Analyst

### Responsibilities

Review financial records.
Perform analysis on financial information.

### Required Azure Access

rg-northstar-finance - Read only

### Required Database Access

SQL: FinancialTransactions - Read only

### Restrictions

Read-only access
Prohibit modifying records
Prohibitmanaging infrastructure
Prohibit assigning permissions.


## Infrastructure Administrator

### Responsibilities

Maintain IT infrastructure

### Required Azure Access

rg-northstar-infrastructure - Manage

### Required Database Access

None

### Restrictions

Changes must be tested and verified prior to deployment.
All changes must be documented, with what changed, when, why, and by whom. Including the approving authority
Privileged access should be time-limited and auditable.
No database access or permission-assignment authority is granted.
Deny access to business data.


## Auditor

### Responsibilities

"Independently assess the design, implementation, and operational effectiveness of security controls through evidence collection, inspection, and validation."

### Required Azure Access

rg-northstar-security - Read only
rg-northstar-finance - Read only
rg-northstar-infrastructure - Read only

### Required Database Access

SQL: Employees - Read only (Limited)
SQL: FinancialTransactions - Read only (Limited)
SQL: SecurityEvents - Read only (Limited)

### Restrictions

All access to database and azure resources should be read-only.
Not all information needs to be made available if it is PII or confidential information for the company.