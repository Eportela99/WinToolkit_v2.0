#=======================================================
#  WinToolkit v2.0 - Installed Software Module
#=======================================================

function New-InstalledSoftwarePanel {
    <#
    .SYNOPSIS
        Lists installed software from registry. Supports uninstall with
        optional deep-clean (leftover registry keys & files).
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:ISOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:ISOnBack })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Installed Software'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(180, 90, 160)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Toolbar ====================
    $pnlToolbar = New-Object System.Windows.Forms.Panel
    $pnlToolbar.Location = New-Object System.Drawing.Point(0, 50)
    $pnlToolbar.Size = New-Object System.Drawing.Size(1184, 40)
    $pnlToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Search:'
    $lblSearch.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblSearch.Location = New-Object System.Drawing.Point(10, 10)
    $lblSearch.AutoSize = $true
    $pnlToolbar.Controls.Add($lblSearch)

    $script:ISTxtSearch = New-Object System.Windows.Forms.TextBox
    $script:ISTxtSearch.Location = New-Object System.Drawing.Point(60, 8)
    $script:ISTxtSearch.Size = New-Object System.Drawing.Size(220, 22)
    $script:ISTxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:ISTxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlToolbar.Controls.Add($script:ISTxtSearch)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'
    $btnRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $btnRefresh.Location = New-Object System.Drawing.Point(290, 7)
    $btnRefresh.Size = New-Object System.Drawing.Size(75, 26)
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnUninstall = New-Object System.Windows.Forms.Button
    $btnUninstall.Text = 'Uninstall'
    $btnUninstall.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $btnUninstall.ForeColor = [System.Drawing.Color]::White
    $btnUninstall.BackColor = [System.Drawing.Color]::FromArgb(200, 60, 60)
    $btnUninstall.FlatStyle = 'Flat'; $btnUninstall.FlatAppearance.BorderSize = 0
    $btnUninstall.Location = New-Object System.Drawing.Point(375, 7)
    $btnUninstall.Size = New-Object System.Drawing.Size(80, 26)
    $btnUninstall.Cursor = 'Hand'
    $pnlToolbar.Controls.Add($btnUninstall)

    $btnDeepClean = New-Object System.Windows.Forms.Button
    $btnDeepClean.Text = 'Uninstall + Deep Clean'
    $btnDeepClean.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $btnDeepClean.ForeColor = [System.Drawing.Color]::White
    $btnDeepClean.BackColor = [System.Drawing.Color]::FromArgb(180, 60, 60)
    $btnDeepClean.FlatStyle = 'Flat'; $btnDeepClean.FlatAppearance.BorderSize = 0
    $btnDeepClean.Location = New-Object System.Drawing.Point(465, 7)
    $btnDeepClean.Size = New-Object System.Drawing.Size(155, 26)
    $btnDeepClean.Cursor = 'Hand'
    $pnlToolbar.Controls.Add($btnDeepClean)

    $btnExport = New-Object System.Windows.Forms.Button
    $btnExport.Text = 'Export CSV'
    $btnExport.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExport.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnExport.ForeColor = [System.Drawing.Color]::White
    $btnExport.FlatStyle = 'Flat'; $btnExport.FlatAppearance.BorderSize = 0
    $btnExport.Location = New-Object System.Drawing.Point(630, 7)
    $btnExport.Size = New-Object System.Drawing.Size(85, 26)
    $pnlToolbar.Controls.Add($btnExport)

    $script:ISLblCount = New-Object System.Windows.Forms.Label
    $script:ISLblCount.Text = ''
    $script:ISLblCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:ISLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:ISLblCount.Location = New-Object System.Drawing.Point(725, 10)
    $script:ISLblCount.AutoSize = $true
    $pnlToolbar.Controls.Add($script:ISLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== DataGridView ====================
    $script:ISDgv = New-Object System.Windows.Forms.DataGridView
    $script:ISDgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:ISDgv.Size = New-Object System.Drawing.Size(1184, 671)
    $script:ISDgv.ReadOnly = $true
    $script:ISDgv.AllowUserToAddRows = $false
    $script:ISDgv.AllowUserToDeleteRows = $false
    $script:ISDgv.SelectionMode = 'FullRowSelect'
    $script:ISDgv.MultiSelect = $false
    $script:ISDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:ISDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:ISDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:ISDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:ISDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:ISDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:ISDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:ISDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:ISDgv.EnableHeadersVisualStyles = $false
    $script:ISDgv.RowHeadersVisible = $false
    $script:ISDgv.AutoSizeColumnsMode = 'Fill'
    $script:ISDgv.BorderStyle = 'None'
    $script:ISDgv.AllowUserToResizeRows = $false

    @('Name','Version','Publisher','InstallDate','Size','RegPath') | ForEach-Object {
        $script:ISDgv.Columns.Add($_, $_) | Out-Null
    }
    $script:ISDgv.Columns['Name'].FillWeight = 30
    $script:ISDgv.Columns['Version'].FillWeight = 15
    $script:ISDgv.Columns['Publisher'].FillWeight = 20
    $script:ISDgv.Columns['InstallDate'].FillWeight = 12
    $script:ISDgv.Columns['Size'].FillWeight = 10
    $script:ISDgv.Columns['RegPath'].FillWeight = 13
    $script:ISDgv.Columns['RegPath'].Visible = $false

    $panel.Controls.Add($script:ISDgv)

    # ==================== Read Registry for Installed Software ====================
    $script:ISGetApps = {
        $apps = @()
        $regPaths = @(
            'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
            'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
            'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*'
        )
        foreach ($rp in $regPaths) {
            try {
                Get-ItemProperty -Path $rp -ErrorAction SilentlyContinue | ForEach-Object {
                    $name = $_.DisplayName
                    if (-not $name) { return }
                    $sizeKB = $_.EstimatedSize
                    $sizeStr = ''
                    if ($sizeKB -and $sizeKB -gt 0) {
                        if ($sizeKB -ge 1048576) { $sizeStr = '{0:N1} GB' -f ($sizeKB / 1048576) }
                        elseif ($sizeKB -ge 1024) { $sizeStr = '{0:N1} MB' -f ($sizeKB / 1024) }
                        else { $sizeStr = "$sizeKB KB" }
                    }
                    $apps += [PSCustomObject]@{
                        Name          = $name
                        Version       = if ($_.DisplayVersion) { $_.DisplayVersion } else { '' }
                        Publisher     = if ($_.Publisher) { $_.Publisher } else { '' }
                        InstallDate   = if ($_.InstallDate) { $_.InstallDate } else { '' }
                        Size          = $sizeStr
                        UninstallStr  = if ($_.UninstallString) { $_.UninstallString } else { '' }
                        QuietUninstall = if ($_.QuietUninstallString) { $_.QuietUninstallString } else { '' }
                        InstallLoc    = if ($_.InstallLocation) { $_.InstallLocation } else { '' }
                        RegPath       = $_.PSPath
                    }
                }
            } catch { }
        }
        # Remove duplicates by name (keep first occurrence)
        $seen = @{}
        $unique = @()
        foreach ($a in ($apps | Sort-Object Name)) {
            $key = $a.Name.ToLower()
            if (-not $seen.ContainsKey($key)) {
                $seen[$key] = $true
                $unique += $a
            }
        }
        return $unique
    }

    # ==================== Refresh Logic ====================
    $script:ISAllApps = @()

    $script:ISRefresh = {
        param([string]$Filter)
        $script:ISDgv.Rows.Clear()
        $script:ISAllApps = @(& $script:ISGetApps)
        $count = 0
        foreach ($app in $script:ISAllApps) {
            if ($Filter -and $app.Name -notlike "*$Filter*" -and $app.Publisher -notlike "*$Filter*") { continue }
            $ri = $script:ISDgv.Rows.Add($app.Name, $app.Version, $app.Publisher, $app.InstallDate, $app.Size, $app.RegPath)
            $count++
        }
        $script:ISLblCount.Text = "$count programs found"
    }

    # ==================== Get selected app info ====================
    $script:ISGetSelected = {
        if ($script:ISDgv.SelectedRows.Count -eq 0) { return $null }
        $selName = $script:ISDgv.SelectedRows[0].Cells['Name'].Value
        $selRegPath = $script:ISDgv.SelectedRows[0].Cells['RegPath'].Value
        $app = $script:ISAllApps | Where-Object { $_.Name -eq $selName -and $_.RegPath -eq $selRegPath } | Select-Object -First 1
        return $app
    }

    # ==================== Normal Uninstall ====================
    $script:ISDoUninstall = {
        param([PSCustomObject]$App)
        if (-not $App) { return $false }

        $uninstCmd = $App.UninstallStr
        if (-not $uninstCmd) {
            [System.Windows.Forms.MessageBox]::Show(
                "No uninstall command found for '$($App.Name)'.",
                'Uninstall', 'OK', 'Warning')
            return $false
        }

        if ([System.Windows.Forms.MessageBox]::Show(
            "Uninstall '$($App.Name)'?`n`nUninstall command:`n$uninstCmd",
            'Confirm Uninstall', 'YesNo', 'Warning') -ne 'Yes') {
            return $false
        }

        try {
            # Determine if it's an MSI or EXE uninstaller
            if ($uninstCmd -match 'msiexec') {
                $argStr = $uninstCmd -replace '(?i)msiexec\.exe\s*', '' -replace '(?i)msiexec\s*', ''
                Start-Process 'msiexec.exe' -ArgumentList $argStr -Wait
            } else {
                # Generic EXE uninstaller - run through cmd to handle paths with spaces
                Start-Process 'cmd.exe' -ArgumentList "/c `"$uninstCmd`"" -Wait
            }
            [System.Windows.Forms.MessageBox]::Show(
                "Uninstall process for '$($App.Name)' has completed.",
                'Uninstall', 'OK', 'Information')
            return $true
        } catch {
            [System.Windows.Forms.MessageBox]::Show(
                "Error running uninstaller: $($_.Exception.Message)",
                'Error', 'OK', 'Error')
            return $false
        }
    }

    # ==================== Deep Clean - Find Leftover Registry & Files ====================
    $script:ISDeepClean = {
        param([PSCustomObject]$App)
        if (-not $App) { return }

        $appName = $App.Name
        $publisher = $App.Publisher
        $installLoc = $App.InstallLoc

        # Build search terms (app name words, publisher)
        $searchTerms = @()
        # Use significant words from app name (3+ chars)
        $words = $appName -split '[\s\-\.\,\(\)]' | Where-Object { $_.Length -ge 3 }
        if ($words) { $searchTerms += $words }
        # Also search full name
        $searchTerms += $appName

        $leftoverReg = @()
        $leftoverFiles = @()

        # --- Scan Registry ---
        $regLocations = @(
            'HKLM:\SOFTWARE'
            'HKCU:\SOFTWARE'
            'HKLM:\SOFTWARE\WOW6432Node'
        )

        foreach ($regRoot in $regLocations) {
            try {
                $subKeys = Get-ChildItem -Path $regRoot -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Name
                foreach ($sk in $subKeys) {
                    $skName = ($sk -split '\\')[-1]
                    foreach ($term in $searchTerms) {
                        if ($skName -like "*$term*") {
                            $fullPath = "Registry::$sk"
                            if ($fullPath -notin $leftoverReg) {
                                $leftoverReg += $fullPath
                            }
                            break
                        }
                    }
                }
            } catch { }
        }

        # Also check Run keys for startup entries
        $runKeys = @(
            'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
            'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'
        )
        foreach ($rk in $runKeys) {
            try {
                $props = Get-ItemProperty -Path $rk -ErrorAction SilentlyContinue
                if ($props) {
                    $props.PSObject.Properties | Where-Object { $_.Name -notmatch '^PS' } | ForEach-Object {
                        foreach ($term in $searchTerms) {
                            if ($_.Name -like "*$term*" -or $_.Value -like "*$term*") {
                                $leftoverReg += "VALUE: $rk\$($_.Name)"
                                break
                            }
                        }
                    }
                }
            } catch { }
        }

        # --- Scan File System ---
        $fsDirs = @(
            "$env:ProgramFiles"
            "${env:ProgramFiles(x86)}"
            "$env:LOCALAPPDATA"
            "$env:APPDATA"
            "$env:ProgramData"
        )

        foreach ($fsDir in $fsDirs) {
            if (-not $fsDir -or -not (Test-Path $fsDir)) { continue }
            try {
                Get-ChildItem -Path $fsDir -Directory -ErrorAction SilentlyContinue | ForEach-Object {
                    foreach ($term in $searchTerms) {
                        if ($_.Name -like "*$term*") {
                            if ($_.FullName -notin $leftoverFiles) {
                                $leftoverFiles += $_.FullName
                            }
                            break
                        }
                    }
                }
            } catch { }
        }

        # Also check install location if it still exists
        if ($installLoc -and (Test-Path $installLoc)) {
            if ($installLoc -notin $leftoverFiles) {
                $leftoverFiles += $installLoc
            }
        }

        # Check temp folders for installer cache
        $tempDirs = @("$env:TEMP", "$env:LOCALAPPDATA\Temp")
        foreach ($td in $tempDirs) {
            if (-not (Test-Path $td)) { continue }
            try {
                Get-ChildItem -Path $td -Directory -ErrorAction SilentlyContinue | ForEach-Object {
                    foreach ($term in $searchTerms) {
                        if ($_.Name -like "*$term*") {
                            if ($_.FullName -notin $leftoverFiles) {
                                $leftoverFiles += $_.FullName
                            }
                            break
                        }
                    }
                }
            } catch { }
        }

        if ($leftoverReg.Count -eq 0 -and $leftoverFiles.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show(
                "No leftover registry entries or files found for '$appName'.",
                'Deep Clean', 'OK', 'Information')
            return
        }

        # ==================== Show Deep Clean Dialog ====================
        $dlg = New-Object System.Windows.Forms.Form
        $dlg.Text = "Deep Clean - $appName"
        $dlg.Size = New-Object System.Drawing.Size(700, 500)
        $dlg.StartPosition = 'CenterParent'
        $dlg.FormBorderStyle = 'FixedDialog'
        $dlg.MaximizeBox = $false
        $dlg.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

        $lblInfo = New-Object System.Windows.Forms.Label
        $lblInfo.Text = "Found potential leftover entries for '$appName'.`nSelect items to delete:"
        $lblInfo.Font = New-Object System.Drawing.Font('Segoe UI', 10)
        $lblInfo.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblInfo.Location = New-Object System.Drawing.Point(15, 10)
        $lblInfo.Size = New-Object System.Drawing.Size(660, 40)
        $dlg.Controls.Add($lblInfo)

        $lblWarn = New-Object System.Windows.Forms.Label
        $lblWarn.Text = 'WARNING: Deleting wrong registry keys can cause system issues. Review carefully!'
        $lblWarn.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $lblWarn.ForeColor = [System.Drawing.Color]::FromArgb(255, 180, 60)
        $lblWarn.Location = New-Object System.Drawing.Point(15, 50)
        $lblWarn.Size = New-Object System.Drawing.Size(660, 20)
        $dlg.Controls.Add($lblWarn)

        $clb = New-Object System.Windows.Forms.CheckedListBox
        $clb.Location = New-Object System.Drawing.Point(15, 78)
        $clb.Size = New-Object System.Drawing.Size(655, 330)
        $clb.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $clb.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $clb.Font = New-Object System.Drawing.Font('Consolas', 9)
        $clb.BorderStyle = 'None'
        $clb.CheckOnClick = $true

        foreach ($r in $leftoverReg) {
            [void]$clb.Items.Add("[REG] $r", $true)
        }
        foreach ($f in $leftoverFiles) {
            [void]$clb.Items.Add("[DIR] $f", $true)
        }
        $dlg.Controls.Add($clb)

        $btnSelectAll = New-Object System.Windows.Forms.Button
        $btnSelectAll.Text = 'Select All'
        $btnSelectAll.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnSelectAll.ForeColor = [System.Drawing.Color]::White
        $btnSelectAll.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
        $btnSelectAll.FlatStyle = 'Flat'; $btnSelectAll.FlatAppearance.BorderSize = 0
        $btnSelectAll.Size = New-Object System.Drawing.Size(90, 30)
        $btnSelectAll.Location = New-Object System.Drawing.Point(15, 418)
        $btnSelectAll.Cursor = 'Hand'
        $btnSelectAll.Tag = $clb
        $btnSelectAll.Add_Click({
            $cb = $this.Tag
            for ($x = 0; $x -lt $cb.Items.Count; $x++) { $cb.SetItemChecked($x, $true) }
        })
        $dlg.Controls.Add($btnSelectAll)

        $btnDeselectAll = New-Object System.Windows.Forms.Button
        $btnDeselectAll.Text = 'Deselect All'
        $btnDeselectAll.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnDeselectAll.ForeColor = [System.Drawing.Color]::White
        $btnDeselectAll.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
        $btnDeselectAll.FlatStyle = 'Flat'; $btnDeselectAll.FlatAppearance.BorderSize = 0
        $btnDeselectAll.Size = New-Object System.Drawing.Size(100, 30)
        $btnDeselectAll.Location = New-Object System.Drawing.Point(115, 418)
        $btnDeselectAll.Cursor = 'Hand'
        $btnDeselectAll.Tag = $clb
        $btnDeselectAll.Add_Click({
            $cb = $this.Tag
            for ($x = 0; $x -lt $cb.Items.Count; $x++) { $cb.SetItemChecked($x, $false) }
        })
        $dlg.Controls.Add($btnDeselectAll)

        $btnDelete = New-Object System.Windows.Forms.Button
        $btnDelete.Text = 'Delete Selected'
        $btnDelete.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
        $btnDelete.ForeColor = [System.Drawing.Color]::White
        $btnDelete.BackColor = [System.Drawing.Color]::FromArgb(200, 60, 60)
        $btnDelete.FlatStyle = 'Flat'; $btnDelete.FlatAppearance.BorderSize = 0
        $btnDelete.Size = New-Object System.Drawing.Size(150, 30)
        $btnDelete.Location = New-Object System.Drawing.Point(390, 418)
        $btnDelete.Cursor = 'Hand'
        $btnDelete.Tag = $clb
        $btnDelete.Add_Click({
            $cb = $this.Tag
            $checkedItems = @()
            for ($x = 0; $x -lt $cb.Items.Count; $x++) {
                if ($cb.GetItemChecked($x)) { $checkedItems += $cb.Items[$x] }
            }
            if ($checkedItems.Count -eq 0) {
                [System.Windows.Forms.MessageBox]::Show('No items selected.', 'Deep Clean', 'OK', 'Warning')
                return
            }
            if ([System.Windows.Forms.MessageBox]::Show(
                "Are you sure you want to delete $($checkedItems.Count) selected items?`nThis action cannot be undone!",
                'Confirm Deletion', 'YesNo', 'Warning') -ne 'Yes') { return }

            $deleted = 0; $failed = 0
            foreach ($item in $checkedItems) {
                try {
                    if ($item -match '^\[REG\] VALUE: (.+)\\([^\\]+)$') {
                        $regKeyPath = $Matches[1]
                        $regValueName = $Matches[2]
                        Remove-ItemProperty -Path $regKeyPath -Name $regValueName -Force -ErrorAction Stop
                        $deleted++
                    } elseif ($item -match '^\[REG\] (.+)$') {
                        $regPath = $Matches[1]
                        Remove-Item -Path $regPath -Recurse -Force -ErrorAction Stop
                        $deleted++
                    } elseif ($item -match '^\[DIR\] (.+)$') {
                        $dirPath = $Matches[1]
                        Remove-Item -Path $dirPath -Recurse -Force -ErrorAction Stop
                        $deleted++
                    }
                } catch {
                    $failed++
                }
            }
            [System.Windows.Forms.MessageBox]::Show(
                "Deep clean complete.`nDeleted: $deleted`nFailed: $failed",
                'Deep Clean Results', 'OK', 'Information')
            $cb.FindForm().Close()
        })
        $dlg.Controls.Add($btnDelete)

        $btnCancel = New-Object System.Windows.Forms.Button
        $btnCancel.Text = 'Cancel'
        $btnCancel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCancel.ForeColor = [System.Drawing.Color]::White
        $btnCancel.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
        $btnCancel.FlatStyle = 'Flat'; $btnCancel.FlatAppearance.BorderSize = 0
        $btnCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancel.Location = New-Object System.Drawing.Point(550, 418)
        $btnCancel.Cursor = 'Hand'
        $btnCancel.Add_Click({ $this.FindForm().Close() })
        $dlg.Controls.Add($btnCancel)

        [void]$dlg.ShowDialog()
        $dlg.Dispose()
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:ISRefresh $script:ISTxtSearch.Text.Trim() })
    $script:ISTxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:ISRefresh $script:ISTxtSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })

    # Normal Uninstall
    $btnUninstall.Add_Click({
        $app = & $script:ISGetSelected
        if (-not $app) {
            [System.Windows.Forms.MessageBox]::Show('Select a program to uninstall.', 'Required', 'OK', 'Warning')
            return
        }
        $result = & $script:ISDoUninstall $app
        if ($result) {
            Start-Sleep -Milliseconds 1000
            & $script:ISRefresh $script:ISTxtSearch.Text.Trim()
        }
    })

    # Uninstall + Deep Clean
    $btnDeepClean.Add_Click({
        $app = & $script:ISGetSelected
        if (-not $app) {
            [System.Windows.Forms.MessageBox]::Show('Select a program to uninstall and deep clean.', 'Required', 'OK', 'Warning')
            return
        }
        $result = & $script:ISDoUninstall $app
        if ($result) {
            Start-Sleep -Milliseconds 1500
            & $script:ISDeepClean $app
            & $script:ISRefresh $script:ISTxtSearch.Text.Trim()
        }
    })

    # Export CSV
    $btnExport.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = 'Export Installed Software'
        $sfd.Filter = 'CSV files (*.csv)|*.csv|All files (*.*)|*.*'
        $sfd.FileName = "InstalledSoftware_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        $sfd.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
        if ($sfd.ShowDialog() -eq 'OK') {
            $exportData = @()
            foreach ($row in $script:ISDgv.Rows) {
                if ($row.IsNewRow) { continue }
                $exportData += [PSCustomObject]@{
                    Name        = $row.Cells['Name'].Value
                    Version     = $row.Cells['Version'].Value
                    Publisher   = $row.Cells['Publisher'].Value
                    InstallDate = $row.Cells['InstallDate'].Value
                    Size        = $row.Cells['Size'].Value
                }
            }
            $exportData | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8
            [System.Windows.Forms.MessageBox]::Show(
                "Exported $($exportData.Count) entries to:`n$($sfd.FileName)",
                'Export Complete', 'OK', 'Information')
        }
    })

    # Initial load
    & $script:ISRefresh ''

    return $panel
}
