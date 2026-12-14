# Northstar Identity Lifecycle Management

## Joiner — New Employee

1. Verify employment and business-role requirements.
2. Obtain management approval.
3. Create an individual Entra identity.
4. Assign approved security group memberships.
5. Verify effective permissions.
6. Document account provisioning.

## Mover — Role Change

1. Identify existing permissions.
2. Determine new business-role requirements.
3. Obtain approval for the access change.
4. Remove obsolete group memberships and role assignments.
5. Assign newly approved group memberships.
6. Verify effective permissions.
7. Document the access change.

## Leaver — Employment Termination

1. Disable the employee account.
2. Revoke active sessions.
3. Remove security group memberships.
4. Remove direct role assignments.
5. Verify that access has been terminated.
6. Retain relevant audit evidence.
7. Delete the account according to retention policy.

## Periodic Access Reviews

- Review group memberships.
- Identify excessive or obsolete permissions.
- Verify continued business justification.
- Review privileged access assignments.
- Document findings and remediation.

## Security Principles

- Least privilege
- Separation of duties
- Individual accountability
- Privilege creep prevention
- Default deny

## Candidate NIST SP 800-53 Controls

- AC-2: Account Management
- AC-3: Access Enforcement
- AC-5: Separation of Duties
- AC-6: Least Privilege

## Implementation Status

Identity and security group provisioning have been completed.
Group memberships have been verified.

The lifecycle procedures above represent proposed organizational
policy. Full lifecycle enforcement and automated access reviews
have not been implemented.