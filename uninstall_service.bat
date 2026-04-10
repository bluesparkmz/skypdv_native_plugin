@echo off
setlocal

cd /d "%~dp0"

if not exist "dist\SkyPDVNativePluginService.exe" (
  echo EXE nao encontrado. Rode build_exe.bat primeiro.
  pause
  exit /b 1
)

dist\SkyPDVNativePluginService.exe --stop
dist\SkyPDVNativePluginService.exe --remove

echo.
echo Servico removido.
pause
