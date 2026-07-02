param(
    [string]$Hours = "00,12",
    [switch]$InstallDependencies,
    [switch]$Overwrite,
    [switch]$LaunchMicaps
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$WorkspaceRoot = Split-Path -Parent $ProjectRoot
$MicapsHome = Join-Path $WorkspaceRoot "MICAPS4.0"
$PythonScript = Join-Path $PSScriptRoot "era5_to_micaps.py"
$Requirements = Join-Path $PSScriptRoot "requirements_micaps_processing.txt"

$RequiredPaths = @(
    (Join-Path $MicapsHome "MICAPS.exe"),
    (Join-Path $MicapsHome "External\bin"),
    $PythonScript,
    (Join-Path $ProjectRoot "raw_data\by_source\cds_era5\pressure_levels"),
    (Join-Path $ProjectRoot "raw_data\by_source\cds_era5\single_levels")
)
foreach ($Path in $RequiredPaths) {
    if (-not (Test-Path -LiteralPath $Path)) { throw "Required path is missing: $Path" }
}

# Process-local environment only: no permanent system PATH changes.
$env:PATH = "$(Join-Path $MicapsHome 'External\bin');$env:PATH"
$env:GDAL_DATA = Join-Path $MicapsHome "External\bin\gdal-data"
$env:PROJ_LIB = Join-Path $MicapsHome "External\bin\proj"

if ($InstallDependencies) {
    & python -m pip install -r $Requirements
    if ($LASTEXITCODE -ne 0) { throw "Python dependency installation failed" }
}

$PythonArgs = @($PythonScript, "--project-root", $ProjectRoot, "--hours", $Hours)
if ($Overwrite) { $PythonArgs += "--overwrite" }
& python @PythonArgs
if ($LASTEXITCODE -ne 0) { throw "ERA5 to MICAPS conversion failed" }

$OutputRoot = Join-Path $ProjectRoot "processed_data\micaps_era5"
$Validator = Join-Path $PSScriptRoot "validate_micaps_compatibility.ps1"
& $Validator `
    -MicapsHome $MicapsHome `
    -Diamond4 (Join-Path $OutputRoot "pressure\height\500\20260603_08_BJT.004") `
    -Diamond11 (Join-Path $OutputRoot "pressure\wind\500\20260603_08_BJT.011")
if ($LASTEXITCODE -ne 0) { throw "MICAPS compatibility validation failed" }

if ($LaunchMicaps) {
    Start-Process -FilePath (Join-Path $MicapsHome "MICAPS.exe") -WorkingDirectory $MicapsHome
}
