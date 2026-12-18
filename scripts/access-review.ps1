<#
.SYNOPSIS
Reviews the HR and Finance group memberships of three fictional AD accounts.
.DESCRIPTION
Author: Julius Obasohan. Reconstructed portfolio version of the lab workflow.
Reads directory memberships and writes the report to CSV.
.PARAMETER OutputPath
Destination path for the CSV report.
.EXAMPLE
.\scripts\access-review.ps1 -OutputPath .\access-review-before.csv
#>
param([string]$OutputPath = ".\access-review.csv")

Import-Module ActiveDirectory -ErrorAction Stop
$GroupMap = @{ HR = "hr_access"; Finance = "finance_access" }
$Users = "lab.avery", "lab.morgan", "lab.casey"

$Results = foreach ($Username in $Users) {
    $User = Get-ADUser -Identity $Username -Properties Department -ErrorAction Stop
    $ExpectedGroup = $GroupMap[[string]$User.Department]
    $ActualGroups = @(
        Get-ADPrincipalGroupMembership -Identity $Username -ErrorAction Stop |
            Select-Object -ExpandProperty SamAccountName |
            Where-Object { $_ -in $GroupMap.Values }
    )

    $Findings = @()
    if (-not $ExpectedGroup) {
        $Findings += "Unknown department"
    }
    else {
        $ExtraGroups = @($ActualGroups | Where-Object { $_ -ne $ExpectedGroup })
        if ($ExtraGroups.Count -gt 0) {
            $Findings += "Extra membership: $($ExtraGroups -join ', ')"
        }
        if ($ExpectedGroup -notin $ActualGroups) {
            $Findings += "Missing membership: $ExpectedGroup"
        }
    }

    $Status = "Compliant"
    if ($Findings.Count -gt 0) {
        $Status = "Review required"
    }
    [PSCustomObject]@{
        Username      = $Username
        Department    = $User.Department
        ExpectedGroup = $ExpectedGroup
        ActualGroups  = $ActualGroups -join ", "
        Status        = $Status
        Finding       = $Findings -join "; "
    }
}

$Results | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -ErrorAction Stop
$Results | Format-Table Username, Department, Status, Finding -AutoSize -Wrap
