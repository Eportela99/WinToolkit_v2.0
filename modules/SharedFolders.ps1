#=======================================================
#  WinToolkit v2.0 - Shared Folders Module
#=======================================================

function New-SharedFoldersPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:SFOnBack = $OnBack

    # Check if SmbShare module is available
    $script:SFHasSmbModule = $false
    try { Get-Command Get-SmbShare -ErrorAction Stop | Out-Null; $script:SFHasSmbModule = $true } catch { }

    # Helper to style DataGridViews consistently
    $script:SFStyleDgv = {
        param($dgv)
        $dgv.ReadOnly = $true; $dgv.AllowUserToAddRows = $false
        $dgv.AllowUserToDeleteRows = $false; $dgv.SelectionMode = 'FullRowSelect'
        $dgv.MultiSelect = $false
        $dgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $dgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $dgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $dgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
        $dgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
        $dgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
        $dgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
        $dgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $dgv.EnableHeadersVisualStyles = $false; $dgv.RowHeadersVisible = $false
        $dgv.AutoSizeColumnsMode = 'Fill'; $dgv.BorderStyle = 'None'
    }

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
    $btnBack.Add_Click({ & $script:SFOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Shared Folders'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(100, 140, 180)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Left Toolbar ====================
    $bFont = New-Object System.Drawing.Font('Segoe UI', 9)

    $pnlToolbar = New-Object System.Windows.Forms.Panel
    $pnlToolbar.Location = New-Object System.Drawing.Point(0, 50)
    $pnlToolbar.Size = New-Object System.Drawing.Size(680, 40)
    $pnlToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = $bFont
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $btnRefresh.Location = New-Object System.Drawing.Point(10, 7); $btnRefresh.Size = New-Object System.Drawing.Size(65, 26)
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnShareFolder = New-Object System.Windows.Forms.Button
    $btnShareFolder.Text = 'Share Folder'; $btnShareFolder.Font = $bFont
    $btnShareFolder.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnShareFolder.ForeColor = [System.Drawing.Color]::White
    $btnShareFolder.FlatStyle = 'Flat'; $btnShareFolder.FlatAppearance.BorderSize = 0
    $btnShareFolder.Location = New-Object System.Drawing.Point(80, 7); $btnShareFolder.Size = New-Object System.Drawing.Size(90, 26)
    $pnlToolbar.Controls.Add($btnShareFolder)

    $btnUnshare = New-Object System.Windows.Forms.Button
    $btnUnshare.Text = 'Unshare'; $btnUnshare.Font = $bFont
    $btnUnshare.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnUnshare.ForeColor = [System.Drawing.Color]::White
    $btnUnshare.FlatStyle = 'Flat'; $btnUnshare.FlatAppearance.BorderSize = 0
    $btnUnshare.Location = New-Object System.Drawing.Point(175, 7); $btnUnshare.Size = New-Object System.Drawing.Size(65, 26)
    $pnlToolbar.Controls.Add($btnUnshare)

    $btnOpenMMC = New-Object System.Windows.Forms.Button
    $btnOpenMMC.Text = 'fsmgmt.msc'; $btnOpenMMC.Font = $bFont
    $btnOpenMMC.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnOpenMMC.ForeColor = [System.Drawing.Color]::White
    $btnOpenMMC.FlatStyle = 'Flat'; $btnOpenMMC.FlatAppearance.BorderSize = 0
    $btnOpenMMC.Location = New-Object System.Drawing.Point(245, 7); $btnOpenMMC.Size = New-Object System.Drawing.Size(85, 26)
    $pnlToolbar.Controls.Add($btnOpenMMC)

    $btnOpenExplorer = New-Object System.Windows.Forms.Button
    $btnOpenExplorer.Text = 'Open Folder'; $btnOpenExplorer.Font = $bFont
    $btnOpenExplorer.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnOpenExplorer.ForeColor = [System.Drawing.Color]::White
    $btnOpenExplorer.FlatStyle = 'Flat'; $btnOpenExplorer.FlatAppearance.BorderSize = 0
    $btnOpenExplorer.Location = New-Object System.Drawing.Point(335, 7); $btnOpenExplorer.Size = New-Object System.Drawing.Size(82, 26)
    $pnlToolbar.Controls.Add($btnOpenExplorer)

    $btnCopyUNC = New-Object System.Windows.Forms.Button
    $btnCopyUNC.Text = 'Copy UNC'; $btnCopyUNC.Font = $bFont
    $btnCopyUNC.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnCopyUNC.ForeColor = [System.Drawing.Color]::White
    $btnCopyUNC.FlatStyle = 'Flat'; $btnCopyUNC.FlatAppearance.BorderSize = 0
    $btnCopyUNC.Location = New-Object System.Drawing.Point(422, 7); $btnCopyUNC.Size = New-Object System.Drawing.Size(75, 26)
    $pnlToolbar.Controls.Add($btnCopyUNC)

    $script:SFLblCount = New-Object System.Windows.Forms.Label
    $script:SFLblCount.Text = ''; $script:SFLblCount.Font = $bFont
    $script:SFLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:SFLblCount.Location = New-Object System.Drawing.Point(505, 10); $script:SFLblCount.AutoSize = $true
    $pnlToolbar.Controls.Add($script:SFLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== Right Toolbar ====================
    $pnlToolbar2 = New-Object System.Windows.Forms.Panel
    $pnlToolbar2.Location = New-Object System.Drawing.Point(680, 50)
    $pnlToolbar2.Size = New-Object System.Drawing.Size(504, 40)
    $pnlToolbar2.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $btnTestAccess = New-Object System.Windows.Forms.Button
    $btnTestAccess.Text = 'Test Access'; $btnTestAccess.Font = $bFont
    $btnTestAccess.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnTestAccess.ForeColor = [System.Drawing.Color]::White
    $btnTestAccess.FlatStyle = 'Flat'; $btnTestAccess.FlatAppearance.BorderSize = 0
    $btnTestAccess.Location = New-Object System.Drawing.Point(10, 7); $btnTestAccess.Size = New-Object System.Drawing.Size(85, 26)
    $pnlToolbar2.Controls.Add($btnTestAccess)

    $btnExportCSV = New-Object System.Windows.Forms.Button
    $btnExportCSV.Text = 'Export CSV'; $btnExportCSV.Font = $bFont
    $btnExportCSV.Location = New-Object System.Drawing.Point(100, 7); $btnExportCSV.Size = New-Object System.Drawing.Size(80, 26)
    $pnlToolbar2.Controls.Add($btnExportCSV)

    $panel.Controls.Add($pnlToolbar2)

    # ==================== Shares DataGridView ====================
    $script:SFDgvShares = New-Object System.Windows.Forms.DataGridView
    $script:SFDgvShares.Location = New-Object System.Drawing.Point(0, 90)
    $script:SFDgvShares.Size = New-Object System.Drawing.Size(680, 671)
    & $script:SFStyleDgv $script:SFDgvShares
    @('ShareName','FolderPath','Description') | ForEach-Object { $script:SFDgvShares.Columns.Add($_, $_) | Out-Null }
    $script:SFDgvShares.Columns['ShareName'].Width = 150
    $script:SFDgvShares.Columns['FolderPath'].Width = 300
    $panel.Controls.Add($script:SFDgvShares)

    # ==================== Share Permissions ====================
    $script:SFGrpPerms = New-Object System.Windows.Forms.GroupBox
    $script:SFGrpPerms.Text = ' Share Permissions (Select a share) '
    $script:SFGrpPerms.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $script:SFGrpPerms.ForeColor = [System.Drawing.Color]::FromArgb(100, 140, 180)
    $script:SFGrpPerms.Location = New-Object System.Drawing.Point(690, 90)
    $script:SFGrpPerms.Size = New-Object System.Drawing.Size(484, 340)
    $panel.Controls.Add($script:SFGrpPerms)

    $script:SFDgvPerms = New-Object System.Windows.Forms.DataGridView
    $script:SFDgvPerms.Location = New-Object System.Drawing.Point(10, 25)
    $script:SFDgvPerms.Size = New-Object System.Drawing.Size(464, 240)
    & $script:SFStyleDgv $script:SFDgvPerms
    @('Account','AccessRight','Type') | ForEach-Object { $script:SFDgvPerms.Columns.Add($_, $_) | Out-Null }
    $script:SFDgvPerms.Columns['Account'].Width = 200
    $script:SFDgvPerms.Columns['AccessRight'].Width = 120
    $script:SFGrpPerms.Controls.Add($script:SFDgvPerms)

    $pbFont = New-Object System.Drawing.Font('Segoe UI', 8)

    $btnGrantAccess = New-Object System.Windows.Forms.Button
    $btnGrantAccess.Text = 'Grant Access'; $btnGrantAccess.Font = $pbFont
    $btnGrantAccess.Location = New-Object System.Drawing.Point(10, 275); $btnGrantAccess.Size = New-Object System.Drawing.Size(95, 28)
    $script:SFGrpPerms.Controls.Add($btnGrantAccess)

    $btnRevokeAccess = New-Object System.Windows.Forms.Button
    $btnRevokeAccess.Text = 'Revoke Access'; $btnRevokeAccess.Font = $pbFont
    $btnRevokeAccess.Location = New-Object System.Drawing.Point(110, 275); $btnRevokeAccess.Size = New-Object System.Drawing.Size(100, 28)
    $script:SFGrpPerms.Controls.Add($btnRevokeAccess)

    # ==================== Connected Sessions ====================
    $script:SFGrpSessions = New-Object System.Windows.Forms.GroupBox
    $script:SFGrpSessions.Text = ' Connected Sessions '
    $script:SFGrpSessions.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $script:SFGrpSessions.ForeColor = [System.Drawing.Color]::FromArgb(100, 140, 180)
    $script:SFGrpSessions.Location = New-Object System.Drawing.Point(690, 435)
    $script:SFGrpSessions.Size = New-Object System.Drawing.Size(484, 326)
    $panel.Controls.Add($script:SFGrpSessions)

    $script:SFDgvSessions = New-Object System.Windows.Forms.DataGridView
    $script:SFDgvSessions.Location = New-Object System.Drawing.Point(10, 25)
    $script:SFDgvSessions.Size = New-Object System.Drawing.Size(464, 245)
    & $script:SFStyleDgv $script:SFDgvSessions
    @('ClientComputerName','ClientUserName','NumOpens') | ForEach-Object { $script:SFDgvSessions.Columns.Add($_, $_) | Out-Null }
    $script:SFDgvSessions.Columns['ClientComputerName'].Width = 180
    $script:SFDgvSessions.Columns['NumOpens'].Width = 80
    $script:SFGrpSessions.Controls.Add($script:SFDgvSessions)

    $btnOpenFiles = New-Object System.Windows.Forms.Button
    $btnOpenFiles.Text = 'Open Files'; $btnOpenFiles.Font = $pbFont
    $btnOpenFiles.Location = New-Object System.Drawing.Point(10, 280); $btnOpenFiles.Size = New-Object System.Drawing.Size(80, 28)
    $script:SFGrpSessions.Controls.Add($btnOpenFiles)

    $btnRefreshSessions = New-Object System.Windows.Forms.Button
    $btnRefreshSessions.Text = 'Refresh Sessions'; $btnRefreshSessions.Font = $pbFont
    $btnRefreshSessions.Location = New-Object System.Drawing.Point(95, 280); $btnRefreshSessions.Size = New-Object System.Drawing.Size(110, 28)
    $script:SFGrpSessions.Controls.Add($btnRefreshSessions)

    # ==================== Refresh Shares Logic ====================
    $script:SFRefreshShares = {
        $script:SFDgvShares.Rows.Clear()
        $script:SFDgvPerms.Rows.Clear()
        $script:SFGrpPerms.Text = ' Share Permissions (Select a share) '
        try {
            $shares = $null
            if ($script:SFHasSmbModule) {
                try { $shares = Get-SmbShare -ErrorAction Stop | Where-Object { -not $_.Name.EndsWith('$') } | Sort-Object Name } catch { }
            }
            if ($shares) {
                foreach ($s in $shares) {
                    $script:SFDgvShares.Rows.Add($s.Name, $s.Path, $s.Description) | Out-Null
                }
                $script:SFLblCount.Text = "$($shares.Count) shares"
            } else {
                # Fallback: WMI Win32_Share
                $wmiShares = Get-CimInstance Win32_Share -ErrorAction Stop | Where-Object { $_.Type -eq 0 } | Sort-Object Name
                foreach ($s in $wmiShares) {
                    $script:SFDgvShares.Rows.Add($s.Name, $s.Path, $s.Description) | Out-Null
                }
                $script:SFLblCount.Text = "$($wmiShares.Count) shares"
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error loading shares: $_`n`nEnsure the Server service is running and you have admin rights.", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Refresh Permissions Logic ====================
    $script:SFRefreshPerms = {
        $script:SFDgvPerms.Rows.Clear()
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) { return }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value
        if (-not $shareName) { return }
        $script:SFGrpPerms.Text = " Share Permissions ($shareName) "
        try {
            $loaded = $false
            if ($script:SFHasSmbModule) {
                try {
                    $acl = Get-SmbShareAccess -Name $shareName -ErrorAction Stop
                    foreach ($ace in $acl) {
                        $ri = $script:SFDgvPerms.Rows.Add($ace.AccountName, $ace.AccessRight, $ace.AccessControlType)
                        if ($ace.AccessControlType -eq 'Deny') {
                            $script:SFDgvPerms.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(220, 80, 80)
                        } elseif ($ace.AccessRight -eq 'Full') {
                            $script:SFDgvPerms.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                        }
                    }
                    $loaded = $true
                } catch { }
            }
            if (-not $loaded) {
                # Fallback: parse net share output for permissions
                $netOutput = net share $shareName 2>&1 | Out-String
                if ($netOutput -match 'Permission\s+([\s\S]*?)(?:The command|$)') {
                    $permBlock = $matches[1].Trim()
                    $lines = $permBlock -split "`n"
                    foreach ($line in $lines) {
                        $trimmed = $line.Trim()
                        if ($trimmed -and $trimmed -match '^(.+),\s*(READ|CHANGE|FULL)$') {
                            $account = $matches[1].Trim()
                            $right = $matches[2].Trim()
                            $ri = $script:SFDgvPerms.Rows.Add($account, $right, 'Allow')
                            if ($right -eq 'FULL') {
                                $script:SFDgvPerms.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                            }
                        }
                    }
                }
            }
        } catch { }
    }

    # ==================== Refresh Sessions Logic ====================
    $script:SFRefreshSessions = {
        $script:SFDgvSessions.Rows.Clear()
        try {
            $loaded = $false
            if ($script:SFHasSmbModule) {
                try {
                    $sessions = Get-SmbSession -ErrorAction Stop
                    foreach ($s in $sessions) {
                        $script:SFDgvSessions.Rows.Add($s.ClientComputerName, $s.ClientUserName, $s.NumOpens) | Out-Null
                    }
                    $loaded = $true
                } catch { }
            }
            if (-not $loaded) {
                # Fallback: parse net session
                $netOutput = net session 2>&1 | Out-String
                $lines = $netOutput -split "`n"
                $headerPassed = $false
                foreach ($line in $lines) {
                    $trimmed = $line.Trim()
                    if ($trimmed -match '^-+') { $headerPassed = $true; continue }
                    if ($headerPassed -and $trimmed -match '^\\\\(\S+)\s+(\S+)') {
                        $computer = $matches[1]; $user = $matches[2]
                        $script:SFDgvSessions.Rows.Add($computer, $user, 'N/A') | Out-Null
                    }
                }
            }
        } catch { }
    }

    # ==================== Event Handlers ====================

    $btnRefresh.Add_Click({
        & $script:SFRefreshShares
        & $script:SFRefreshSessions
    })

    $script:SFDgvShares.Add_SelectionChanged({ & $script:SFRefreshPerms })

    # Share Folder
    $btnShareFolder.Add_Click({
        $fbd = New-Object System.Windows.Forms.FolderBrowserDialog
        $fbd.Description = 'Select the folder to share'
        $fbd.ShowNewFolderButton = $true
        if ($fbd.ShowDialog() -ne 'OK') { return }
        $folderPath = $fbd.SelectedPath
        $folderName = [System.IO.Path]::GetFileName($folderPath)

        $dlg = New-Object System.Windows.Forms.Form
        $dlg.Text = 'Share Folder'; $dlg.Size = New-Object System.Drawing.Size(400, 220)
        $dlg.StartPosition = 'CenterParent'; $dlg.FormBorderStyle = 'FixedDialog'
        $dlg.MaximizeBox = $false; $dlg.MinimizeBox = $false

        $dFont = New-Object System.Drawing.Font('Segoe UI', 9)

        $lbl1 = New-Object System.Windows.Forms.Label
        $lbl1.Text = 'Folder:'; $lbl1.Font = $dFont
        $lbl1.Location = New-Object System.Drawing.Point(15, 15); $lbl1.AutoSize = $true
        $dlg.Controls.Add($lbl1)

        $lblPath = New-Object System.Windows.Forms.Label
        $lblPath.Text = $folderPath; $lblPath.Font = $dFont
        $lblPath.Location = New-Object System.Drawing.Point(80, 15); $lblPath.AutoSize = $true
        $lblPath.MaximumSize = New-Object System.Drawing.Size(290, 0)
        $dlg.Controls.Add($lblPath)

        $lbl2 = New-Object System.Windows.Forms.Label
        $lbl2.Text = 'Share Name:'; $lbl2.Font = $dFont
        $lbl2.Location = New-Object System.Drawing.Point(15, 50); $lbl2.AutoSize = $true
        $dlg.Controls.Add($lbl2)

        $txtShareName = New-Object System.Windows.Forms.TextBox
        $txtShareName.Text = $folderName; $txtShareName.Font = $dFont
        $txtShareName.Location = New-Object System.Drawing.Point(100, 48); $txtShareName.Size = New-Object System.Drawing.Size(260, 22)
        $dlg.Controls.Add($txtShareName)

        $lbl3 = New-Object System.Windows.Forms.Label
        $lbl3.Text = 'Description:'; $lbl3.Font = $dFont
        $lbl3.Location = New-Object System.Drawing.Point(15, 85); $lbl3.AutoSize = $true
        $dlg.Controls.Add($lbl3)

        $txtDesc = New-Object System.Windows.Forms.TextBox
        $txtDesc.Font = $dFont
        $txtDesc.Location = New-Object System.Drawing.Point(100, 83); $txtDesc.Size = New-Object System.Drawing.Size(260, 22)
        $dlg.Controls.Add($txtDesc)

        $btnOK = New-Object System.Windows.Forms.Button
        $btnOK.Text = 'Share'; $btnOK.Font = $dFont
        $btnOK.Location = New-Object System.Drawing.Point(190, 125); $btnOK.Size = New-Object System.Drawing.Size(80, 30)
        $btnOK.DialogResult = 'OK'
        $dlg.Controls.Add($btnOK)

        $btnCancel = New-Object System.Windows.Forms.Button
        $btnCancel.Text = 'Cancel'; $btnCancel.Font = $dFont
        $btnCancel.Location = New-Object System.Drawing.Point(280, 125); $btnCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancel.DialogResult = 'Cancel'
        $dlg.Controls.Add($btnCancel)

        $dlg.AcceptButton = $btnOK; $dlg.CancelButton = $btnCancel

        if ($dlg.ShowDialog() -ne 'OK') { $dlg.Dispose(); return }

        $newShareName = $txtShareName.Text.Trim()
        $newDesc = $txtDesc.Text.Trim()
        $dlg.Dispose()

        if ([string]::IsNullOrWhiteSpace($newShareName)) {
            [System.Windows.Forms.MessageBox]::Show('Share name cannot be empty.', 'Error', 'OK', 'Warning'); return
        }
        try {
            $cmd = "net share `"$newShareName=$folderPath`" /grant:Everyone,READ"
            if ($newDesc) { $cmd += " /remark:`"$newDesc`"" }
            $result = cmd /c $cmd 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("Folder '$folderPath' shared as '$newShareName'.", 'Done', 'OK', 'Information')
            & $script:SFRefreshShares
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error creating share: $_", 'Error', 'OK', 'Error')
        }
    })

    # Unshare
    $btnUnshare.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share to remove.', 'Required', 'OK', 'Warning'); return
        }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value
        $sharePath = $script:SFDgvShares.SelectedRows[0].Cells['FolderPath'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Stop sharing '$shareName'?`n`nPath: $sharePath`nThe folder will NOT be deleted.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $result = net share $shareName /delete /y 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("'$shareName' is no longer shared.", 'Done', 'OK', 'Information')
            & $script:SFRefreshShares
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Open fsmgmt.msc
    $btnOpenMMC.Add_Click({ Start-Process 'fsmgmt.msc' })

    # Open in Explorer
    $btnOpenExplorer.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share first.', 'Required', 'OK', 'Warning'); return
        }
        $folderPath = $script:SFDgvShares.SelectedRows[0].Cells['FolderPath'].Value
        if ([string]::IsNullOrWhiteSpace($folderPath)) {
            [System.Windows.Forms.MessageBox]::Show('This share has no local folder path.', 'Info', 'OK', 'Information'); return
        }
        if (-not (Test-Path $folderPath)) {
            [System.Windows.Forms.MessageBox]::Show("Folder not found: $folderPath", 'Error', 'OK', 'Warning'); return
        }
        Start-Process 'explorer.exe' -ArgumentList $folderPath
    })

    # Copy UNC Path
    $btnCopyUNC.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share first.', 'Required', 'OK', 'Warning'); return
        }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value
        $uncPath = "\\$env:COMPUTERNAME\$shareName"
        [System.Windows.Forms.Clipboard]::SetText($uncPath)
        [System.Windows.Forms.MessageBox]::Show("Copied to clipboard:`n$uncPath", 'Copied', 'OK', 'Information')
    })

    # Test Access
    $btnTestAccess.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share first.', 'Required', 'OK', 'Warning'); return
        }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value
        $folderPath = $script:SFDgvShares.SelectedRows[0].Cells['FolderPath'].Value
        $uncPath = "\\$env:COMPUTERNAME\$shareName"

        $results = "Share: $shareName`n"
        $results += "Local Path: $folderPath`n"
        $results += "UNC Path: $uncPath`n"
        $results += ("-" * 40) + "`n"

        if ([string]::IsNullOrWhiteSpace($folderPath)) {
            $results += "Local path: N/A`n"
        } elseif (Test-Path $folderPath) {
            $results += "Local path: ACCESSIBLE`n"
        } else {
            $results += "Local path: NOT FOUND`n"
        }
        try {
            if (Test-Path $uncPath -ErrorAction Stop) { $results += "UNC path: ACCESSIBLE`n" }
            else { $results += "UNC path: NOT ACCESSIBLE`n" }
        } catch { $results += "UNC path: ERROR - $_`n" }

        [System.Windows.Forms.MessageBox]::Show($results, 'Access Test', 'OK', 'Information')
    })

    # Export CSV
    $btnExportCSV.Add_Click({
        if ($script:SFDgvShares.Rows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No shares to export.', 'Info', 'OK', 'Information'); return
        }
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'CSV Files (*.csv)|*.csv|All Files (*.*)|*.*'
        $sfd.FileName = "SharedFolders_${env:COMPUTERNAME}_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        $sfd.Title = 'Export Shares to CSV'
        if ($sfd.ShowDialog() -ne 'OK') { return }
        try {
            $exportData = @()
            foreach ($row in $script:SFDgvShares.Rows) {
                $exportData += [PSCustomObject]@{
                    ShareName = $row.Cells['ShareName'].Value; FolderPath = $row.Cells['FolderPath'].Value
                    Description = $row.Cells['Description'].Value; UNCPath = "\\$env:COMPUTERNAME\$($row.Cells['ShareName'].Value)"
                }
            }
            $exportData | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8 -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Exported $($exportData.Count) shares to:`n$($sfd.FileName)", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Grant Access
    $btnGrantAccess.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share first.', 'Required', 'OK', 'Warning'); return
        }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value

        $dlg = New-Object System.Windows.Forms.Form
        $dlg.Text = "Grant Access - $shareName"; $dlg.Size = New-Object System.Drawing.Size(380, 200)
        $dlg.StartPosition = 'CenterParent'; $dlg.FormBorderStyle = 'FixedDialog'
        $dlg.MaximizeBox = $false; $dlg.MinimizeBox = $false

        $dFont = New-Object System.Drawing.Font('Segoe UI', 9)

        $lbl1 = New-Object System.Windows.Forms.Label
        $lbl1.Text = 'User/Group:'; $lbl1.Font = $dFont
        $lbl1.Location = New-Object System.Drawing.Point(15, 20); $lbl1.AutoSize = $true
        $dlg.Controls.Add($lbl1)

        $txtAccount = New-Object System.Windows.Forms.TextBox
        $txtAccount.Text = 'Everyone'; $txtAccount.Font = $dFont
        $txtAccount.Location = New-Object System.Drawing.Point(110, 18); $txtAccount.Size = New-Object System.Drawing.Size(235, 22)
        $dlg.Controls.Add($txtAccount)

        $lbl2 = New-Object System.Windows.Forms.Label
        $lbl2.Text = 'Permission:'; $lbl2.Font = $dFont
        $lbl2.Location = New-Object System.Drawing.Point(15, 55); $lbl2.AutoSize = $true
        $dlg.Controls.Add($lbl2)

        $cmbPerm = New-Object System.Windows.Forms.ComboBox
        $cmbPerm.Font = $dFont; $cmbPerm.DropDownStyle = 'DropDownList'
        $cmbPerm.Location = New-Object System.Drawing.Point(110, 53); $cmbPerm.Size = New-Object System.Drawing.Size(235, 22)
        @('Read','Change','Full') | ForEach-Object { $cmbPerm.Items.Add($_) | Out-Null }
        $cmbPerm.SelectedIndex = 0
        $dlg.Controls.Add($cmbPerm)

        $btnOK = New-Object System.Windows.Forms.Button
        $btnOK.Text = 'Grant'; $btnOK.Font = $dFont
        $btnOK.Location = New-Object System.Drawing.Point(170, 100); $btnOK.Size = New-Object System.Drawing.Size(80, 30)
        $btnOK.DialogResult = 'OK'
        $dlg.Controls.Add($btnOK)

        $btnCancel = New-Object System.Windows.Forms.Button
        $btnCancel.Text = 'Cancel'; $btnCancel.Font = $dFont
        $btnCancel.Location = New-Object System.Drawing.Point(260, 100); $btnCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancel.DialogResult = 'Cancel'
        $dlg.Controls.Add($btnCancel)

        $dlg.AcceptButton = $btnOK; $dlg.CancelButton = $btnCancel

        if ($dlg.ShowDialog() -ne 'OK') { $dlg.Dispose(); return }

        $accountName = $txtAccount.Text.Trim()
        $permLevel = $cmbPerm.SelectedItem
        $dlg.Dispose()

        if ([string]::IsNullOrWhiteSpace($accountName)) {
            [System.Windows.Forms.MessageBox]::Show('Account name cannot be empty.', 'Error', 'OK', 'Warning'); return
        }
        try {
            if ($script:SFHasSmbModule) {
                try {
                    Grant-SmbShareAccess -Name $shareName -AccountName $accountName -AccessRight $permLevel -Force -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("'$permLevel' access granted to '$accountName' on '$shareName'.", 'Done', 'OK', 'Information')
                    & $script:SFRefreshPerms
                    return
                } catch { }
            }
            # Fallback: net share with /grant
            $grantLevel = switch ($permLevel) { 'Read' { 'READ' }; 'Change' { 'CHANGE' }; 'Full' { 'FULL' }; default { 'READ' } }
            $result = net share "$shareName" /grant:"$accountName,$grantLevel" 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("'$permLevel' access granted to '$accountName' on '$shareName'.", 'Done', 'OK', 'Information')
            & $script:SFRefreshPerms
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Revoke Access
    $btnRevokeAccess.Add_Click({
        if ($script:SFDgvShares.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a share first.', 'Required', 'OK', 'Warning'); return
        }
        if ($script:SFDgvPerms.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a permission entry to revoke.', 'Required', 'OK', 'Warning'); return
        }
        $shareName = $script:SFDgvShares.SelectedRows[0].Cells['ShareName'].Value
        $accountName = $script:SFDgvPerms.SelectedRows[0].Cells['Account'].Value

        if ($accountName -eq 'CREATOR OWNER' -or $accountName -eq 'NT AUTHORITY\SYSTEM') {
            [System.Windows.Forms.MessageBox]::Show("Cannot revoke access for '$accountName'.", 'Protected', 'OK', 'Warning'); return
        }
        if ([System.Windows.Forms.MessageBox]::Show("Revoke access for '$accountName' on '$shareName'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            if ($script:SFHasSmbModule) {
                try {
                    Revoke-SmbShareAccess -Name $shareName -AccountName $accountName -Force -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("Access revoked for '$accountName'.", 'Done', 'OK', 'Information')
                    & $script:SFRefreshPerms
                    return
                } catch { }
            }
            # Fallback: net share /delete then re-add without the user (manual approach)
            $result = net share "$shareName" /delete:"$accountName" 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw "Could not revoke via net share. Use fsmgmt.msc for manual removal.`n$result" }
            [System.Windows.Forms.MessageBox]::Show("Access revoked for '$accountName'.", 'Done', 'OK', 'Information')
            & $script:SFRefreshPerms
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Refresh Sessions
    $btnRefreshSessions.Add_Click({ & $script:SFRefreshSessions })

    # Open Files
    $btnOpenFiles.Add_Click({
        $dlg = New-Object System.Windows.Forms.Form
        $dlg.Text = 'Open Files on Shares'; $dlg.Size = New-Object System.Drawing.Size(700, 450)
        $dlg.StartPosition = 'CenterParent'; $dlg.FormBorderStyle = 'Sizable'
        $dlg.MinimumSize = New-Object System.Drawing.Size(500, 300)

        $dFont = New-Object System.Drawing.Font('Segoe UI', 9)

        $dgvFiles = New-Object System.Windows.Forms.DataGridView
        $dgvFiles.Location = New-Object System.Drawing.Point(10, 10)
        $dgvFiles.Size = New-Object System.Drawing.Size(664, 350)
        $dgvFiles.Anchor = 'Top,Left,Right,Bottom'
        & $script:SFStyleDgv $dgvFiles
        @('FileId','Path','ClientComputerName','ClientUserName') | ForEach-Object { $dgvFiles.Columns.Add($_, $_) | Out-Null }
        $dgvFiles.Columns['FileId'].Width = 70
        $dgvFiles.Columns['ClientComputerName'].Width = 140
        $dgvFiles.Columns['ClientUserName'].Width = 140

        $loaded = $false
        if ($script:SFHasSmbModule) {
            try {
                $openFiles = Get-SmbOpenFile -ErrorAction Stop
                foreach ($f in $openFiles) {
                    $dgvFiles.Rows.Add($f.FileId, $f.Path, $f.ClientComputerName, $f.ClientUserName) | Out-Null
                }
                $loaded = $true
            } catch { }
        }
        if (-not $loaded) {
            # Fallback: net file
            try {
                $netOutput = net file 2>&1 | Out-String
                $lines = $netOutput -split "`n"
                $headerPassed = $false
                foreach ($line in $lines) {
                    $trimmed = $line.Trim()
                    if ($trimmed -match '^-+') { $headerPassed = $true; continue }
                    if ($headerPassed -and $trimmed -match '^(\d+)\s+(.+?)\s+(\S+)$') {
                        $dgvFiles.Rows.Add($matches[1], $matches[2].Trim(), '', $matches[3]) | Out-Null
                    }
                }
            } catch { }
        }

        $dlg.Controls.Add($dgvFiles)

        $script:SFDlgOpenFiles = $dgvFiles

        $btnCloseFile = New-Object System.Windows.Forms.Button
        $btnCloseFile.Text = 'Force Close Selected'; $btnCloseFile.Font = $dFont
        $btnCloseFile.Location = New-Object System.Drawing.Point(10, 370)
        $btnCloseFile.Size = New-Object System.Drawing.Size(140, 30)
        $btnCloseFile.Anchor = 'Bottom,Left'
        $btnCloseFile.Add_Click({
            if ($script:SFDlgOpenFiles.SelectedRows.Count -eq 0) {
                [System.Windows.Forms.MessageBox]::Show('Select a file to close.', 'Required', 'OK', 'Warning'); return
            }
            $fileId = $script:SFDlgOpenFiles.SelectedRows[0].Cells['FileId'].Value
            $filePath = $script:SFDlgOpenFiles.SelectedRows[0].Cells['Path'].Value
            if ([System.Windows.Forms.MessageBox]::Show("Force close file?`n`n$filePath`n`nWarning: May cause data loss.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
            try {
                if ($script:SFHasSmbModule) {
                    try {
                        Close-SmbOpenFile -FileId $fileId -Force -ErrorAction Stop
                        [System.Windows.Forms.MessageBox]::Show('File closed.', 'Done', 'OK', 'Information')
                        $script:SFDlgOpenFiles.Rows.RemoveAt($script:SFDlgOpenFiles.SelectedRows[0].Index)
                        return
                    } catch { }
                }
                # Fallback: net file /close
                $result = net file $fileId /close 2>&1 | Out-String
                if ($LASTEXITCODE -ne 0) { throw $result }
                [System.Windows.Forms.MessageBox]::Show('File closed.', 'Done', 'OK', 'Information')
                $script:SFDlgOpenFiles.Rows.RemoveAt($script:SFDlgOpenFiles.SelectedRows[0].Index)
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        })
        $dlg.Controls.Add($btnCloseFile)

        $btnCloseDlg = New-Object System.Windows.Forms.Button
        $btnCloseDlg.Text = 'Close'; $btnCloseDlg.Font = $dFont
        $btnCloseDlg.Location = New-Object System.Drawing.Point(590, 370)
        $btnCloseDlg.Size = New-Object System.Drawing.Size(80, 30)
        $btnCloseDlg.Anchor = 'Bottom,Right'
        $btnCloseDlg.DialogResult = 'Cancel'
        $dlg.Controls.Add($btnCloseDlg)
        $dlg.CancelButton = $btnCloseDlg

        $dlg.ShowDialog() | Out-Null
        $dlg.Dispose()
    })

    # ==================== Initial Load ====================
    & $script:SFRefreshShares
    & $script:SFRefreshSessions

    return $panel
}
