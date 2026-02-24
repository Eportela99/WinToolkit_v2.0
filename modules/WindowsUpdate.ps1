#=======================================================
#  WinToolkit v2.0 - Windows Update Module
#=======================================================

function New-WindowsUpdatePanel {
    <#
    .SYNOPSIS
        Windows Update management: installed updates, update history,
        uninstall updates, check for pending, pause/resume, and settings.
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:WUOnBack = $OnBack

    # ==================== Main Panel ====================
    $panel = New-Object System.Windows.Forms.Panel
    $panel.Location = New-Object System.Drawing.Point(0, 0)
    $panel.Size = New-Object System.Drawing.Size(1184, 761)
    $panel.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # ==================== Header ====================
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
    $btnBack.Add_Click({ & $script:WUOnBack })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Windows Update'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(70, 140, 210)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Tab Control ====================
    $script:WUTabs = New-Object System.Windows.Forms.TabControl
    $script:WUTabs.Location = New-Object System.Drawing.Point(0, 50)
    $script:WUTabs.Size = New-Object System.Drawing.Size(1184, 711)
    $script:WUTabs.Font = New-Object System.Drawing.Font('Segoe UI', 10)

    # ==================== Tab 1: Installed Updates ====================
    $tabInstalled = New-Object System.Windows.Forms.TabPage
    $tabInstalled.Text = 'Installed Updates'
    $tabInstalled.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # Toolbar for installed updates
    $pnlInsToolbar = New-Object System.Windows.Forms.Panel
    $pnlInsToolbar.Dock = 'Top'
    $pnlInsToolbar.Height = 40
    $pnlInsToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $lblInsSearch = New-Object System.Windows.Forms.Label
    $lblInsSearch.Text = 'Search:'
    $lblInsSearch.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblInsSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblInsSearch.Location = New-Object System.Drawing.Point(10, 10)
    $lblInsSearch.AutoSize = $true
    $pnlInsToolbar.Controls.Add($lblInsSearch)

    $script:WUTxtSearch = New-Object System.Windows.Forms.TextBox
    $script:WUTxtSearch.Location = New-Object System.Drawing.Point(60, 8)
    $script:WUTxtSearch.Size = New-Object System.Drawing.Size(200, 22)
    $script:WUTxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:WUTxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlInsToolbar.Controls.Add($script:WUTxtSearch)

    $btnInsRefresh = New-Object System.Windows.Forms.Button
    $btnInsRefresh.Text = 'Refresh'
    $btnInsRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnInsRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnInsRefresh.ForeColor = [System.Drawing.Color]::White
    $btnInsRefresh.FlatStyle = 'Flat'; $btnInsRefresh.FlatAppearance.BorderSize = 0
    $btnInsRefresh.Location = New-Object System.Drawing.Point(270, 7)
    $btnInsRefresh.Size = New-Object System.Drawing.Size(75, 26)
    $pnlInsToolbar.Controls.Add($btnInsRefresh)

    $btnUninstallUpdate = New-Object System.Windows.Forms.Button
    $btnUninstallUpdate.Text = 'Uninstall Update'
    $btnUninstallUpdate.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $btnUninstallUpdate.ForeColor = [System.Drawing.Color]::White
    $btnUninstallUpdate.BackColor = [System.Drawing.Color]::FromArgb(200, 60, 60)
    $btnUninstallUpdate.FlatStyle = 'Flat'; $btnUninstallUpdate.FlatAppearance.BorderSize = 0
    $btnUninstallUpdate.Location = New-Object System.Drawing.Point(355, 7)
    $btnUninstallUpdate.Size = New-Object System.Drawing.Size(120, 26)
    $btnUninstallUpdate.Cursor = 'Hand'
    $pnlInsToolbar.Controls.Add($btnUninstallUpdate)

    $btnInsExport = New-Object System.Windows.Forms.Button
    $btnInsExport.Text = 'Export CSV'
    $btnInsExport.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnInsExport.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnInsExport.ForeColor = [System.Drawing.Color]::White
    $btnInsExport.FlatStyle = 'Flat'; $btnInsExport.FlatAppearance.BorderSize = 0
    $btnInsExport.Location = New-Object System.Drawing.Point(485, 7)
    $btnInsExport.Size = New-Object System.Drawing.Size(85, 26)
    $pnlInsToolbar.Controls.Add($btnInsExport)

    $script:WULblCount = New-Object System.Windows.Forms.Label
    $script:WULblCount.Text = ''
    $script:WULblCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:WULblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:WULblCount.Location = New-Object System.Drawing.Point(580, 10)
    $script:WULblCount.AutoSize = $true
    $pnlInsToolbar.Controls.Add($script:WULblCount)

    # DataGridView for installed updates
    $script:WUDgvInstalled = New-Object System.Windows.Forms.DataGridView
    $script:WUDgvInstalled.Dock = 'Fill'
    $script:WUDgvInstalled.ReadOnly = $true
    $script:WUDgvInstalled.AllowUserToAddRows = $false
    $script:WUDgvInstalled.AllowUserToDeleteRows = $false
    $script:WUDgvInstalled.SelectionMode = 'FullRowSelect'
    $script:WUDgvInstalled.MultiSelect = $false
    $script:WUDgvInstalled.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:WUDgvInstalled.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:WUDgvInstalled.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:WUDgvInstalled.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:WUDgvInstalled.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:WUDgvInstalled.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:WUDgvInstalled.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:WUDgvInstalled.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:WUDgvInstalled.EnableHeadersVisualStyles = $false
    $script:WUDgvInstalled.RowHeadersVisible = $false
    $script:WUDgvInstalled.AutoSizeColumnsMode = 'Fill'
    $script:WUDgvInstalled.BorderStyle = 'None'
    $script:WUDgvInstalled.AllowUserToResizeRows = $false

    @('HotFixID','Description','InstalledOn','InstalledBy') | ForEach-Object {
        $script:WUDgvInstalled.Columns.Add($_, $_) | Out-Null
    }
    $script:WUDgvInstalled.Columns['HotFixID'].FillWeight = 15
    $script:WUDgvInstalled.Columns['Description'].FillWeight = 30
    $script:WUDgvInstalled.Columns['InstalledOn'].FillWeight = 20
    $script:WUDgvInstalled.Columns['InstalledBy'].FillWeight = 35

    # Dock order: DGV first (Fill), toolbar after (Top)
    $tabInstalled.Controls.Add($script:WUDgvInstalled)
    $tabInstalled.Controls.Add($pnlInsToolbar)

    # ==================== Tab 2: Update History ====================
    $tabHistory = New-Object System.Windows.Forms.TabPage
    $tabHistory.Text = 'Update History'
    $tabHistory.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # History toolbar
    $pnlHistToolbar = New-Object System.Windows.Forms.Panel
    $pnlHistToolbar.Dock = 'Top'
    $pnlHistToolbar.Height = 40
    $pnlHistToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $lblHistSearch = New-Object System.Windows.Forms.Label
    $lblHistSearch.Text = 'Search:'
    $lblHistSearch.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblHistSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblHistSearch.Location = New-Object System.Drawing.Point(10, 10)
    $lblHistSearch.AutoSize = $true
    $pnlHistToolbar.Controls.Add($lblHistSearch)

    $script:WUTxtHistSearch = New-Object System.Windows.Forms.TextBox
    $script:WUTxtHistSearch.Location = New-Object System.Drawing.Point(60, 8)
    $script:WUTxtHistSearch.Size = New-Object System.Drawing.Size(200, 22)
    $script:WUTxtHistSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:WUTxtHistSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlHistToolbar.Controls.Add($script:WUTxtHistSearch)

    $btnHistRefresh = New-Object System.Windows.Forms.Button
    $btnHistRefresh.Text = 'Refresh'
    $btnHistRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnHistRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnHistRefresh.ForeColor = [System.Drawing.Color]::White
    $btnHistRefresh.FlatStyle = 'Flat'; $btnHistRefresh.FlatAppearance.BorderSize = 0
    $btnHistRefresh.Location = New-Object System.Drawing.Point(270, 7)
    $btnHistRefresh.Size = New-Object System.Drawing.Size(75, 26)
    $pnlHistToolbar.Controls.Add($btnHistRefresh)

    $btnHistExport = New-Object System.Windows.Forms.Button
    $btnHistExport.Text = 'Export CSV'
    $btnHistExport.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnHistExport.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnHistExport.ForeColor = [System.Drawing.Color]::White
    $btnHistExport.FlatStyle = 'Flat'; $btnHistExport.FlatAppearance.BorderSize = 0
    $btnHistExport.Location = New-Object System.Drawing.Point(355, 7)
    $btnHistExport.Size = New-Object System.Drawing.Size(85, 26)
    $pnlHistToolbar.Controls.Add($btnHistExport)

    $script:WULblHistCount = New-Object System.Windows.Forms.Label
    $script:WULblHistCount.Text = ''
    $script:WULblHistCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:WULblHistCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:WULblHistCount.Location = New-Object System.Drawing.Point(450, 10)
    $script:WULblHistCount.AutoSize = $true
    $pnlHistToolbar.Controls.Add($script:WULblHistCount)

    # DataGridView for update history
    $script:WUDgvHistory = New-Object System.Windows.Forms.DataGridView
    $script:WUDgvHistory.Dock = 'Fill'
    $script:WUDgvHistory.ReadOnly = $true
    $script:WUDgvHistory.AllowUserToAddRows = $false
    $script:WUDgvHistory.AllowUserToDeleteRows = $false
    $script:WUDgvHistory.SelectionMode = 'FullRowSelect'
    $script:WUDgvHistory.MultiSelect = $false
    $script:WUDgvHistory.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:WUDgvHistory.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:WUDgvHistory.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:WUDgvHistory.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:WUDgvHistory.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:WUDgvHistory.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:WUDgvHistory.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:WUDgvHistory.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:WUDgvHistory.EnableHeadersVisualStyles = $false
    $script:WUDgvHistory.RowHeadersVisible = $false
    $script:WUDgvHistory.AutoSizeColumnsMode = 'Fill'
    $script:WUDgvHistory.BorderStyle = 'None'
    $script:WUDgvHistory.AllowUserToResizeRows = $false

    @('Title','Date','Result','Category') | ForEach-Object {
        $script:WUDgvHistory.Columns.Add($_, $_) | Out-Null
    }
    $script:WUDgvHistory.Columns['Title'].FillWeight = 45
    $script:WUDgvHistory.Columns['Date'].FillWeight = 18
    $script:WUDgvHistory.Columns['Result'].FillWeight = 12
    $script:WUDgvHistory.Columns['Category'].FillWeight = 25

    # Dock order: DGV first, toolbar after
    $tabHistory.Controls.Add($script:WUDgvHistory)
    $tabHistory.Controls.Add($pnlHistToolbar)

    # ==================== Tab 3: Actions & Settings ====================
    $tabActions = New-Object System.Windows.Forms.TabPage
    $tabActions.Text = 'Actions & Settings'
    $tabActions.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    # --- Status Panel ---
    $pnlStatus = New-Object System.Windows.Forms.Panel
    $pnlStatus.Location = New-Object System.Drawing.Point(20, 15)
    $pnlStatus.Size = New-Object System.Drawing.Size(1130, 60)
    $pnlStatus.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)

    $script:WULblStatus = New-Object System.Windows.Forms.Label
    $script:WULblStatus.Text = 'Windows Update Status: Checking...'
    $script:WULblStatus.Font = New-Object System.Drawing.Font('Segoe UI', 12)
    $script:WULblStatus.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:WULblStatus.TextAlign = 'MiddleLeft'
    $script:WULblStatus.Location = New-Object System.Drawing.Point(15, 0)
    $script:WULblStatus.Size = New-Object System.Drawing.Size(1100, 60)
    $pnlStatus.Controls.Add($script:WULblStatus)
    $tabActions.Controls.Add($pnlStatus)

    # --- Action Buttons ---
    $actionY = 95
    $actions = @(
        @{T='Check for Updates';        D='Open Windows Update to check for new updates';   C=@(70,140,210);  K='CheckUpdates'}
        @{T='Open Windows Update';      D='Open Windows Update settings page';              C=@(60,140,180);  K='OpenWU'}
        @{T='Pause Updates (7 days)';   D='Pause automatic updates for 7 days';             C=@(220,170,50);  K='PauseUpdates'}
        @{T='Resume Updates';           D='Resume automatic updates if paused';             C=@(80,180,80);   K='ResumeUpdates'}
        @{T='View Update Log';          D='Open Windows Update log in Event Viewer';        C=@(180,120,220); K='ViewLog'}
        @{T='Reset Windows Update';     D='Stop WU services, rename cache folders, restart'; C=@(220,80,80);  K='ResetWU'}
        @{T='Delivery Optimization';    D='Configure update delivery and bandwidth settings'; C=@(100,160,160); K='DeliveryOpt'}
    )

    foreach ($act in $actions) {
        $btnAct = New-Object System.Windows.Forms.Button
        $btnAct.Text = $act.T
        $btnAct.Tag = $act.K
        $btnAct.Font = New-Object System.Drawing.Font('Segoe UI', 11, [System.Drawing.FontStyle]::Bold)
        $btnAct.ForeColor = [System.Drawing.Color]::White
        $btnAct.BackColor = [System.Drawing.Color]::FromArgb($act.C[0], $act.C[1], $act.C[2])
        $btnAct.FlatStyle = 'Flat'; $btnAct.FlatAppearance.BorderSize = 0
        $btnAct.Size = New-Object System.Drawing.Size(300, 42)
        $btnAct.Location = New-Object System.Drawing.Point(20, $actionY)
        $btnAct.Cursor = 'Hand'
        $btnAct.TextAlign = 'MiddleCenter'

        $btnAct.Add_Click({
            $key = $this.Tag
            switch ($key) {
                'CheckUpdates' {
                    Start-Process 'ms-settings:windowsupdate'
                }
                'OpenWU' {
                    Start-Process 'ms-settings:windowsupdate'
                }
                'PauseUpdates' {
                    if ([System.Windows.Forms.MessageBox]::Show(
                        'Pause Windows Updates for 7 days?',
                        'Pause Updates', 'YesNo', 'Question') -ne 'Yes') { return }
                    try {
                        $pauseDate = (Get-Date).AddDays(7).ToString('yyyy-MM-ddTHH:mm:ssZ')
                        $regPath = 'HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings'
                        Set-ItemProperty -Path $regPath -Name 'PauseUpdatesExpiryTime' -Value $pauseDate -Force -ErrorAction Stop
                        Set-ItemProperty -Path $regPath -Name 'PauseFeatureUpdatesStartTime' -Value (Get-Date -Format 'yyyy-MM-ddTHH:mm:ssZ') -Force -ErrorAction Stop
                        Set-ItemProperty -Path $regPath -Name 'PauseFeatureUpdatesEndTime' -Value $pauseDate -Force -ErrorAction Stop
                        Set-ItemProperty -Path $regPath -Name 'PauseQualityUpdatesStartTime' -Value (Get-Date -Format 'yyyy-MM-ddTHH:mm:ssZ') -Force -ErrorAction Stop
                        Set-ItemProperty -Path $regPath -Name 'PauseQualityUpdatesEndTime' -Value $pauseDate -Force -ErrorAction Stop
                        [System.Windows.Forms.MessageBox]::Show(
                            "Updates paused until $((Get-Date).AddDays(7).ToString('MMM dd, yyyy')).",
                            'Updates Paused', 'OK', 'Information')
                        & $script:WUCheckStatus
                    } catch {
                        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                    }
                }
                'ResumeUpdates' {
                    try {
                        $regPath = 'HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings'
                        Remove-ItemProperty -Path $regPath -Name 'PauseUpdatesExpiryTime' -Force -ErrorAction SilentlyContinue
                        Remove-ItemProperty -Path $regPath -Name 'PauseFeatureUpdatesStartTime' -Force -ErrorAction SilentlyContinue
                        Remove-ItemProperty -Path $regPath -Name 'PauseFeatureUpdatesEndTime' -Force -ErrorAction SilentlyContinue
                        Remove-ItemProperty -Path $regPath -Name 'PauseQualityUpdatesStartTime' -Force -ErrorAction SilentlyContinue
                        Remove-ItemProperty -Path $regPath -Name 'PauseQualityUpdatesEndTime' -Force -ErrorAction SilentlyContinue
                        [System.Windows.Forms.MessageBox]::Show('Updates resumed.', 'Updates Resumed', 'OK', 'Information')
                        & $script:WUCheckStatus
                    } catch {
                        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                    }
                }
                'ViewLog' {
                    try {
                        Start-Process 'eventvwr.msc' -ArgumentList '/c:Microsoft-Windows-WindowsUpdateClient/Operational'
                    } catch {
                        Start-Process 'eventvwr.msc'
                    }
                }
                'ResetWU' {
                    if ([System.Windows.Forms.MessageBox]::Show(
                        "Reset Windows Update components?`n`nThis will:`n- Stop WU services`n- Rename SoftwareDistribution folder`n- Rename catroot2 folder`n- Restart WU services`n`nContinue?",
                        'Reset Windows Update', 'YesNo', 'Warning') -ne 'Yes') { return }
                    try {
                        $cmds = @(
                            'net stop wuauserv'
                            'net stop cryptSvc'
                            'net stop bits'
                            'net stop msiserver'
                        )
                        foreach ($c in $cmds) { Start-Process 'cmd.exe' -ArgumentList "/c $c" -WindowStyle Hidden -Wait }
                        $sdPath = "$env:SystemRoot\SoftwareDistribution"
                        $crPath = "$env:SystemRoot\System32\catroot2"
                        if (Test-Path $sdPath) { Rename-Item $sdPath "$sdPath.old_$(Get-Date -Format 'yyyyMMdd')" -Force -ErrorAction SilentlyContinue }
                        if (Test-Path $crPath) { Rename-Item $crPath "$crPath.old_$(Get-Date -Format 'yyyyMMdd')" -Force -ErrorAction SilentlyContinue }
                        $startCmds = @(
                            'net start wuauserv'
                            'net start cryptSvc'
                            'net start bits'
                            'net start msiserver'
                        )
                        foreach ($c in $startCmds) { Start-Process 'cmd.exe' -ArgumentList "/c $c" -WindowStyle Hidden -Wait }
                        [System.Windows.Forms.MessageBox]::Show(
                            'Windows Update components have been reset successfully.',
                            'Reset Complete', 'OK', 'Information')
                    } catch {
                        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                    }
                }
                'DeliveryOpt' {
                    Start-Process 'ms-settings:delivery-optimization'
                }
            }
        })

        $tabActions.Controls.Add($btnAct)

        # Description label next to button
        $lblDesc = New-Object System.Windows.Forms.Label
        $lblDesc.Text = $act.D
        $lblDesc.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblDesc.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
        $lblDesc.TextAlign = 'MiddleLeft'
        $lblDesc.Size = New-Object System.Drawing.Size(750, 42)
        $lblDesc.Location = New-Object System.Drawing.Point(340, $actionY)
        $tabActions.Controls.Add($lblDesc)

        $actionY += 52
    }

    # Add tabs
    $script:WUTabs.TabPages.Add($tabInstalled)
    $script:WUTabs.TabPages.Add($tabHistory)
    $script:WUTabs.TabPages.Add($tabActions)
    $panel.Controls.Add($script:WUTabs)

    # ==================== Refresh Installed Updates ====================
    $script:WURefreshInstalled = {
        param([string]$Filter)
        $script:WUDgvInstalled.Rows.Clear()
        $count = 0
        try {
            $hotfixes = Get-HotFix -ErrorAction Stop | Sort-Object InstalledOn -Descending -ErrorAction SilentlyContinue
            foreach ($hf in $hotfixes) {
                $id = $hf.HotFixID
                $desc = $hf.Description
                $instOn = if ($hf.InstalledOn) { $hf.InstalledOn.ToString('yyyy-MM-dd') } else { '' }
                $instBy = if ($hf.InstalledBy) { $hf.InstalledBy } else { '' }

                if ($Filter) {
                    if ($id -notlike "*$Filter*" -and $desc -notlike "*$Filter*" -and $instBy -notlike "*$Filter*") { continue }
                }

                $ri = $script:WUDgvInstalled.Rows.Add($id, $desc, $instOn, $instBy)
                $count++
            }
        } catch {
            # Fallback: try WMI
            try {
                Get-CimInstance -ClassName Win32_QuickFixEngineering -ErrorAction Stop | Sort-Object InstalledOn -Descending -ErrorAction SilentlyContinue | ForEach-Object {
                    $id = $_.HotFixID
                    $desc = $_.Description
                    $instOn = if ($_.InstalledOn) { $_.InstalledOn.ToString('yyyy-MM-dd') } else { '' }
                    $instBy = if ($_.InstalledBy) { $_.InstalledBy } else { '' }

                    if ($Filter) {
                        if ($id -notlike "*$Filter*" -and $desc -notlike "*$Filter*") { return }
                    }

                    $ri = $script:WUDgvInstalled.Rows.Add($id, $desc, $instOn, $instBy)
                    $count++
                }
            } catch { }
        }
        $script:WULblCount.Text = "$count updates installed"
    }

    # ==================== Refresh Update History ====================
    $script:WURefreshHistory = {
        param([string]$Filter)
        $script:WUDgvHistory.Rows.Clear()
        $count = 0
        try {
            $session = New-Object -ComObject Microsoft.Update.Session
            $searcher = $session.CreateUpdateSearcher()
            $total = $searcher.GetTotalHistoryCount()
            if ($total -gt 0) {
                $history = $searcher.QueryHistory(0, [Math]::Min($total, 200))
                foreach ($entry in $history) {
                    $title = $entry.Title
                    if (-not $title) { continue }
                    $date = if ($entry.Date) { $entry.Date.ToString('yyyy-MM-dd HH:mm') } else { '' }
                    $resultCode = switch ([int]$entry.ResultCode) {
                        0 { 'Not Started' }
                        1 { 'In Progress' }
                        2 { 'Succeeded' }
                        3 { 'Succeeded (Errors)' }
                        4 { 'Failed' }
                        5 { 'Aborted' }
                        default { "Code: $([int]$entry.ResultCode)" }
                    }
                    $cats = ''
                    if ($entry.Categories -and $entry.Categories.Count -gt 0) {
                        $catNames = @()
                        foreach ($cat in $entry.Categories) { $catNames += $cat.Name }
                        $cats = $catNames -join ', '
                    }

                    if ($Filter) {
                        if ($title -notlike "*$Filter*" -and $cats -notlike "*$Filter*") { continue }
                    }

                    $ri = $script:WUDgvHistory.Rows.Add($title, $date, $resultCode, $cats)

                    # Color-code result
                    if ($resultCode -eq 'Succeeded') {
                        $script:WUDgvHistory.Rows[$ri].Cells['Result'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                    } elseif ($resultCode -eq 'Failed') {
                        $script:WUDgvHistory.Rows[$ri].Cells['Result'].Style.ForeColor = [System.Drawing.Color]::FromArgb(255, 80, 80)
                    } elseif ($resultCode -eq 'In Progress') {
                        $script:WUDgvHistory.Rows[$ri].Cells['Result'].Style.ForeColor = [System.Drawing.Color]::FromArgb(255, 200, 80)
                    }
                    $count++
                }
            }
        } catch { }
        $script:WULblHistCount.Text = "$count history entries"
    }

    # ==================== Check Update Status ====================
    $script:WUCheckStatus = {
        try {
            $regPath = 'HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings'
            $pauseExpiry = Get-ItemProperty -Path $regPath -Name 'PauseUpdatesExpiryTime' -ErrorAction SilentlyContinue
            if ($pauseExpiry -and $pauseExpiry.PauseUpdatesExpiryTime) {
                $expiryDate = [DateTime]::Parse($pauseExpiry.PauseUpdatesExpiryTime)
                if ($expiryDate -gt (Get-Date)) {
                    $script:WULblStatus.Text = "Windows Update Status: PAUSED until $($expiryDate.ToString('MMM dd, yyyy'))"
                    $script:WULblStatus.ForeColor = [System.Drawing.Color]::FromArgb(255, 200, 80)
                    return
                }
            }
            # Check if WU service is running
            $wuSvc = Get-Service -Name wuauserv -ErrorAction SilentlyContinue
            if ($wuSvc -and $wuSvc.Status -eq 'Running') {
                $script:WULblStatus.Text = 'Windows Update Status: Active (Service Running)'
                $script:WULblStatus.ForeColor = [System.Drawing.Color]::FromArgb(80, 200, 120)
            } else {
                $script:WULblStatus.Text = 'Windows Update Status: Service Stopped'
                $script:WULblStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 100, 100)
            }
        } catch {
            $script:WULblStatus.Text = 'Windows Update Status: Unknown'
            $script:WULblStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
        }
    }

    # ==================== Event Handlers ====================
    # Installed updates tab
    $btnInsRefresh.Add_Click({ & $script:WURefreshInstalled $script:WUTxtSearch.Text.Trim() })
    $script:WUTxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:WURefreshInstalled $script:WUTxtSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })

    # Uninstall update
    $btnUninstallUpdate.Add_Click({
        if ($script:WUDgvInstalled.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select an update to uninstall.', 'Required', 'OK', 'Warning')
            return
        }
        $kbId = $script:WUDgvInstalled.SelectedRows[0].Cells['HotFixID'].Value
        if (-not $kbId) { return }
        $kbNum = $kbId -replace '[^0-9]', ''
        if (-not $kbNum) {
            [System.Windows.Forms.MessageBox]::Show('Could not determine KB number for this update.', 'Error', 'OK', 'Error')
            return
        }
        if ([System.Windows.Forms.MessageBox]::Show(
            "Uninstall update $kbId?`n`nThe system may need to restart after uninstalling.",
            'Confirm Uninstall', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Start-Process 'wusa.exe' -ArgumentList "/uninstall /kb:$kbNum /norestart" -Wait
            [System.Windows.Forms.MessageBox]::Show(
                "Uninstall process for $kbId completed.`nYou may need to restart your computer.",
                'Uninstall Complete', 'OK', 'Information')
            Start-Sleep -Milliseconds 1000
            & $script:WURefreshInstalled $script:WUTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", 'Error', 'OK', 'Error')
        }
    })

    # Export installed updates
    $btnInsExport.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = 'Export Installed Updates'
        $sfd.Filter = 'CSV files (*.csv)|*.csv|All files (*.*)|*.*'
        $sfd.FileName = "InstalledUpdates_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        $sfd.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
        if ($sfd.ShowDialog() -eq 'OK') {
            $exportData = @()
            foreach ($row in $script:WUDgvInstalled.Rows) {
                if ($row.IsNewRow) { continue }
                $exportData += [PSCustomObject]@{
                    HotFixID    = $row.Cells['HotFixID'].Value
                    Description = $row.Cells['Description'].Value
                    InstalledOn = $row.Cells['InstalledOn'].Value
                    InstalledBy = $row.Cells['InstalledBy'].Value
                }
            }
            $exportData | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8
            [System.Windows.Forms.MessageBox]::Show(
                "Exported $($exportData.Count) updates to:`n$($sfd.FileName)",
                'Export Complete', 'OK', 'Information')
        }
    })

    # History tab
    $btnHistRefresh.Add_Click({ & $script:WURefreshHistory $script:WUTxtHistSearch.Text.Trim() })
    $script:WUTxtHistSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:WURefreshHistory $script:WUTxtHistSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })

    # Export history
    $btnHistExport.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = 'Export Update History'
        $sfd.Filter = 'CSV files (*.csv)|*.csv|All files (*.*)|*.*'
        $sfd.FileName = "UpdateHistory_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        $sfd.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
        if ($sfd.ShowDialog() -eq 'OK') {
            $exportData = @()
            foreach ($row in $script:WUDgvHistory.Rows) {
                if ($row.IsNewRow) { continue }
                $exportData += [PSCustomObject]@{
                    Title    = $row.Cells['Title'].Value
                    Date     = $row.Cells['Date'].Value
                    Result   = $row.Cells['Result'].Value
                    Category = $row.Cells['Category'].Value
                }
            }
            $exportData | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8
            [System.Windows.Forms.MessageBox]::Show(
                "Exported $($exportData.Count) history entries to:`n$($sfd.FileName)",
                'Export Complete', 'OK', 'Information')
        }
    })

    # Load data on tab switch
    $script:WUTabs.Add_SelectedIndexChanged({
        switch ($script:WUTabs.SelectedIndex) {
            0 { & $script:WURefreshInstalled $script:WUTxtSearch.Text.Trim() }
            1 { & $script:WURefreshHistory $script:WUTxtHistSearch.Text.Trim() }
            2 { & $script:WUCheckStatus }
        }
    })

    # Initial load
    & $script:WURefreshInstalled ''
    & $script:WUCheckStatus

    return $panel
}
