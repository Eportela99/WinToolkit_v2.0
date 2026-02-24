#=======================================================
#  WinToolkit v2.0 - PC Repair & Diagnostics Module
#=======================================================

function New-PCRepairPanel {
    <#
    .SYNOPSIS
        Creates the PC Repair & Diagnostics panel with live command output.
        DISM, SFC, disk, battery, network reset, and system repair tools.
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:PROnBack = $OnBack

    # ==================== Main Panel ====================
    $panel = New-Object System.Windows.Forms.Panel
    $panel.Location = New-Object System.Drawing.Point(0, 0)
    $panel.Size = New-Object System.Drawing.Size(1184, 761)
    $panel.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # ==================== Header Bar ====================
    $pnlHeader = New-Object System.Windows.Forms.Panel
    $pnlHeader.Size = New-Object System.Drawing.Size(1184, 50)
    $pnlHeader.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    $btnBack = New-Object System.Windows.Forms.Button
    $btnBack.Text = '<  Back'
    $btnBack.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $btnBack.ForeColor = [System.Drawing.Color]::White
    $btnBack.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnBack.FlatStyle = 'Flat'; $btnBack.FlatAppearance.BorderSize = 0
    $btnBack.Size = New-Object System.Drawing.Size(90, 34)
    $btnBack.Location = New-Object System.Drawing.Point(10, 8)
    $btnBack.Cursor = 'Hand'
    $btnBack.Add_Click({ & $script:PROnBack })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'PC Repair & Diagnostics'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(220, 100, 50)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)

    $panel.Controls.Add($pnlHeader)

    # ==================== Left Panel (Scrollable Command Buttons) ====================
    $pnlLeft = New-Object System.Windows.Forms.Panel
    $pnlLeft.Location = New-Object System.Drawing.Point(0, 50)
    $pnlLeft.Size = New-Object System.Drawing.Size(340, 711)
    $pnlLeft.AutoScroll = $true
    $pnlLeft.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    # ---------- Drive Selector ----------
    $pnlDrive = New-Object System.Windows.Forms.Panel
    $pnlDrive.Location = New-Object System.Drawing.Point(5, 5)
    $pnlDrive.Size = New-Object System.Drawing.Size(310, 35)
    $pnlDrive.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)

    $lblDrive = New-Object System.Windows.Forms.Label
    $lblDrive.Text = 'Target Drive:'
    $lblDrive.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblDrive.ForeColor = [System.Drawing.Color]::FromArgb(180, 180, 200)
    $lblDrive.TextAlign = 'MiddleLeft'
    $lblDrive.Size = New-Object System.Drawing.Size(90, 30)
    $lblDrive.Location = New-Object System.Drawing.Point(8, 2)
    $pnlDrive.Controls.Add($lblDrive)

    $script:PRDriveCombo = New-Object System.Windows.Forms.ComboBox
    $script:PRDriveCombo.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:PRDriveCombo.DropDownStyle = 'DropDownList'
    $script:PRDriveCombo.Size = New-Object System.Drawing.Size(70, 28)
    $script:PRDriveCombo.Location = New-Object System.Drawing.Point(100, 4)
    try {
        $drives = [System.IO.DriveInfo]::GetDrives() | Where-Object { $_.DriveType -eq 'Fixed' -and $_.IsReady }
        foreach ($d in $drives) { [void]$script:PRDriveCombo.Items.Add($d.Name.Substring(0, 2)) }
    } catch {
        [void]$script:PRDriveCombo.Items.Add('C:')
    }
    if ($script:PRDriveCombo.Items.Count -gt 0) { $script:PRDriveCombo.SelectedIndex = 0 }
    $pnlDrive.Controls.Add($script:PRDriveCombo)

    $lblDriveNote = New-Object System.Windows.Forms.Label
    $lblDriveNote.Text = '(for chkdsk / defrag)'
    $lblDriveNote.Font = New-Object System.Drawing.Font('Segoe UI', 7.5)
    $lblDriveNote.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 140)
    $lblDriveNote.TextAlign = 'MiddleLeft'
    $lblDriveNote.Size = New-Object System.Drawing.Size(125, 30)
    $lblDriveNote.Location = New-Object System.Drawing.Point(175, 2)
    $pnlDrive.Controls.Add($lblDriveNote)

    $pnlLeft.Controls.Add($pnlDrive)

    # ---------- Recommended Repair Order ----------
    $lblOrder = New-Object System.Windows.Forms.Label
    $lblOrder.Text = "Recommended repair order:`n1. DISM Check Health`n2. DISM Scan Health`n3. DISM Restore Health`n4. SFC Scan Now`n5. Check Disk"
    $lblOrder.Font = New-Object System.Drawing.Font('Segoe UI', 7.5)
    $lblOrder.ForeColor = [System.Drawing.Color]::FromArgb(140, 180, 220)
    $lblOrder.BackColor = [System.Drawing.Color]::FromArgb(35, 40, 55)
    $lblOrder.TextAlign = 'TopLeft'
    $lblOrder.Padding = New-Object System.Windows.Forms.Padding(6, 4, 6, 4)
    $lblOrder.Size = New-Object System.Drawing.Size(310, 88)
    $lblOrder.Location = New-Object System.Drawing.Point(5, 44)
    $pnlLeft.Controls.Add($lblOrder)

    # ---------- Command Group Definitions ----------
    $commandGroups = @(
        @{
            Name = 'DISM Commands'
            Accent = @(220, 80, 80)
            Items = @(
                @{Text='Check Health';       Cmd='DISM.exe /Online /Cleanup-Image /CheckHealth'}
                @{Text='Scan Health';        Cmd='DISM.exe /Online /Cleanup-Image /ScanHealth'}
                @{Text='Restore Health';     Cmd='DISM.exe /Online /Cleanup-Image /RestoreHealth'}
                @{Text='Component Cleanup';  Cmd='DISM.exe /Online /Cleanup-Image /StartComponentCleanup'}
                @{Text='Analyze Store';      Cmd='DISM.exe /Online /Cleanup-Image /AnalyzeComponentStore'}
            )
        }
        @{
            Name = 'SFC Commands'
            Accent = @(80, 160, 255)
            Items = @(
                @{Text='SFC Scan Now';    Cmd='sfc /scannow'}
                @{Text='SFC Verify Only'; Cmd='sfc /verifyonly'}
            )
        }
        @{
            Name = 'Disk Tools'
            Accent = @(220, 170, 50)
            Items = @(
                @{Text='Check Disk (Scan)'; Cmd='chkdsk {DRIVE} /scan'}
                @{Text='Drive Health';      Cmd='powershell.exe -NoProfile -Command "Get-PhysicalDisk | Format-List FriendlyName,MediaType,HealthStatus,OperationalStatus,Size"'}
                @{Text='Defrag Analysis';   Cmd='defrag {DRIVE} /A /U'}
                @{Text='Disk Info';         Cmd='powershell.exe -NoProfile -Command "Get-Disk | Format-List Number,FriendlyName,OperationalStatus,HealthStatus,PartitionStyle,Size"'}
            )
        }
        @{
            Name = 'Battery & Power'
            Accent = @(80, 200, 100)
            Items = @(
                @{Text='Battery Report';  Cmd='powercfg /batteryreport /output "%TEMP%\battery-report.html" & echo. & echo Report saved to: %TEMP%\battery-report.html & start "" "%TEMP%\battery-report.html"'}
                @{Text='Energy Report';   Cmd='powercfg /energy /output "%TEMP%\energy-report.html" & echo. & echo Report saved to: %TEMP%\energy-report.html & start "" "%TEMP%\energy-report.html"'}
                @{Text='Sleep Study';     Cmd='powercfg /sleepstudy /output "%TEMP%\sleepstudy-report.html" & echo. & echo Report saved to: %TEMP%\sleepstudy-report.html & start "" "%TEMP%\sleepstudy-report.html"'}
                @{Text='Power Plans';     Cmd='powercfg /list'}
            )
        }
        @{
            Name = 'Network Reset'
            Accent = @(60, 200, 220)
            Items = @(
                @{Text='Flush DNS';        Cmd='ipconfig /flushdns'}
                @{Text='Reset Winsock';    Cmd='netsh winsock reset'}
                @{Text='Reset TCP/IP';     Cmd='netsh int ip reset'}
                @{Text='Release/Renew IP'; Cmd='ipconfig /release & ipconfig /renew'}
            )
        }
        @{
            Name = 'System Tools'
            Accent = @(180, 120, 220)
            Items = @(
                @{Text='System Info';           Cmd='systeminfo'}
                @{Text='Clear Temp Files';      Cmd='del /q/f/s "%TEMP%\*" 2>nul & del /q/f/s "C:\Windows\Temp\*" 2>nul & echo. & echo Temp files cleared successfully.'}
                @{Text='Reset Windows Update';  Cmd='net stop wuauserv & net stop cryptSvc & net stop bits & net stop msiserver & ren C:\Windows\SoftwareDistribution SoftwareDistribution.old 2>nul & ren C:\Windows\System32\catroot2 catroot2.old 2>nul & net start wuauserv & net start cryptSvc & net start bits & net start msiserver & echo. & echo Windows Update components reset successfully.'}
                @{Text='Repair WMI Repository'; Cmd='winmgmt /salvagerepository'}
            )
        }
    )

    # ---------- Create GroupBoxes and Buttons ----------
    $currentY = 138
    foreach ($cg in $commandGroups) {
        $grp = New-Object System.Windows.Forms.GroupBox
        $grp.Text = $cg.Name
        $grp.Font = New-Object System.Drawing.Font('Segoe UI', 9.5, [System.Drawing.FontStyle]::Bold)
        $grp.ForeColor = [System.Drawing.Color]::FromArgb($cg.Accent[0], $cg.Accent[1], $cg.Accent[2])
        $grp.Location = New-Object System.Drawing.Point(5, $currentY)

        $btnY = 22
        foreach ($cmd in $cg.Items) {
            $btn = New-Object System.Windows.Forms.Button
            $btn.Text = $cmd.Text
            $btn.Tag = $cmd.Cmd
            $btn.Font = New-Object System.Drawing.Font('Segoe UI', 9)
            $btn.ForeColor = [System.Drawing.Color]::White
            $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 50, 68)
            $btn.FlatStyle = 'Flat'; $btn.FlatAppearance.BorderSize = 0
            $btn.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(65, 65, 85)
            $btn.Size = New-Object System.Drawing.Size(290, 30)
            $btn.Location = New-Object System.Drawing.Point(10, $btnY)
            $btn.Cursor = 'Hand'
            $btn.TextAlign = 'MiddleLeft'
            $btn.Padding = New-Object System.Windows.Forms.Padding(8, 0, 0, 0)

            $btn.Add_Click({
                & $script:PRRunCommand $this.Tag $this.Text
            })

            $grp.Controls.Add($btn)
            $btnY += 33
        }

        $grpH = $btnY + 5
        $grp.Size = New-Object System.Drawing.Size(310, $grpH)
        $pnlLeft.Controls.Add($grp)
        $currentY += $grpH + 8
    }

    $panel.Controls.Add($pnlLeft)

    # ==================== Right Panel (Live Log Area) ====================
    $pnlRight = New-Object System.Windows.Forms.Panel
    $pnlRight.Location = New-Object System.Drawing.Point(340, 50)
    $pnlRight.Size = New-Object System.Drawing.Size(844, 711)
    $pnlRight.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # ---------- Log Toolbar ----------
    $pnlLogBar = New-Object System.Windows.Forms.Panel
    $pnlLogBar.Dock = 'Top'
    $pnlLogBar.Height = 42
    $pnlLogBar.BackColor = [System.Drawing.Color]::FromArgb(35, 35, 50)

    $script:PRStatus = New-Object System.Windows.Forms.Label
    $script:PRStatus.Text = 'Ready'
    $script:PRStatus.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $script:PRStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 200, 140)
    $script:PRStatus.TextAlign = 'MiddleLeft'
    $script:PRStatus.Size = New-Object System.Drawing.Size(420, 34)
    $script:PRStatus.Location = New-Object System.Drawing.Point(10, 4)
    $pnlLogBar.Controls.Add($script:PRStatus)

    $script:PRBtnStop = New-Object System.Windows.Forms.Button
    $script:PRBtnStop.Text = 'Stop'
    $script:PRBtnStop.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:PRBtnStop.ForeColor = [System.Drawing.Color]::White
    $script:PRBtnStop.BackColor = [System.Drawing.Color]::FromArgb(200, 60, 60)
    $script:PRBtnStop.FlatStyle = 'Flat'; $script:PRBtnStop.FlatAppearance.BorderSize = 0
    $script:PRBtnStop.Size = New-Object System.Drawing.Size(90, 34)
    $script:PRBtnStop.Location = New-Object System.Drawing.Point(450, 4)
    $script:PRBtnStop.Cursor = 'Hand'
    $script:PRBtnStop.Enabled = $false
    $pnlLogBar.Controls.Add($script:PRBtnStop)

    $btnClear = New-Object System.Windows.Forms.Button
    $btnClear.Text = 'Clear Log'
    $btnClear.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnClear.ForeColor = [System.Drawing.Color]::White
    $btnClear.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
    $btnClear.FlatStyle = 'Flat'; $btnClear.FlatAppearance.BorderSize = 0
    $btnClear.Size = New-Object System.Drawing.Size(100, 34)
    $btnClear.Location = New-Object System.Drawing.Point(550, 4)
    $btnClear.Cursor = 'Hand'
    $pnlLogBar.Controls.Add($btnClear)

    $btnExport = New-Object System.Windows.Forms.Button
    $btnExport.Text = 'Export Log'
    $btnExport.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExport.ForeColor = [System.Drawing.Color]::White
    $btnExport.BackColor = [System.Drawing.Color]::FromArgb(60, 120, 200)
    $btnExport.FlatStyle = 'Flat'; $btnExport.FlatAppearance.BorderSize = 0
    $btnExport.Size = New-Object System.Drawing.Size(110, 34)
    $btnExport.Location = New-Object System.Drawing.Point(660, 4)
    $btnExport.Cursor = 'Hand'
    $pnlLogBar.Controls.Add($btnExport)

    # ---------- RichTextBox (Live Log) ----------
    $script:PRLog = New-Object System.Windows.Forms.RichTextBox
    $script:PRLog.Dock = 'Fill'
    $script:PRLog.BackColor = [System.Drawing.Color]::FromArgb(20, 20, 28)
    $script:PRLog.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:PRLog.Font = New-Object System.Drawing.Font('Consolas', 10)
    $script:PRLog.ReadOnly = $true
    $script:PRLog.WordWrap = $true
    $script:PRLog.BorderStyle = 'None'
    $script:PRLog.ScrollBars = 'Vertical'

    # Dock order: RichTextBox first (Fill), then toolbar (Top)
    $pnlRight.Controls.Add($script:PRLog)
    $pnlRight.Controls.Add($pnlLogBar)

    $panel.Controls.Add($pnlRight)

    # ==================== Log Writer ====================
    $script:PRWriteLog = {
        param([string]$Text, [bool]$IsHeader = $false, $Color = $null)
        if (-not $Color) { $Color = [System.Drawing.Color]::FromArgb(210, 215, 225) }
        if ($IsHeader) {
            $script:PRLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 10, [System.Drawing.FontStyle]::Bold)
            $Color = [System.Drawing.Color]::FromArgb(80, 200, 255)
        } else {
            $script:PRLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 10)
        }
        $script:PRLog.SelectionStart = $script:PRLog.TextLength
        $script:PRLog.SelectionLength = 0
        $script:PRLog.SelectionColor = $Color
        $script:PRLog.AppendText("$Text`r`n")
        $script:PRLog.ScrollToCaret()
    }

    # ==================== Command Runner (async output via Register-ObjectEvent) ====================
    $script:PRProcess = $null
    $script:PRCancel = $false

    $script:PRRunCommand = {
        param([string]$Command, [string]$Label)

        # Prevent running multiple commands simultaneously
        if ($script:PRProcess -and -not $script:PRProcess.HasExited) {
            [System.Windows.Forms.MessageBox]::Show(
                'A command is already running. Click Stop to cancel it first.',
                'Busy', 'OK', 'Warning')
            return
        }

        # Replace drive placeholder with selected drive
        $drive = $script:PRDriveCombo.SelectedItem
        if (-not $drive) { $drive = 'C:' }
        $Command = $Command -replace '\{DRIVE\}', $drive

        $script:PRCancel = $false
        $script:PRBtnStop.Enabled = $true
        $script:PRStatus.Text = "Running: $Label"
        $script:PRStatus.ForeColor = [System.Drawing.Color]::FromArgb(255, 200, 80)

        $timestamp = Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
        & $script:PRWriteLog "=== $Label === [$timestamp]" $true

        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = 'cmd.exe'
        $psi.Arguments = "/c $Command"
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $true
        $psi.RedirectStandardOutput = $true
        $psi.RedirectStandardError = $true

        try {
            $proc = [System.Diagnostics.Process]::Start($psi)
        } catch {
            & $script:PRWriteLog "  Error: $($_.Exception.Message)" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
            $script:PRBtnStop.Enabled = $false
            $script:PRStatus.Text = 'Ready'
            $script:PRStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 200, 140)
            return
        }
        $script:PRProcess = $proc

        # Register async output events (pure .NET delegates, no runspace issues)
        $outId = "PROut_$($proc.Id)"
        $errId = "PRErr_$($proc.Id)"
        Register-ObjectEvent -InputObject $proc -EventName OutputDataReceived -SourceIdentifier $outId
        Register-ObjectEvent -InputObject $proc -EventName ErrorDataReceived -SourceIdentifier $errId
        $proc.BeginOutputReadLine()
        $proc.BeginErrorReadLine()

        $startTime = Get-Date
        $lastDots = 0

        # Polling loop - retrieve events from the PS event queue
        while (-not $proc.HasExited -and -not $script:PRCancel) {
            [System.Windows.Forms.Application]::DoEvents()

            # Update elapsed time with animated dots
            $elapsed = [math]::Floor(((Get-Date) - $startTime).TotalSeconds)
            $dots = '.' * (($elapsed % 3) + 1)
            $script:PRStatus.Text = "Running: $Label - ${elapsed}s $dots"

            # Drain stdout events
            $hasOutput = $false
            Get-Event -SourceIdentifier $outId -ErrorAction SilentlyContinue | ForEach-Object {
                $data = $_.SourceEventArgs.Data
                if ($null -ne $data -and $data.Trim().Length -gt 0) {
                    & $script:PRWriteLog "  $($data.Trim())"
                    $hasOutput = $true
                }
                Remove-Event -EventIdentifier $_.EventIdentifier
            }

            # Drain stderr events
            Get-Event -SourceIdentifier $errId -ErrorAction SilentlyContinue | ForEach-Object {
                $data = $_.SourceEventArgs.Data
                if ($null -ne $data -and $data.Trim().Length -gt 0) {
                    & $script:PRWriteLog "  $($data.Trim())" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                }
                Remove-Event -EventIdentifier $_.EventIdentifier
            }

            Start-Sleep -Milliseconds 150
        }

        if ($script:PRCancel -and -not $proc.HasExited) {
            # Kill process tree (child processes first)
            try {
                $procId = $proc.Id
                Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue |
                    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
                $proc.Kill()
            } catch { }
            & $script:PRWriteLog "`r`n--- $Label STOPPED ---" $false ([System.Drawing.Color]::FromArgb(255, 160, 50))
        } else {
            # WaitForExit() without timeout flushes async read buffers completely
            try { $proc.WaitForExit() } catch { }
            Start-Sleep -Milliseconds 500

            # Drain remaining events from the PS event queue
            Get-Event -SourceIdentifier $outId -ErrorAction SilentlyContinue | ForEach-Object {
                $data = $_.SourceEventArgs.Data
                if ($null -ne $data -and $data.Trim().Length -gt 0) {
                    & $script:PRWriteLog "  $($data.Trim())"
                }
                Remove-Event -EventIdentifier $_.EventIdentifier
            }
            Get-Event -SourceIdentifier $errId -ErrorAction SilentlyContinue | ForEach-Object {
                $data = $_.SourceEventArgs.Data
                if ($null -ne $data -and $data.Trim().Length -gt 0) {
                    & $script:PRWriteLog "  $($data.Trim())" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                }
                Remove-Event -EventIdentifier $_.EventIdentifier
            }

            # SFC post-processing: read results from CBS.log since SFC uses
            # WriteConsole API which bypasses stdout redirection entirely
            if ($Label -match 'SFC') {
                & $script:PRWriteLog '' $false
                & $script:PRWriteLog '  --- SFC Results (from CBS.log) ---' $true
                try {
                    $cbsLog = Join-Path $env:SystemRoot 'Logs\CBS\CBS.log'
                    if (Test-Path $cbsLog) {
                        $lines = Get-Content $cbsLog -Tail 50 -ErrorAction Stop
                        $srLines = $lines | Where-Object { $_ -match '\[SR\]' }
                        if ($srLines) {
                            foreach ($sr in $srLines) {
                                & $script:PRWriteLog "  $($sr.Trim())"
                            }
                        } else {
                            & $script:PRWriteLog '  No [SR] entries found in recent CBS.log' $false ([System.Drawing.Color]::FromArgb(200, 200, 100))
                        }
                    } else {
                        & $script:PRWriteLog '  CBS.log not found.' $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                    }
                } catch {
                    & $script:PRWriteLog "  Could not read CBS.log: $($_.Exception.Message)" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                }
            }

            $totalTime = [math]::Floor(((Get-Date) - $startTime).TotalSeconds)
            & $script:PRWriteLog "`r`n--- $Label Complete (${totalTime}s) ---" $false ([System.Drawing.Color]::FromArgb(80, 200, 120))
        }

        # Cleanup event subscriptions
        Unregister-Event -SourceIdentifier $outId -ErrorAction SilentlyContinue
        Unregister-Event -SourceIdentifier $errId -ErrorAction SilentlyContinue
        $script:PRProcess = $null
        $script:PRBtnStop.Enabled = $false
        $script:PRStatus.Text = 'Ready'
        $script:PRStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 200, 140)
        & $script:PRWriteLog ''
    }

    # ==================== Stop Button Handler ====================
    $script:PRBtnStop.Add_Click({
        $script:PRCancel = $true
        if ($script:PRProcess -and -not $script:PRProcess.HasExited) {
            try {
                $procId = $script:PRProcess.Id
                Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue |
                    ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
                $script:PRProcess.Kill()
            } catch { }
        }
    })

    # ==================== Clear Log Handler ====================
    $btnClear.Add_Click({
        $script:PRLog.Clear()
    })

    # ==================== Export Log Handler ====================
    $btnExport.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = 'Export PC Repair Log'
        $sfd.Filter = 'Text files (*.txt)|*.txt|Log files (*.log)|*.log|All files (*.*)|*.*'
        $sfd.FileName = "PCRepair_Log_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
        $sfd.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
        if ($sfd.ShowDialog() -eq 'OK') {
            $script:PRLog.Text | Out-File $sfd.FileName -Encoding UTF8
            [System.Windows.Forms.MessageBox]::Show(
                "Log exported successfully to:`n$($sfd.FileName)",
                'Export Complete', 'OK', 'Information')
        }
    })

    # Welcome message
    & $script:PRWriteLog 'PC Repair & Diagnostics' $true
    & $script:PRWriteLog '  Select a command from the left panel to begin.' $false ([System.Drawing.Color]::FromArgb(140, 140, 160))
    & $script:PRWriteLog '  Commands run with live output. Use Stop to cancel.' $false ([System.Drawing.Color]::FromArgb(140, 140, 160))
    & $script:PRWriteLog '  Most repair commands require running as Administrator.' $false ([System.Drawing.Color]::FromArgb(140, 140, 160))
    & $script:PRWriteLog ''

    return $panel
}
