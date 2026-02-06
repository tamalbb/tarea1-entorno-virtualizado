Write-Host "=== DIAGNOSTICO INICIAL (Windows Server) ==="
Write-Host ("Fecha/Hora: {0}" -f (Get-Date))
Write-Host ("Hostname: {0}" -f $env:COMPUTERNAME)
Write-Host ""

Write-Host "--- IPs (IPv4) ---"
Get-NetIPAddress -AddressFamily IPv4 |
Where-Object { $_.IPAddress -ne "127.0.0.1" } |
Select-Object InterfaceAlias, IPAddress, PrefixLength |
Format-Table -AutoSize
Write-Host ""

Write-Host "--- Disco ---"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
Select-Object DeviceID,
@{Name="Size(GB)";Expression={[math]::Round($_.Size/1GB,2)}},
@{Name="Free(GB)";Expression={[math]::Round($_.FreeSpace/1GB,2)}},
@{Name="Free(%)";Expression={[math]::Round(($_.FreeSpace/$_.Size)*100,2)}} |
Format-Table -AutoSize
Write-Host ""

Write-Host "--- Fin ---"
