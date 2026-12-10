# Active Directory: PowerShell Onboarding Automation

**Author:** Julius Obasohan  
**Completed:** December 10, 2026  
**Scope:** Guided hands-on lab in a personal Active Directory environment.

## Objective

Automate CSV-driven onboarding for three fictional employees, map departments to security groups, detect existing accounts, and generate a per-user results report. Test a controlled failure and recovery.

## Environment and input

Windows Server with the ActiveDirectory PowerShell module; lab domain `iamlab.test`; target OU `OU=labuser,DC=iamlab,DC=test`. HR maps to `hr_access`; Finance maps to `finance_access`.

```csv
FirstName,LastName,Username,Department
Avery,Stone,lab.avery,HR
Morgan,Reed,lab.morgan,Finance
Casey,Brooks,lab.casey,HR
```

## Work performed

1. Imported the CSV and previewed usernames, departments, mapped groups, and target OU.
2. Queried AD by SamAccountName to detect existing accounts.
3. Used a custom `-Create` switch to create missing users as **disabled** accounts and add mapped group memberships. Existing usernames skipped account creation; group additions were still attempted.
4. Independently queried AD to verify departments and disabled status, then queried both groups to verify membership.
5. Collected results with `PSCustomObject` and exported them with `Export-Csv -NoTypeInformation`. Preview mode reported `preview`; processing reported `success` or `failed` with a message.
6. Added per-user `try/catch` handling and stopping errors for AD operations.
7. Changed the existing Avery row to `InvalidDept`. The report recorded `failed` and `unknown department: InvalidDept`; Morgan and Casey still reported success.
8. Restored the valid input and reran the script. All three rows reported success.

## Commands used

```powershell
# Preview (queries AD and writes the report)
& C:\IAM-Automation\onboard-users.ps1

# Process onboarding
& C:\IAM-Automation\onboard-users.ps1 -Create

# Independently verify account attributes
Get-ADUser -Filter 'SamAccountName -like "lab.*"' -Properties Department |
    Select-Object SamAccountName, Department, Enabled

# Independently verify memberships
Get-ADGroupMember hr_access | Select-Object SamAccountName
Get-ADGroupMember finance_access | Select-Object SamAccountName

# Review the exported report
Import-Csv C:\IAM-Automation\onboarding-results.csv |
    Format-Table Username, Exists, Status, Message -AutoSize
```

## Evidence

| Screenshot | What it demonstrates |
| --- | --- |
| [01-preview](ad-onboarding-01-preview.png) | CSV input and initial department-to-group preview |
| [02-duplicate-check](ad-onboarding-02-duplicate-check.png) | No matching accounts before creation |
| [03-accounts-created-disabled](ad-onboarding-03-accounts-created-disabled.png) | Three accounts created with correct departments and Enabled=False |
| [04-existing-accounts-detected](ad-onboarding-04-existing-accounts-detected.png) | Existing usernames detected on a later run |
| [05-finance-membership](ad-onboarding-05-finance-membership.png) | Finance membership includes lab.morgan and the pre-existing jsmith lab account |
| [06-group-membership-verified](ad-onboarding-06-group-membership-verified.png) | HR contains lab.avery and lab.casey; Finance contains lab.morgan |
| [07-csv-reports](ad-onboarding-07-csv-reports.png) | Saved CSV report imported for review |
| [08-preview-status-report](ad-onboarding-08-preview-status-report.png) | Preview status for all three existing accounts |
| [09-success-report](ad-onboarding-09-success-report.png) | Successful processing of all three accounts |
| [10-error-handling-verified](ad-onboarding-10-error-handling-verified.png) | InvalidDept produces a row failure while other rows succeed |
| [11-recovery-all-success](ad-onboarding-11-recovery-all-success.png) | Restored input produces three successful rows |

## Results and interpretation

Three disabled accounts were created. HR membership was verified for Avery and Casey; Finance membership was verified for Morgan. Existing usernames were detected, the CSV report was readable, a controlled row failure was captured, and valid input restored all three success statuses.

`Exists` reflects the lookup before account creation, so a creation-run value of `False` is not itself a failure. Reported `success` follows the group-add operation; independent account and group queries supply the separate verification evidence.

## Scope and limitations

This is a learning implementation, not a production deployment. It does not activate accounts, set passwords, remove old memberships, or perform rollback. Department mapping validation occurs after the account-creation step: an invalid department for a new username could leave a disabled, partially provisioned account. The controlled error test used an existing account. Reports are overwritten on each run; the error-test output was preserved separately before recovery. The screenshots document the executed workflow; the full final script is not included because a source file was not supplied.

## Privacy

Screenshots were reviewed before publication. They contain fictional lab identities, a practice domain, and generic local administrator paths. No passwords, personal contact details, tenant IDs, or authentication secrets are visible, so no blackouts were necessary.

## Skills practiced

PowerShell pipelines, CSV import/export, Active Directory provisioning, department-based group assignment, duplicate-account detection, per-user error handling, verification, and recovery documentation.
