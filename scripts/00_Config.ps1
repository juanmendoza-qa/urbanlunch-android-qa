# Configuración común. Se puede ajustar con variables de entorno.
$global:ADB_PATH = if ($env:ADB_PATH) { $env:ADB_PATH } else { "adb" }
$global:PACKAGE_NAME = "com.example.urbanlunch"
$root = Split-Path $PSScriptRoot -Parent
$global:APK_V1 = if ($env:APK_V1) { $env:APK_V1 } else { Join-Path $root "apk\app-debug_v1.apk" }
$global:APK_V2 = if ($env:APK_V2) { $env:APK_V2 } else { Join-Path $root "apk\app-debug_v2.apk" }
$global:SCREENSHOT_DIR = Join-Path $root "screenshots"
$global:LOG_DIR = Join-Path $root "logs"
$global:REPORT_DIR = Join-Path $root "reports"
New-Item -ItemType Directory -Force -Path $SCREENSHOT_DIR, $LOG_DIR, $REPORT_DIR | Out-Null

# Dispositivo: ANDROID_SERIAL o, si no está definido, el primero conectado.
$global:DEVICE_ID = if ($env:ANDROID_SERIAL) { $env:ANDROID_SERIAL } else {
    & $ADB_PATH devices | Select-String "^(\S+)\s+device$" |
        ForEach-Object { $_.Matches[0].Groups[1].Value } | Select-Object -First 1
}
if (-not $DEVICE_ID) {
    Write-Host "[ERROR] No hay dispositivo Android conectado" -ForegroundColor Red
    exit 1
}

function Invoke-ADB {
    Write-Host "[ADB] $args" -ForegroundColor Cyan
    & $global:ADB_PATH -s $global:DEVICE_ID @args
}

function Take-Screenshot {
    param([string]$TestId)
    $filepath = Join-Path $global:SCREENSHOT_DIR "$($TestId)_$(Get-Date -Format 'yyyyMMdd_HHmmss').png"
    # La imagen se genera en el teléfono y se copia con pull: redirigir con ">"
    # en Windows PowerShell la convierte a texto y la daña.
    Invoke-ADB shell screencap -p /sdcard/qa_screen.png | Out-Null
    Invoke-ADB pull /sdcard/qa_screen.png $filepath | Out-Null
    Invoke-ADB shell rm /sdcard/qa_screen.png | Out-Null
    Write-Host "[SCREENSHOT] $filepath" -ForegroundColor Green
    return $filepath
}

function Get-AppVersion {
    $line = Invoke-ADB shell dumpsys package $global:PACKAGE_NAME |
        Select-String "versionName=" | Select-Object -First 1
    if (-not $line) { return $null }
    return ($line.Line -replace ".*versionName=").Trim()
}
