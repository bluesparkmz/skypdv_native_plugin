@echo off
setlocal

cd /d "%~dp0"

:: Auto-elevate to admin
net session >nul 2>&1
if %errorlevel% neq 0 (
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)

if not exist "dist\SkyPDVNativePluginService.exe" (
  echo EXE nao encontrado. Rode build_exe.bat primeiro.
  pause
  exit /b 1
)

dist\SkyPDVNativePluginService.exe install --startup auto
if %errorlevel% neq 0 (
  echo Falha ao instalar o servico.
  pause
  exit /b 1
)

dist\SkyPDVNativePluginService.exe start
if %errorlevel% neq 0 (
  echo Falha ao iniciar o servico.
  pause
  exit /b 1
)

echo.
echo Servico instalado e iniciado (auto-start).
pause
