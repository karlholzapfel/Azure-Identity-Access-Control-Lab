# Northstar Access Control Matrix

## Permission Legend

- R: Read-only
- M: Management
- L: Limited read through designated views
- N: No authorized access

## Azure Access Matrix

| Business Role | Security RG | Finance RG | Infrastructure RG |
|---|---|---|---|
| SOC Analyst | R | N | N |
| Security Administrator | M | N | R |
| Finance Analyst | N | R | N |
| Infrastructure Administrator | N | N | M |
| Auditor | R | R | R |

## SQL Access Matrix

| Business Role | SecurityEvents | FinancialTransactions | Employees |
|---|---|---|---|
| SOC Analyst | R | N | N |
| Security Administrator | R | N | N |
| Finance Analyst | N | R | N |
| Infrastructure Administrator | N | N | N |
| Auditor | L | L | L |

## Administrative Restrictions

No business-role test identity is authorized to:

- Assign Azure RBAC roles.
- Manage Entra identities.
- Modify security group memberships.
- Grant itself additional permissions.

## Implementation Status

| Control Component | Status |
|---|---|
| Entra test identities | Provisioned |
| Entra security groups | Provisioned |
| Security group memberships | Verified |
| Azure RBAC assignments | Implemented and verified |
| Azure authorization testing | 28/28 executed baseline tests passed |
| Azure excessive-permission remediation | Validated |
| SQL database identities and roles | Implemented and verified |
| SQL object-level permissions | Implemented and verified |
| SQL restricted auditor views | Implemented and validated |
| SQL authorization testing | 12/12 executed tests passed |
| Native SQL Server auditing | Implemented and operational |
| Native audit validation | 3/3 intended scenarios captured |

## Validation Limitations

Azure and SQL authorization testing was representative rather than exhaustive. Two SOC cross-scope Azure write tests were not executed. SQL authorization was tested through database user impersonation rather than independent authentication. Native SQL audit capture was validated for SELECT and UPDATE permission checks.
