#=======================================================
#  WinToolkit v2.0 - Splash Screen Module
#=======================================================

function Show-SplashScreen {
    <#
    .SYNOPSIS
        Displays the splash/loading screen and returns splash controls for updating progress.
    #>

    $splash = New-Object System.Windows.Forms.Form
    $splash.Text = ''
    $splash.Size = New-Object System.Drawing.Size(480, 280)
    $splash.StartPosition = 'CenterScreen'
    $splash.FormBorderStyle = 'None'
    $splash.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $splash.TopMost = $true
    $splash.ShowInTaskbar = $false

    # Title
    $lblSplashTitle = New-Object System.Windows.Forms.Label
    $lblSplashTitle.Text = 'WinToolkit'
    $lblSplashTitle.Font = New-Object System.Drawing.Font('Segoe UI', 26, [System.Drawing.FontStyle]::Bold)
    $lblSplashTitle.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $lblSplashTitle.TextAlign = 'MiddleCenter'
    $lblSplashTitle.Location = New-Object System.Drawing.Point(0, 30)
    $lblSplashTitle.Size = New-Object System.Drawing.Size(480, 50)
    $splash.Controls.Add($lblSplashTitle)

    # Version
    $lblSplashVer = New-Object System.Windows.Forms.Label
    $lblSplashVer.Text = 'Version: 2.0  |  Created By Enrique_P.F'
    $lblSplashVer.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $lblSplashVer.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $lblSplashVer.TextAlign = 'MiddleCenter'
    $lblSplashVer.Location = New-Object System.Drawing.Point(0, 82)
    $lblSplashVer.Size = New-Object System.Drawing.Size(480, 25)
    $splash.Controls.Add($lblSplashVer)

    # Status
    $lblSplashStatus = New-Object System.Windows.Forms.Label
    $lblSplashStatus.Text = 'Initializing...'
    $lblSplashStatus.Font = New-Object System.Drawing.Font('Consolas', 9)
    $lblSplashStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 200, 210)
    $lblSplashStatus.Location = New-Object System.Drawing.Point(40, 150)
    $lblSplashStatus.Size = New-Object System.Drawing.Size(400, 20)
    $splash.Controls.Add($lblSplashStatus)

    # Progress bar
    $prgSplash = New-Object System.Windows.Forms.ProgressBar
    $prgSplash.Location = New-Object System.Drawing.Point(40, 175)
    $prgSplash.Size = New-Object System.Drawing.Size(400, 18)
    $prgSplash.Style = 'Continuous'
    $prgSplash.Minimum = 0
    $prgSplash.Maximum = 100
    $prgSplash.Value = 0
    $splash.Controls.Add($prgSplash)

    # Percentage
    $lblSplashPct = New-Object System.Windows.Forms.Label
    $lblSplashPct.Text = '0%'
    $lblSplashPct.Font = New-Object System.Drawing.Font('Consolas', 8)
    $lblSplashPct.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $lblSplashPct.TextAlign = 'MiddleCenter'
    $lblSplashPct.Location = New-Object System.Drawing.Point(0, 198)
    $lblSplashPct.Size = New-Object System.Drawing.Size(480, 18)
    $splash.Controls.Add($lblSplashPct)

    # Footer
    $lblSplashFooter = New-Object System.Windows.Forms.Label
    $lblSplashFooter.Text = 'System Administration Toolkit'
    $lblSplashFooter.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Italic)
    $lblSplashFooter.ForeColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
    $lblSplashFooter.TextAlign = 'MiddleCenter'
    $lblSplashFooter.Location = New-Object System.Drawing.Point(0, 240)
    $lblSplashFooter.Size = New-Object System.Drawing.Size(480, 20)
    $splash.Controls.Add($lblSplashFooter)

    $splash.Show()
    [System.Windows.Forms.Application]::DoEvents()

    return @{
        Form      = $splash
        Status    = $lblSplashStatus
        Progress  = $prgSplash
        Percent   = $lblSplashPct
    }
}

function Update-Splash {
    param(
        [hashtable]$SplashControls,
        [string]$Status,
        [int]$Percent
    )
    $SplashControls.Status.Text = $Status
    $SplashControls.Progress.Value = [Math]::Min($Percent, 100)
    $SplashControls.Percent.Text = "$Percent%"
    [System.Windows.Forms.Application]::DoEvents()
}

function Close-SplashScreen {
    param([hashtable]$SplashControls)
    $SplashControls.Form.Close()
    $SplashControls.Form.Dispose()
}
