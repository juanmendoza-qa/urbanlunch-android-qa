# Borra los datos de la app (pide confirmación)
. "$PSScriptRoot\00_Config.ps1"

if ((Read-Host "Esto borra todos los datos de la app. ¿Continuar? (s/n)") -ne "s") { exit 0 }
Invoke-ADB shell pm clear $PACKAGE_NAME
Take-Screenshot -TestId "CLEAR_DATA"
