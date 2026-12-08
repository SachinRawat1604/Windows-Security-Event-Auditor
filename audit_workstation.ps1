# audit_workstation.ps1 - Windows Endpoint Security & Event Log Auditor

$ReportDir = "$PSScriptRoot\reports"
if (-not (Test-Path $ReportDir)) {
    New-Item -ItemType Directory -Path $ReportDir -Force | Out-Null
}

$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$CsvReport = "$ReportDir\security_audit_$Timestamp.csv"
$Results = @()

Write-Host "====================================================" -ForegroundColor Cyan
Write-Host "   WINDOWS SECURITY & EVENT AUDIT - $(Get-Date)" -ForegroundColor Cyan
Write-Host "====================================================" -ForegroundColor Cyan

# 1. Windows Firewall Profile Check
Write-Host "`n[1] Checking Windows Firewall Profiles..."
$fwProfiles = Get-NetFirewallProfile
foreach ($fw in $fwProfiles) {
    $status = if ($fw.Enabled) { "PASS (Enabled)" } else { "WARN (Disabled)" }
    Write-Host "    $($fw.Name) Profile: $status"
    $Results += [PSCustomObject]@{
        Category = "Firewall"
        Check    = "$($fw.Name) Profile"
        Status   = $status
        Details  = "DefaultInboundAction: $($fw.DefaultInboundAction)"
    }
}

# 2. Windows Defender Antivirus Check
Write-Host "`n[2] Checking Windows Defender Status..."
$defender = Get-MpComputerStatus -ErrorAction SilentlyContinue
if ($defender) {
    $rtStatus = if ($defender.RealTimeProtectionEnabled) { "PASS (Active)" } else { "FAIL (Off)" }
    Write-Host "    Real-Time Protection: $rtStatus"
    Write-Host "    Signature Last Updated: $($defender.AntivirusSignatureLastUpdated)"
    $Results += [PSCustomObject]@{
        Category = "Antivirus"
        Check    = "Defender Real-Time Protection"
        Status   = $rtStatus
        Details  = "Signatures Updated: $($defender.AntivirusSignatureLastUpdated)"
    }
}

# 3. Local Administrators Group Audit
Write-Host "`n[3] Auditing Local Administrators Group..."
$admins = Get-LocalGroupMember -Group "Administrators" -ErrorAction SilentlyContinue
foreach ($admin in $admins) {
    Write-Host "    Admin Account: $($admin.Name) ($($admin.PrincipalSource))"
    $Results += [PSCustomObject]@{
        Category = "Access Control"
        Check    = "Local Admin Member"
        Status   = "INFO"
        Details  = "$($admin.Name) [$($admin.ObjectClass)]"
    }
}

# 4. Recent System Critical/Error Event Logs (Last 5)
Write-Host "`n[4] Scanning Recent System Error Events..."
$events = Get-WinEvent -FilterHashtable @{LogName='System'; Level=1,2} -MaxEvents 5 -ErrorAction SilentlyContinue
if ($events) {
    foreach ($ev in $events) {
        $shortMsg = ($ev.Message -split "`r`n")[0]
        Write-Host "    [$($ev.TimeCreated)] ID $($ev.Id): $shortMsg"
        $Results += [PSCustomObject]@{
            Category = "Event Log"
            Check    = "System Event ID $($ev.Id)"
            Status   = "ALERT"
            Details  = "$($ev.TimeCreated) - $shortMsg"
        }
    }
} else {
    Write-Host "    OK: No recent Critical/Error events found."
}

# Export Audit Report to CSV
$Results | Export-Csv -Path $CsvReport -NoTypeInformation -Encoding UTF8

Write-Host "`n====================================================" -ForegroundColor Green
Write-Host "SUCCESS: Audit complete! Report saved to:" -ForegroundColor Green
Write-Host "$CsvReport" -ForegroundColor Green
Write-Host "====================================================" -ForegroundColor Green