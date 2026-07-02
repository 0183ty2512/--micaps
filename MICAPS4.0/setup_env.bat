@echo off
setlocal enabledelayedexpansion
:: ============================================
:: MICAPS 4.0 环境配置脚本
:: 适用于本地单机运行
:: ============================================

set "MICAPS_HOME=%~dp0"
if "%MICAPS_HOME:~-1%"=="\" set "MICAPS_HOME=%MICAPS_HOME:~0,-1%"

echo ============================================
echo   MICAPS 4.0 Environment Setup
echo   PATH: %MICAPS_HOME%
echo ============================================
echo.

:: 1. 检查 .NET Framework 4.0+
echo [1/3] Checking .NET Framework...
set "DOTNET_OK=0"
reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" /v Version >nul 2>&1
if !errorlevel! equ 0 (
    echo   .NET Framework 4.x: installed
    set "DOTNET_OK=1"
)
reg query "HKLM\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4.0" /v Version >nul 2>&1
if !errorlevel! equ 0 (
    echo   .NET Framework 4.x: installed
    set "DOTNET_OK=1"
)
if "!DOTNET_OK!"=="0" (
    echo   [WARNING] .NET Framework 4.0+ not detected
    echo   Download: https://dotnet.microsoft.com/download/dotnet-framework/net40
)

:: 2. 配置 PATH 环境变量
echo [2/3] Configuring runtime environment...
set "PATH=%MICAPS_HOME%\External\bin;%PATH%"

if exist "%MICAPS_HOME%\External\bin\gdal111.dll" (
    echo   GDAL library: OK
) else (
    echo   [WARNING] GDAL library not found
)

if exist "%MICAPS_HOME%\External\bin\proj.dll" (
    echo   PROJ library: OK
) else (
    echo   [WARNING] PROJ library not found
)

:: 3. 切换到程序目录
echo [3/3] Switching to program directory...
cd /d "%MICAPS_HOME%"

echo.
echo ============================================
echo   Environment setup complete!
echo.
echo   Data paths:
echo   - Local data:   .\data\
echo   - Analysis data: ..\micaps分析\
echo   - Combined charts: .\zht\
echo.
echo   To start MICAPS 4.0, run: MICAPS.exe
echo ============================================
echo.

:: 询问是否启动 MICAPS
set /p "LAUNCH=Launch MICAPS 4.0 now? [Y/N]: "
if /i "!LAUNCH!"=="Y" (
    echo Starting MICAPS 4.0...
    start "" "%MICAPS_HOME%\MICAPS.exe"
)

endlocal
