@echo off
setlocal
set "MICAPS_HOME=%~dp0MICAPS4.0"

if not exist "%MICAPS_HOME%\MICAPS.exe" (
    echo MICAPS.exe not found: "%MICAPS_HOME%\MICAPS.exe"
    pause
    exit /b 1
)

start "" /D "%MICAPS_HOME%" "%MICAPS_HOME%\MICAPS.exe"
endlocal
