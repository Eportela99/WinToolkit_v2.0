#=======================================================
#  WinToolkit v2.0 - User Management Module
#=======================================================

function New-UserManagementPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:UMOnBack = $OnBack

    # Check if LocalAccounts module is available
    $script:UMHasLocalAccounts = $false
    try { Get-Command Get-LocalUser -ErrorAction Stop | Out-Null; $script:UMHasLocalAccounts = $true } catch { }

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
    $btnBack.Add_Click({ & $script:UMOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'User Management'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(200, 100, 160)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Toolbar ====================
    $pnlToolbar = New-Object System.Windows.Forms.Panel
    $pnlToolbar.Location = New-Object System.Drawing.Point(0, 50)
    $pnlToolbar.Size = New-Object System.Drawing.Size(710, 40)
    $pnlToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $bFont = New-Object System.Drawing.Font('Segoe UI', 9)

    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Search:'; $lblSearch.Font = $bFont
    $lblSearch.Location = New-Object System.Drawing.Point(10, 10); $lblSearch.AutoSize = $true
    $lblSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $pnlToolbar.Controls.Add($lblSearch)

    $script:UMTxtSearch = New-Object System.Windows.Forms.TextBox
    $script:UMTxtSearch.Location = New-Object System.Drawing.Point(60, 8); $script:UMTxtSearch.Size = New-Object System.Drawing.Size(140, 22)
    $script:UMTxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:UMTxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlToolbar.Controls.Add($script:UMTxtSearch)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = $bFont
    $btnRefresh.Location = New-Object System.Drawing.Point(208, 7); $btnRefresh.Size = New-Object System.Drawing.Size(65, 26)
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnEnableUser = New-Object System.Windows.Forms.Button
    $btnEnableUser.Text = 'Enable'; $btnEnableUser.Font = $bFont
    $btnEnableUser.Location = New-Object System.Drawing.Point(278, 7); $btnEnableUser.Size = New-Object System.Drawing.Size(55, 26)
    $btnEnableUser.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnEnableUser.ForeColor = [System.Drawing.Color]::White
    $btnEnableUser.FlatStyle = 'Flat'; $btnEnableUser.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnEnableUser)

    $btnDisableUser = New-Object System.Windows.Forms.Button
    $btnDisableUser.Text = 'Disable'; $btnDisableUser.Font = $bFont
    $btnDisableUser.Location = New-Object System.Drawing.Point(338, 7); $btnDisableUser.Size = New-Object System.Drawing.Size(55, 26)
    $btnDisableUser.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnDisableUser.ForeColor = [System.Drawing.Color]::White
    $btnDisableUser.FlatStyle = 'Flat'; $btnDisableUser.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnDisableUser)

    $btnResetPwd = New-Object System.Windows.Forms.Button
    $btnResetPwd.Text = 'Reset Pwd'; $btnResetPwd.Font = $bFont
    $btnResetPwd.Location = New-Object System.Drawing.Point(398, 7); $btnResetPwd.Size = New-Object System.Drawing.Size(72, 26)
    $btnResetPwd.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnResetPwd.ForeColor = [System.Drawing.Color]::White
    $btnResetPwd.FlatStyle = 'Flat'; $btnResetPwd.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnResetPwd)

    $btnAddUser = New-Object System.Windows.Forms.Button
    $btnAddUser.Text = 'Add User'; $btnAddUser.Font = $bFont
    $btnAddUser.Location = New-Object System.Drawing.Point(475, 7); $btnAddUser.Size = New-Object System.Drawing.Size(68, 26)
    $btnAddUser.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnAddUser.ForeColor = [System.Drawing.Color]::White
    $btnAddUser.FlatStyle = 'Flat'; $btnAddUser.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnAddUser)

    $btnRemoveUser = New-Object System.Windows.Forms.Button
    $btnRemoveUser.Text = 'Remove'; $btnRemoveUser.Font = $bFont
    $btnRemoveUser.Location = New-Object System.Drawing.Point(548, 7); $btnRemoveUser.Size = New-Object System.Drawing.Size(60, 26)
    $btnRemoveUser.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRemoveUser.ForeColor = [System.Drawing.Color]::White
    $btnRemoveUser.FlatStyle = 'Flat'; $btnRemoveUser.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnRemoveUser)

    $btnOpenLusrmgr = New-Object System.Windows.Forms.Button
    $btnOpenLusrmgr.Text = 'lusrmgr'; $btnOpenLusrmgr.Font = $bFont
    $btnOpenLusrmgr.Location = New-Object System.Drawing.Point(613, 7); $btnOpenLusrmgr.Size = New-Object System.Drawing.Size(55, 26)
    $btnOpenLusrmgr.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenLusrmgr.ForeColor = [System.Drawing.Color]::White
    $btnOpenLusrmgr.FlatStyle = 'Flat'; $btnOpenLusrmgr.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnOpenLusrmgr)

    $script:UMLblCount = New-Object System.Windows.Forms.Label
    $script:UMLblCount.Text = ''; $script:UMLblCount.Font = $bFont
    $script:UMLblCount.Location = New-Object System.Drawing.Point(673, 10); $script:UMLblCount.AutoSize = $true
    $script:UMLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $pnlToolbar.Controls.Add($script:UMLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== Right Toolbar ====================
    $pnlToolbar2 = New-Object System.Windows.Forms.Panel
    $pnlToolbar2.Location = New-Object System.Drawing.Point(710, 50)
    $pnlToolbar2.Size = New-Object System.Drawing.Size(474, 40)
    $pnlToolbar2.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $btnUserProfile = New-Object System.Windows.Forms.Button
    $btnUserProfile.Text = 'Profile'; $btnUserProfile.Font = $bFont
    $btnUserProfile.Location = New-Object System.Drawing.Point(10, 7); $btnUserProfile.Size = New-Object System.Drawing.Size(55, 26)
    $btnUserProfile.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnUserProfile.ForeColor = [System.Drawing.Color]::White
    $btnUserProfile.FlatStyle = 'Flat'; $btnUserProfile.FlatAppearance.BorderSize = 0
    $pnlToolbar2.Controls.Add($btnUserProfile)

    $btnUnlockAccount = New-Object System.Windows.Forms.Button
    $btnUnlockAccount.Text = 'Unlock'; $btnUnlockAccount.Font = $bFont
    $btnUnlockAccount.Location = New-Object System.Drawing.Point(70, 7); $btnUnlockAccount.Size = New-Object System.Drawing.Size(55, 26)
    $btnUnlockAccount.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnUnlockAccount.ForeColor = [System.Drawing.Color]::White
    $btnUnlockAccount.FlatStyle = 'Flat'; $btnUnlockAccount.FlatAppearance.BorderSize = 0
    $pnlToolbar2.Controls.Add($btnUnlockAccount)

    $btnExportCSV = New-Object System.Windows.Forms.Button
    $btnExportCSV.Text = 'Export CSV'; $btnExportCSV.Font = $bFont
    $btnExportCSV.Location = New-Object System.Drawing.Point(130, 7); $btnExportCSV.Size = New-Object System.Drawing.Size(75, 26)
    $btnExportCSV.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnExportCSV.ForeColor = [System.Drawing.Color]::White
    $btnExportCSV.FlatStyle = 'Flat'; $btnExportCSV.FlatAppearance.BorderSize = 0
    $pnlToolbar2.Controls.Add($btnExportCSV)

    $panel.Controls.Add($pnlToolbar2)

    # ==================== Users DataGridView ====================
    $script:UMDgv = New-Object System.Windows.Forms.DataGridView
    $script:UMDgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:UMDgv.Size = New-Object System.Drawing.Size(710, 671)
    $script:UMDgv.ReadOnly = $true; $script:UMDgv.AllowUserToAddRows = $false
    $script:UMDgv.AllowUserToDeleteRows = $false; $script:UMDgv.SelectionMode = 'FullRowSelect'
    $script:UMDgv.MultiSelect = $false
    $script:UMDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:UMDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:UMDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:UMDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:UMDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:UMDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:UMDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:UMDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:UMDgv.EnableHeadersVisualStyles = $false; $script:UMDgv.RowHeadersVisible = $false
    $script:UMDgv.AutoSizeColumnsMode = 'Fill'; $script:UMDgv.BorderStyle = 'None'
    @('Username','FullName','Enabled','LastLogon','Description') | ForEach-Object { $script:UMDgv.Columns.Add($_, $_) | Out-Null }
    $script:UMDgv.Columns['Username'].Width = 120; $script:UMDgv.Columns['FullName'].Width = 140
    $script:UMDgv.Columns['Enabled'].Width = 65; $script:UMDgv.Columns['LastLogon'].Width = 130
    $panel.Controls.Add($script:UMDgv)

    # ==================== Group Membership ====================
    $grpMembership = New-Object System.Windows.Forms.GroupBox
    $grpMembership.Text = ' Group Membership (Select a user) '
    $grpMembership.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpMembership.ForeColor = [System.Drawing.Color]::FromArgb(200, 100, 160)
    $grpMembership.Location = New-Object System.Drawing.Point(710, 90)
    $grpMembership.Size = New-Object System.Drawing.Size(474, 380)
    $panel.Controls.Add($grpMembership)

    $script:UMGroupList = New-Object System.Windows.Forms.ListBox
    $script:UMGroupList.Location = New-Object System.Drawing.Point(10, 25)
    $script:UMGroupList.Size = New-Object System.Drawing.Size(454, 290)
    $script:UMGroupList.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:UMGroupList.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:UMGroupList.Font = New-Object System.Drawing.Font('Consolas', 9.5)
    $grpMembership.Controls.Add($script:UMGroupList)

    $gpFont = New-Object System.Drawing.Font('Segoe UI', 8)

    $btnAddToGroup = New-Object System.Windows.Forms.Button
    $btnAddToGroup.Text = 'Add to Group'; $btnAddToGroup.Font = $gpFont
    $btnAddToGroup.Location = New-Object System.Drawing.Point(10, 325); $btnAddToGroup.Size = New-Object System.Drawing.Size(100, 28)
    $btnAddToGroup.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnAddToGroup.ForeColor = [System.Drawing.Color]::White
    $btnAddToGroup.FlatStyle = 'Flat'; $btnAddToGroup.FlatAppearance.BorderSize = 0
    $grpMembership.Controls.Add($btnAddToGroup)

    $btnRemoveFromGroup = New-Object System.Windows.Forms.Button
    $btnRemoveFromGroup.Text = 'Remove from Group'; $btnRemoveFromGroup.Font = $gpFont
    $btnRemoveFromGroup.Location = New-Object System.Drawing.Point(115, 325); $btnRemoveFromGroup.Size = New-Object System.Drawing.Size(125, 28)
    $btnRemoveFromGroup.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRemoveFromGroup.ForeColor = [System.Drawing.Color]::White
    $btnRemoveFromGroup.FlatStyle = 'Flat'; $btnRemoveFromGroup.FlatAppearance.BorderSize = 0
    $grpMembership.Controls.Add($btnRemoveFromGroup)

    $btnAutoLogon = New-Object System.Windows.Forms.Button
    $btnAutoLogon.Text = 'Auto Logon'; $btnAutoLogon.Font = $gpFont
    $btnAutoLogon.Location = New-Object System.Drawing.Point(245, 325); $btnAutoLogon.Size = New-Object System.Drawing.Size(85, 28)
    $btnAutoLogon.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnAutoLogon.ForeColor = [System.Drawing.Color]::White
    $btnAutoLogon.FlatStyle = 'Flat'; $btnAutoLogon.FlatAppearance.BorderSize = 0
    $grpMembership.Controls.Add($btnAutoLogon)

    $btnUserMgr = New-Object System.Windows.Forms.Button
    $btnUserMgr.Text = 'User Manager'; $btnUserMgr.Font = $gpFont
    $btnUserMgr.Location = New-Object System.Drawing.Point(335, 325); $btnUserMgr.Size = New-Object System.Drawing.Size(95, 28)
    $btnUserMgr.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnUserMgr.ForeColor = [System.Drawing.Color]::White
    $btnUserMgr.FlatStyle = 'Flat'; $btnUserMgr.FlatAppearance.BorderSize = 0
    $grpMembership.Controls.Add($btnUserMgr)

    # ==================== User Details ====================
    $grpDetails = New-Object System.Windows.Forms.GroupBox
    $grpDetails.Text = ' User Details '
    $grpDetails.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpDetails.ForeColor = [System.Drawing.Color]::FromArgb(200, 100, 160)
    $grpDetails.Location = New-Object System.Drawing.Point(710, 475)
    $grpDetails.Size = New-Object System.Drawing.Size(474, 286)
    $panel.Controls.Add($grpDetails)

    $script:UMTxtDetails = New-Object System.Windows.Forms.TextBox
    $script:UMTxtDetails.Location = New-Object System.Drawing.Point(10, 25)
    $script:UMTxtDetails.Size = New-Object System.Drawing.Size(454, 250)
    $script:UMTxtDetails.Multiline = $true; $script:UMTxtDetails.ReadOnly = $true
    $script:UMTxtDetails.ScrollBars = 'Vertical'; $script:UMTxtDetails.WordWrap = $true
    $script:UMTxtDetails.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:UMTxtDetails.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:UMTxtDetails.Font = New-Object System.Drawing.Font('Consolas', 9.5)
    $grpDetails.Controls.Add($script:UMTxtDetails)

    # ==================== Refresh Logic ====================
    $script:UMRefresh = {
        param([string]$Filter)
        $script:UMDgv.Rows.Clear()
        $script:UMTxtDetails.Text = ''
        $enabledCount = 0; $disabledCount = 0
        try {
            $users = $null
            if ($script:UMHasLocalAccounts) {
                try { $users = Get-LocalUser -ErrorAction Stop } catch { }
            }
            if ($users) {
                foreach ($user in $users) {
                    if ($Filter -and $user.Name -notlike "*$Filter*" -and $user.FullName -notlike "*$Filter*") { continue }
                    $lastLogon = 'Never'
                    if ($user.LastLogon) {
                        $lastLogon = $user.LastLogon.ToString('yyyy-MM-dd HH:mm')
                    } else {
                        try {
                            $netOutput = net user $user.Name 2>&1 | Out-String
                            if ($netOutput -match 'Last logon\s+(.+)') {
                                $logonStr = $matches[1].Trim()
                                if ($logonStr -ne 'Never') {
                                    $parsedDate = [DateTime]::MinValue
                                    if ([DateTime]::TryParse($logonStr, [ref]$parsedDate)) {
                                        $lastLogon = $parsedDate.ToString('yyyy-MM-dd HH:mm')
                                    } else { $lastLogon = $logonStr }
                                }
                            }
                        } catch { }
                    }
                    $ri = $script:UMDgv.Rows.Add($user.Name, $user.FullName, $user.Enabled, $lastLogon, $user.Description)
                    if ($user.Enabled) {
                        $script:UMDgv.Rows[$ri].Cells['Enabled'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                        $enabledCount++
                    } else {
                        $script:UMDgv.Rows[$ri].Cells['Enabled'].Style.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
                        $disabledCount++
                    }
                }
            } else {
                # Fallback: WMI + net user for each user
                $wmiUsers = Get-CimInstance Win32_UserAccount -Filter "LocalAccount=True" -ErrorAction Stop
                foreach ($user in $wmiUsers) {
                    if ($Filter -and $user.Name -notlike "*$Filter*" -and $user.FullName -notlike "*$Filter*") { continue }
                    $enabled = -not $user.Disabled
                    $lastLogon = 'Never'
                    try {
                        $netOutput = net user $user.Name 2>&1 | Out-String
                        if ($netOutput -match 'Last logon\s+(.+)') {
                            $logonStr = $matches[1].Trim()
                            if ($logonStr -ne 'Never') {
                                $parsedDate = [DateTime]::MinValue
                                if ([DateTime]::TryParse($logonStr, [ref]$parsedDate)) {
                                    $lastLogon = $parsedDate.ToString('yyyy-MM-dd HH:mm')
                                } else { $lastLogon = $logonStr }
                            }
                        }
                    } catch { }
                    $ri = $script:UMDgv.Rows.Add($user.Name, $user.FullName, $enabled, $lastLogon, $user.Description)
                    if ($enabled) {
                        $script:UMDgv.Rows[$ri].Cells['Enabled'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                        $enabledCount++
                    } else {
                        $script:UMDgv.Rows[$ri].Cells['Enabled'].Style.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
                        $disabledCount++
                    }
                }
            }
            $script:UMLblCount.Text = "$enabledCount enabled / $disabledCount disabled"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error loading users: $_", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Refresh Groups Logic ====================
    $script:UMRefreshGroups = {
        $script:UMGroupList.Items.Clear()
        if ($script:UMDgv.SelectedRows.Count -eq 0) { return }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        try {
            $groups = $null
            if ($script:UMHasLocalAccounts) {
                try {
                    $groups = Get-LocalGroup -ErrorAction Stop | ForEach-Object {
                        $members = Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue
                        if ($members.Name -match "\\$([regex]::Escape($userName))$") { $_.Name }
                    }
                } catch { }
            }
            if (-not $groups) {
                # Fallback: parse net user output for group memberships
                $netOutput = net user $userName 2>&1 | Out-String
                if ($netOutput -match 'Local Group Memberships\s+([\s\S]*?)(?:Global Group Memberships|The command completed)') {
                    $groupLine = $matches[1].Trim()
                    $groups = $groupLine -split '\*' | ForEach-Object { $_.Trim() } | Where-Object { $_ }
                }
            }
            foreach ($g in $groups) { if ($g) { $script:UMGroupList.Items.Add($g) | Out-Null } }
        } catch { }
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:UMRefresh $script:UMTxtSearch.Text.Trim() })
    $script:UMTxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:UMRefresh $script:UMTxtSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })
    $btnOpenLusrmgr.Add_Click({ Start-Process 'lusrmgr.msc' })
    $btnUserMgr.Add_Click({ Start-Process 'lusrmgr.msc' })

    # Selection changed - refresh groups and show details
    $script:UMDgv.Add_SelectionChanged({
        & $script:UMRefreshGroups
        if ($script:UMDgv.SelectedRows.Count -eq 0) { $script:UMTxtDetails.Text = ''; return }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        try {
            $details = ''
            if ($script:UMHasLocalAccounts) {
                try {
                    $u = Get-LocalUser -Name $userName -ErrorAction Stop
                    $details = "Username:       $($u.Name)`r`n"
                    $details += "Full Name:      $($u.FullName)`r`n"
                    $details += "Enabled:        $($u.Enabled)`r`n"
                    $details += "Description:    $($u.Description)`r`n"
                    $details += "SID:            $($u.SID)`r`n"
                    $details += "Last Logon:     $($u.LastLogon)`r`n"
                    $details += "Pwd Last Set:   $($u.PasswordLastSet)`r`n"
                    $details += "Pwd Expires:    $($u.PasswordExpires)`r`n"
                    $details += "Pwd Required:   $($u.PasswordRequired)`r`n"
                    $details += "Pwd Changeable: $($u.UserMayChangePassword)`r`n"
                    $details += "Account Source: $($u.PrincipalSource)"
                } catch { $details = '' }
            }
            if (-not $details) {
                # Fallback: net user output
                $netOutput = net user $userName 2>&1 | Out-String
                $details = $netOutput
            }
            $script:UMTxtDetails.Text = $details
        } catch {
            $script:UMTxtDetails.Text = "Error loading user details: $_"
        }
    })

    # ==================== Enable User ====================
    $btnEnableUser.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        try {
            $result = net user $userName /active:yes 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("User '$userName' enabled.", 'Done', 'OK', 'Information')
            & $script:UMRefresh $script:UMTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error enabling user: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Disable User ====================
    $btnDisableUser.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Disable user '$userName'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $result = net user $userName /active:no 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("User '$userName' disabled.", 'Done', 'OK', 'Information')
            & $script:UMRefresh $script:UMTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error disabling user: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Reset Password ====================
    $btnResetPwd.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value

        $dlgPwd = New-Object System.Windows.Forms.Form
        $dlgPwd.Text = "Reset Password - $userName"
        $dlgPwd.Size = New-Object System.Drawing.Size(350, 200)
        $dlgPwd.StartPosition = 'CenterParent'
        $dlgPwd.FormBorderStyle = 'FixedDialog'
        $dlgPwd.MaximizeBox = $false; $dlgPwd.MinimizeBox = $false

        $dFont = New-Object System.Drawing.Font('Segoe UI', 9)

        $lblPw = New-Object System.Windows.Forms.Label
        $lblPw.Text = 'New Password:'; $lblPw.Font = $dFont
        $lblPw.Location = New-Object System.Drawing.Point(20, 20); $lblPw.AutoSize = $true
        $dlgPwd.Controls.Add($lblPw)

        $txtPw = New-Object System.Windows.Forms.TextBox
        $txtPw.Location = New-Object System.Drawing.Point(20, 42); $txtPw.Size = New-Object System.Drawing.Size(290, 22)
        $txtPw.UseSystemPasswordChar = $true
        $dlgPwd.Controls.Add($txtPw)

        $lblConfirm = New-Object System.Windows.Forms.Label
        $lblConfirm.Text = 'Confirm Password:'; $lblConfirm.Font = $dFont
        $lblConfirm.Location = New-Object System.Drawing.Point(20, 72); $lblConfirm.AutoSize = $true
        $dlgPwd.Controls.Add($lblConfirm)

        $txtConfirm = New-Object System.Windows.Forms.TextBox
        $txtConfirm.Location = New-Object System.Drawing.Point(20, 94); $txtConfirm.Size = New-Object System.Drawing.Size(290, 22)
        $txtConfirm.UseSystemPasswordChar = $true
        $dlgPwd.Controls.Add($txtConfirm)

        $script:UMDlgPwTxt = $txtPw
        $script:UMDlgPwConfirm = $txtConfirm
        $script:UMDlgPwUser = $userName

        $btnSetPw = New-Object System.Windows.Forms.Button
        $btnSetPw.Text = 'Set Password'; $btnSetPw.Font = $dFont
        $btnSetPw.Location = New-Object System.Drawing.Point(80, 125); $btnSetPw.Size = New-Object System.Drawing.Size(100, 30)
        $btnSetPw.Add_Click({
            if ($script:UMDlgPwTxt.Text -ne $script:UMDlgPwConfirm.Text) {
                [System.Windows.Forms.MessageBox]::Show('Passwords do not match.', 'Error', 'OK', 'Warning'); return
            }
            if ([string]::IsNullOrWhiteSpace($script:UMDlgPwTxt.Text)) {
                [System.Windows.Forms.MessageBox]::Show('Password cannot be empty.', 'Error', 'OK', 'Warning'); return
            }
            try {
                $result = net user $script:UMDlgPwUser $script:UMDlgPwTxt.Text 2>&1 | Out-String
                if ($LASTEXITCODE -ne 0) { throw $result }
                [System.Windows.Forms.MessageBox]::Show("Password reset for '$($script:UMDlgPwUser)'.", 'Done', 'OK', 'Information')
                $script:UMDlgPwTxt.FindForm().Close()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        })
        $dlgPwd.Controls.Add($btnSetPw)

        $btnCancelPw = New-Object System.Windows.Forms.Button
        $btnCancelPw.Text = 'Cancel'; $btnCancelPw.Font = $dFont
        $btnCancelPw.Location = New-Object System.Drawing.Point(190, 125); $btnCancelPw.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancelPw.DialogResult = 'Cancel'
        $dlgPwd.Controls.Add($btnCancelPw)
        $dlgPwd.CancelButton = $btnCancelPw

        $dlgPwd.ShowDialog() | Out-Null
        $dlgPwd.Dispose()
    })

    # ==================== Add User ====================
    $btnAddUser.Add_Click({
        $dlgAdd = New-Object System.Windows.Forms.Form
        $dlgAdd.Text = 'Add New Local User'
        $dlgAdd.Size = New-Object System.Drawing.Size(420, 360)
        $dlgAdd.StartPosition = 'CenterParent'
        $dlgAdd.FormBorderStyle = 'FixedDialog'
        $dlgAdd.MaximizeBox = $false; $dlgAdd.MinimizeBox = $false

        $dFont = New-Object System.Drawing.Font('Segoe UI', 9)
        $dY = 15

        $lblNewUser = New-Object System.Windows.Forms.Label
        $lblNewUser.Text = 'Username:'; $lblNewUser.Font = $dFont
        $lblNewUser.Location = New-Object System.Drawing.Point(15, $dY); $lblNewUser.AutoSize = $true
        $dlgAdd.Controls.Add($lblNewUser)
        $txtNewUser = New-Object System.Windows.Forms.TextBox
        $txtNewUser.Location = New-Object System.Drawing.Point(120, ($dY - 2)); $txtNewUser.Size = New-Object System.Drawing.Size(265, 22)
        $dlgAdd.Controls.Add($txtNewUser)

        $dY += 35
        $lblNewFull = New-Object System.Windows.Forms.Label
        $lblNewFull.Text = 'Full Name:'; $lblNewFull.Font = $dFont
        $lblNewFull.Location = New-Object System.Drawing.Point(15, $dY); $lblNewFull.AutoSize = $true
        $dlgAdd.Controls.Add($lblNewFull)
        $txtNewFull = New-Object System.Windows.Forms.TextBox
        $txtNewFull.Location = New-Object System.Drawing.Point(120, ($dY - 2)); $txtNewFull.Size = New-Object System.Drawing.Size(265, 22)
        $dlgAdd.Controls.Add($txtNewFull)

        $dY += 35
        $lblNewPwd = New-Object System.Windows.Forms.Label
        $lblNewPwd.Text = 'Password:'; $lblNewPwd.Font = $dFont
        $lblNewPwd.Location = New-Object System.Drawing.Point(15, $dY); $lblNewPwd.AutoSize = $true
        $dlgAdd.Controls.Add($lblNewPwd)
        $txtNewPwd = New-Object System.Windows.Forms.TextBox
        $txtNewPwd.Location = New-Object System.Drawing.Point(120, ($dY - 2)); $txtNewPwd.Size = New-Object System.Drawing.Size(265, 22)
        $txtNewPwd.UseSystemPasswordChar = $true
        $dlgAdd.Controls.Add($txtNewPwd)

        $dY += 35
        $lblNewDesc = New-Object System.Windows.Forms.Label
        $lblNewDesc.Text = 'Description:'; $lblNewDesc.Font = $dFont
        $lblNewDesc.Location = New-Object System.Drawing.Point(15, $dY); $lblNewDesc.AutoSize = $true
        $dlgAdd.Controls.Add($lblNewDesc)
        $txtNewDesc = New-Object System.Windows.Forms.TextBox
        $txtNewDesc.Location = New-Object System.Drawing.Point(120, ($dY - 2)); $txtNewDesc.Size = New-Object System.Drawing.Size(265, 22)
        $dlgAdd.Controls.Add($txtNewDesc)

        $dY += 35
        $chkAdmin = New-Object System.Windows.Forms.CheckBox
        $chkAdmin.Text = 'Add to Administrators group'; $chkAdmin.Font = $dFont
        $chkAdmin.Location = New-Object System.Drawing.Point(15, $dY); $chkAdmin.AutoSize = $true
        $dlgAdd.Controls.Add($chkAdmin)

        $dY += 30
        $chkNoExpire = New-Object System.Windows.Forms.CheckBox
        $chkNoExpire.Text = 'Password never expires'; $chkNoExpire.Font = $dFont
        $chkNoExpire.Location = New-Object System.Drawing.Point(15, $dY); $chkNoExpire.AutoSize = $true
        $chkNoExpire.Checked = $true
        $dlgAdd.Controls.Add($chkNoExpire)

        $dY += 35
        $btnCreate = New-Object System.Windows.Forms.Button
        $btnCreate.Text = 'Create User'; $btnCreate.Font = $dFont
        $btnCreate.Location = New-Object System.Drawing.Point(15, $dY); $btnCreate.Size = New-Object System.Drawing.Size(100, 30)
        $btnCreate.DialogResult = 'OK'
        $dlgAdd.Controls.Add($btnCreate)

        $btnCancelAdd = New-Object System.Windows.Forms.Button
        $btnCancelAdd.Text = 'Cancel'; $btnCancelAdd.Font = $dFont
        $btnCancelAdd.Location = New-Object System.Drawing.Point(125, $dY); $btnCancelAdd.Size = New-Object System.Drawing.Size(80, 30)
        $btnCancelAdd.DialogResult = 'Cancel'
        $dlgAdd.Controls.Add($btnCancelAdd)

        $dlgAdd.AcceptButton = $btnCreate; $dlgAdd.CancelButton = $btnCancelAdd

        if ($dlgAdd.ShowDialog() -eq 'OK') {
            $newUserName = $txtNewUser.Text.Trim()
            $newFullName = $txtNewFull.Text.Trim()
            $newPwd = $txtNewPwd.Text
            $newDesc = $txtNewDesc.Text.Trim()
            $addAdmin = $chkAdmin.Checked
            $noPwdExpire = $chkNoExpire.Checked

            if ([string]::IsNullOrWhiteSpace($newUserName)) {
                [System.Windows.Forms.MessageBox]::Show('Username is required.', 'Error', 'OK', 'Warning'); return
            }
            try {
                $cmd = "net user `"$newUserName`" `"$newPwd`" /add"
                if ($newFullName) { $cmd += " /fullname:`"$newFullName`"" }
                if ($newDesc) { $cmd += " /comment:`"$newDesc`"" }
                $result = cmd /c $cmd 2>&1 | Out-String
                if ($LASTEXITCODE -ne 0) { throw $result }
                if ($noPwdExpire) {
                    $wmic = cmd /c "wmic useraccount where `"Name='$newUserName'`" set PasswordExpires=False" 2>&1 | Out-String
                }
                if ($addAdmin) {
                    $grpResult = net localgroup Administrators $newUserName /add 2>&1 | Out-String
                    if ($LASTEXITCODE -ne 0) {
                        [System.Windows.Forms.MessageBox]::Show("User created but failed to add to Administrators:`n$grpResult", 'Warning', 'OK', 'Warning')
                    }
                }
                [System.Windows.Forms.MessageBox]::Show("User '$newUserName' created.", 'Done', 'OK', 'Information')
                & $script:UMRefresh $script:UMTxtSearch.Text.Trim()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error creating user: $_", 'Error', 'OK', 'Error')
            }
        }
        $dlgAdd.Dispose()
    })

    # ==================== Remove User ====================
    $btnRemoveUser.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        if ($userName -eq $env:USERNAME) {
            [System.Windows.Forms.MessageBox]::Show("Cannot remove the currently logged-in user ($env:USERNAME).", 'Protected', 'OK', 'Warning'); return
        }
        if ([System.Windows.Forms.MessageBox]::Show("Remove user '$userName'?`n`nThis action cannot be undone.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $result = net user $userName /delete 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("User '$userName' removed.", 'Done', 'OK', 'Information')
            & $script:UMRefresh $script:UMTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Add to Group ====================
    $btnAddToGroup.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user first.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value

        $dlgGroup = New-Object System.Windows.Forms.Form
        $dlgGroup.Text = "Add '$userName' to Group"
        $dlgGroup.Size = New-Object System.Drawing.Size(350, 160)
        $dlgGroup.StartPosition = 'CenterParent'
        $dlgGroup.FormBorderStyle = 'FixedDialog'
        $dlgGroup.MaximizeBox = $false; $dlgGroup.MinimizeBox = $false

        $cmbGroups = New-Object System.Windows.Forms.ComboBox
        $cmbGroups.Location = New-Object System.Drawing.Point(15, 20); $cmbGroups.Size = New-Object System.Drawing.Size(300, 22)
        $cmbGroups.DropDownStyle = 'DropDownList'
        # Get groups via net localgroup
        try {
            $grpOutput = net localgroup 2>&1 | Out-String
            $lines = $grpOutput -split "`n"
            $capture = $false
            foreach ($line in $lines) {
                $trimmed = $line.Trim()
                if ($trimmed -match '^\*') {
                    $groupName = $trimmed.TrimStart('*')
                    $cmbGroups.Items.Add($groupName) | Out-Null
                }
            }
        } catch { }
        if ($cmbGroups.Items.Count -gt 0) { $cmbGroups.SelectedIndex = 0 }
        $dlgGroup.Controls.Add($cmbGroups)

        $btnGrpOK = New-Object System.Windows.Forms.Button
        $btnGrpOK.Text = 'Add'; $btnGrpOK.Location = New-Object System.Drawing.Point(15, 60); $btnGrpOK.Size = New-Object System.Drawing.Size(80, 30)
        $btnGrpOK.DialogResult = 'OK'
        $dlgGroup.Controls.Add($btnGrpOK)

        $btnGrpCancel = New-Object System.Windows.Forms.Button
        $btnGrpCancel.Text = 'Cancel'; $btnGrpCancel.Location = New-Object System.Drawing.Point(105, 60); $btnGrpCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnGrpCancel.DialogResult = 'Cancel'
        $dlgGroup.Controls.Add($btnGrpCancel)

        $dlgGroup.AcceptButton = $btnGrpOK; $dlgGroup.CancelButton = $btnGrpCancel

        if ($dlgGroup.ShowDialog() -eq 'OK' -and $cmbGroups.SelectedItem) {
            $groupName = $cmbGroups.SelectedItem
            try {
                $result = net localgroup "$groupName" $userName /add 2>&1 | Out-String
                if ($LASTEXITCODE -ne 0) { throw $result }
                [System.Windows.Forms.MessageBox]::Show("'$userName' added to '$groupName'.", 'Done', 'OK', 'Information')
                & $script:UMRefreshGroups
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        }
        $dlgGroup.Dispose()
    })

    # ==================== Remove from Group ====================
    $btnRemoveFromGroup.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user first.', 'Required', 'OK', 'Warning'); return
        }
        if ($script:UMGroupList.SelectedIndex -lt 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a group from the list.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        $groupName = $script:UMGroupList.SelectedItem
        if ([System.Windows.Forms.MessageBox]::Show("Remove '$userName' from '$groupName'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $result = net localgroup "$groupName" $userName /delete 2>&1 | Out-String
            if ($LASTEXITCODE -ne 0) { throw $result }
            [System.Windows.Forms.MessageBox]::Show("'$userName' removed from '$groupName'.", 'Done', 'OK', 'Information')
            & $script:UMRefreshGroups
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Auto Logon ====================
    $btnAutoLogon.Add_Click({
        $dlgAL = New-Object System.Windows.Forms.Form
        $dlgAL.Text = 'Auto Logon Configuration'
        $dlgAL.Size = New-Object System.Drawing.Size(440, 300)
        $dlgAL.StartPosition = 'CenterParent'
        $dlgAL.FormBorderStyle = 'FixedDialog'
        $dlgAL.MaximizeBox = $false; $dlgAL.MinimizeBox = $false

        $alFont = New-Object System.Drawing.Font('Segoe UI', 9)
        $winlogonPath = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'

        $curEnabled = $false; $curDomain = ''; $curUser = ''
        try {
            $wlProps = Get-ItemProperty -Path $winlogonPath -ErrorAction SilentlyContinue
            if ($wlProps.AutoAdminLogon -eq '1') { $curEnabled = $true }
            $curDomain = $wlProps.DefaultDomainName; $curUser = $wlProps.DefaultUserName
        } catch { }

        $statusColor = if ($curEnabled) { [System.Drawing.Color]::FromArgb(40, 200, 100) } else { [System.Drawing.Color]::FromArgb(200, 80, 80) }
        $statusText = if ($curEnabled) { 'ENABLED' } else { 'DISABLED' }

        $lblALStatus = New-Object System.Windows.Forms.Label
        $lblALStatus.Text = "Status: $statusText"
        $lblALStatus.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
        $lblALStatus.ForeColor = $statusColor
        $lblALStatus.Location = New-Object System.Drawing.Point(15, 15); $lblALStatus.AutoSize = $true
        $dlgAL.Controls.Add($lblALStatus)

        $lblALDomain = New-Object System.Windows.Forms.Label
        $lblALDomain.Text = 'Domain:'; $lblALDomain.Font = $alFont
        $lblALDomain.Location = New-Object System.Drawing.Point(15, 50); $lblALDomain.AutoSize = $true
        $dlgAL.Controls.Add($lblALDomain)
        $txtALDomain = New-Object System.Windows.Forms.TextBox
        $txtALDomain.Location = New-Object System.Drawing.Point(100, 48); $txtALDomain.Size = New-Object System.Drawing.Size(310, 22)
        $txtALDomain.Text = if ($curDomain) { $curDomain } else { $env:COMPUTERNAME }
        $dlgAL.Controls.Add($txtALDomain)

        $lblALUser = New-Object System.Windows.Forms.Label
        $lblALUser.Text = 'Username:'; $lblALUser.Font = $alFont
        $lblALUser.Location = New-Object System.Drawing.Point(15, 85); $lblALUser.AutoSize = $true
        $dlgAL.Controls.Add($lblALUser)
        $txtALUser = New-Object System.Windows.Forms.TextBox
        $txtALUser.Location = New-Object System.Drawing.Point(100, 83); $txtALUser.Size = New-Object System.Drawing.Size(310, 22)
        $txtALUser.Text = $curUser
        $dlgAL.Controls.Add($txtALUser)

        # Pre-fill with selected user
        if ($script:UMDgv.SelectedRows.Count -gt 0) {
            $txtALUser.Text = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        }

        $lblALPwd = New-Object System.Windows.Forms.Label
        $lblALPwd.Text = 'Password:'; $lblALPwd.Font = $alFont
        $lblALPwd.Location = New-Object System.Drawing.Point(15, 120); $lblALPwd.AutoSize = $true
        $dlgAL.Controls.Add($lblALPwd)
        $txtALPwd = New-Object System.Windows.Forms.TextBox
        $txtALPwd.Location = New-Object System.Drawing.Point(100, 118); $txtALPwd.Size = New-Object System.Drawing.Size(310, 22)
        $txtALPwd.UseSystemPasswordChar = $true
        $dlgAL.Controls.Add($txtALPwd)

        $script:UMALTxtDomain = $txtALDomain; $script:UMALTxtUser = $txtALUser
        $script:UMALTxtPwd = $txtALPwd; $script:UMALLblStatus = $lblALStatus

        $btnALEnable = New-Object System.Windows.Forms.Button
        $btnALEnable.Text = 'Enable'; $btnALEnable.Font = $alFont
        $btnALEnable.Location = New-Object System.Drawing.Point(15, 165); $btnALEnable.Size = New-Object System.Drawing.Size(120, 30)
        $dlgAL.Controls.Add($btnALEnable)

        $btnALDisable = New-Object System.Windows.Forms.Button
        $btnALDisable.Text = 'Disable'; $btnALDisable.Font = $alFont
        $btnALDisable.Location = New-Object System.Drawing.Point(145, 165); $btnALDisable.Size = New-Object System.Drawing.Size(120, 30)
        $dlgAL.Controls.Add($btnALDisable)

        $btnALClose = New-Object System.Windows.Forms.Button
        $btnALClose.Text = 'Close'; $btnALClose.Font = $alFont
        $btnALClose.Location = New-Object System.Drawing.Point(320, 165); $btnALClose.Size = New-Object System.Drawing.Size(80, 30)
        $btnALClose.DialogResult = 'Cancel'
        $dlgAL.Controls.Add($btnALClose)
        $dlgAL.CancelButton = $btnALClose

        $btnALEnable.Add_Click({
            if ([string]::IsNullOrWhiteSpace($script:UMALTxtUser.Text)) {
                [System.Windows.Forms.MessageBox]::Show('Username is required.', 'Error', 'OK', 'Warning'); return
            }
            try {
                $rp = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
                Set-ItemProperty -Path $rp -Name 'AutoAdminLogon' -Value '1' -ErrorAction Stop
                Set-ItemProperty -Path $rp -Name 'DefaultDomainName' -Value $script:UMALTxtDomain.Text -ErrorAction Stop
                Set-ItemProperty -Path $rp -Name 'DefaultUserName' -Value $script:UMALTxtUser.Text -ErrorAction Stop
                Set-ItemProperty -Path $rp -Name 'DefaultPassword' -Value $script:UMALTxtPwd.Text -ErrorAction Stop
                $script:UMALLblStatus.Text = 'Status: ENABLED'
                $script:UMALLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                [System.Windows.Forms.MessageBox]::Show('Auto Logon enabled. Takes effect on next restart.', 'Done', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_`nYou may need to run as Administrator.", 'Error', 'OK', 'Error')
            }
        })

        $btnALDisable.Add_Click({
            try {
                $rp = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'
                Set-ItemProperty -Path $rp -Name 'AutoAdminLogon' -Value '0' -ErrorAction Stop
                Remove-ItemProperty -Path $rp -Name 'DefaultPassword' -ErrorAction SilentlyContinue
                $script:UMALLblStatus.Text = 'Status: DISABLED'
                $script:UMALLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
                [System.Windows.Forms.MessageBox]::Show('Auto Logon disabled.', 'Done', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        })

        $dlgAL.ShowDialog() | Out-Null
        $dlgAL.Dispose()
    })

    # ==================== User Profile ====================
    $btnUserProfile.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user first.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        $profilePath = "C:\Users\$userName"

        $dlgProfile = New-Object System.Windows.Forms.Form
        $dlgProfile.Text = "User Profile - $userName"
        $dlgProfile.Size = New-Object System.Drawing.Size(450, 300)
        $dlgProfile.StartPosition = 'CenterParent'
        $dlgProfile.FormBorderStyle = 'FixedDialog'
        $dlgProfile.MaximizeBox = $false; $dlgProfile.MinimizeBox = $false

        $txtProfileInfo = New-Object System.Windows.Forms.TextBox
        $txtProfileInfo.Location = New-Object System.Drawing.Point(15, 15)
        $txtProfileInfo.Size = New-Object System.Drawing.Size(405, 190)
        $txtProfileInfo.Multiline = $true; $txtProfileInfo.ReadOnly = $true
        $txtProfileInfo.ScrollBars = 'Vertical'; $txtProfileInfo.WordWrap = $true
        $txtProfileInfo.Font = New-Object System.Drawing.Font('Consolas', 9.5)
        $dlgProfile.Controls.Add($txtProfileInfo)

        $info = "Profile Path:   $profilePath`r`n"
        if (Test-Path $profilePath) {
            $info += "Path Exists:    Yes`r`n"
            try {
                $folderInfo = Get-Item $profilePath -ErrorAction Stop
                $info += "Created:        $($folderInfo.CreationTime)`r`n"
                $info += "Last Modified:  $($folderInfo.LastWriteTime)`r`n`r`n"
                try {
                    $size = (Get-ChildItem $profilePath -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum -ErrorAction SilentlyContinue).Sum
                    if ($size) {
                        $sizeMB = [math]::Round($size / 1MB, 2)
                        $sizeGB = [math]::Round($size / 1GB, 2)
                        $info += "Profile Size:   $sizeMB MB ($sizeGB GB)`r`n"
                    } else { $info += "Profile Size:   Access denied or empty`r`n" }
                } catch { $info += "Profile Size:   Unable to calculate`r`n" }
                $info += "`r`nKey Folders:`r`n"
                foreach ($sub in @('Desktop','Documents','Downloads','AppData','Pictures','Videos','Music')) {
                    if (Test-Path (Join-Path $profilePath $sub)) { $info += "  [+] $sub`r`n" }
                }
            } catch { $info += "Error reading profile: $_`r`n" }
        } else {
            $info += "Path Exists:    No`r`nUser may not have logged in yet."
        }
        $txtProfileInfo.Text = $info

        $script:UMProfilePath = $profilePath
        $btnOpenFolder = New-Object System.Windows.Forms.Button
        $btnOpenFolder.Text = 'Open Folder'; $btnOpenFolder.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnOpenFolder.Location = New-Object System.Drawing.Point(15, 220); $btnOpenFolder.Size = New-Object System.Drawing.Size(100, 30)
        $btnOpenFolder.Enabled = (Test-Path $profilePath)
        $btnOpenFolder.Add_Click({ Start-Process 'explorer.exe' -ArgumentList $script:UMProfilePath })
        $dlgProfile.Controls.Add($btnOpenFolder)

        $btnCloseP = New-Object System.Windows.Forms.Button
        $btnCloseP.Text = 'Close'; $btnCloseP.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCloseP.Location = New-Object System.Drawing.Point(125, 220); $btnCloseP.Size = New-Object System.Drawing.Size(80, 30)
        $btnCloseP.DialogResult = 'Cancel'
        $dlgProfile.Controls.Add($btnCloseP)
        $dlgProfile.CancelButton = $btnCloseP

        $dlgProfile.ShowDialog() | Out-Null
        $dlgProfile.Dispose()
    })

    # ==================== Unlock Account ====================
    $btnUnlockAccount.Add_Click({
        if ($script:UMDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a user first.', 'Required', 'OK', 'Warning'); return
        }
        $userName = $script:UMDgv.SelectedRows[0].Cells['Username'].Value
        try {
            $isLocked = $false
            try {
                $netOutput = net user $userName 2>&1 | Out-String
                if ($netOutput -match 'Account active\s+No') { $isLocked = $true }
                if ($netOutput -match 'Account lockout\s+Yes') { $isLocked = $true }
            } catch { }
            if ($isLocked) {
                if ([System.Windows.Forms.MessageBox]::Show("Account '$userName' appears locked/disabled. Unlock it?", 'Locked', 'YesNo', 'Question') -eq 'Yes') {
                    $result = net user $userName /active:yes 2>&1 | Out-String
                    if ($LASTEXITCODE -ne 0) { throw $result }
                    [System.Windows.Forms.MessageBox]::Show("Account '$userName' unlocked.", 'Done', 'OK', 'Information')
                    & $script:UMRefresh $script:UMTxtSearch.Text.Trim()
                }
            } else {
                [System.Windows.Forms.MessageBox]::Show("Account '$userName' is not locked.", 'Info', 'OK', 'Information')
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Export CSV ====================
    $btnExportCSV.Add_Click({
        if ($script:UMDgv.Rows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No users to export.', 'Info', 'OK', 'Information'); return
        }
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'CSV Files (*.csv)|*.csv|All Files (*.*)|*.*'
        $sfd.FileName = "LocalUsers_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        $sfd.Title = 'Export Users to CSV'
        if ($sfd.ShowDialog() -eq 'OK') {
            try {
                $csvData = @()
                foreach ($row in $script:UMDgv.Rows) {
                    $csvData += [PSCustomObject]@{
                        Username = $row.Cells['Username'].Value; FullName = $row.Cells['FullName'].Value
                        Enabled = $row.Cells['Enabled'].Value; LastLogon = $row.Cells['LastLogon'].Value
                        Description = $row.Cells['Description'].Value
                    }
                }
                $csvData | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8 -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Exported $($csvData.Count) users to:`n$($sfd.FileName)", 'Done', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        }
    })

    # ==================== Initial Load ====================
    & $script:UMRefresh ''

    return $panel
}
