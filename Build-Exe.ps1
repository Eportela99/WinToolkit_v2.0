#=======================================================
#  WinToolkit v2.0 - Build EXE
#  Run this script on Windows to compile Main.ps1
#  into WinToolkit.exe with the custom icon.
#=======================================================

$ErrorActionPreference = 'Stop'

$scriptDir = $PSScriptRoot
if (-not $scriptDir) { $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path }

$mainScript = Join-Path $scriptDir 'Main.ps1'
$iconFile   = Join-Path $scriptDir 'Icon.ico'
$outputExe  = Join-Path $scriptDir 'WinToolkit.exe'

# Verify main files exist
if (-not (Test-Path $mainScript)) {
    Write-Host "ERROR: Main.ps1 not found at: $mainScript" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $iconFile)) {
    Write-Host "ERROR: Icon.ico not found at: $iconFile" -ForegroundColor Red
    exit 1
}

# Verify all required modules exist
$modulesDir = Join-Path $scriptDir 'modules'
$requiredModules = @(
    'SplashScreen.ps1',
    'Logging.ps1',
    'HomeScreen.ps1',
    'InstalledSoftware.ps1',
    'RunningApps.ps1',
    'StartupPrograms.ps1',
    'Services.ps1',
    'EventViewer.ps1',
    'WindowsUpdate.ps1',
    'PCRepair.ps1',
    'NetworkTools.ps1',
    'NetworkTransfer.ps1',
    'PrinterTools.ps1',
    'TaskScheduler.ps1',
    'UserManagement.ps1',
    'SharedFolders.ps1',
    'CredentialManager.ps1',
    'DetailsView.ps1',
    'WindowsShortcuts.ps1',
    'HealthSnapshot.ps1',
    'SecurityBaseline.ps1',
    'FleetManager.ps1',
    'ComplianceDashboard.ps1'
)

$missingModules = @()
foreach ($mod in $requiredModules) {
    $modPath = Join-Path $modulesDir $mod
    if (-not (Test-Path $modPath)) {
        $missingModules += $mod
    }
}

if ($missingModules.Count -gt 0) {
    Write-Host "ERROR: Missing module files:" -ForegroundColor Red
    foreach ($m in $missingModules) {
        Write-Host "  - modules\$m" -ForegroundColor Red
    }
    exit 1
}

Write-Host "All $($requiredModules.Count) modules verified." -ForegroundColor Green

# Install ps2exe if not already installed
if (-not (Get-Module -ListAvailable -Name ps2exe)) {
    Write-Host "Installing ps2exe module..." -ForegroundColor Yellow
    Install-Module -Name ps2exe -Scope CurrentUser -Force
}

Write-Host "Building WinToolkit.exe..." -ForegroundColor Cyan
Write-Host "  Source:  $mainScript"
Write-Host "  Icon:    $iconFile"
Write-Host "  Output:  $outputExe"
Write-Host ""

Invoke-PS2EXE -InputFile $mainScript `
              -OutputFile $outputExe `
              -IconFile $iconFile `
              -Title 'WinToolkit v2.0' `
              -Description 'System Administration Toolkit' `
              -Company 'Enrique_P.F' `
              -Product 'WinToolkit' `
              -Version '2.0.0.0' `
              -Copyright 'Created By Enrique_P.F' `
              -NoConsole `
              -RequireAdmin

if (Test-Path $outputExe) {
    $size = (Get-Item $outputExe).Length
    $sizeStr = if ($size -ge 1MB) { '{0:N1} MB' -f ($size / 1MB) } else { '{0:N0} KB' -f ($size / 1KB) }
    Write-Host ""
    Write-Host "BUILD SUCCESSFUL" -ForegroundColor Green
    Write-Host "  Output: $outputExe ($sizeStr)"
    Write-Host "  Note: The 'modules' folder with all $($requiredModules.Count) modules must be in the same directory as the .exe"
} else {
    Write-Host ""
    Write-Host "BUILD FAILED - Output file not found" -ForegroundColor Red
}
