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

- Entra identities: Provisioned
- Security groups: Provisioned
- Group memberships: Verified
- Azure RBAC assignments: Implemented and verified
- SQL permissions: Pending
- Authorization testing: Pending
