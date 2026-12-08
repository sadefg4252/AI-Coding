@echo off
rem Double-click me to sync today's learning content to GitHub.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0一键同步.ps1"
echo.
pause