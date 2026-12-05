# RED-TS Updater Desktop

Versión 1.1.0. Aplicación Windows Forms (.NET 8 y ClosedXML) para actualizar el Excel de horarios RED-TS a partir de un ZIP de anexos de operación.

## Uso

1. Ejecutar `RED-TS-Updater.exe` en Windows x64.
2. Seleccionar el Excel base y el ZIP de anexos.
3. Elegir la salida y procesar la actualización.

El ejecutable autónomo no requiere Excel, Python ni un runtime .NET instalado.

## Compilación

En Windows, ejecutar `COMPILAR-EXE-Windows.bat` o utilizar GitHub Actions → Compilar Windows → Run workflow. El flujo también se ejecuta en pushes y pull requests. Descargar el artefacto `RED-TS-Updater-win-x64` desde una ejecución exitosa.

## Horarios

La versión 1.1.0 conserva los segundos cuando corresponde y compara las horas por su valor, no por diferencias de representación. Consultar `LEEME.txt` para detalles históricos y operativos.

## Datos

Los Excel y ZIP de anexos no se distribuyen en este repositorio. No se incluye licencia de distribución; el propietario debe decidirla.
