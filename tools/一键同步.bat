@echo off
rem Double-click me: classify, commit and push today's learning files.
cd /d "%~dp0"
set "FOUND=0"
for %%f in ("%~dp0*.ps1") do (
    echo [sync] running %%~nxf
    powershell -NoProfile -ExecutionPolicy Bypass -File "%%f" %*
    set "FOUND=1"
)
if "%FOUND%"=="0" echo [sync] no .ps1 found next to this bat
pause
