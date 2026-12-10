@echo off
rem One click: classify, commit and push today''s learning files.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0sync.ps1" %*
pause