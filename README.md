# IAM Home Lab Portfolio

Hands-on identity and access management labs by Julius Obasohan using Active Directory Domain Services, PowerShell, Windows Security logs, and Microsoft Entra ID. The Active Directory and Entra ID labs run in separate environments.

## Environment and skills

Personal lab with fictional users. DC01 hosts the `iamlab.test` Active Directory domain. The Microsoft Entra ID test tenant runs separately, with no directory synchronization between the two environments. Tools include Entra ID, Active Directory, PowerShell, Windows Security logs, and simulated ServiceNow-style ticket documentation. The Entra labs support SC-300 study.

## Lab index

| Category | Labs |
| --- | --- |
| Identity lifecycle | [CSV onboarding](ad-onboarding-automation.md), [HR-to-Finance transfer](#hr-to-finance-access-transfer) |
| Access reviews | [Active Directory access review](09-active-directory-access-review/README.md) |
| Identity lifecycle and SSO | [Identity Lifecycle and Access Governance Lab](10-identity-lifecycle-governance/README.md) |
| Delegation | [Helpdesk password reset](#helpdesk-password-reset-delegation) |
| Auditing | [Account lifecycle events](#account-lifecycle-auditing), [Entra group removal](#group-membership-removal) |
| Groups | [Entra nested membership](entra-nested-group-membership.md) |
| Authentication | [SAML SSO](entra-saml-sso.md), [MFA verification](entra-mfa-verification.md) |
| Troubleshooting | [Disabled-account sign-in](#disabled-account-sign-in-troubleshooting) |

## Roadmap

Extend the SAML lab with OIDC SSO, practice application provisioning and deprovisioning, test Conditional Access in a suitably licensed tenant, and build an isolated hybrid identity lab.

[Environment and naming guide](docs/environment.md) · [Lab template](templates/lab.md) · [Ticket template](templates/ticket.md)

## Active Directory

### HR-to-Finance access transfer

I added the test user to the Finance access group, removed the HR group membership, and checked the resulting access from the user's Windows session. The Finance share opened and the HR share returned a permission error.

[Group membership](01-jsmith-finance-membership-verified.png) · [Finance share allowed](02-jsmith-finance-share-allowed.png) · [HR share denied](03-jsmith-hr-share-denied.png)

### Helpdesk password reset delegation

I tested a password reset before and after delegating reset permission to helpdesk for a single organizational unit. The reset was denied before delegation, succeeded for a user within the delegated OU, and was denied for a user outside it.

[Denied before delegation](delegation-before.png) · [Allowed inside the OU](delegation-in-scope.png) · [Denied outside the OU](delegation-out-of-scope.png)

### Account lifecycle auditing

I created, enabled, and disabled a test account and used PowerShell to verify the changes in the domain controller's Windows Security log. I checked which account performed each action and which account it affected.

| Event | Recorded action |
| --- | --- |
| [4720](02-event-4720-account-created.png) | Account created |
| [4722](03-event-4722-account-enabled.png) | Account enabled |
| [4725](04-event-4725-account-disabled.png) | Account disabled |

[Security event timeline](01-audit-demo-security-event-timeline.png)

## Microsoft Entra ID

### Group membership removal

I used the audit record to verify that the group membership removal succeeded. The Targets tab identifies the affected user and group, and Modified Properties shows `LAB-HR-Access` as the previous group value.

[Successful audit event](01-entra-group-removal-success-redacted.png) · [Affected targets](02-entra-group-removal-targets-redacted.png) · [Modified properties](03-entra-group-removal-properties-redacted.png)

### Disabled-account sign-in troubleshooting

I reviewed a failed Entra sign-in and matched error code `50057` to the failure reason shown in the log. The test account was disabled.

[Redacted sign-in log](entra-sign-in-failure-redacted.png)
