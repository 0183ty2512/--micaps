@echo off
setlocal
set "MICAPS_HOME=%~dp0"
set "PATH=%MICAPS_HOME%External\bin;%PATH%"
set "GDAL_DATA=%MICAPS_HOME%External\bin\gdal-data"
set "PROJ_LIB=%MICAPS_HOME%External\bin\proj"
pushd "%MICAPS_HOME%"
start "" "%MICAPS_HOME%MICAPS.exe"
popd
endlocal
