# Actualización de v1 a v2 conservando los datos
. "$PSScriptRoot\00_Config.ps1"

if (-not (Test-Path $APK_V2)) { Write-Host "[ERROR] No existe $APK_V2" -ForegroundColor Red; exit 1 }
$before = Get-AppVersion
if (-not $before) { Write-Host "[ERROR] Instala primero la v1" -ForegroundColor Red; exit 1 }
Take-Screenshot -TestId "BEFORE_UPDATE"
$result = Invoke-ADB install -r $APK_V2
if ($result -match "Success") {
    $after = Get-AppVersion
    if ($before -ne $after) { Write-Host "[OK] Versión: $before -> $after" -ForegroundColor Green }
    else { Write-Host "[WARNING] La versión no cambió: $before" -ForegroundColor Yellow }
} else { Write-Host "[ERROR] Falló la actualización: $result" -ForegroundColor Red }
Take-Screenshot -TestId "AFTER_UPDATE"
