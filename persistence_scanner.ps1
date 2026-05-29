Write-Host "====================================="
Write-Host " WINDOWS PERSISTENCE SCANNER"
Write-Host "=====================================`n"

# 1. Registry Run Keys

Write-Host "[+] Registry Run Keys:`n"

Get-ItemProperty "HKLM:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue
Get-ItemProperty "HKCU:\Software\Microsoft\Windows\CurrentVersion\Run" -ErrorAction SilentlyContinue

# 2. Scheduled Tasks

Write-Host "`n[+] Scheduled Tasks:`n"

Get-ScheduledTask |
Where-Object {$_.State -ne "Disabled"} |
Select-Object TaskName, State, TaskPath

# 3. Startup Folder

Write-Host "`n[+] Startup Folder Items:`n"

Get-ChildItem "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup" -ErrorAction SilentlyContinue

# 4. Services

Write-Host "`n[+] Windows Services (Auto Start):`n"

Get-Service |
Where-Object {$_.StartType -eq "Automatic"} |
Select-Object Name, Status

# 5. WMI Persistence (basic check)

Write-Host "`n[+] WMI Subscriptions (basic):`n"

Get-WmiObject -Namespace root\subscription -Class __EventFilter -ErrorAction SilentlyContinue

Write-Host "`nScan Completed."
