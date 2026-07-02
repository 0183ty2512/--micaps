param(
    [Parameter(Mandatory = $true)][string]$MicapsHome,
    [Parameter(Mandatory = $true)][string]$Diamond4,
    [Parameter(Mandatory = $true)][string]$Diamond11
)

$ErrorActionPreference = "Stop"

# MICAPS 2016 providers are 32-bit. Re-enter this script with 32-bit PowerShell.
if ([IntPtr]::Size -eq 8) {
    $WindowsRoot = if ($env:SystemRoot) { $env:SystemRoot } else { "C:\Windows" }
    $PowerShell32 = Join-Path $WindowsRoot "SysWOW64\WindowsPowerShell\v1.0\powershell.exe"
    if (-not (Test-Path -LiteralPath $PowerShell32)) {
        throw "32-bit PowerShell is required for MICAPS provider validation"
    }
    & $PowerShell32 -NoProfile -ExecutionPolicy Bypass -File $PSCommandPath `
        -MicapsHome $MicapsHome -Diamond4 $Diamond4 -Diamond11 $Diamond11
    if ($LASTEXITCODE -ne 0) { throw "MICAPS provider validation failed" }
    exit 0
}

[Environment]::CurrentDirectory = $MicapsHome
$env:PATH = "$(Join-Path $MicapsHome 'External\bin');$env:PATH"
[Reflection.Assembly]::LoadFrom((Join-Path $MicapsHome "CMA.MICAPS.Providers.dll")) | Out-Null

$Scalar = New-Object CMA.MICAPS.Providers.Diamond4DataProvider($Diamond4)
try {
    $Scalar.Load()
    if (-not $Scalar.IsLoaded -or $Scalar.XSize -le 0 -or $Scalar.YSize -le 0) {
        throw "MICAPS Diamond 4 provider rejected $Diamond4"
    }
    Write-Output "Diamond4 Loaded=True Grid=$($Scalar.XSize)x$($Scalar.YSize)"
} finally {
    $Scalar.Dispose()
}

$Wind = New-Object CMA.MICAPS.Providers.Diamond11GridProvider($Diamond11)
try {
    $Wind.Load()
    if (-not $Wind.IsLoaded -or $Wind.XSize -le 0 -or $Wind.YSize -le 0) {
        throw "MICAPS Diamond 11 provider rejected $Diamond11"
    }
    Write-Output "Diamond11 Loaded=True Grid=$($Wind.XSize)x$($Wind.YSize)"
} finally {
    $Wind.Dispose()
}
