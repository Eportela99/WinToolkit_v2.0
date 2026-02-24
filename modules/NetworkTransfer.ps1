#=======================================================
#  WinToolkit v2.0 - Network Transfer Module
#=======================================================

function Resolve-TransferDest {
    param([string]$ComputerName, [string]$ShareName)
    $share = $ShareName.Trim().Trim('\').Trim('/')
    if ([string]::IsNullOrWhiteSpace($share)) { $share = '' }

    if ($share -ne '') {
        $sharePath = "\\$ComputerName\$share"
        if (Test-Path $sharePath -ErrorAction SilentlyContinue) {
            return @{ Path = $sharePath; UsedFallback = $false; Error = $null }
        }
    }

    $fallback = "\\$ComputerName\C`$\Transferred Files"
    try {
        if (-not (Test-Path $fallback -ErrorAction SilentlyContinue)) {
            New-Item -ItemType Directory -Path $fallback -Force | Out-Null
        }
        return @{ Path = $fallback; UsedFallback = $true; Error = $null }
    } catch {
        return @{ Path = $null; UsedFallback = $true; Error = $_.ToString() }
    }
}

function Show-TransferCredentialDialog {
    param([string]$ComputerName)
    $credForm = New-Object System.Windows.Forms.Form
    $credForm.Text = "Credentials for $ComputerName"
    $credForm.Size = New-Object System.Drawing.Size(380, 220)
    $credForm.StartPosition = 'CenterParent'
    $credForm.FormBorderStyle = 'FixedDialog'
    $credForm.MaximizeBox = $false
    $credForm.MinimizeBox = $false
    $credForm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblU = New-Object System.Windows.Forms.Label
    $lblU.Text = 'Username (DOMAIN\User or leave blank):'
    $lblU.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblU.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $lblU.Location = New-Object System.Drawing.Point(20, 15)
    $lblU.Size = New-Object System.Drawing.Size(320, 20)
    $credForm.Controls.Add($lblU)

    $txtUser = New-Object System.Windows.Forms.TextBox
    $txtUser.Location = New-Object System.Drawing.Point(20, 38)
    $txtUser.Size = New-Object System.Drawing.Size(320, 22)
    $credForm.Controls.Add($txtUser)

    $lblP = New-Object System.Windows.Forms.Label
    $lblP.Text = 'Password:'
    $lblP.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblP.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $lblP.Location = New-Object System.Drawing.Point(20, 70)
    $lblP.Size = New-Object System.Drawing.Size(320, 20)
    $credForm.Controls.Add($lblP)

    $txtPass = New-Object System.Windows.Forms.TextBox
    $txtPass.Location = New-Object System.Drawing.Point(20, 93)
    $txtPass.Size = New-Object System.Drawing.Size(320, 22)
    $txtPass.UseSystemPasswordChar = $true
    $credForm.Controls.Add($txtPass)

    $btnOK = New-Object System.Windows.Forms.Button
    $btnOK.Text = 'OK'
    $btnOK.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnOK.ForeColor = [System.Drawing.Color]::White
    $btnOK.BackColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
    $btnOK.FlatStyle = 'Flat'; $btnOK.FlatAppearance.BorderSize = 0
    $btnOK.Size = New-Object System.Drawing.Size(90, 30)
    $btnOK.Location = New-Object System.Drawing.Point(80, 135)
    $btnOK.DialogResult = 'OK'
    $credForm.Controls.Add($btnOK)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnCancel.ForeColor = [System.Drawing.Color]::White
    $btnCancel.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
    $btnCancel.FlatStyle = 'Flat'; $btnCancel.FlatAppearance.BorderSize = 0
    $btnCancel.Size = New-Object System.Drawing.Size(90, 30)
    $btnCancel.Location = New-Object System.Drawing.Point(190, 135)
    $btnCancel.DialogResult = 'Cancel'
    $credForm.Controls.Add($btnCancel)

    $credForm.AcceptButton = $btnOK
    $credForm.CancelButton = $btnCancel

    if ($credForm.ShowDialog() -eq 'OK') {
        return @{ Username = $txtUser.Text; Password = $txtPass.Text }
    }
    return $null
}

function New-NetworkTransferPanel {
    <#
    .SYNOPSIS
        Network file transfer to remote computers via SMB/admin shares.
        Add target computers, add files/folders, transfer with progress.
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:NTOnBack = $OnBack
    $script:NTCredentials = @{}
    $script:NTMappings = [System.Collections.ArrayList]::new()
    $script:NTCancelTransfer = $false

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
    $btnBack.Add_Click({ & $script:NTOnBack })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Network Transfer'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(50, 160, 130)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Target Computers Group ====================
    $grpComputers = New-Object System.Windows.Forms.GroupBox
    $grpComputers.Text = 'Target Computers'
    $grpComputers.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpComputers.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpComputers.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $grpComputers.Location = New-Object System.Drawing.Point(10, 58)
    $grpComputers.Size = New-Object System.Drawing.Size(570, 290)

    $script:NTDgvComputers = New-Object System.Windows.Forms.DataGridView
    $script:NTDgvComputers.Location = New-Object System.Drawing.Point(10, 22)
    $script:NTDgvComputers.Size = New-Object System.Drawing.Size(548, 195)
    $script:NTDgvComputers.AllowUserToAddRows = $false
    $script:NTDgvComputers.AllowUserToDeleteRows = $false
    $script:NTDgvComputers.ReadOnly = $true
    $script:NTDgvComputers.SelectionMode = 'FullRowSelect'
    $script:NTDgvComputers.MultiSelect = $false
    $script:NTDgvComputers.RowHeadersVisible = $false
    $script:NTDgvComputers.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:NTDgvComputers.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTDgvComputers.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTDgvComputers.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:NTDgvComputers.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:NTDgvComputers.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:NTDgvComputers.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:NTDgvComputers.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:NTDgvComputers.EnableHeadersVisualStyles = $false
    $script:NTDgvComputers.AutoSizeColumnsMode = 'Fill'
    $script:NTDgvComputers.BorderStyle = 'None'

    $null = $script:NTDgvComputers.Columns.Add('Computer', 'Computer / IP')
    $null = $script:NTDgvComputers.Columns.Add('Status', 'Status')
    $null = $script:NTDgvComputers.Columns.Add('Auth', 'Auth')
    $script:NTDgvComputers.Columns['Status'].Width = 90
    $script:NTDgvComputers.Columns['Auth'].Width = 55

    $colTestBtn = New-Object System.Windows.Forms.DataGridViewButtonColumn
    $colTestBtn.Name = 'TestBtn'
    $colTestBtn.HeaderText = 'Test'
    $colTestBtn.Width = 55
    $colTestBtn.Text = 'Test'
    $colTestBtn.UseColumnTextForButtonValue = $true
    $colTestBtn.AutoSizeMode = 'None'
    $null = $script:NTDgvComputers.Columns.Add($colTestBtn)

    $grpComputers.Controls.Add($script:NTDgvComputers)

    # Buttons row
    $btnNames = @('Add Computer', 'Auto-Detect', 'Remove', 'Test All')
    $btnX = 10
    foreach ($bName in $btnNames) {
        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $bName
        $btn.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
        $btn.ForeColor = [System.Drawing.Color]::White
        $btn.FlatStyle = 'Flat'
        $btn.FlatAppearance.BorderSize = 0
        $btn.Size = New-Object System.Drawing.Size(120, 28)
        $btn.Location = New-Object System.Drawing.Point($btnX, 225)
        $btn.Tag = $bName
        $grpComputers.Controls.Add($btn)
        $btnX += 130
    }

    $script:NTLblComputerCount = New-Object System.Windows.Forms.Label
    $script:NTLblComputerCount.Text = 'Computers: 0'
    $script:NTLblComputerCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:NTLblComputerCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:NTLblComputerCount.Location = New-Object System.Drawing.Point(10, 260)
    $script:NTLblComputerCount.Size = New-Object System.Drawing.Size(300, 20)
    $grpComputers.Controls.Add($script:NTLblComputerCount)

    $panel.Controls.Add($grpComputers)

    # ==================== File Mappings Group ====================
    $grpMappings = New-Object System.Windows.Forms.GroupBox
    $grpMappings.Text = 'File Mappings'
    $grpMappings.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpMappings.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpMappings.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $grpMappings.Location = New-Object System.Drawing.Point(590, 58)
    $grpMappings.Size = New-Object System.Drawing.Size(584, 290)

    $script:NTDgvMappings = New-Object System.Windows.Forms.DataGridView
    $script:NTDgvMappings.Location = New-Object System.Drawing.Point(10, 22)
    $script:NTDgvMappings.Size = New-Object System.Drawing.Size(562, 195)
    $script:NTDgvMappings.AllowUserToAddRows = $false
    $script:NTDgvMappings.AllowUserToDeleteRows = $false
    $script:NTDgvMappings.SelectionMode = 'FullRowSelect'
    $script:NTDgvMappings.MultiSelect = $false
    $script:NTDgvMappings.RowHeadersVisible = $false
    $script:NTDgvMappings.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:NTDgvMappings.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTDgvMappings.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTDgvMappings.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:NTDgvMappings.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:NTDgvMappings.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:NTDgvMappings.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:NTDgvMappings.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:NTDgvMappings.EnableHeadersVisualStyles = $false
    $script:NTDgvMappings.AutoSizeColumnsMode = 'Fill'
    $script:NTDgvMappings.BorderStyle = 'None'

    $null = $script:NTDgvMappings.Columns.Add('Type', 'Type')
    $null = $script:NTDgvMappings.Columns.Add('SourcePath', 'Source')
    $null = $script:NTDgvMappings.Columns.Add('DestPath', 'Dest')
    $null = $script:NTDgvMappings.Columns.Add('Size', 'Size')
    $script:NTDgvMappings.Columns['Type'].Width = 50
    $script:NTDgvMappings.Columns['Type'].ReadOnly = $true
    $script:NTDgvMappings.Columns['SourcePath'].ReadOnly = $true
    $script:NTDgvMappings.Columns['Size'].Width = 65
    $script:NTDgvMappings.Columns['Size'].ReadOnly = $true

    $grpMappings.Controls.Add($script:NTDgvMappings)

    $mapBtnNames = @('Add File', 'Add Folder', 'Remove', 'Clear All')
    $mapBtnX = 10
    foreach ($bName in $mapBtnNames) {
        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $bName
        $btn.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
        $btn.ForeColor = [System.Drawing.Color]::White
        $btn.FlatStyle = 'Flat'
        $btn.FlatAppearance.BorderSize = 0
        $btn.Size = New-Object System.Drawing.Size(120, 28)
        $btn.Location = New-Object System.Drawing.Point($mapBtnX, 225)
        $btn.Tag = $bName
        $grpMappings.Controls.Add($btn)
        $mapBtnX += 130
    }

    $script:NTLblMappingCount = New-Object System.Windows.Forms.Label
    $script:NTLblMappingCount.Text = 'Mappings: 0 | Edit Dest column (blank = C$\Transferred Files)'
    $script:NTLblMappingCount.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $script:NTLblMappingCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:NTLblMappingCount.Location = New-Object System.Drawing.Point(10, 260)
    $script:NTLblMappingCount.Size = New-Object System.Drawing.Size(560, 20)
    $grpMappings.Controls.Add($script:NTLblMappingCount)

    $panel.Controls.Add($grpMappings)

    # ==================== Transfer Execution Group ====================
    $grpExec = New-Object System.Windows.Forms.GroupBox
    $grpExec.Text = 'Transfer Execution'
    $grpExec.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpExec.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpExec.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $grpExec.Location = New-Object System.Drawing.Point(10, 355)
    $grpExec.Size = New-Object System.Drawing.Size(1164, 400)

    # Progress row
    $script:NTLblStatus = New-Object System.Windows.Forms.Label
    $script:NTLblStatus.Text = 'Status: Ready'
    $script:NTLblStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:NTLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTLblStatus.Location = New-Object System.Drawing.Point(10, 22)
    $script:NTLblStatus.Size = New-Object System.Drawing.Size(130, 20)
    $grpExec.Controls.Add($script:NTLblStatus)

    $script:NTPrgTransfer = New-Object System.Windows.Forms.ProgressBar
    $script:NTPrgTransfer.Location = New-Object System.Drawing.Point(145, 20)
    $script:NTPrgTransfer.Size = New-Object System.Drawing.Size(720, 22)
    $grpExec.Controls.Add($script:NTPrgTransfer)

    $script:NTLblPct = New-Object System.Windows.Forms.Label
    $script:NTLblPct.Text = '0%'
    $script:NTLblPct.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:NTLblPct.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTLblPct.Location = New-Object System.Drawing.Point(875, 22)
    $script:NTLblPct.Size = New-Object System.Drawing.Size(40, 20)
    $grpExec.Controls.Add($script:NTLblPct)

    $script:NTLblElapsed = New-Object System.Windows.Forms.Label
    $script:NTLblElapsed.Text = 'Elapsed: 00:00'
    $script:NTLblElapsed.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:NTLblElapsed.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTLblElapsed.Location = New-Object System.Drawing.Point(925, 22)
    $script:NTLblElapsed.Size = New-Object System.Drawing.Size(120, 20)
    $grpExec.Controls.Add($script:NTLblElapsed)

    $script:NTTransferStartTime = $null
    $script:NTTimer = New-Object System.Windows.Forms.Timer
    $script:NTTimer.Interval = 1000
    $script:NTTimer.Add_Tick({
        if ($script:NTTransferStartTime) {
            $elapsed = (Get-Date) - $script:NTTransferStartTime
            $script:NTLblElapsed.Text = 'Elapsed: ' + $elapsed.ToString('mm\:ss')
        }
    })

    # Action buttons
    $script:NTBtnStart = New-Object System.Windows.Forms.Button
    $script:NTBtnStart.Text = 'Start Transfer'
    $script:NTBtnStart.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:NTBtnStart.ForeColor = [System.Drawing.Color]::White
    $script:NTBtnStart.BackColor = [System.Drawing.Color]::FromArgb(50, 160, 80)
    $script:NTBtnStart.FlatStyle = 'Flat'; $script:NTBtnStart.FlatAppearance.BorderSize = 0
    $script:NTBtnStart.Size = New-Object System.Drawing.Size(120, 30)
    $script:NTBtnStart.Location = New-Object System.Drawing.Point(10, 50)
    $script:NTBtnStart.Cursor = 'Hand'
    $grpExec.Controls.Add($script:NTBtnStart)

    $script:NTBtnStop = New-Object System.Windows.Forms.Button
    $script:NTBtnStop.Text = 'Stop'
    $script:NTBtnStop.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:NTBtnStop.ForeColor = [System.Drawing.Color]::White
    $script:NTBtnStop.BackColor = [System.Drawing.Color]::FromArgb(200, 60, 60)
    $script:NTBtnStop.FlatStyle = 'Flat'; $script:NTBtnStop.FlatAppearance.BorderSize = 0
    $script:NTBtnStop.Size = New-Object System.Drawing.Size(100, 30)
    $script:NTBtnStop.Location = New-Object System.Drawing.Point(140, 50)
    $script:NTBtnStop.Cursor = 'Hand'
    $script:NTBtnStop.Enabled = $false
    $grpExec.Controls.Add($script:NTBtnStop)

    $btnClearLog = New-Object System.Windows.Forms.Button
    $btnClearLog.Text = 'Clear Log'
    $btnClearLog.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnClearLog.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnClearLog.ForeColor = [System.Drawing.Color]::White
    $btnClearLog.FlatStyle = 'Flat'
    $btnClearLog.FlatAppearance.BorderSize = 0
    $btnClearLog.Size = New-Object System.Drawing.Size(100, 30)
    $btnClearLog.Location = New-Object System.Drawing.Point(250, 50)
    $grpExec.Controls.Add($btnClearLog)

    $btnExportLog = New-Object System.Windows.Forms.Button
    $btnExportLog.Text = 'Export Log'
    $btnExportLog.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportLog.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnExportLog.ForeColor = [System.Drawing.Color]::White
    $btnExportLog.FlatStyle = 'Flat'
    $btnExportLog.FlatAppearance.BorderSize = 0
    $btnExportLog.Size = New-Object System.Drawing.Size(100, 30)
    $btnExportLog.Location = New-Object System.Drawing.Point(360, 50)
    $grpExec.Controls.Add($btnExportLog)

    # Transfer Log
    $script:NXLog = New-Object System.Windows.Forms.RichTextBox
    $script:NXLog.Location = New-Object System.Drawing.Point(10, 88)
    $script:NXLog.Size = New-Object System.Drawing.Size(1140, 300)
    $script:NXLog.BackColor = [System.Drawing.Color]::FromArgb(20, 20, 28)
    $script:NXLog.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NXLog.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:NXLog.ReadOnly = $true
    $script:NXLog.WordWrap = $false
    $script:NXLog.BorderStyle = 'None'
    $script:NXLog.ScrollBars = 'Both'
    $grpExec.Controls.Add($script:NXLog)

    $panel.Controls.Add($grpExec)

    # ==================== Log Writer ====================
    $script:NTWriteLog = {
        param([string]$Text, [bool]$IsHeader = $false, $Color = $null)
        if (-not $Color) { $Color = [System.Drawing.Color]::FromArgb(210, 215, 225) }
        if ($IsHeader) {
            $script:NXLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9, [System.Drawing.FontStyle]::Bold)
            $Color = [System.Drawing.Color]::FromArgb(80, 200, 255)
        } else {
            $script:NXLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9)
        }
        $script:NXLog.SelectionStart = $script:NXLog.TextLength
        $script:NXLog.SelectionLength = 0
        $script:NXLog.SelectionColor = $Color
        $timestamp = Get-Date -Format 'HH:mm:ss'
        $script:NXLog.AppendText("[$timestamp] $Text`r`n")
        $script:NXLog.ScrollToCaret()
    }

    # ==================== Test Connection ====================
    $script:NTTestConnection = {
        param([int]$RowIndex)
        $row = $script:NTDgvComputers.Rows[$RowIndex]
        $computer = $row.Cells['Computer'].Value
        if ([string]::IsNullOrWhiteSpace($computer)) { return }

        $row.Cells['Status'].Value = 'Testing...'
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        [System.Windows.Forms.Application]::DoEvents()

        $pingResult = Test-Connection -ComputerName $computer -Count 1 -Quiet -ErrorAction SilentlyContinue
        if (-not $pingResult) {
            $row.Cells['Status'].Value = 'Offline'
            $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(255, 100, 100)
            return
        }

        $netResult = net use "\\$computer\IPC`$" 2>&1
        $netExitCode = $LASTEXITCODE
        if ($netExitCode -eq 0) {
            $row.Cells['Status'].Value = 'Online'
            $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(80, 220, 120)
            $row.Cells['Auth'].Value = 'No'
            net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
            return
        }

        $cred = Show-TransferCredentialDialog -ComputerName $computer
        if ($null -eq $cred) {
            $row.Cells['Status'].Value = 'Auth Failed'
            $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(255, 200, 80)
            return
        }

        if (-not [string]::IsNullOrWhiteSpace($cred.Username)) {
            $authResult = net use "\\$computer\IPC`$" /user:$($cred.Username) $($cred.Password) 2>&1
            $authExitCode = $LASTEXITCODE
        } else {
            $authResult = net use "\\$computer\IPC`$" 2>&1
            $authExitCode = $LASTEXITCODE
        }

        if ($authExitCode -eq 0) {
            $row.Cells['Status'].Value = 'Online'
            $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(80, 220, 120)
            $row.Cells['Auth'].Value = 'Yes'
            $script:NTCredentials[$computer] = $cred
            net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
        } else {
            $row.Cells['Status'].Value = 'Auth Failed'
            $row.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(255, 200, 80)
        }
    }

    # ==================== Button Handlers (Target Computers) ====================
    foreach ($ctrl in $grpComputers.Controls) {
        if ($ctrl -isnot [System.Windows.Forms.Button]) { continue }
        $ctrl.Add_Click({
            switch ($this.Tag) {
                'Add Computer' {
                    $inputForm = New-Object System.Windows.Forms.Form
                    $inputForm.Text = 'Add Computer'
                    $inputForm.Size = New-Object System.Drawing.Size(350, 150)
                    $inputForm.StartPosition = 'CenterParent'
                    $inputForm.FormBorderStyle = 'FixedDialog'
                    $inputForm.MaximizeBox = $false; $inputForm.MinimizeBox = $false
                    $inputForm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

                    $lblInput = New-Object System.Windows.Forms.Label
                    $lblInput.Text = 'Computer name or IP address:'
                    $lblInput.Font = New-Object System.Drawing.Font('Segoe UI', 9)
                    $lblInput.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
                    $lblInput.Location = New-Object System.Drawing.Point(20, 15); $lblInput.Size = New-Object System.Drawing.Size(290, 20)
                    $inputForm.Controls.Add($lblInput)

                    $txtInput = New-Object System.Windows.Forms.TextBox
                    $txtInput.Location = New-Object System.Drawing.Point(20, 38); $txtInput.Size = New-Object System.Drawing.Size(290, 22)
                    $inputForm.Controls.Add($txtInput)

                    $btnOK = New-Object System.Windows.Forms.Button
                    $btnOK.Text = 'Add'; $btnOK.Location = New-Object System.Drawing.Point(80, 72); $btnOK.DialogResult = 'OK'
                    $inputForm.Controls.Add($btnOK)
                    $btnCan = New-Object System.Windows.Forms.Button
                    $btnCan.Text = 'Cancel'; $btnCan.Location = New-Object System.Drawing.Point(180, 72); $btnCan.DialogResult = 'Cancel'
                    $inputForm.Controls.Add($btnCan)
                    $inputForm.AcceptButton = $btnOK; $inputForm.CancelButton = $btnCan

                    if ($inputForm.ShowDialog() -eq 'OK' -and -not [string]::IsNullOrWhiteSpace($txtInput.Text)) {
                        $compName = $txtInput.Text.Trim()
                        $exists = $false
                        foreach ($r in $script:NTDgvComputers.Rows) {
                            if ($r.Cells['Computer'].Value -eq $compName) { $exists = $true; break }
                        }
                        if ($exists) {
                            [System.Windows.Forms.MessageBox]::Show("$compName already exists.", 'Duplicate', 'OK', 'Warning')
                        } else {
                            $idx = $script:NTDgvComputers.Rows.Add()
                            $script:NTDgvComputers.Rows[$idx].Cells['Computer'].Value = $compName
                            $script:NTDgvComputers.Rows[$idx].Cells['Status'].Value = 'Unknown'
                            $script:NTDgvComputers.Rows[$idx].Cells['Auth'].Value = 'No'
                            $script:NTLblComputerCount.Text = "Computers: $($script:NTDgvComputers.Rows.Count)"
                        }
                    }
                }
                'Auto-Detect' {
                    try {
                        $cmdkeyOutput = cmdkey /list 2>&1 | Out-String
                        $targets = [regex]::Matches($cmdkeyOutput, 'Target:\s*(?:TERMSRV/|Domain:target=)?([^\s\r\n]+)')
                        $added = 0
                        foreach ($match in $targets) {
                            $target = $match.Groups[1].Value.Trim()
                            if ($target -match '^[\d\.]+$' -or $target -match '^[a-zA-Z][\w\-\.]+$') {
                                $exists = $false
                                foreach ($r in $script:NTDgvComputers.Rows) {
                                    if ($r.Cells['Computer'].Value -eq $target) { $exists = $true; break }
                                }
                                if (-not $exists) {
                                    $idx = $script:NTDgvComputers.Rows.Add()
                                    $script:NTDgvComputers.Rows[$idx].Cells['Computer'].Value = $target
                                    $script:NTDgvComputers.Rows[$idx].Cells['Status'].Value = 'Unknown'
                                    $script:NTDgvComputers.Rows[$idx].Cells['Auth'].Value = 'No'
                                    $added++
                                }
                            }
                        }
                        $script:NTLblComputerCount.Text = "Computers: $($script:NTDgvComputers.Rows.Count)"
                        [System.Windows.Forms.MessageBox]::Show("Auto-detect complete. Added $added new computer(s).", 'Auto-Detect', 'OK', 'Information')
                    } catch {
                        [System.Windows.Forms.MessageBox]::Show("Error: $($_.Exception.Message)", 'Error', 'OK', 'Error')
                    }
                }
                'Remove' {
                    if ($script:NTDgvComputers.SelectedRows.Count -gt 0) {
                        $computer = $script:NTDgvComputers.SelectedRows[0].Cells['Computer'].Value
                        $script:NTDgvComputers.Rows.Remove($script:NTDgvComputers.SelectedRows[0])
                        if ($script:NTCredentials.ContainsKey($computer)) { $script:NTCredentials.Remove($computer) }
                        $script:NTLblComputerCount.Text = "Computers: $($script:NTDgvComputers.Rows.Count)"
                    }
                }
                'Test All' {
                    for ($i = 0; $i -lt $script:NTDgvComputers.Rows.Count; $i++) {
                        & $script:NTTestConnection $i
                        [System.Windows.Forms.Application]::DoEvents()
                    }
                }
            }
        })
    }

    # Test per-row button
    $script:NTDgvComputers.Add_CellContentClick({
        param($sender, $e)
        if ($e.ColumnIndex -eq $script:NTDgvComputers.Columns['TestBtn'].Index -and $e.RowIndex -ge 0) {
            & $script:NTTestConnection $e.RowIndex
        }
    })

    # ==================== Button Handlers (File Mappings) ====================
    foreach ($ctrl in $grpMappings.Controls) {
        if ($ctrl -isnot [System.Windows.Forms.Button]) { continue }
        $ctrl.Add_Click({
            switch ($this.Tag) {
                'Add File' {
                    $ofd = New-Object System.Windows.Forms.OpenFileDialog
                    $ofd.Multiselect = $true
                    $ofd.Title = 'Select files to transfer'
                    if ($ofd.ShowDialog() -eq 'OK') {
                        foreach ($file in $ofd.FileNames) {
                            $fi = New-Object System.IO.FileInfo($file)
                            $sizeStr = if ($fi.Length -ge 1GB) { '{0:N1} GB' -f ($fi.Length / 1GB) }
                                       elseif ($fi.Length -ge 1MB) { '{0:N1} MB' -f ($fi.Length / 1MB) }
                                       elseif ($fi.Length -ge 1KB) { '{0:N1} KB' -f ($fi.Length / 1KB) }
                                       else { "$($fi.Length) B" }
                            $idx = $script:NTDgvMappings.Rows.Add()
                            $script:NTDgvMappings.Rows[$idx].Cells['Type'].Value = 'File'
                            $script:NTDgvMappings.Rows[$idx].Cells['SourcePath'].Value = $file
                            $script:NTDgvMappings.Rows[$idx].Cells['DestPath'].Value = ''
                            $script:NTDgvMappings.Rows[$idx].Cells['Size'].Value = $sizeStr
                            [void]$script:NTMappings.Add(@{ Type = 'File'; Source = $file; Dest = ''; SizeBytes = $fi.Length })
                        }
                        $script:NTLblMappingCount.Text = "Mappings: $($script:NTDgvMappings.Rows.Count) | Edit Dest column (blank = C`$\Transferred Files)"
                    }
                }
                'Add Folder' {
                    $fbd = New-Object System.Windows.Forms.FolderBrowserDialog
                    $fbd.Description = 'Select folder to transfer'
                    if ($fbd.ShowDialog() -eq 'OK') {
                        $folder = $fbd.SelectedPath
                        $folderSize = (Get-ChildItem -Path $folder -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
                        if ($null -eq $folderSize) { $folderSize = 0 }
                        $sizeStr = if ($folderSize -ge 1GB) { '{0:N1} GB' -f ($folderSize / 1GB) }
                                   elseif ($folderSize -ge 1MB) { '{0:N1} MB' -f ($folderSize / 1MB) }
                                   elseif ($folderSize -ge 1KB) { '{0:N1} KB' -f ($folderSize / 1KB) }
                                   else { "$folderSize B" }
                        $idx = $script:NTDgvMappings.Rows.Add()
                        $script:NTDgvMappings.Rows[$idx].Cells['Type'].Value = 'Folder'
                        $script:NTDgvMappings.Rows[$idx].Cells['SourcePath'].Value = $folder
                        $script:NTDgvMappings.Rows[$idx].Cells['DestPath'].Value = ''
                        $script:NTDgvMappings.Rows[$idx].Cells['Size'].Value = $sizeStr
                        [void]$script:NTMappings.Add(@{ Type = 'Folder'; Source = $folder; Dest = ''; SizeBytes = $folderSize })
                        $script:NTLblMappingCount.Text = "Mappings: $($script:NTDgvMappings.Rows.Count) | Edit Dest column (blank = C`$\Transferred Files)"
                    }
                }
                'Remove' {
                    if ($script:NTDgvMappings.SelectedRows.Count -gt 0) {
                        $selIdx = $script:NTDgvMappings.SelectedRows[0].Index
                        $script:NTDgvMappings.Rows.RemoveAt($selIdx)
                        if ($selIdx -lt $script:NTMappings.Count) { $script:NTMappings.RemoveAt($selIdx) }
                        $script:NTLblMappingCount.Text = "Mappings: $($script:NTDgvMappings.Rows.Count) | Edit Dest column (blank = C`$\Transferred Files)"
                    }
                }
                'Clear All' {
                    if ($script:NTDgvMappings.Rows.Count -eq 0) { return }
                    if ([System.Windows.Forms.MessageBox]::Show('Clear all file mappings?', 'Confirm', 'YesNo', 'Question') -eq 'Yes') {
                        $script:NTDgvMappings.Rows.Clear()
                        $script:NTMappings.Clear()
                        $script:NTLblMappingCount.Text = "Mappings: 0 | Edit Dest column (blank = C`$\Transferred Files)"
                    }
                }
            }
        })
    }

    # ==================== Transfer Execution Handlers ====================
    $btnClearLog.Add_Click({ $script:NXLog.Clear() })

    $btnExportLog.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Title = 'Export Transfer Log'
        $sfd.Filter = 'Text files (*.txt)|*.txt|All files (*.*)|*.*'
        $sfd.FileName = "TransferLog_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
        $sfd.InitialDirectory = [System.Environment]::GetFolderPath('Desktop')
        if ($sfd.ShowDialog() -eq 'OK') {
            $script:NXLog.Text | Out-File $sfd.FileName -Encoding UTF8
            [System.Windows.Forms.MessageBox]::Show("Log exported to:`n$($sfd.FileName)", 'Export Complete', 'OK', 'Information')
        }
    })

    $script:NTBtnStop.Add_Click({
        $script:NTCancelTransfer = $true
        & $script:NTWriteLog 'Stop requested by user...' $false ([System.Drawing.Color]::FromArgb(255, 200, 80))
    })

    $script:NTBtnStart.Add_Click({
        # Sync dest paths from grid to mappings
        for ($i = 0; $i -lt $script:NTDgvMappings.Rows.Count; $i++) {
            if ($i -lt $script:NTMappings.Count) {
                $script:NTMappings[$i].Dest = $script:NTDgvMappings.Rows[$i].Cells['DestPath'].Value
            }
        }

        # Collect online computers
        $onlineComputers = @()
        for ($i = 0; $i -lt $script:NTDgvComputers.Rows.Count; $i++) {
            $status = $script:NTDgvComputers.Rows[$i].Cells['Status'].Value
            if ($status -eq 'Online') {
                $onlineComputers += $script:NTDgvComputers.Rows[$i].Cells['Computer'].Value
            }
        }

        if ($onlineComputers.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No online computers. Add and test connections first.', 'No Targets', 'OK', 'Warning')
            return
        }

        $validMappings = @()
        foreach ($m in $script:NTMappings) {
            if (-not [string]::IsNullOrWhiteSpace($m.Source)) { $validMappings += $m }
        }
        if ($validMappings.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No file mappings. Add files or folders first.', 'No Mappings', 'OK', 'Warning')
            return
        }

        # Begin transfer
        $script:NTCancelTransfer = $false
        $script:NTBtnStart.Enabled = $false
        $script:NTBtnStop.Enabled = $true
        $script:NTTransferStartTime = Get-Date
        $script:NTTimer.Start()

        $totalOps = $onlineComputers.Count * $validMappings.Count
        $script:NTPrgTransfer.Maximum = $totalOps
        $script:NTPrgTransfer.Value = 0
        $completedOps = 0; $successCount = 0; $failCount = 0; $skipCount = 0

        $script:NTLblStatus.Text = 'Status: Transferring...'
        & $script:NTWriteLog '=== Transfer started ===' $true
        & $script:NTWriteLog "Targets: $($onlineComputers.Count) computer(s), Mappings: $($validMappings.Count) item(s)"

        foreach ($computer in $onlineComputers) {
            if ($script:NTCancelTransfer) { break }
            & $script:NTWriteLog "--- Connecting to $computer ---" $true

            $connectOK = $false
            $cred = $script:NTCredentials[$computer]

            $netResult = net use "\\$computer\IPC`$" 2>&1
            if ($LASTEXITCODE -eq 0) {
                $connectOK = $true
            } elseif ($null -ne $cred -and -not [string]::IsNullOrWhiteSpace($cred.Username)) {
                $netResult = net use "\\$computer\IPC`$" /user:$($cred.Username) $($cred.Password) 2>&1
                if ($LASTEXITCODE -eq 0) { $connectOK = $true }
            }

            if (-not $connectOK) {
                & $script:NTWriteLog "Authentication required for $computer"
                $newCred = Show-TransferCredentialDialog -ComputerName $computer
                if ($null -ne $newCred -and -not [string]::IsNullOrWhiteSpace($newCred.Username)) {
                    $netResult = net use "\\$computer\IPC`$" /user:$($newCred.Username) $($newCred.Password) 2>&1
                    if ($LASTEXITCODE -eq 0) {
                        $connectOK = $true
                        $script:NTCredentials[$computer] = $newCred
                    } else {
                        & $script:NTWriteLog "ERROR: Authentication failed for $computer" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                    }
                } else {
                    & $script:NTWriteLog "ERROR: No credentials provided for $computer" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                }
            }

            if (-not $connectOK) {
                $skipCount += $validMappings.Count
                $completedOps += $validMappings.Count
                $script:NTPrgTransfer.Value = [Math]::Min($completedOps, $totalOps)
                $script:NTLblPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
                [System.Windows.Forms.Application]::DoEvents()
                continue
            }

            foreach ($mapping in $validMappings) {
                if ($script:NTCancelTransfer) { break }
                $source = $mapping.Source
                $shareName = $mapping.Dest
                $itemName = Split-Path $source -Leaf

                $resolved = Resolve-TransferDest -ComputerName $computer -ShareName $shareName
                if ($null -eq $resolved.Path) {
                    & $script:NTWriteLog "FAIL: $itemName -> \\$computer - $($resolved.Error)" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                    $failCount++
                    $completedOps++
                    $script:NTPrgTransfer.Value = [Math]::Min($completedOps, $totalOps)
                    $script:NTLblPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
                    [System.Windows.Forms.Application]::DoEvents()
                    continue
                }

                $uncDest = $resolved.Path
                $destLabel = if ($resolved.UsedFallback) { "C`$\Transferred Files" } else { $shareName.Trim().Trim('\') }
                if ($resolved.UsedFallback -and -not [string]::IsNullOrWhiteSpace($shareName)) {
                    & $script:NTWriteLog "Share '$shareName' not found, using C`$\Transferred Files" $false ([System.Drawing.Color]::FromArgb(255, 200, 80))
                }

                try {
                    if ($mapping.Type -eq 'File') {
                        Copy-Item -Path $source -Destination (Join-Path $uncDest $itemName) -Force
                        & $script:NTWriteLog "OK: $itemName -> \\$computer\$destLabel" $false ([System.Drawing.Color]::FromArgb(80, 220, 120))
                        $successCount++
                    } else {
                        $folderDest = Join-Path $uncDest $itemName
                        $robocopyResult = robocopy $source $folderDest /E /R:2 /W:5 /NJH /NJS /NDL /NFL /NC /NS 2>&1
                        $robocopyExit = $LASTEXITCODE
                        if ($robocopyExit -lt 8) {
                            & $script:NTWriteLog "OK: $itemName\ -> \\$computer\$destLabel (robocopy)" $false ([System.Drawing.Color]::FromArgb(80, 220, 120))
                            $successCount++
                        } else {
                            & $script:NTWriteLog "Robocopy exit $robocopyExit, falling back to Copy-Item..."
                            Copy-Item -Path $source -Destination $folderDest -Recurse -Force
                            & $script:NTWriteLog "OK: $itemName\ -> \\$computer\$destLabel (Copy-Item)" $false ([System.Drawing.Color]::FromArgb(80, 220, 120))
                            $successCount++
                        }
                    }
                } catch {
                    & $script:NTWriteLog "FAIL: $itemName -> \\$computer\$destLabel - $_" $false ([System.Drawing.Color]::FromArgb(255, 100, 100))
                    $failCount++
                }

                $completedOps++
                $script:NTPrgTransfer.Value = [Math]::Min($completedOps, $totalOps)
                $script:NTLblPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
                [System.Windows.Forms.Application]::DoEvents()
            }

            net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
        }

        $script:NTTimer.Stop()
        $script:NTBtnStart.Enabled = $true
        $script:NTBtnStop.Enabled = $false

        $statusText = if ($script:NTCancelTransfer) { 'Cancelled' } else { 'Complete' }
        $script:NTLblStatus.Text = "Status: $statusText"
        & $script:NTWriteLog "=== Transfer $statusText ===" $true
        & $script:NTWriteLog "Success: $successCount | Failed: $failCount | Skipped: $skipCount"
        [System.Windows.Forms.MessageBox]::Show("Transfer $statusText`nSuccess: $successCount`nFailed: $failCount`nSkipped: $skipCount", 'Transfer Results', 'OK', 'Information')
    })

    return $panel
}
