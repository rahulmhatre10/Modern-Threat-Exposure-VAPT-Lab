# ==============================================================================
# Phase7-12-Master-Execution-Script.ps1 (Windows 11 PowerShell)
# Safely fixes messy names, archives old Excel files, checks Phase 12 hygiene,
# and builds a clean staging folder — preserving Day1_Clean_Sysmon_Base, VMs,
# Docker volumes, and your private unredacted evidence originals!
# Close Excel before running.
# ==============================================================================

$root    = "$HOME\Documents\Modern-Threat-Exposure-VAPT-Lab"
$staging = "$HOME\Desktop\Modern-Threat-Exposure-VAPT-Lab-GitHub"

if (-not (Test-Path $root)) {
    Write-Host "Lab folder not found at $root — edit `$root on line 9." -ForegroundColor Red
    exit 1
}

# 1. Backup existing register
$origXl = "$root\05-Threat-Prioritization\Vulnerability-Register.xlsx"
if (Test-Path $origXl) {
    Copy-Item $origXl "$root\05-Threat-Prioritization\Vulnerability-Register-BACKUP.xlsx" -Force
}

# 2. Create exact Phase 8-10 directories
New-Item -ItemType Directory -Force -Path `
    "$root\01-Architecture", `
    "$root\05-Threat-Prioritization\Notes", `
    "$root\05-Threat-Prioritization\Archive-Old-Excel", `
    "$root\06-Reports", `
    "$root\07-Remediation\01-Web-Remediation", `
    "$root\07-Remediation\02-API-Remediation", `
    "$root\07-Remediation\03-Network-Remediation", `
    "$root\07-Remediation\04-Retest-Evidence" | Out-Null

# 3. Remove stale ~$ lock files
Get-ChildItem "$root\05-Threat-Prioritization" -Filter "~$*" -Force -ErrorAction SilentlyContinue |
    Remove-Item -Force

# 4. Fix double extensions (.png.png / .txt.txt) & stray '- ' space
Get-ChildItem "$root\02-Web-Application-VAPT","$root\04-Network-Assessment" -Recurse -File |
    Where-Object { $_.Name -match '\.(png|txt)\.\1$' -or $_.Name -match '- ' } |
    ForEach-Object {
        $newName = $_.Name -replace '\.(png|txt)\.\1$', '.$1' -replace '- ', '-'
        if ($newName -ne $_.Name) { Rename-Item -Path $_.FullName -NewName $newName }
    }
if (Test-Path "$root\08-Documentation\08-DocumentationNetwork-Configuration.txt.txt") {
    Rename-Item "$root\08-Documentation\08-DocumentationNetwork-Configuration.txt.txt" "Network-Configuration.txt"
}
if (Test-Path "$root\05-Evidence\01- Host IP's") {
    Rename-Item "$root\05-Evidence\01- Host IP's" "01-Host-IPs"
}

# 5. Archive older duplicate .xlsx files
Get-ChildItem "$root\05-Threat-Prioritization" -Filter "*.xlsx" -File |
    Where-Object { $_.Name -notlike "*Final-Complete*" -and $_.Name -notlike "*BACKUP*" } |
    ForEach-Object { Move-Item $_.FullName "$root\05-Threat-Prioritization\Archive-Old-Excel\" -Force }

# 6. Copy ONLY safe non-crAPI, non-PCAP, non-temp files into staging
if (Test-Path $staging) { Remove-Item $staging -Recurse -Force }
New-Item -ItemType Directory -Force -Path $staging | Out-Null
Get-ChildItem $root -Recurse -File | Where-Object {
    $_.FullName -notmatch '\\crAPI\\' -and
    $_.FullName -notmatch '\\Archive-Old-Excel\\' -and
    $_.FullName -notmatch '\\06-Reports\\WEB-VAPT-JuiceShop-Report\.md$' -and
    $_.Name -notlike '~$*' -and
    $_.Name -notlike '*BACKUP*.xlsx' -and
    $_.Extension.ToLower() -ne '.pcapng' -and
    $_.Extension.ToLower() -ne '.vmdk'
} | ForEach-Object {
    $rel = $_.FullName.Substring($root.Length + 1)
    $dest = Join-Path $staging $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $dest) | Out-Null
    Copy-Item $_.FullName -Destination $dest
}

# 7. Phase 12 Safety Audit (does NOT delete snapshots or run docker compose down -v!)
Write-Host "`n--- PHASE 12 SAFETY CHECK ---" -ForegroundColor Cyan
try { docker ps } catch { Write-Host "Docker not running (OK)." -ForegroundColor Green }
Get-NetFirewallRule | Where-Object { $_.DisplayName -like "*Splunk*" -or $_.DisplayName -like "*Lab*" -or $_.DisplayName -like "*VMnet*" } |
    Select-Object DisplayName, Enabled, Direction, Action | Format-Table -AutoSize
$proxyVal = (Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Internet Settings" -ErrorAction SilentlyContinue).ProxyEnable
Write-Host "Windows Manual Proxy (0=Off): $proxyVal"
Write-Host "Staging folder ready at: $staging (blur PNG copies + merge sanitized ZIP files before GitHub upload!)" -ForegroundColor Green
