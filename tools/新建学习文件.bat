@echo off
rem One click: create today's study file in the inbox, pre-named for archive.
cd /d "%~dp0"
for %%f in ("%~dp0newfile.ps1") do (
    powershell -NoProfile -ExecutionPolicy Bypass -File "%%f"
)
pause