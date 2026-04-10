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
  exit /b 1
)

dist\SkyPDVNativePluginService.exe install --startup auto
if %errorlevel% neq 0 exit /b 2

dist\SkyPDVNativePluginService.exe start
if %errorlevel% neq 0 exit /b 3

exit /b 0
