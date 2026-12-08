# Guarda las últimas líneas de logcat que mencionan la app
param([string]$Filter = "urbanlunch", [int]$Lines = 100)
. "$PSScriptRoot\00_Config.ps1"

$logFile = Join-Path $LOG_DIR "log_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
Invoke-ADB logcat -d | Select-String $Filter | Select-Object -Last $Lines | Out-File $logFile -Encoding utf8
Write-Host "[OK] Logs en $logFile" -ForegroundColor Green
Get-Content $logFile -Tail 10
