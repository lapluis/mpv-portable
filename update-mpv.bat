@echo off
setlocal

set "psExe=powershell.exe"
where.exe pwsh.exe >nul 2>&1 && set "psExe=pwsh.exe"

"%psExe%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0update-mpv.ps1"
set "updateExitCode=%errorlevel%"

pause
exit /b %updateExitCode%
