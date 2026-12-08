# Versión instalada y fechas del paquete
. "$PSScriptRoot\00_Config.ps1"

$version = Get-AppVersion
if (-not $version) { Write-Host "[ERROR] App no instalada" -ForegroundColor Red; exit 1 }
Write-Host "[OK] Versión actual: $version" -ForegroundColor Green
Take-Screenshot -TestId "VERSION_CHECK"
Invoke-ADB shell dumpsys package $PACKAGE_NAME |
    Select-String "versionCode|versionName|firstInstallTime|lastUpdateTime"
