# Northstar Azure Authorization Assessment

## Assessment Overview

Date: December 16, 2026

Objective: Validate Azure RBAC enforcement against the
approved Northstar business access matrix, identify
excessive permissions, and verify remediation.

## Assessment Methodology

- Authenticate using individual business identities.
- Verify resource visibility through the Azure portal.
- Test read authorization using Azure Resource Manager API requests.
- Test write authorization using reversible tag modifications.
- Compare actual outcomes against approved business requirements.
- Introduce a controlled excessive permission assignment.
- Remediate the misconfiguration and retest effective access.

## Authentication Controls

All five business identities successfully authenticated.

Password resets and MFA enrollment were completed as
required without weakening tenant authentication controls.

Administrative and restricted PowerShell sessions were
isolated to prevent privileged credentials from
invalidating authorization tests.

## Baseline Assessment Results

| Business Role | Read Tests | Write Tests | Result |
|---|---|---|---|
| SOC Analyst | 3/3 | 1/1 | PASS |
| Security Administrator | 3/3 | 3/3 | PASS |
| Finance Analyst | 3/3 | 3/3 | PASS |
| Infrastructure Administrator | 3/3 | 3/3 | PASS |
| Auditor | 3/3 | 3/3 | PASS |
| Total | 15/15 | 13/13 | PASS |

All 28 executed baseline authorization tests matched
the approved access policy.

## Finding RBAC-001: Excessive Group Permissions

Classification: Simulated security misconfiguration

Affected principal: SG-Northstar-SOC-Analysts

Affected scope: rg-northstar-security

### Description

A Contributor role assignment was intentionally added
to the SOC Analysts security group while retaining
the approved Reader assignment.

Because Azure RBAC permissions are additive, group
members received excessive resource management privileges.

### Security Impact

A compromised SOC Analyst identity could potentially
create, modify, or delete supported resources within
the affected scope.

This introduces risks to confidentiality, integrity,
availability, and operational expenditure.

### Validation

The SOC Analyst successfully modified resource group
tags after receiving the excessive Contributor assignment.

This demonstrated an effective authorization violation
rather than merely a configuration discrepancy.

### Remediation

The excessive Contributor assignment was removed.
The approved Reader assignment was preserved.

### Post-Remediation Validation

| Operation | Expected | Actual | Result |
|---|---|---|---|
| Security RG read | Allow | Allow | PASS |
| Security RG tag write | Deny | Deny | PASS |

Finding status: Remediated and verified.

## Testing Observations

Initial PowerShell resource group queries returned
resource-not-found errors for inaccessible groups.

Direct Azure Resource Manager API requests confirmed
HTTP 403 authorization denials.

An incorrect expected-result matrix also produced
misleading failure indicators during write testing.
Manual comparison against the approved access matrix
confirmed that the underlying authorization behavior
was correct.

These observations demonstrate the importance of
validating testing methodology before reporting findings.

## Environment Cleanup

- Temporary Contributor assignment removed.
- Original Reader assignment preserved.
- Temporary authorization test tags removed.
- Original resource group tag keys retained.
- No billable resources deployed.

## Assessment Limitations

SOC Analyst write operations against the finance and
infrastructure resource groups were not directly tested.

Testing was limited to resource group read operations
and tag modifications. Other resource management
operations and data-plane permissions were not assessed.

## Conclusion

All executed baseline authorization tests passed.

The simulated excessive permission assignment was
successfully detected, demonstrated, remediated,
and retested.

The tested Azure RBAC controls conform to the
approved Northstar business access requirements.