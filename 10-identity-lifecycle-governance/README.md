# Identity Lifecycle and Access Governance Lab

**Julius Obasohan · December 18–19, 2026**

I simulated five IAM tickets for a fictional employee. I provisioned HR access, moved the employee to Finance, removed an extra HR entitlement during an access review, and offboarded the Active Directory account. In Microsoft Entra ID, I tested SAML single sign-on before and after removing the user's application assignment.

| Ticket | Change | Verification |
| --- | --- | --- |
| IAM-2001 · Joiner | Created an AD account and assigned HR access | Windows sign-in succeeded, HR opened, and Finance was denied |
| IAM-2002 · Mover | Updated the department to Finance and replaced HR membership with Finance membership | Finance opened and HR was denied after fresh sign-in |
| IAM-2003 · Access review | Seeded and then removed an extra HR entitlement on the Finance account | PowerShell showed both department groups before remediation and only Finance plus Domain Users afterward |
| IAM-2004 · Leaver | Disabled the AD account and removed Finance membership | Windows blocked sign-in. Security events 4725 and 4729 recorded the changes |
| IAM-2005 · SAML app access | Assigned and then unassigned a separate Entra test user | SAML sign-in succeeded with assignment. A fresh attempt after removal returned AADSTS50105, confirmed in Entra sign-in logs |

## Environment and permissions

- Windows Server AD DS domain controller and a domain-joined Windows 11 client. HR and Finance SMB shares used department security groups. PowerShell ActiveDirectory cmdlets and Security log access were available to the lab administrator.
- Separate Microsoft Entra ID lab tenant and the LAB-SAML-SSO enterprise application, backed by SAML Test Service. Use an authorized enterprise app administrator or owner for app changes, an authorized user administrator for lab identities, and a role with sign-in log access for verification.
- The tenant plan allowed direct user assignment. Group assignment was unavailable. AD and Entra identities were managed separately without directory synchronization.

See [runbook](runbook.md) for commands, portal steps, troubleshooting and cleanup. See [evidence index](screenshots/README.md) for screenshots and [audit excerpts](audit-excerpts.md) for the recorded events.

## Takeaways

A department attribute describes where someone works. Group membership and share permissions determine what the user can open. I checked both allowed and denied paths to validate least privilege. In Entra, the before-and-after SAML test isolated app authorization by keeping the cloud test account enabled. The test verified a fresh sign-in after assignment removal. Existing app sessions were outside the test scope.

**SC-300 practice areas** include managing user identities and groups, configuring enterprise application SSO and assignments, reviewing access for least privilege, and troubleshooting sign-ins with logs.
