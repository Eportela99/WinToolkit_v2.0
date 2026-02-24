#=======================================================
#  WinToolkit v2.0 - Windows Shortcuts Module
#=======================================================

function New-WindowsShortcutsPanel {
    <#
    .SYNOPSIS
        Quick-access shortcuts to common Windows tools, settings,
        and utilities. Supports custom shortcuts with add/remove.
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:WSOnBack = $OnBack
    $script:WSCustomButtons = @()

    # ==================== Main Panel ====================
    $panel = New-Object System.Windows.Forms.Panel
    $panel.Location = New-Object System.Drawing.Point(0, 0)
    $panel.Size = New-Object System.Drawing.Size(1184, 761)
    $panel.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 248)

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
    $btnBack.Add_Click({ & $script:WSOnBack })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Windows Shortcuts'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(120, 180, 80)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Scrollable content area ====================
    $pnlContent = New-Object System.Windows.Forms.Panel
    $pnlContent.Location = New-Object System.Drawing.Point(0, 50)
    $pnlContent.Size = New-Object System.Drawing.Size(1184, 711)
    $pnlContent.AutoScroll = $true
    $pnlContent.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    # ==================== Default Shortcuts ====================
    $defaultShortcuts = @(
        @{Name='Control Panel';       Cmd='control';                        Special=$false}
        @{Name='Task Manager';        Cmd='taskmgr';                        Special=$false}
        @{Name='Device Manager';      Cmd='devmgmt.msc';                   Special=$false}
        @{Name='Disk Manager';        Cmd='diskmgmt.msc';                  Special=$false}
        @{Name='Computer Mgmt';       Cmd='compmgmt.msc';                  Special=$false}
        @{Name='Services';            Cmd='services.msc';                  Special=$false}
        @{Name='Event Viewer';        Cmd='eventvwr.msc';                  Special=$false}
        @{Name='Devices & Printers';  Cmd='DEVICES_PRINTERS';              Special=$true}
        @{Name='Network Center';      Cmd='NETWORK_CENTER';                Special=$true}
        @{Name='File Explorer';       Cmd='explorer.exe';                  Special=$false}
        @{Name='CMD';                 Cmd='cmd';                           Special=$false}
        @{Name='PowerShell';          Cmd='powershell';                    Special=$false}
        @{Name='Startup Folder';      Cmd='STARTUP_FOLDER';               Special=$true}
        @{Name='Temp Folders';        Cmd='TEMP_FOLDERS';                  Special=$true}
        @{Name='Installed Apps';      Cmd='INSTALLED_APPS';                Special=$true}
        @{Name='SQL Client Config';   Cmd='cliconfg';                      Special=$false}
        @{Name='Power Options';       Cmd='powercfg.cpl';                  Special=$false}
        @{Name='Resource Monitor';    Cmd='resmon';                        Special=$false}
        @{Name='ODBC Sources';        Cmd='odbcad32.exe';                  Special=$false}
        @{Name='Performance Opts';    Cmd='SystemPropertiesPerformance.exe';Special=$false}
        @{Name='Windows Features';    Cmd='WINDOWS_FEATURES';              Special=$true}
        @{Name='Windows Update';      Cmd='WINDOWS_UPDATE';                Special=$true}
        @{Name='System Properties';   Cmd='sysdm.cpl';                     Special=$false}
        @{Name='Firewall Settings';   Cmd='firewall.cpl';                  Special=$false}
        @{Name='Programs & Features'; Cmd='appwiz.cpl';                    Special=$false}
        @{Name='Registry Editor';     Cmd='regedit';                       Special=$false}
        @{Name='Group Policy';        Cmd='gpedit.msc';                    Special=$false}
        @{Name='Remote Desktop';      Cmd='mstsc';                         Special=$false}
    )

    # Layout constants
    $script:WSBtnW = 155
    $script:WSBtnH = 38
    $script:WSSpacingX = 163
    $script:WSSpacingY = 46
    $script:WSStartX = 20
    $script:WSStartY = 20
    $script:WSColsPerRow = 7

    # --- Section label: Default Shortcuts ---
    $lblDefault = New-Object System.Windows.Forms.Label
    $lblDefault.Text = 'System Shortcuts'
    $lblDefault.Font = New-Object System.Drawing.Font('Segoe UI', 12, [System.Drawing.FontStyle]::Bold)
    $lblDefault.ForeColor = [System.Drawing.Color]::FromArgb(120, 180, 80)
    $lblDefault.Location = New-Object System.Drawing.Point(20, 8)
    $lblDefault.Size = New-Object System.Drawing.Size(300, 28)
    $pnlContent.Controls.Add($lblDefault)

    $script:WSStartY = 42

    $col = 0; $row = 0
    foreach ($sc in $defaultShortcuts) {
        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $sc.Name
        $btn.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btn.ForeColor = [System.Drawing.Color]::White
        $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 70)
        $btn.FlatStyle = 'Flat'; $btn.FlatAppearance.BorderSize = 0
        $btn.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(70, 75, 95)
        $btn.Size = New-Object System.Drawing.Size($script:WSBtnW, $script:WSBtnH)
        $btn.Location = New-Object System.Drawing.Point(
            ($script:WSStartX + $col * $script:WSSpacingX),
            ($script:WSStartY + $row * $script:WSSpacingY)
        )
        $btn.Cursor = 'Hand'
        $btn.TextAlign = 'MiddleCenter'
        $btn.Tag = "$($sc.Cmd)|$($sc.Special)"

        $btn.Add_Click({
            $parts = $this.Tag -split '\|'
            $cmd = $parts[0]
            $isSpecial = $parts[1] -eq 'True'
            if ($isSpecial) {
                switch ($cmd) {
                    'STARTUP_FOLDER' {
                        $p = [System.IO.Path]::Combine($env:APPDATA, 'Microsoft\Windows\Start Menu\Programs\Startup')
                        if (Test-Path $p) { Start-Process 'explorer.exe' -ArgumentList $p }
                    }
                    'TEMP_FOLDERS' {
                        if (Test-Path $env:TEMP) { Start-Process 'explorer.exe' -ArgumentList $env:TEMP }
                        if (Test-Path 'C:\Windows\Temp') { Start-Process 'explorer.exe' -ArgumentList 'C:\Windows\Temp' }
                    }
                    'DEVICES_PRINTERS' {
                        Start-Process 'explorer.exe' -ArgumentList 'shell:::{A8A91A66-3A7D-4424-8D24-04E180695C7A}'
                    }
                    'NETWORK_CENTER' {
                        Start-Process 'explorer.exe' -ArgumentList 'shell:::{8E908FC9-BECC-40f6-915B-F4CA0E70D03D}'
                    }
                    'WINDOWS_FEATURES' {
                        Start-Process "$env:SystemRoot\System32\OptionalFeatures.exe"
                    }
                    'WINDOWS_UPDATE' {
                        Start-Process 'ms-settings:windowsupdate'
                    }
                    'INSTALLED_APPS' {
                        Start-Process 'ms-settings:appsfeatures'
                    }
                }
            } else {
                try { Start-Process $cmd } catch {
                    [System.Windows.Forms.MessageBox]::Show("Error opening: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                }
            }
        })

        $pnlContent.Controls.Add($btn)
        $col++
        if ($col -ge $script:WSColsPerRow) { $col = 0; $row++ }
    }

    # Calculate where custom shortcuts section starts
    $defaultRows = [math]::Ceiling($defaultShortcuts.Count / $script:WSColsPerRow)
    $script:WSCustomStartY = $script:WSStartY + $defaultRows * $script:WSSpacingY + 30

    # --- Section label: Custom Shortcuts ---
    $script:WSLblCustom = New-Object System.Windows.Forms.Label
    $script:WSLblCustom.Text = 'Custom Shortcuts'
    $script:WSLblCustom.Font = New-Object System.Drawing.Font('Segoe UI', 12, [System.Drawing.FontStyle]::Bold)
    $script:WSLblCustom.ForeColor = [System.Drawing.Color]::FromArgb(100, 160, 220)
    $script:WSLblCustom.Location = New-Object System.Drawing.Point(20, $script:WSCustomStartY)
    $script:WSLblCustom.Size = New-Object System.Drawing.Size(300, 28)
    $pnlContent.Controls.Add($script:WSLblCustom)

    $script:WSCustomBtnY = $script:WSCustomStartY + 35

    # --- Add Shortcut Button ---
    $script:WSBtnAdd = New-Object System.Windows.Forms.Button
    $script:WSBtnAdd.Text = '+ Add Shortcut'
    $script:WSBtnAdd.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:WSBtnAdd.ForeColor = [System.Drawing.Color]::White
    $script:WSBtnAdd.BackColor = [System.Drawing.Color]::FromArgb(50, 150, 80)
    $script:WSBtnAdd.FlatStyle = 'Flat'; $script:WSBtnAdd.FlatAppearance.BorderSize = 0
    $script:WSBtnAdd.Size = New-Object System.Drawing.Size($script:WSBtnW, $script:WSBtnH)
    $script:WSBtnAdd.Location = New-Object System.Drawing.Point($script:WSStartX, $script:WSCustomBtnY)
    $script:WSBtnAdd.Cursor = 'Hand'

    $script:WSBtnAdd.Add_Click({
        $addForm = New-Object System.Windows.Forms.Form
        $addForm.Text = 'Add New Shortcut'
        $addForm.Size = New-Object System.Drawing.Size(480, 200)
        $addForm.StartPosition = 'CenterParent'
        $addForm.FormBorderStyle = 'FixedDialog'
        $addForm.MaximizeBox = $false; $addForm.MinimizeBox = $false
        $addForm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

        $lblName = New-Object System.Windows.Forms.Label
        $lblName.Text = 'Shortcut Name:'
        $lblName.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblName.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblName.Location = New-Object System.Drawing.Point(20, 15); $lblName.Size = New-Object System.Drawing.Size(100, 20)
        $addForm.Controls.Add($lblName)

        $txtName = New-Object System.Windows.Forms.TextBox
        $txtName.Location = New-Object System.Drawing.Point(130, 13); $txtName.Size = New-Object System.Drawing.Size(310, 22)
        $addForm.Controls.Add($txtName)

        $lblPath = New-Object System.Windows.Forms.Label
        $lblPath.Text = 'Path/Command:'
        $lblPath.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblPath.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblPath.Location = New-Object System.Drawing.Point(20, 48); $lblPath.Size = New-Object System.Drawing.Size(100, 20)
        $addForm.Controls.Add($lblPath)

        $txtPath = New-Object System.Windows.Forms.TextBox
        $txtPath.Location = New-Object System.Drawing.Point(130, 46); $txtPath.Size = New-Object System.Drawing.Size(210, 22)
        $addForm.Controls.Add($txtPath)

        $btnBrowseFile = New-Object System.Windows.Forms.Button
        $btnBrowseFile.Text = 'File...'
        $btnBrowseFile.Font = New-Object System.Drawing.Font('Segoe UI', 8)
        $btnBrowseFile.Size = New-Object System.Drawing.Size(50, 24)
        $btnBrowseFile.Location = New-Object System.Drawing.Point(345, 45)
        $btnBrowseFile.Tag = $txtPath
        $btnBrowseFile.Add_Click({
            $ofd = New-Object System.Windows.Forms.OpenFileDialog
            $ofd.Title = 'Select Application'
            $ofd.Filter = 'Executables (*.exe)|*.exe|All Files (*.*)|*.*'
            $ofd.InitialDirectory = 'C:\Program Files'
            if ($ofd.ShowDialog() -eq 'OK') { $this.Tag.Text = $ofd.FileName }
        })
        $addForm.Controls.Add($btnBrowseFile)

        $btnBrowseFolder = New-Object System.Windows.Forms.Button
        $btnBrowseFolder.Text = 'Folder...'
        $btnBrowseFolder.Font = New-Object System.Drawing.Font('Segoe UI', 8)
        $btnBrowseFolder.Size = New-Object System.Drawing.Size(55, 24)
        $btnBrowseFolder.Location = New-Object System.Drawing.Point(400, 45)
        $btnBrowseFolder.Tag = $txtPath
        $btnBrowseFolder.Add_Click({
            $fbd = New-Object System.Windows.Forms.FolderBrowserDialog
            $fbd.Description = 'Select Folder'
            if ($fbd.ShowDialog() -eq 'OK') { $this.Tag.Text = $fbd.SelectedPath }
        })
        $addForm.Controls.Add($btnBrowseFolder)

        $btnCreate = New-Object System.Windows.Forms.Button
        $btnCreate.Text = 'Create'
        $btnCreate.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCreate.ForeColor = [System.Drawing.Color]::White
        $btnCreate.BackColor = [System.Drawing.Color]::FromArgb(50, 150, 80)
        $btnCreate.FlatStyle = 'Flat'; $btnCreate.FlatAppearance.BorderSize = 0
        $btnCreate.Size = New-Object System.Drawing.Size(100, 30)
        $btnCreate.Location = New-Object System.Drawing.Point(130, 100)
        $btnCreate.DialogResult = 'OK'
        $addForm.Controls.Add($btnCreate)

        $btnCancelAdd = New-Object System.Windows.Forms.Button
        $btnCancelAdd.Text = 'Cancel'
        $btnCancelAdd.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCancelAdd.ForeColor = [System.Drawing.Color]::White
        $btnCancelAdd.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
        $btnCancelAdd.FlatStyle = 'Flat'; $btnCancelAdd.FlatAppearance.BorderSize = 0
        $btnCancelAdd.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancelAdd.Location = New-Object System.Drawing.Point(240, 100)
        $btnCancelAdd.DialogResult = 'Cancel'
        $addForm.Controls.Add($btnCancelAdd)

        $addForm.AcceptButton = $btnCreate
        $addForm.CancelButton = $btnCancelAdd

        if ($addForm.ShowDialog() -eq 'OK') {
            $shortcutName = $txtName.Text.Trim()
            $shortcutPath = $txtPath.Text.Trim()

            if ([string]::IsNullOrWhiteSpace($shortcutName) -or [string]::IsNullOrWhiteSpace($shortcutPath)) {
                [System.Windows.Forms.MessageBox]::Show('Please enter both name and path.', 'Required', 'OK', 'Warning')
                return
            }

            & $script:WSAddCustomButton $shortcutName $shortcutPath

            # Save to settings
            if (-not $script:Settings.CustomShortcuts) { $script:Settings.CustomShortcuts = @() }
            $script:Settings.CustomShortcuts += @{Name=$shortcutName; Cmd=$shortcutPath}
            Save-Settings $script:Settings

            & $script:WSRepositionButtons
            [System.Windows.Forms.MessageBox]::Show("Shortcut '$shortcutName' added!", 'Success', 'OK', 'Information')
        }
    })
    $pnlContent.Controls.Add($script:WSBtnAdd)

    # --- Remove Shortcut Button ---
    $script:WSBtnRemove = New-Object System.Windows.Forms.Button
    $script:WSBtnRemove.Text = '- Remove Shortcut'
    $script:WSBtnRemove.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Bold)
    $script:WSBtnRemove.ForeColor = [System.Drawing.Color]::White
    $script:WSBtnRemove.BackColor = [System.Drawing.Color]::FromArgb(200, 70, 70)
    $script:WSBtnRemove.FlatStyle = 'Flat'; $script:WSBtnRemove.FlatAppearance.BorderSize = 0
    $script:WSBtnRemove.Size = New-Object System.Drawing.Size($script:WSBtnW, $script:WSBtnH)
    $script:WSBtnRemove.Location = New-Object System.Drawing.Point(($script:WSStartX + $script:WSSpacingX), $script:WSCustomBtnY)
    $script:WSBtnRemove.Cursor = 'Hand'

    $script:WSBtnRemove.Add_Click({
        if ($script:WSCustomButtons.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No custom shortcuts to remove.', 'Info', 'OK', 'Information')
            return
        }

        $removeForm = New-Object System.Windows.Forms.Form
        $removeForm.Text = 'Remove Shortcut'
        $removeForm.Size = New-Object System.Drawing.Size(350, 180)
        $removeForm.StartPosition = 'CenterParent'
        $removeForm.FormBorderStyle = 'FixedDialog'
        $removeForm.MaximizeBox = $false; $removeForm.MinimizeBox = $false
        $removeForm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

        $lblSel = New-Object System.Windows.Forms.Label
        $lblSel.Text = 'Select shortcut to remove:'
        $lblSel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblSel.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblSel.Location = New-Object System.Drawing.Point(20, 15); $lblSel.Size = New-Object System.Drawing.Size(290, 20)
        $removeForm.Controls.Add($lblSel)

        $cmb = New-Object System.Windows.Forms.ComboBox
        $cmb.Location = New-Object System.Drawing.Point(20, 40); $cmb.Size = New-Object System.Drawing.Size(290, 25)
        $cmb.DropDownStyle = 'DropDownList'
        foreach ($b in $script:WSCustomButtons) { $null = $cmb.Items.Add($b.Text) }
        if ($cmb.Items.Count -gt 0) { $cmb.SelectedIndex = 0 }
        $removeForm.Controls.Add($cmb)

        $btnDoRemove = New-Object System.Windows.Forms.Button
        $btnDoRemove.Text = 'Remove'
        $btnDoRemove.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnDoRemove.ForeColor = [System.Drawing.Color]::White
        $btnDoRemove.BackColor = [System.Drawing.Color]::FromArgb(200, 70, 70)
        $btnDoRemove.FlatStyle = 'Flat'; $btnDoRemove.FlatAppearance.BorderSize = 0
        $btnDoRemove.Size = New-Object System.Drawing.Size(80, 30)
        $btnDoRemove.Location = New-Object System.Drawing.Point(80, 85)
        $btnDoRemove.DialogResult = 'OK'
        $removeForm.Controls.Add($btnDoRemove)

        $btnCancelRm = New-Object System.Windows.Forms.Button
        $btnCancelRm.Text = 'Cancel'
        $btnCancelRm.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCancelRm.ForeColor = [System.Drawing.Color]::White
        $btnCancelRm.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
        $btnCancelRm.FlatStyle = 'Flat'; $btnCancelRm.FlatAppearance.BorderSize = 0
        $btnCancelRm.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancelRm.Location = New-Object System.Drawing.Point(170, 85)
        $btnCancelRm.DialogResult = 'Cancel'
        $removeForm.Controls.Add($btnCancelRm)

        if ($removeForm.ShowDialog() -eq 'OK' -and $cmb.SelectedItem) {
            $selectedName = $cmb.SelectedItem
            $btnToRemove = $script:WSCustomButtons | Where-Object { $_.Text -eq $selectedName } | Select-Object -First 1

            if ($btnToRemove) {
                $pnlContent.Controls.Remove($btnToRemove)
                $script:WSCustomButtons = @($script:WSCustomButtons | Where-Object { $_ -ne $btnToRemove })
                $script:Settings.CustomShortcuts = @($script:Settings.CustomShortcuts | Where-Object { $_.Name -ne $selectedName })
                Save-Settings $script:Settings
                & $script:WSRepositionButtons
                [System.Windows.Forms.MessageBox]::Show("Shortcut '$selectedName' removed.", 'Removed', 'OK', 'Information')
            }
        }
    })
    $pnlContent.Controls.Add($script:WSBtnRemove)

    # ==================== Helper: Add a custom button ====================
    $script:WSAddCustomButton = {
        param([string]$Name, [string]$Cmd)
        $idx = $script:WSCustomButtons.Count
        $bCol = ($idx + 2) % $script:WSColsPerRow  # +2 because Add and Remove occupy first two positions
        $bRow = [math]::Floor(($idx + 2) / $script:WSColsPerRow)

        $newBtn = New-Object System.Windows.Forms.Button
        $newBtn.Text = $Name
        $newBtn.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $newBtn.ForeColor = [System.Drawing.Color]::White
        $newBtn.BackColor = [System.Drawing.Color]::FromArgb(55, 75, 110)
        $newBtn.FlatStyle = 'Flat'; $newBtn.FlatAppearance.BorderSize = 0
        $newBtn.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(70, 95, 135)
        $newBtn.Size = New-Object System.Drawing.Size($script:WSBtnW, $script:WSBtnH)
        $newBtn.Location = New-Object System.Drawing.Point(
            ($script:WSStartX + $bCol * $script:WSSpacingX),
            ($script:WSCustomBtnY + $bRow * $script:WSSpacingY)
        )
        $newBtn.Cursor = 'Hand'
        $newBtn.Tag = $Cmd

        $newBtn.Add_Click({
            $c = $this.Tag
            try { Start-Process $c } catch {
                [System.Windows.Forms.MessageBox]::Show("Error opening '$($this.Text)':`n$($_.Exception.Message)", 'Error', 'OK', 'Error')
            }
        })

        $pnlContent.Controls.Add($newBtn)
        $script:WSCustomButtons += $newBtn
    }

    # ==================== Helper: Reposition Add/Remove and custom buttons ====================
    $script:WSRepositionButtons = {
        # Reposition custom buttons
        for ($i = 0; $i -lt $script:WSCustomButtons.Count; $i++) {
            $bCol = ($i + 2) % $script:WSColsPerRow
            $bRow = [math]::Floor(($i + 2) / $script:WSColsPerRow)
            $script:WSCustomButtons[$i].Location = New-Object System.Drawing.Point(
                ($script:WSStartX + $bCol * $script:WSSpacingX),
                ($script:WSCustomBtnY + $bRow * $script:WSSpacingY)
            )
        }
    }

    # ==================== Load saved custom shortcuts ====================
    if ($script:Settings -and $script:Settings.CustomShortcuts) {
        foreach ($sc in $script:Settings.CustomShortcuts) {
            & $script:WSAddCustomButton $sc.Name $sc.Cmd
        }
        & $script:WSRepositionButtons
    }

    $panel.Controls.Add($pnlContent)

    return $panel
}
