#=======================================================
#  WinToolkit v2.0 - Startup Programs Module
#=======================================================

function New-StartupPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:SPOnBack = $OnBack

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
    $btnBack.Text = [char]0x2190 + ' Back'
    $btnBack.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $btnBack.ForeColor = [System.Drawing.Color]::White
    $btnBack.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnBack.FlatStyle = 'Flat'; $btnBack.FlatAppearance.BorderSize = 0
    $btnBack.Size = New-Object System.Drawing.Size(80, 32)
    $btnBack.Location = New-Object System.Drawing.Point(10, 9)
    $btnBack.Cursor = 'Hand'
    $btnBack.Add_Click({ & $script:SPOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Startup Programs'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(180, 120, 220)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Scrollable Content ====================
    $pnlContent = New-Object System.Windows.Forms.Panel
    $pnlContent.Location = New-Object System.Drawing.Point(0, 50)
    $pnlContent.Size = New-Object System.Drawing.Size(1184, 711)
    $pnlContent.AutoScroll = $true
    $panel.Controls.Add($pnlContent)

    # ==================== Startup Items DataGridView ====================
    $grpStartup = New-Object System.Windows.Forms.GroupBox
    $grpStartup.Text = ' Startup Items '
    $grpStartup.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpStartup.ForeColor = [System.Drawing.Color]::FromArgb(180, 120, 220)
    $grpStartup.Location = New-Object System.Drawing.Point(15, 10)
    $grpStartup.Size = New-Object System.Drawing.Size(770, 420)
    $pnlContent.Controls.Add($grpStartup)

    $script:SPDgv = New-Object System.Windows.Forms.DataGridView
    $script:SPDgv.Location = New-Object System.Drawing.Point(10, 25)
    $script:SPDgv.Size = New-Object System.Drawing.Size(750, 330)
    $script:SPDgv.ReadOnly = $true; $script:SPDgv.AllowUserToAddRows = $false
    $script:SPDgv.AllowUserToDeleteRows = $false; $script:SPDgv.SelectionMode = 'FullRowSelect'
    $script:SPDgv.MultiSelect = $false
    $script:SPDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:SPDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SPDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:SPDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:SPDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:SPDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:SPDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:SPDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:SPDgv.EnableHeadersVisualStyles = $false; $script:SPDgv.RowHeadersVisible = $false
    $script:SPDgv.AutoSizeColumnsMode = 'Fill'; $script:SPDgv.BorderStyle = 'None'
    @('Name','Command','Location','Status') | ForEach-Object { $script:SPDgv.Columns.Add($_, $_) | Out-Null }
    $script:SPDgv.Columns['Name'].Width = 150; $script:SPDgv.Columns['Status'].Width = 70
    $script:SPDgv.Columns['Location'].Width = 120
    $grpStartup.Controls.Add($script:SPDgv)

    # Buttons
    $bFont = New-Object System.Drawing.Font('Segoe UI', 8)
    $bY = 365; $bH = 30

    $btnSPRefresh = New-Object System.Windows.Forms.Button
    $btnSPRefresh.Text = 'Refresh'; $btnSPRefresh.Font = $bFont
    $btnSPRefresh.Location = New-Object System.Drawing.Point(10, $bY); $btnSPRefresh.Size = New-Object System.Drawing.Size(75, $bH)
    $btnSPRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnSPRefresh.ForeColor = [System.Drawing.Color]::White
    $btnSPRefresh.FlatStyle = 'Flat'; $btnSPRefresh.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnSPRefresh)

    $btnDisable = New-Object System.Windows.Forms.Button
    $btnDisable.Text = 'Disable'; $btnDisable.Font = $bFont
    $btnDisable.Location = New-Object System.Drawing.Point(90, $bY); $btnDisable.Size = New-Object System.Drawing.Size(70, $bH)
    $btnDisable.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnDisable.ForeColor = [System.Drawing.Color]::White
    $btnDisable.FlatStyle = 'Flat'; $btnDisable.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnDisable)

    $btnEnable = New-Object System.Windows.Forms.Button
    $btnEnable.Text = 'Enable'; $btnEnable.Font = $bFont
    $btnEnable.Location = New-Object System.Drawing.Point(165, $bY); $btnEnable.Size = New-Object System.Drawing.Size(70, $bH)
    $btnEnable.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnEnable.ForeColor = [System.Drawing.Color]::White
    $btnEnable.FlatStyle = 'Flat'; $btnEnable.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnEnable)

    $btnRemove = New-Object System.Windows.Forms.Button
    $btnRemove.Text = 'Remove'; $btnRemove.Font = $bFont
    $btnRemove.Location = New-Object System.Drawing.Point(240, $bY); $btnRemove.Size = New-Object System.Drawing.Size(70, $bH)
    $btnRemove.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRemove.ForeColor = [System.Drawing.Color]::White
    $btnRemove.FlatStyle = 'Flat'; $btnRemove.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnRemove)

    $btnOpenUser = New-Object System.Windows.Forms.Button
    $btnOpenUser.Text = 'User Startup Folder'; $btnOpenUser.Font = $bFont
    $btnOpenUser.Location = New-Object System.Drawing.Point(320, $bY); $btnOpenUser.Size = New-Object System.Drawing.Size(120, $bH)
    $btnOpenUser.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnOpenUser.ForeColor = [System.Drawing.Color]::White
    $btnOpenUser.FlatStyle = 'Flat'; $btnOpenUser.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnOpenUser)

    $btnOpenCommon = New-Object System.Windows.Forms.Button
    $btnOpenCommon.Text = 'Common Startup Folder'; $btnOpenCommon.Font = $bFont
    $btnOpenCommon.Location = New-Object System.Drawing.Point(445, $bY); $btnOpenCommon.Size = New-Object System.Drawing.Size(140, $bH)
    $btnOpenCommon.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnOpenCommon.ForeColor = [System.Drawing.Color]::White
    $btnOpenCommon.FlatStyle = 'Flat'; $btnOpenCommon.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnOpenCommon)

    $btnTaskMgr = New-Object System.Windows.Forms.Button
    $btnTaskMgr.Text = 'Task Manager'; $btnTaskMgr.Font = $bFont
    $btnTaskMgr.Location = New-Object System.Drawing.Point(590, $bY); $btnTaskMgr.Size = New-Object System.Drawing.Size(90, $bH)
    $btnTaskMgr.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnTaskMgr.ForeColor = [System.Drawing.Color]::White
    $btnTaskMgr.FlatStyle = 'Flat'; $btnTaskMgr.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnTaskMgr)

    $btnMsconfig = New-Object System.Windows.Forms.Button
    $btnMsconfig.Text = 'MSConfig'; $btnMsconfig.Font = $bFont
    $btnMsconfig.Location = New-Object System.Drawing.Point(685, $bY); $btnMsconfig.Size = New-Object System.Drawing.Size(70, $bH)
    $btnMsconfig.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnMsconfig.ForeColor = [System.Drawing.Color]::White
    $btnMsconfig.FlatStyle = 'Flat'; $btnMsconfig.FlatAppearance.BorderSize = 0
    $grpStartup.Controls.Add($btnMsconfig)

    # ==================== Add Startup Group ====================
    $grpAdd = New-Object System.Windows.Forms.GroupBox
    $grpAdd.Text = ' Add Startup Entry '
    $grpAdd.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpAdd.ForeColor = [System.Drawing.Color]::FromArgb(180, 120, 220)
    $grpAdd.Location = New-Object System.Drawing.Point(795, 10)
    $grpAdd.Size = New-Object System.Drawing.Size(370, 420)
    $pnlContent.Controls.Add($grpAdd)

    $lblName = New-Object System.Windows.Forms.Label
    $lblName.Text = 'Name:'; $lblName.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblName.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $lblName.Location = New-Object System.Drawing.Point(15, 30); $lblName.AutoSize = $true
    $grpAdd.Controls.Add($lblName)
    $script:SPTxtNewName = New-Object System.Windows.Forms.TextBox
    $script:SPTxtNewName.Location = New-Object System.Drawing.Point(15, 50); $script:SPTxtNewName.Size = New-Object System.Drawing.Size(340, 22)
    $script:SPTxtNewName.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SPTxtNewName.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpAdd.Controls.Add($script:SPTxtNewName)

    $lblCmd = New-Object System.Windows.Forms.Label
    $lblCmd.Text = 'Command / Path:'; $lblCmd.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblCmd.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $lblCmd.Location = New-Object System.Drawing.Point(15, 82); $lblCmd.AutoSize = $true
    $grpAdd.Controls.Add($lblCmd)
    $script:SPTxtNewCmd = New-Object System.Windows.Forms.TextBox
    $script:SPTxtNewCmd.Location = New-Object System.Drawing.Point(15, 102); $script:SPTxtNewCmd.Size = New-Object System.Drawing.Size(260, 22)
    $script:SPTxtNewCmd.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SPTxtNewCmd.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpAdd.Controls.Add($script:SPTxtNewCmd)

    $btnBrowse = New-Object System.Windows.Forms.Button
    $btnBrowse.Text = 'Browse...'; $btnBrowse.Font = $bFont
    $btnBrowse.Location = New-Object System.Drawing.Point(280, 101); $btnBrowse.Size = New-Object System.Drawing.Size(75, 24)
    $btnBrowse.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnBrowse.ForeColor = [System.Drawing.Color]::White
    $btnBrowse.FlatStyle = 'Flat'; $btnBrowse.FlatAppearance.BorderSize = 0
    $btnBrowse.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Filter = 'Executables (*.exe)|*.exe|All Files (*.*)|*.*'
        if ($ofd.ShowDialog() -eq 'OK') { $script:SPTxtNewCmd.Text = $ofd.FileName }
    })
    $grpAdd.Controls.Add($btnBrowse)

    $btnAdd = New-Object System.Windows.Forms.Button
    $btnAdd.Text = 'Add to Startup'; $btnAdd.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnAdd.Location = New-Object System.Drawing.Point(15, 140); $btnAdd.Size = New-Object System.Drawing.Size(120, 30)
    $grpAdd.Controls.Add($btnAdd)

    # ==================== Refresh Logic ====================
    $script:SPRefresh = {
        $script:SPDgv.Rows.Clear()
        # Registry Run keys
        $regPaths = @(
            @{Path='HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'; Loc='HKCU\Run'}
            @{Path='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'; Loc='HKLM\Run'}
            @{Path='HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'; Loc='HKCU\RunOnce'}
            @{Path='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'; Loc='HKLM\RunOnce'}
        )
        foreach ($rp in $regPaths) {
            if (Test-Path $rp.Path) {
                $props = Get-ItemProperty -Path $rp.Path -ErrorAction SilentlyContinue
                if ($props) {
                    $props.PSObject.Properties | Where-Object { $_.Name -notlike 'PS*' } | ForEach-Object {
                        $ri = $script:SPDgv.Rows.Add($_.Name, $_.Value, $rp.Loc, 'Enabled')
                        $script:SPDgv.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 180, 100)
                    }
                }
            }
        }
        # Startup folders
        $userStartup = [Environment]::GetFolderPath('Startup')
        $commonStartup = [Environment]::GetFolderPath('CommonStartup')
        foreach ($folder in @(@{Path=$userStartup;Loc='User Folder'}, @{Path=$commonStartup;Loc='Common Folder'})) {
            if (Test-Path $folder.Path) {
                Get-ChildItem $folder.Path -ErrorAction SilentlyContinue | ForEach-Object {
                    $ri = $script:SPDgv.Rows.Add($_.Name, $_.FullName, $folder.Loc, 'Enabled')
                    $script:SPDgv.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 180, 100)
                }
            }
        }
        # Disabled items from Task Manager approved list
        $disabledPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run'
        if (Test-Path $disabledPath) {
            $disabledProps = Get-ItemProperty -Path $disabledPath -ErrorAction SilentlyContinue
            if ($disabledProps) {
                $disabledProps.PSObject.Properties | Where-Object { $_.Name -notlike 'PS*' } | ForEach-Object {
                    $val = $_.Value
                    if ($val -is [byte[]] -and $val.Length -ge 1 -and $val[0] -ne 2) {
                        # Mark corresponding row as disabled
                        foreach ($row in $script:SPDgv.Rows) {
                            if ($row.Cells['Name'].Value -eq $_.Name) {
                                $row.Cells['Status'].Value = 'Disabled'
                                $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(150, 150, 150)
                                $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 140)
                            }
                        }
                    }
                }
            }
        }
    }

    # ==================== Event Handlers ====================
    $btnSPRefresh.Add_Click({ & $script:SPRefresh })

    $btnDisable.Add_Click({
        if ($script:SPDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a startup item.', 'Required', 'OK', 'Warning'); return
        }
        $name = $script:SPDgv.SelectedRows[0].Cells['Name'].Value
        $loc = $script:SPDgv.SelectedRows[0].Cells['Location'].Value
        if ($loc -match 'Folder') {
            [System.Windows.Forms.MessageBox]::Show('Folder items cannot be disabled this way. Remove them instead.', 'Info', 'OK', 'Information'); return
        }
        try {
            $approvedPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run'
            if (-not (Test-Path $approvedPath)) { New-Item -Path $approvedPath -Force | Out-Null }
            $disabledVal = [byte[]]@(3,0,0,0,0,0,0,0,0,0,0,0)
            Set-ItemProperty -Path $approvedPath -Name $name -Value $disabledVal -Type Binary -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$name' disabled.", 'Done', 'OK', 'Information')
            & $script:SPRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnEnable.Add_Click({
        if ($script:SPDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a startup item.', 'Required', 'OK', 'Warning'); return
        }
        $name = $script:SPDgv.SelectedRows[0].Cells['Name'].Value
        try {
            $approvedPath = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run'
            if (Test-Path $approvedPath) {
                $enabledVal = [byte[]]@(2,0,0,0,0,0,0,0,0,0,0,0)
                Set-ItemProperty -Path $approvedPath -Name $name -Value $enabledVal -Type Binary -ErrorAction Stop
            }
            [System.Windows.Forms.MessageBox]::Show("'$name' enabled.", 'Done', 'OK', 'Information')
            & $script:SPRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnRemove.Add_Click({
        if ($script:SPDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a startup item.', 'Required', 'OK', 'Warning'); return
        }
        $name = $script:SPDgv.SelectedRows[0].Cells['Name'].Value
        $loc = $script:SPDgv.SelectedRows[0].Cells['Location'].Value
        $cmd = $script:SPDgv.SelectedRows[0].Cells['Command'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Remove startup item '$name'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            if ($loc -match 'Folder') {
                if (Test-Path $cmd) { Remove-Item $cmd -Force -ErrorAction Stop }
            } else {
                $regMap = @{
                    'HKCU\Run' = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
                    'HKLM\Run' = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
                    'HKCU\RunOnce' = 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'
                    'HKLM\RunOnce' = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'
                }
                if ($regMap.ContainsKey($loc)) {
                    Remove-ItemProperty -Path $regMap[$loc] -Name $name -ErrorAction Stop
                }
            }
            [System.Windows.Forms.MessageBox]::Show("'$name' removed.", 'Done', 'OK', 'Information')
            & $script:SPRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnOpenUser.Add_Click({ Start-Process 'explorer.exe' -ArgumentList ([Environment]::GetFolderPath('Startup')) })
    $btnOpenCommon.Add_Click({ Start-Process 'explorer.exe' -ArgumentList ([Environment]::GetFolderPath('CommonStartup')) })
    $btnTaskMgr.Add_Click({ Start-Process 'taskmgr.exe' })
    $btnMsconfig.Add_Click({ Start-Process 'msconfig.exe' })

    $btnAdd.Add_Click({
        $newName = $script:SPTxtNewName.Text.Trim()
        $newCmd = $script:SPTxtNewCmd.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($newName) -or [string]::IsNullOrWhiteSpace($newCmd)) {
            [System.Windows.Forms.MessageBox]::Show('Enter a name and command.', 'Required', 'OK', 'Warning'); return
        }
        try {
            Set-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' -Name $newName -Value $newCmd -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$newName' added to startup.", 'Done', 'OK', 'Information')
            $script:SPTxtNewName.Text = ''; $script:SPTxtNewCmd.Text = ''
            & $script:SPRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Initial load
    & $script:SPRefresh

    return $panel
}
