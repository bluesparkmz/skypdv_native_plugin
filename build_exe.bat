@echo off
setlocal

cd /d "%~dp0"

pyinstaller ^
  --noconfirm ^
  --clean ^
  --onefile ^
  --name SkyPDVNativePlugin ^
  run_local_hardware_plugin.py

echo.
echo Build concluido. EXE em dist\SkyPDVNativePlugin.exe
pause
