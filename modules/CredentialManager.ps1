#=======================================================
#  WinToolkit v2.0 - Credential Manager Module
#=======================================================

function New-CredentialManagerPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:CMOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:CMOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Credential Manager'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(100, 180, 100)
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

    # ==================== Credentials List ====================
    $grpCreds = New-Object System.Windows.Forms.GroupBox
    $grpCreds.Text = ' Windows Credentials '
    $grpCreds.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpCreds.ForeColor = [System.Drawing.Color]::FromArgb(100, 180, 100)
    $grpCreds.Location = New-Object System.Drawing.Point(15, 10)
    $grpCreds.Size = New-Object System.Drawing.Size(770, 420)
    $pnlContent.Controls.Add($grpCreds)

    $script:CMDgv = New-Object System.Windows.Forms.DataGridView
    $script:CMDgv.Location = New-Object System.Drawing.Point(10, 25)
    $script:CMDgv.Size = New-Object System.Drawing.Size(750, 330)
    $script:CMDgv.ReadOnly = $true; $script:CMDgv.AllowUserToAddRows = $false
    $script:CMDgv.AllowUserToDeleteRows = $false; $script:CMDgv.SelectionMode = 'FullRowSelect'
    $script:CMDgv.MultiSelect = $false
    $script:CMDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:CMDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:CMDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:CMDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:CMDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:CMDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:CMDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:CMDgv.EnableHeadersVisualStyles = $false; $script:CMDgv.RowHeadersVisible = $false
    $script:CMDgv.AutoSizeColumnsMode = 'Fill'; $script:CMDgv.BorderStyle = 'None'
    @('Type','Target','Username','Persistence') | ForEach-Object { $script:CMDgv.Columns.Add($_, $_) | Out-Null }
    $script:CMDgv.Columns['Type'].Width = 100; $script:CMDgv.Columns['Persistence'].Width = 100
    $grpCreds.Controls.Add($script:CMDgv)

    # Buttons
    $bFont = New-Object System.Drawing.Font('Segoe UI', 8)
    $bY = 365; $bH = 30

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = $bFont
    $btnRefresh.Location = New-Object System.Drawing.Point(10, $bY); $btnRefresh.Size = New-Object System.Drawing.Size(75, $bH)
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $grpCreds.Controls.Add($btnRefresh)

    $btnRemoveCred = New-Object System.Windows.Forms.Button
    $btnRemoveCred.Text = 'Remove Selected'; $btnRemoveCred.Font = $bFont
    $btnRemoveCred.Location = New-Object System.Drawing.Point(90, $bY); $btnRemoveCred.Size = New-Object System.Drawing.Size(110, $bH)
    $btnRemoveCred.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRemoveCred.ForeColor = [System.Drawing.Color]::White
    $btnRemoveCred.FlatStyle = 'Flat'; $btnRemoveCred.FlatAppearance.BorderSize = 0
    $grpCreds.Controls.Add($btnRemoveCred)

    $btnOpenCredMgr = New-Object System.Windows.Forms.Button
    $btnOpenCredMgr.Text = 'Credential Manager'; $btnOpenCredMgr.Font = $bFont
    $btnOpenCredMgr.Location = New-Object System.Drawing.Point(205, $bY); $btnOpenCredMgr.Size = New-Object System.Drawing.Size(125, $bH)
    $btnOpenCredMgr.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenCredMgr.ForeColor = [System.Drawing.Color]::White
    $btnOpenCredMgr.FlatStyle = 'Flat'; $btnOpenCredMgr.FlatAppearance.BorderSize = 0
    $grpCreds.Controls.Add($btnOpenCredMgr)

    $script:CMLblCount = New-Object System.Windows.Forms.Label
    $script:CMLblCount.Text = ''; $script:CMLblCount.Font = $bFont
    $script:CMLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:CMLblCount.Location = New-Object System.Drawing.Point(340, ($bY + 7)); $script:CMLblCount.AutoSize = $true
    $grpCreds.Controls.Add($script:CMLblCount)

    # ==================== Credential Details ====================
    $grpDetail = New-Object System.Windows.Forms.GroupBox
    $grpDetail.Text = ' Credential Details '
    $grpDetail.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpDetail.ForeColor = [System.Drawing.Color]::FromArgb(100, 180, 100)
    $grpDetail.Location = New-Object System.Drawing.Point(795, 10)
    $grpDetail.Size = New-Object System.Drawing.Size(370, 200)
    $pnlContent.Controls.Add($grpDetail)

    $detFont = New-Object System.Drawing.Font('Segoe UI', 9)
    $detFontVal = New-Object System.Drawing.Font('Consolas', 9)
    $detFG = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $dY = 28

    $lblDType = New-Object System.Windows.Forms.Label
    $lblDType.Text = 'Type:'; $lblDType.Font = $detFont; $lblDType.ForeColor = $detFG
    $lblDType.Location = New-Object System.Drawing.Point(15, $dY); $lblDType.AutoSize = $true
    $grpDetail.Controls.Add($lblDType)
    $script:CMTxtDType = New-Object System.Windows.Forms.TextBox
    $script:CMTxtDType.Location = New-Object System.Drawing.Point(100, ($dY - 2)); $script:CMTxtDType.Size = New-Object System.Drawing.Size(255, 20)
    $script:CMTxtDType.ReadOnly = $true; $script:CMTxtDType.Font = $detFontVal
    $script:CMTxtDType.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtDType.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpDetail.Controls.Add($script:CMTxtDType)

    $lblDTarget = New-Object System.Windows.Forms.Label
    $lblDTarget.Text = 'Target:'; $lblDTarget.Font = $detFont; $lblDTarget.ForeColor = $detFG
    $lblDTarget.Location = New-Object System.Drawing.Point(15, ($dY + 30)); $lblDTarget.AutoSize = $true
    $grpDetail.Controls.Add($lblDTarget)
    $script:CMTxtDTarget = New-Object System.Windows.Forms.TextBox
    $script:CMTxtDTarget.Location = New-Object System.Drawing.Point(100, ($dY + 28)); $script:CMTxtDTarget.Size = New-Object System.Drawing.Size(255, 20)
    $script:CMTxtDTarget.ReadOnly = $true; $script:CMTxtDTarget.Font = $detFontVal
    $script:CMTxtDTarget.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtDTarget.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpDetail.Controls.Add($script:CMTxtDTarget)

    $lblDUser = New-Object System.Windows.Forms.Label
    $lblDUser.Text = 'User:'; $lblDUser.Font = $detFont; $lblDUser.ForeColor = $detFG
    $lblDUser.Location = New-Object System.Drawing.Point(15, ($dY + 60)); $lblDUser.AutoSize = $true
    $grpDetail.Controls.Add($lblDUser)
    $script:CMTxtDUser = New-Object System.Windows.Forms.TextBox
    $script:CMTxtDUser.Location = New-Object System.Drawing.Point(100, ($dY + 58)); $script:CMTxtDUser.Size = New-Object System.Drawing.Size(255, 20)
    $script:CMTxtDUser.ReadOnly = $true; $script:CMTxtDUser.Font = $detFontVal
    $script:CMTxtDUser.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtDUser.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpDetail.Controls.Add($script:CMTxtDUser)

    $lblDPersist = New-Object System.Windows.Forms.Label
    $lblDPersist.Text = 'Persist:'; $lblDPersist.Font = $detFont; $lblDPersist.ForeColor = $detFG
    $lblDPersist.Location = New-Object System.Drawing.Point(15, ($dY + 90)); $lblDPersist.AutoSize = $true
    $grpDetail.Controls.Add($lblDPersist)
    $script:CMTxtDPersist = New-Object System.Windows.Forms.TextBox
    $script:CMTxtDPersist.Location = New-Object System.Drawing.Point(100, ($dY + 88)); $script:CMTxtDPersist.Size = New-Object System.Drawing.Size(255, 20)
    $script:CMTxtDPersist.ReadOnly = $true; $script:CMTxtDPersist.Font = $detFontVal
    $script:CMTxtDPersist.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtDPersist.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpDetail.Controls.Add($script:CMTxtDPersist)

    $script:CMLblExtra = New-Object System.Windows.Forms.Label
    $script:CMLblExtra.Text = ''; $script:CMLblExtra.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Italic)
    $script:CMLblExtra.ForeColor = [System.Drawing.Color]::FromArgb(120, 160, 120)
    $script:CMLblExtra.Location = New-Object System.Drawing.Point(15, ($dY + 120)); $script:CMLblExtra.AutoSize = $true
    $grpDetail.Controls.Add($script:CMLblExtra)

    # ==================== Add Credential ====================
    $grpAdd = New-Object System.Windows.Forms.GroupBox
    $grpAdd.Text = ' Add Credential '
    $grpAdd.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpAdd.ForeColor = [System.Drawing.Color]::FromArgb(100, 180, 100)
    $grpAdd.Location = New-Object System.Drawing.Point(795, 220)
    $grpAdd.Size = New-Object System.Drawing.Size(370, 210)
    $pnlContent.Controls.Add($grpAdd)

    $lblTarget = New-Object System.Windows.Forms.Label
    $lblTarget.Text = 'Target (server, IP, or URL):'; $lblTarget.Font = $detFont; $lblTarget.ForeColor = $detFG
    $lblTarget.Location = New-Object System.Drawing.Point(15, 28); $lblTarget.AutoSize = $true
    $grpAdd.Controls.Add($lblTarget)
    $script:CMTxtTarget = New-Object System.Windows.Forms.TextBox
    $script:CMTxtTarget.Location = New-Object System.Drawing.Point(15, 48); $script:CMTxtTarget.Size = New-Object System.Drawing.Size(340, 22)
    $script:CMTxtTarget.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtTarget.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpAdd.Controls.Add($script:CMTxtTarget)

    $lblType = New-Object System.Windows.Forms.Label
    $lblType.Text = 'Type:'; $lblType.Font = $detFont; $lblType.ForeColor = $detFG
    $lblType.Location = New-Object System.Drawing.Point(15, 76); $lblType.AutoSize = $true
    $grpAdd.Controls.Add($lblType)
    $script:CMCmbType = New-Object System.Windows.Forms.ComboBox
    $script:CMCmbType.Location = New-Object System.Drawing.Point(55, 74); $script:CMCmbType.Size = New-Object System.Drawing.Size(160, 22)
    $script:CMCmbType.DropDownStyle = 'DropDownList'
    $script:CMCmbType.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMCmbType.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    @('Windows (Domain)','Generic') | ForEach-Object { $script:CMCmbType.Items.Add($_) | Out-Null }
    $script:CMCmbType.SelectedIndex = 0
    $grpAdd.Controls.Add($script:CMCmbType)

    $lblUser = New-Object System.Windows.Forms.Label
    $lblUser.Text = 'Username:'; $lblUser.Font = $detFont; $lblUser.ForeColor = $detFG
    $lblUser.Location = New-Object System.Drawing.Point(15, 104); $lblUser.AutoSize = $true
    $grpAdd.Controls.Add($lblUser)
    $script:CMTxtUser = New-Object System.Windows.Forms.TextBox
    $script:CMTxtUser.Location = New-Object System.Drawing.Point(90, 102); $script:CMTxtUser.Size = New-Object System.Drawing.Size(265, 22)
    $script:CMTxtUser.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtUser.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpAdd.Controls.Add($script:CMTxtUser)

    $lblPass = New-Object System.Windows.Forms.Label
    $lblPass.Text = 'Password:'; $lblPass.Font = $detFont; $lblPass.ForeColor = $detFG
    $lblPass.Location = New-Object System.Drawing.Point(15, 132); $lblPass.AutoSize = $true
    $grpAdd.Controls.Add($lblPass)
    $script:CMTxtPass = New-Object System.Windows.Forms.TextBox
    $script:CMTxtPass.Location = New-Object System.Drawing.Point(90, 130); $script:CMTxtPass.Size = New-Object System.Drawing.Size(265, 22)
    $script:CMTxtPass.UseSystemPasswordChar = $true
    $script:CMTxtPass.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:CMTxtPass.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpAdd.Controls.Add($script:CMTxtPass)

    $btnSave = New-Object System.Windows.Forms.Button
    $btnSave.Text = 'Save Credential'; $btnSave.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnSave.Location = New-Object System.Drawing.Point(15, 165); $btnSave.Size = New-Object System.Drawing.Size(120, 30)
    $btnSave.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnSave.ForeColor = [System.Drawing.Color]::White
    $btnSave.FlatStyle = 'Flat'; $btnSave.FlatAppearance.BorderSize = 0
    $grpAdd.Controls.Add($btnSave)

    # ==================== Refresh Logic ====================
    $script:CMRefresh = {
        $script:CMDgv.Rows.Clear()
        $script:CMTxtDType.Text = ''; $script:CMTxtDTarget.Text = ''
        $script:CMTxtDUser.Text = ''; $script:CMTxtDPersist.Text = ''
        $script:CMLblExtra.Text = ''
        $count = 0
        try {
            $output = cmdkey /list 2>&1 | Out-String
            $entries = $output -split '(?=\s*Target:)'
            foreach ($entry in $entries) {
                if ($entry -notmatch 'Target:\s*(.+)') { continue }
                $target = $Matches[1].Trim()
                $type = ''; $user = ''; $persist = ''
                if ($entry -match 'Type:\s*(.+)') { $type = $Matches[1].Trim() }
                if ($entry -match 'User:\s*(.+)') { $user = $Matches[1].Trim() }
                if ($entry -match 'Local machine persistence') { $persist = 'Local Machine' }
                elseif ($entry -match 'Enterprise persistence') { $persist = 'Enterprise' }
                else { $persist = 'Session' }
                $typeShort = if ($type -match 'Domain') { 'Domain' } elseif ($type -match 'Generic') { 'Generic' } else { $type }
                $ri = $script:CMDgv.Rows.Add($typeShort, $target, $user, $persist)
                if ($typeShort -eq 'Domain') {
                    $script:CMDgv.Rows[$ri].Cells['Type'].Style.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
                } elseif ($typeShort -eq 'Generic') {
                    $script:CMDgv.Rows[$ri].Cells['Type'].Style.ForeColor = [System.Drawing.Color]::FromArgb(80, 200, 120)
                }
                $count++
            }
            $script:CMLblCount.Text = "$count credentials"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:CMRefresh })

    $script:CMDgv.Add_SelectionChanged({
        if ($script:CMDgv.SelectedRows.Count -eq 0) { return }
        $row = $script:CMDgv.SelectedRows[0]
        $script:CMTxtDType.Text = $row.Cells['Type'].Value
        $script:CMTxtDTarget.Text = $row.Cells['Target'].Value
        $script:CMTxtDUser.Text = $row.Cells['Username'].Value
        $script:CMTxtDPersist.Text = $row.Cells['Persistence'].Value
        $target = $row.Cells['Target'].Value
        if ($target -match 'TERMSRV') { $script:CMLblExtra.Text = 'Remote Desktop credential' }
        elseif ($target -match 'MicrosoftOffice') { $script:CMLblExtra.Text = 'Microsoft Office credential' }
        elseif ($target -match 'LegacyGeneric') { $script:CMLblExtra.Text = 'Legacy/Generic credential' }
        else { $script:CMLblExtra.Text = '' }
    })

    $btnRemoveCred.Add_Click({
        if ($script:CMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a credential.', 'Required', 'OK', 'Warning'); return
        }
        $target = $script:CMDgv.SelectedRows[0].Cells['Target'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Remove credential for '$target'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $result = cmdkey /delete:"$target" 2>&1
            if ($LASTEXITCODE -ne 0) {
                # Try with TERMSRV/ prefix
                $result = cmdkey /delete:"TERMSRV/$target" 2>&1
            }
            Start-Sleep -Milliseconds 300
            & $script:CMRefresh
            [System.Windows.Forms.MessageBox]::Show('Credential removed.', 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnOpenCredMgr.Add_Click({ Start-Process 'control.exe' -ArgumentList '/name Microsoft.CredentialManager' })

    $btnSave.Add_Click({
        $target = $script:CMTxtTarget.Text.Trim()
        $user = $script:CMTxtUser.Text.Trim()
        $pass = $script:CMTxtPass.Text
        if ([string]::IsNullOrWhiteSpace($target) -or [string]::IsNullOrWhiteSpace($user)) {
            [System.Windows.Forms.MessageBox]::Show('Enter target and username.', 'Required', 'OK', 'Warning'); return
        }
        $credType = $script:CMCmbType.SelectedItem
        try {
            if ($credType -eq 'Generic') {
                cmdkey /generic:"$target" /user:"$user" /pass:"$pass" 2>&1 | Out-Null
            } else {
                cmdkey /add:"$target" /user:"$user" /pass:"$pass" 2>&1 | Out-Null
            }
            [System.Windows.Forms.MessageBox]::Show("Credential saved for '$target'.", 'Done', 'OK', 'Information')
            $script:CMTxtTarget.Text = ''; $script:CMTxtUser.Text = ''; $script:CMTxtPass.Text = ''
            & $script:CMRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Initial load
    & $script:CMRefresh

    return $panel
}
