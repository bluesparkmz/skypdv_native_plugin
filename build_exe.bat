@echo off
setlocal

cd /d "%~dp0"

pyinstaller ^
  --noconfirm ^
  --clean ^
  --onefile ^
  --hidden-import=win32timezone ^
  --name SkyPDVNativePluginService ^
  service.py

echo.
echo Build concluido. EXE em dist\SkyPDVNativePluginService.exe
pause
