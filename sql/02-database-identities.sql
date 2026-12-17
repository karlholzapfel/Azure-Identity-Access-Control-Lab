USE NorthstarIAM;
GO

-- Create dedicated database users

CREATE USER ns_soc01 WITHOUT LOGIN;
CREATE USER ns_secadmin01 WITHOUT LOGIN;
CREATE USER ns_finance01 WITHOUT LOGIN;
CREATE USER ns_infra01 WITHOUT LOGIN;
CREATE USER ns_auditor01 WITHOUT LOGIN;
GO

-- Create business-aligned database roles

CREATE ROLE role_soc_analysts;
CREATE ROLE role_security_admins;
CREATE ROLE role_finance_analysts;
CREATE ROLE role_infrastructure_admins;
CREATE ROLE role_auditors;
GO

-- Assign database role memberships

ALTER ROLE role_soc_analysts
    ADD MEMBER ns_soc01;

ALTER ROLE role_security_admins
    ADD MEMBER ns_secadmin01;

ALTER ROLE role_finance_analysts
    ADD MEMBER ns_finance01;

ALTER ROLE role_infrastructure_admins
    ADD MEMBER ns_infra01;

ALTER ROLE role_auditors
    ADD MEMBER ns_auditor01;
GO