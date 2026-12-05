@echo off
setlocal
title Compilar RED-TS Updater Desktop
cd /d "%~dp0"

echo.
echo ==========================================================
echo             COMPILADOR RED-TS UPDATER
echo ==========================================================
echo.
echo El SDK de .NET 8 se instala en una carpeta temporal corta.
echo Los instaladores y archivos descargados se guardan en TEMP.
echo El EXE final se genera en la carpeta PUBLICADO del proyecto.
echo Se necesita Internet durante la primera compilacion.
echo.

REM Usar una ruta temporal corta para evitar limites de longitud de Windows.
set "WORK_TEMP=%TEMP%\REDTS-Updater"
set "DOTNET_DIR=%WORK_TEMP%\dotnet"
set "INSTALLER=%WORK_TEMP%\dotnet-install.ps1"

if not exist "%WORK_TEMP%" mkdir "%WORK_TEMP%"

if exist "%DOTNET_DIR%\dotnet.exe" (
  set "DOTNET_EXE=%DOTNET_DIR%\dotnet.exe"
  goto :dotnet_ready
)

where dotnet.exe >nul 2>&1
if not errorlevel 1 (
  set "DOTNET_EXE=dotnet"
  goto :dotnet_ready
)

echo No se encontro .NET SDK. Descargando instalador oficial en TEMP...
if exist "%DOTNET_DIR%" rmdir /s /q "%DOTNET_DIR%"
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ProgressPreference='SilentlyContinue'; [Net.ServicePointManager]::SecurityProtocol=[Net.SecurityProtocolType]::Tls12; Invoke-WebRequest 'https://dot.net/v1/dotnet-install.ps1' -OutFile $env:INSTALLER"
if errorlevel 1 goto :error

echo Instalando .NET 8 SDK en "%DOTNET_DIR%"...
set "DOTNET_INSTALL_DIR=%DOTNET_DIR%"
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%INSTALLER%" -Channel 8.0 -InstallDir "%DOTNET_DIR%"
if errorlevel 1 goto :error
if not exist "%DOTNET_DIR%\dotnet.exe" goto :error
set "DOTNET_EXE=%DOTNET_DIR%\dotnet.exe"

:dotnet_ready
echo.
echo Restaurando paquetes...
"%DOTNET_EXE%" restore "REDTSUpdater\REDTSUpdater.csproj"
if errorlevel 1 goto :error

echo.
echo Publicando EXE autonomo para Windows x64...
"%DOTNET_EXE%" publish "REDTSUpdater\REDTSUpdater.csproj" -c Release -r win-x64 --self-contained true ^
  -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true ^
  -p:EnableCompressionInSingleFile=true -p:DebugType=None -p:DebugSymbols=false ^
  -o "PUBLICADO"
if errorlevel 1 goto :error

echo.
echo ==========================================================
echo COMPILACION TERMINADA
echo EXE: PUBLICADO\RED-TS-Updater.exe
echo SDK temporal: %DOTNET_DIR%
echo ==========================================================
pause
exit /b 0

:error
echo.
echo ERROR: No se pudo compilar. Revise los mensajes anteriores.
echo Los archivos temporales estan en: %WORK_TEMP%
pause
exit /b 1
