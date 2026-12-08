# Ejecución guiada: captura cada pantalla y registra el resultado que indica quien prueba
. "$PSScriptRoot\00_Config.ps1"

$tests = @(
    @{ID="CP-01"; Description="Carga inicial de pantalla"; Action="Screenshot"},
    @{ID="CP-02"; Description="Seleccionar punto en mapa"; Action="Screenshot"},
    @{ID="CP-07"; Description="Navegación a siguiente pantalla"; Action="Screenshot"},
    @{ID="CP-13"; Description="Carga de lista de platillos"; Action="Screenshot"},
    @{ID="CP-14"; Description="Agregar platillo con +"; Action="Screenshot"},
    @{ID="CP-22"; Description="Botón Siguiente activo"; Action="Screenshot"},
    @{ID="CP-35"; Description="Carga de confirmación"; Action="Screenshot"},
    @{ID="CP-37"; Description="Cálculo de importe total"; Action="Screenshot"},
    @{ID="CP-41"; Description="Botón Pedir"; Action="Screenshot"},
    @{ID="CP-43"; Description="Carga de seguimiento"; Action="Screenshot"},
    @{ID="CP-44"; Description="Temporizador 15s"; Action="Screenshot"},
    @{ID="CP-51"; Description="Carga de pedido enviado"; Action="Screenshot"},
    @{ID="CP-58"; Description="Persistencia de versión"; Action="VersionCheck"},
    @{ID="CP-59"; Description="Persistencia de contactos"; Action="Screenshot"}
)

$report = foreach ($test in $tests) {
    Write-Host "`n$($test.ID) - $($test.Description)" -ForegroundColor Cyan
    Read-Host "Deja la app en la pantalla a probar y presiona ENTER" | Out-Null
    $shot = Take-Screenshot -TestId $test.ID
    $result = if ((Read-Host "¿Pasa? (s/n)") -eq "s") { "Ok" } else { "No Ok" }
    $notes = Read-Host "Notas (opcional)"
    if ($test.Action -eq "VersionCheck") { $notes = "Versión: $(Get-AppVersion). $notes" }
    [pscustomobject]@{ ID = $test.ID; Descripcion = $test.Description; Resultado = $result
                       Screenshot = Split-Path $shot -Leaf; Notas = $notes }
}
$reportFile = Join-Path $REPORT_DIR "batch_report_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
$report | Export-Csv $reportFile -NoTypeInformation -Encoding UTF8
Write-Host "`n[OK] Reporte: $reportFile" -ForegroundColor Green
