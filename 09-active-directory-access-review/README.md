# Active Directory Access Review with PowerShell

**December 15–18, 2026 · Simulated ticket IAM-1009**

I reviewed three fictional Active Directory accounts against the HR and Finance membership rules. PowerShell flagged one extra Finance membership for an HR account. I removed that membership and reran the same review. All three accounts matched the policy after remediation.

## Objective and scope

Detect excess or missing membership in `hr_access` and `finance_access`. The review covers three users and these two groups. The baseline Finance group also includes a preexisting lab account outside the review scope.

## Prerequisites

- DC01 in the isolated `iamlab.test` Windows Server AD DS lab and Windows PowerShell with the ActiveDirectory module.
- Directory read access for the report and delegated membership write access on the test Finance group for simulation and cleanup.
- No Entra ID tenant or cloud license is needed for this exercise.
- Stage the fictional users and department assignments from the [sample inventory](sample-users.csv). HR users start in `hr_access` and Finance users in `finance_access`.

## Procedure and verification

From the repository root, run the commands in order in the lab. Use the confirmation prompt to verify the group and user before removal.

```powershell
Import-Module ActiveDirectory
Get-ADGroupMember finance_access | Select-Object SamAccountName
Add-ADGroupMember -Identity finance_access -Members lab.avery
Get-ADGroupMember finance_access | Select-Object SamAccountName
& .\scripts\access-review.ps1 -OutputPath .\access-review-before.csv
Remove-ADGroupMember -Identity finance_access -Members lab.avery
& .\scripts\access-review.ps1 -OutputPath .\access-review-after.csv
Get-ADGroupMember finance_access | Select-Object SamAccountName
```

Avery was absent from Finance at baseline and present after the simulated change. The first report flagged `finance_access` as extra for Avery, while Morgan and Casey were compliant. The final screenshot shows the removal command and a clean rerun for all three accounts. The command at the end of the procedure provides an additional direct membership check. The captured verification is based on group queries and report output.

| Account | Before | After |
| --- | --- | --- |
| lab.avery | Review required: extra `finance_access` | Compliant |
| lab.morgan | Compliant | Compliant |
| lab.casey | Compliant | Compliant |

![Finance group baseline](screenshots/01-access-review-finance-baseline.png)

![Simulated extra membership](screenshots/02-access-review-extra-membership.png)

![PowerShell finding before remediation](screenshots/03-access-review-extra-access-detected.png)

![PowerShell report after remediation](screenshots/04-access-review-remediation-verified.png)

## Troubleshooting

The first baseline query selected `samaccount` and showed empty values. Selecting `SamAccountName` displayed the usernames. During script entry, a missing quote and inconsistent variable names were corrected before running the report.

## Least privilege, cleanup, and takeaways

Run the review with directory read permissions and make the documented group correction separately. Remove only the seeded Finance membership and rerun the report. If interrupted after adding it, use the same removal command and verify the final membership. Keep the before and after exports under separate paths because rerunning with the same path replaces the report.

For a wider review, use an approved access inventory, document exceptions with the resource owner, and assess nested membership and effective access separately. For a future audit, capture the corresponding Security log event when group management auditing is enabled. No Security log excerpt was collected for this run.

This is on-premises practice for the access review and lifecycle governance concepts studied for SC-300. It does not demonstrate the Entra Access Reviews feature. The accompanying script is a documented reconstruction of the workflow. The screenshots show the original lab execution.

All identities and domain names in the evidence belong to the fictional lab. The supplied images contain no real tenant identifiers or credentials.
