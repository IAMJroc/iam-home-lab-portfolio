# Reproduction runbook

Use disposable lab accounts and resources. The examples use fictional names. Run AD changes from a system with the ActiveDirectory module and an account authorized for the target OU and groups. Validate permissions from a domain-joined client using the test user.

## IAM-2001 · Joiner

Confirm the account name is free and that the department groups and SMB shares exist. On the share host, confirm the SMB and NTFS permissions grant the intended department access.

```powershell
Import-Module ActiveDirectory
$user = 'project.riley'
Get-ADUser -Filter "SamAccountName -eq '$user'"
Get-ADGroup hr_access | Select-Object Name, GroupScope
Get-ADGroup finance_access | Select-Object Name, GroupScope
Get-SmbShare | Select-Object Name, Path

$password = Read-Host 'Enter a lab password' -AsSecureString
New-ADUser -Name 'Riley Carter' -SamAccountName $user -Department HR `
    -UserPrincipalName 'project.riley@iamlab.test' `
    -Path 'OU=labuser,DC=iamlab,DC=test' -AccountPassword $password -Enabled $true
Add-ADGroupMember -Identity hr_access -Members $user
Get-ADPrincipalGroupMembership $user | Select-Object Name
```

Sign into the client as the test user and run `whoami`. Open the HR share and verify the Finance share denies access.

## IAM-2002 · Mover

```powershell
Remove-ADGroupMember -Identity hr_access -Members $user
Add-ADGroupMember -Identity finance_access -Members $user
Set-ADUser -Identity $user -Department Finance
Get-ADUser -Identity $user -Properties Department | Select-Object SamAccountName, Department
Get-ADPrincipalGroupMembership $user | Select-Object Name
```

Sign out and back in to refresh group membership in the Windows logon token. Verify Finance opens and HR is denied.

## IAM-2003 · Access review

Seed an extra HR entitlement on the disposable Finance user to simulate access drift. Compare department and membership, remove the extra entitlement, and query membership again.

```powershell
Add-ADGroupMember -Identity hr_access -Members $user
Get-ADUser -Identity $user -Properties Department | Select-Object SamAccountName, Department
Get-ADPrincipalGroupMembership $user | Select-Object Name
Remove-ADGroupMember -Identity hr_access -Members $user
Get-ADPrincipalGroupMembership $user | Select-Object Name
```

Expected group list after remediation is Finance and Domain Users.

## IAM-2004 · Leaver

```powershell
Disable-ADAccount -Identity $user
Remove-ADGroupMember -Identity finance_access -Members $user
Get-ADUser -Identity $user | Select-Object SamAccountName, Enabled
Get-ADPrincipalGroupMembership $user | Select-Object Name
```

Verify `Enabled` is false, only Domain Users remains, and a fresh Windows sign-in is blocked. On the DC, query the Security log. If events are missing, verify the time window, Security log read rights, and success auditing for User Account Management and Security Group Management.

```powershell
Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4725, 4729
    StartTime = (Get-Date).AddHours(-24)
} | Where-Object { $_.Message -match 'project\.riley|riley carter' } |
    Format-List TimeCreated, Id, Message
```

The lab used PowerShell when Event Viewer was unavailable. Confirm the event targets and Finance group name before recording results.

## IAM-2005 · Entra SAML app access

1. Use a dedicated, enabled cloud test user. Under **Enterprise applications → LAB-SAML-SSO → Properties**, verify assignment is required.
2. Under **Users and groups**, assign the test user directly with the User role. The tenant plan displayed a group assignment restriction.
3. Under **Single sign-on → SAML Certificates**, copy the App Federation Metadata URL. In SAML Test Service, open **Service Provider** and use that metadata URL with the existing app configuration. Use the configured issuer. Keep the tenant-specific URL and raw assertion out of public evidence.
4. In a private window, authenticate as the assigned user and verify **SAML Login Success**.
5. Remove the test user's app assignment. Retry in a fresh private session. Verify **AADSTS50105** in the browser, then verify **Failure**, code **50105**, and the assignment-related reason in Entra sign-in logs. Match the request or correlation ID privately.

If the denial does not reproduce, check whether a separate assignment still grants access and start a fresh browser session. If the initial SAML login fails, verify the intended account, direct assignment, and the configured Entity ID and Reply URL.

## Rollback and cleanup

Capture the original department, memberships, account status and app assignment before changing them. Restore only the previously approved state if rolling back an authorized change. For a completed leaver simulation, leave the AD account disabled and department memberships removed. Leave the Entra app assignment removed after testing. Dispose of test accounts and artifacts according to the lab's retention plan.
