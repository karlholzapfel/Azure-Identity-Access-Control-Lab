# Northstar Azure RBAC Implementation

## Overview

Date: December 15, 2026

Azure Role-Based Access Control (RBAC) was implemented to
enforce the authorization requirements established in the
Northstar identity architecture and access control matrix.

## Design Principles

### Group-Based Authorization

Permissions are assigned to Entra security groups rather
than individual employee accounts.

This approach reduces inconsistent permission assignments,
simplifies identity lifecycle management, and supports
scalable access administration.

### Least Privilege

Role assignments are scoped to individual resource groups
rather than the subscription.

This limits unnecessary access and reduces the potential
blast radius of a compromised identity.

### Separation of Duties

Administrators receive Contributor rather than Owner
permissions where resource management is required.

Authority to manage Azure RBAC assignments remains with
the existing administrative account.

### Authorization Boundaries

Azure control-plane permissions do not automatically
grant access to underlying application or database data.

Indirect data access through privileged management
operations must also be considered.

## Resource Groups

| Resource Group | Region | Status |
|---|---|---|
| rg-northstar-security | East US | Provisioned |
| rg-northstar-finance | East US | Provisioned |
| rg-northstar-infrastructure | East US | Provisioned |

All resource groups were created without deploying
billable resources.

## Implemented Role Assignments

| Security Group | Azure Role | Resource Group |
|---|---|---|
| SG-Northstar-SOC-Analysts | Reader | rg-northstar-security |
| SG-Northstar-Security-Admins | Contributor | rg-northstar-security |
| SG-Northstar-Security-Admins | Reader | rg-northstar-infrastructure |
| SG-Northstar-Finance-Analysts | Reader | rg-northstar-finance |
| SG-Northstar-Infrastructure-Admins | Contributor | rg-northstar-infrastructure |
| SG-Northstar-Auditors | Reader | rg-northstar-security |
| SG-Northstar-Auditors | Reader | rg-northstar-finance |
| SG-Northstar-Auditors | Reader | rg-northstar-infrastructure |

## Configuration Verification

Role assignments were inspected using the Azure portal
and retrieved using Azure PowerShell.

| Metric | Expected | Actual | Result |
|---|---|---|---|
| Reader assignments | 6 | 6 | PASS |
| Contributor assignments | 2 | 2 | PASS |
| Group-based assignments | 8 | 8 | PASS |
| Resource-group scoped assignments | 8 | 8 | PASS |
| Additional Owner assignments | 0 | 0 | PASS |

The existing subscription-level Owner assignment was
observed through inheritance in the Azure portal.

## Supporting Evidence

- ../evidence/01-entra-security-groups.txt
- ../evidence/02-entra-group-memberships.txt
- ../evidence/03-azure-resource-groups.txt
- ../evidence/04-azure-rbac-assignments.txt

## Security Limitations

Configuration verification confirms that the intended
direct role assignments exist.

Effective authorization has not yet been tested using
individual test identities.

General-purpose built-in roles were selected for this
lab. Production environments may require more granular
role definitions and additional privileged access controls.

## Implementation Status

- Resource group provisioning: Complete
- RBAC implementation: Complete
- Configuration verification: Complete
- Effective authorization testing: Pending
- Excessive permission testing: Pending
- Remediation testing: Pending