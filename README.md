# UrbanLunch · Pruebas en Android con adb y PowerShell

Scripts para apoyar las pruebas manuales de una app Android de pedidos de comida (`com.example.urbanlunch`): instalación, actualización de v1 a v2, capturas, logs y una ejecución guiada de 14 casos.

## Scripts

| Script | Qué hace |
|---|---|
| `01_Install_V1.ps1` | Instalación limpia de la v1 |
| `02_Install_V2.ps1` | Actualiza a v2 conservando datos y compara versiones |
| `03_Check_Version.ps1` | Muestra versión y fechas del paquete |
| `04_Screenshot.ps1` | Captura con identificador de caso |
| `05_Clear_Data.ps1` | Borra los datos de la app, con confirmación |
| `06_Get_Logs.ps1` | Filtra logcat y guarda el resultado |
| `07_Batch_Test.ps1` | Recorre los casos, captura y genera un CSV |

## Uso

Requiere Windows PowerShell, `adb` en el PATH (o `ADB_PATH`) y un dispositivo con depuración USB. Los APK no se incluyen: se dejan en `apk/` o se indican con `APK_V1` y `APK_V2`.

```powershell
.\scripts\01_Install_V1.ps1
.\scripts\07_Batch_Test.ps1
```

## Resultados

[Ejecución del 22 de agosto de 2026](resultados/2026-08-22.md): 14 casos, 10 correctos, 2 fallidos (CP-35 y CP-51) y 2 observaciones por botones ausentes (CP-58 y CP-59).

## Un defecto en mis propios scripts

La primera versión guardaba las capturas con `adb exec-out screencap -p > archivo.png`. Windows PowerShell trata esa salida como texto y deja el PNG ilegible. Ahora la imagen se genera en el teléfono y se copia con `adb pull`.

Esta versión corregida todavía no se ha vuelto a ejecutar en un dispositivo.
