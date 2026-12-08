# Captura de pantalla con un identificador de caso
param([string]$TestId = "MANUAL")
. "$PSScriptRoot\00_Config.ps1"

Take-Screenshot -TestId $TestId
