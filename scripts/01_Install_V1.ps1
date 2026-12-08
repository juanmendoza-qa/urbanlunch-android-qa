# Instalación limpia de la versión 1
. "$PSScriptRoot\00_Config.ps1"

if (-not (Test-Path $APK_V1)) { Write-Host "[ERROR] No existe $APK_V1" -ForegroundColor Red; exit 1 }
Invoke-ADB uninstall $PACKAGE_NAME | Out-Null
$result = Invoke-ADB install $APK_V1
if ($result -match "Success") { Write-Host "[OK] v1 instalada: $(Get-AppVersion)" -ForegroundColor Green }
else { Write-Host "[ERROR] Falló la instalación: $result" -ForegroundColor Red }
Take-Screenshot -TestId "INSTALL_V1"
