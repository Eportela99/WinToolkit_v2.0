#=======================================================
#  WinToolkit v1.0 Portable - Build EXE
#  Run this script on Windows to compile
#  WinToolkit_v1.0_Portable.ps1 into a standalone EXE.
#=======================================================

$ErrorActionPreference = 'Stop'

$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }

$mainScript = Join-Path $scriptDir 'WinToolkit_v1.0_Portable.ps1'
$iconFile   = Join-Path $scriptDir 'Icon.ico'
$outputExe  = Join-Path $scriptDir 'WinToolkit_Portable.exe'

# Verify files exist
if (-not (Test-Path $mainScript)) {
    Write-Host "ERROR: WinToolkit_v1.0_Portable.ps1 not found at: $mainScript" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $iconFile)) {
    Write-Host "ERROR: Icon.ico not found at: $iconFile" -ForegroundColor Red
    exit 1
}

# Install ps2exe if not already installed
if (-not (Get-Module -ListAvailable -Name ps2exe)) {
    Write-Host "Installing ps2exe module..." -ForegroundColor Yellow
    Install-Module -Name ps2exe -Scope CurrentUser -Force
}

Write-Host "Building WinToolkit_Portable.exe..." -ForegroundColor Cyan
Write-Host "  Source:  $mainScript"
Write-Host "  Icon:    $iconFile"
Write-Host "  Output:  $outputExe"
Write-Host ""

Invoke-PS2EXE -InputFile $mainScript `
              -OutputFile $outputExe `
              -IconFile $iconFile `
              -Title 'WinToolkit v1.0 Portable' `
              -Description 'System Administration Toolkit' `
              -Company 'Enrique_P.F' `
              -Product 'WinToolkit' `
              -Version '1.0.0.0' `
              -Copyright 'Created By Enrique_P.F' `
              -NoConsole `
              -RequireAdmin

if (Test-Path $outputExe) {
    $size = (Get-Item $outputExe).Length
    $sizeStr = if ($size -ge 1MB) { '{0:N1} MB' -f ($size / 1MB) } else { '{0:N0} KB' -f ($size / 1KB) }
    Write-Host ""
    Write-Host "BUILD SUCCESSFUL" -ForegroundColor Green
    Write-Host "  Output: $outputExe ($sizeStr)"
    Write-Host "  This is a standalone EXE - no extra folders needed."
} else {
    Write-Host ""
    Write-Host "BUILD FAILED - Output file not found" -ForegroundColor Red
}
