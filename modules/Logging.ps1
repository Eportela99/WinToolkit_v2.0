#=======================================================
#  WinToolkit v2.0 - Central Logging Module
#=======================================================

# Script-scope variable for the current daily log file path
$script:WTLogPath = ''

function Initialize-WTLogging {
    <#
    .SYNOPSIS
        Creates the log directory, sets the daily log file path,
        runs log rotation, and optionally registers an Event Log source.
    #>
    $logDir = 'C:\ProgramData\WinToolkit\Logs'

    # Create log directory if it doesn't exist
    if (-not (Test-Path $logDir)) {
        try {
            New-Item -ItemType Directory -Path $logDir -Force | Out-Null
        } catch {
            # Fall back to temp if ProgramData is inaccessible
            $logDir = Join-Path $env:TEMP 'WinToolkit\Logs'
            if (-not (Test-Path $logDir)) {
                New-Item -ItemType Directory -Path $logDir -Force | Out-Null
            }
        }
    }

    # Set daily log file path
    $script:WTLogPath = Join-Path $logDir ("WinToolkit_{0}.log" -f (Get-Date -Format 'yyyy-MM-dd'))

    # Run log rotation (delete files older than 30 days)
    Invoke-WTLogRotation -LogDirectory $logDir

    # Try to register Event Log source (requires admin; silently skip if fails)
    try {
        if (-not [System.Diagnostics.EventLog]::SourceExists('WinToolkit')) {
            [System.Diagnostics.EventLog]::CreateEventSource('WinToolkit', 'Application')
        }
    } catch { }

    # Write startup entry
    Write-WTLog -Message 'WinToolkit logging initialized' -Level 'INFO' -Module 'Logging'
}

function Write-WTLog {
    <#
    .SYNOPSIS
        Writes a formatted log entry to the daily log file.
    .PARAMETER Message
        The log message text.
    .PARAMETER Level
        Log level: INFO, WARNING, ERROR, DEBUG. Defaults to INFO.
    .PARAMETER Module
        Name of the calling module/feature.
    #>
    param(
        [Parameter(Mandatory = $true)]
        [string]$Message,

        [ValidateSet('INFO', 'WARNING', 'ERROR', 'DEBUG')]
        [string]$Level = 'INFO',

        [string]$Module = 'General'
    )

    if ([string]::IsNullOrEmpty($script:WTLogPath)) { return }

    $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
    $computer  = $env:COMPUTERNAME
    $entry     = "[$timestamp] [$Level] [$computer] [$Module] $Message`r`n"

    try {
        [System.IO.File]::AppendAllText($script:WTLogPath, $entry)
    } catch { }
}

function Invoke-WTLogRotation {
    <#
    .SYNOPSIS
        Deletes log files older than 30 days from the specified directory.
    #>
    param(
        [string]$LogDirectory
    )

    if ([string]::IsNullOrEmpty($LogDirectory) -or -not (Test-Path $LogDirectory)) { return }

    try {
        $cutoff = (Get-Date).AddDays(-30)
        Get-ChildItem -Path $LogDirectory -Filter '*.log' -File |
            Where-Object { $_.LastWriteTime -lt $cutoff } |
            Remove-Item -Force -ErrorAction SilentlyContinue
    } catch { }
}
