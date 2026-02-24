#=======================================================
#  WinToolkit v2.0 - Security Baseline Module
#=======================================================

$script:SBSnapshotPath = 'C:\ProgramData\WinToolkit\BaselineSnapshots'

# ---------- Baseline Scan (reusable by FleetManager) ----------

$script:SBScanBaseline = {
    $results = @()

    # 1. SMBv1 Disabled
    try {
        $smb1Disabled = $false
        try {
            $smbConfig = Get-SmbServerConfiguration -ErrorAction Stop
            $smb1Disabled = -not $smbConfig.EnableSMB1Protocol
        } catch {
            $regPath = 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'
            $val = Get-ItemProperty -Path $regPath -Name 'SMB1' -ErrorAction SilentlyContinue
            if ($val -and $val.SMB1 -eq 0) { $smb1Disabled = $true }
            else {
                $val2 = Get-ItemProperty -Path $regPath -Name 'EnableSMB1Protocol' -ErrorAction SilentlyContinue
                if ($val2 -and $val2.EnableSMB1Protocol -eq 0) { $smb1Disabled = $true }
            }
        }
        $results += [PSCustomObject]@{
            Check     = 'SMBv1 Disabled'
            Compliant = $smb1Disabled
            Details   = if ($smb1Disabled) { 'SMB1 protocol is disabled' } else { 'SMB1 protocol is ENABLED (security risk)' }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'SMBv1 Disabled'; Compliant = $false; Details = "Error: $($_.Exception.Message)" }
    }

    # 2. Firewall Enabled (all profiles)
    try {
        $profiles = Get-NetFirewallProfile -ErrorAction Stop
        $allEnabled = $true
        $disabledNames = @()
        foreach ($p in $profiles) {
            if (-not $p.Enabled) { $allEnabled = $false; $disabledNames += $p.Name }
        }
        $results += [PSCustomObject]@{
            Check     = 'Firewall Enabled'
            Compliant = $allEnabled
            Details   = if ($allEnabled) { 'All profiles enabled' } else { "Disabled: $($disabledNames -join ', ')" }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'Firewall Enabled'; Compliant = $false; Details = "Error: $($_.Exception.Message)" }
    }

    # 3. Defender RTP
    try {
        $mpPref = Get-MpPreference -ErrorAction Stop
        $rtpEnabled = [bool]$mpPref.RealTimeMonitoringEnabled
        $results += [PSCustomObject]@{
            Check     = 'Defender RTP'
            Compliant = $rtpEnabled
            Details   = if ($rtpEnabled) { 'Real-time protection enabled' } else { 'Real-time protection DISABLED' }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'Defender RTP'; Compliant = $false; Details = 'Defender not available' }
    }

    # 4. Password Policy
    try {
        $netAccounts = & net accounts 2>&1
        $minLen = 0; $maxAge = 999
        foreach ($line in $netAccounts) {
            if ($line -match 'Minimum password length\s*:\s*(\d+)') { $minLen = [int]$Matches[1] }
            if ($line -match 'Maximum password age.*?:\s*(\d+)') { $maxAge = [int]$Matches[1] }
        }
        $passOK = ($minLen -ge 8) -and ($maxAge -le 90)
        $results += [PSCustomObject]@{
            Check     = 'Password Policy'
            Compliant = $passOK
            Details   = "MinLength=$minLen (req 8), MaxAge=$maxAge days (req <=90)"
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'Password Policy'; Compliant = $false; Details = "Error: $($_.Exception.Message)" }
    }

    # 5. Audit Logon
    try {
        $auditOut = & auditpol /get /subcategory:"Logon" 2>&1
        $auditLine = ($auditOut | Where-Object { $_ -match 'Logon' -and $_ -notmatch 'Subcategory' }) | Select-Object -First 1
        $auditEnabled = $false
        if ($auditLine -match 'Success|Failure') { $auditEnabled = $true }
        $results += [PSCustomObject]@{
            Check     = 'Audit Logon'
            Compliant = $auditEnabled
            Details   = if ($auditEnabled) { ($auditLine -replace '^\s+', '').Trim() } else { 'Logon auditing not configured' }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'Audit Logon'; Compliant = $false; Details = "Error: $($_.Exception.Message)" }
    }

    # 6. Guest Account Disabled
    try {
        $guest = Get-LocalUser -Name 'Guest' -ErrorAction Stop
        $guestDisabled = -not $guest.Enabled
        $results += [PSCustomObject]@{
            Check     = 'Guest Disabled'
            Compliant = $guestDisabled
            Details   = if ($guestDisabled) { 'Guest account is disabled' } else { 'Guest account is ENABLED' }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'Guest Disabled'; Compliant = $true; Details = 'Guest account not found (OK)' }
    }

    # 7. UAC Enabled
    try {
        $uacPath = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
        $uac = Get-ItemProperty -Path $uacPath -Name 'EnableLUA' -ErrorAction Stop
        $uacOn = ($uac.EnableLUA -eq 1)
        $results += [PSCustomObject]@{
            Check     = 'UAC Enabled'
            Compliant = $uacOn
            Details   = if ($uacOn) { 'UAC is enabled' } else { 'UAC is DISABLED' }
        }
    } catch {
        $results += [PSCustomObject]@{ Check = 'UAC Enabled'; Compliant = $false; Details = "Error: $($_.Exception.Message)" }
    }

    return $results
}

# ---------- Apply Individual Checks ----------

$script:SBApplyChecks = {
    param([string[]]$CheckNames)

    $changes = @()

    foreach ($checkName in $CheckNames) {
        try {
            switch ($checkName) {
                'SMBv1 Disabled' {
                    $regPath = 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters'
                    $prev = (Get-ItemProperty -Path $regPath -Name 'SMB1' -ErrorAction SilentlyContinue).SMB1
                    Set-ItemProperty -Path $regPath -Name 'SMB1' -Value 0 -Type DWord -Force
                    try { Set-SmbServerConfiguration -EnableSMB1Protocol $false -Force -ErrorAction SilentlyContinue } catch { }
                    $changes += @{
                        Check = 'SMBv1 Disabled'; PreviousValue = $prev; NewValue = 0
                        RegistryPath = $regPath; RegistryName = 'SMB1'
                    }
                }
                'Firewall Enabled' {
                    $profiles = Get-NetFirewallProfile
                    foreach ($p in $profiles) {
                        if (-not $p.Enabled) {
                            $changes += @{
                                Check = "Firewall - $($p.Name)"; PreviousValue = $false; NewValue = $true
                                RegistryPath = ''; RegistryName = $p.Name
                            }
                            Set-NetFirewallProfile -Name $p.Name -Enabled True
                        }
                    }
                }
                'Defender RTP' {
                    $mpPref = Get-MpPreference -ErrorAction Stop
                    $prev = $mpPref.RealTimeMonitoringEnabled
                    Set-MpPreference -DisableRealtimeMonitoring $false -ErrorAction Stop
                    $changes += @{
                        Check = 'Defender RTP'; PreviousValue = $prev; NewValue = $true
                        RegistryPath = ''; RegistryName = 'RealTimeMonitoringEnabled'
                    }
                }
                'Password Policy' {
                    $netAccounts = & net accounts 2>&1
                    $minLen = 0; $maxAge = 999
                    foreach ($line in $netAccounts) {
                        if ($line -match 'Minimum password length\s*:\s*(\d+)') { $minLen = [int]$Matches[1] }
                        if ($line -match 'Maximum password age.*?:\s*(\d+)') { $maxAge = [int]$Matches[1] }
                    }
                    if ($minLen -lt 8) {
                        $changes += @{ Check = 'Password MinLength'; PreviousValue = $minLen; NewValue = 8; RegistryPath = ''; RegistryName = '' }
                        & net accounts /minpwlen:8 2>&1 | Out-Null
                    }
                    if ($maxAge -gt 90) {
                        $changes += @{ Check = 'Password MaxAge'; PreviousValue = $maxAge; NewValue = 90; RegistryPath = ''; RegistryName = '' }
                        & net accounts /maxpwage:90 2>&1 | Out-Null
                    }
                }
                'Audit Logon' {
                    $prevOut = & auditpol /get /subcategory:"Logon" 2>&1
                    $changes += @{ Check = 'Audit Logon'; PreviousValue = ($prevOut -join ' '); NewValue = 'Success and Failure'; RegistryPath = ''; RegistryName = '' }
                    & auditpol /set /subcategory:"Logon" /success:enable /failure:enable 2>&1 | Out-Null
                }
                'Guest Disabled' {
                    try {
                        $guest = Get-LocalUser -Name 'Guest' -ErrorAction Stop
                        $prev = $guest.Enabled
                        Disable-LocalUser -Name 'Guest' -ErrorAction Stop
                        $changes += @{ Check = 'Guest Disabled'; PreviousValue = $prev; NewValue = $false; RegistryPath = ''; RegistryName = '' }
                    } catch { }
                }
                'UAC Enabled' {
                    $uacPath = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
                    $prev = (Get-ItemProperty -Path $uacPath -Name 'EnableLUA' -ErrorAction SilentlyContinue).EnableLUA
                    Set-ItemProperty -Path $uacPath -Name 'EnableLUA' -Value 1 -Type DWord -Force
                    $changes += @{ Check = 'UAC Enabled'; PreviousValue = $prev; NewValue = 1; RegistryPath = $uacPath; RegistryName = 'EnableLUA' }
                }
            }
        } catch {
            Write-WTLog -Message "Failed to apply $checkName : $($_.Exception.Message)" -Level 'ERROR' -Module 'SecurityBaseline'
        }
    }

    return $changes
}

# ---------- Panel Builder ----------

function New-SecurityBaselinePanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:SBOnBack = $OnBack

    # Ensure snapshot directory exists
    if (-not (Test-Path $script:SBSnapshotPath)) {
        try { New-Item -ItemType Directory -Path $script:SBSnapshotPath -Force | Out-Null } catch { }
    }

    # DGV styling helper
    $script:SBStyleDgv = {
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
    $btnBack.Add_Click({ & $script:SBOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Security Baseline'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(200, 70, 70)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Left: Current State GroupBox ====================
    $grpCurrent = New-Object System.Windows.Forms.GroupBox
    $grpCurrent.Text = 'Current State'
    $grpCurrent.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpCurrent.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpCurrent.Location = New-Object System.Drawing.Point(10, 55)
    $grpCurrent.Size = New-Object System.Drawing.Size(580, 340)
    $panel.Controls.Add($grpCurrent)

    $script:SBDgvState = New-Object System.Windows.Forms.DataGridView
    $script:SBDgvState.Location = New-Object System.Drawing.Point(10, 22)
    $script:SBDgvState.Size = New-Object System.Drawing.Size(555, 308)
    & $script:SBStyleDgv $script:SBDgvState
    $script:SBDgvState.Columns.Add('Check', 'Check') | Out-Null
    $script:SBDgvState.Columns.Add('Status', 'Status') | Out-Null
    $script:SBDgvState.Columns.Add('Details', 'Details') | Out-Null
    $script:SBDgvState.Columns['Check'].FillWeight = 25
    $script:SBDgvState.Columns['Status'].FillWeight = 15
    $script:SBDgvState.Columns['Details'].FillWeight = 60
    $grpCurrent.Controls.Add($script:SBDgvState)

    # ==================== Right: Actions GroupBox ====================
    $grpActions = New-Object System.Windows.Forms.GroupBox
    $grpActions.Text = 'Actions'
    $grpActions.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpActions.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpActions.Location = New-Object System.Drawing.Point(600, 55)
    $grpActions.Size = New-Object System.Drawing.Size(574, 340)
    $panel.Controls.Add($grpActions)

    $btnApplyAll = New-Object System.Windows.Forms.Button
    $btnApplyAll.Text = 'Apply Full Baseline'
    $btnApplyAll.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $btnApplyAll.ForeColor = [System.Drawing.Color]::White
    $btnApplyAll.BackColor = [System.Drawing.Color]::FromArgb(200, 70, 70)
    $btnApplyAll.FlatStyle = 'Flat'; $btnApplyAll.FlatAppearance.BorderSize = 0
    $btnApplyAll.Size = New-Object System.Drawing.Size(250, 35)
    $btnApplyAll.Location = New-Object System.Drawing.Point(10, 25)
    $btnApplyAll.Cursor = 'Hand'
    $grpActions.Controls.Add($btnApplyAll)

    $btnScanOnly = New-Object System.Windows.Forms.Button
    $btnScanOnly.Text = 'Scan Only'
    $btnScanOnly.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $btnScanOnly.ForeColor = [System.Drawing.Color]::White
    $btnScanOnly.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnScanOnly.FlatStyle = 'Flat'; $btnScanOnly.FlatAppearance.BorderSize = 0
    $btnScanOnly.Size = New-Object System.Drawing.Size(120, 35)
    $btnScanOnly.Location = New-Object System.Drawing.Point(270, 25)
    $btnScanOnly.Cursor = 'Hand'
    $grpActions.Controls.Add($btnScanOnly)

    $script:SBLblActionStatus = New-Object System.Windows.Forms.Label
    $script:SBLblActionStatus.Text = ''
    $script:SBLblActionStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:SBLblActionStatus.Location = New-Object System.Drawing.Point(400, 30)
    $script:SBLblActionStatus.Size = New-Object System.Drawing.Size(170, 25)
    $grpActions.Controls.Add($script:SBLblActionStatus)

    $script:SBClbChecks = New-Object System.Windows.Forms.CheckedListBox
    $script:SBClbChecks.Location = New-Object System.Drawing.Point(10, 70)
    $script:SBClbChecks.Size = New-Object System.Drawing.Size(550, 200)
    $script:SBClbChecks.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SBClbChecks.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:SBClbChecks.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $script:SBClbChecks.BorderStyle = 'None'
    $script:SBClbChecks.CheckOnClick = $true
    @('SMBv1 Disabled', 'Firewall Enabled', 'Defender RTP', 'Password Policy',
      'Audit Logon', 'Guest Disabled', 'UAC Enabled') | ForEach-Object {
        $script:SBClbChecks.Items.Add($_, $true) | Out-Null
    }
    $grpActions.Controls.Add($script:SBClbChecks)

    $btnApplySelected = New-Object System.Windows.Forms.Button
    $btnApplySelected.Text = 'Apply Selected'
    $btnApplySelected.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnApplySelected.ForeColor = [System.Drawing.Color]::White
    $btnApplySelected.BackColor = [System.Drawing.Color]::FromArgb(200, 120, 50)
    $btnApplySelected.FlatStyle = 'Flat'; $btnApplySelected.FlatAppearance.BorderSize = 0
    $btnApplySelected.Size = New-Object System.Drawing.Size(130, 30)
    $btnApplySelected.Location = New-Object System.Drawing.Point(10, 280)
    $btnApplySelected.Cursor = 'Hand'
    $grpActions.Controls.Add($btnApplySelected)

    # ==================== Bottom: Snapshots GroupBox ====================
    $grpSnapshots = New-Object System.Windows.Forms.GroupBox
    $grpSnapshots.Text = 'Baseline Snapshots (Rollback Points)'
    $grpSnapshots.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpSnapshots.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpSnapshots.Location = New-Object System.Drawing.Point(10, 400)
    $grpSnapshots.Size = New-Object System.Drawing.Size(1164, 350)
    $panel.Controls.Add($grpSnapshots)

    $script:SBDgvSnapshots = New-Object System.Windows.Forms.DataGridView
    $script:SBDgvSnapshots.Location = New-Object System.Drawing.Point(10, 22)
    $script:SBDgvSnapshots.Size = New-Object System.Drawing.Size(1140, 270)
    & $script:SBStyleDgv $script:SBDgvSnapshots
    $script:SBDgvSnapshots.Columns.Add('Date', 'Date') | Out-Null
    $script:SBDgvSnapshots.Columns.Add('Items', 'Items Changed') | Out-Null
    $script:SBDgvSnapshots.Columns.Add('Filename', 'Filename') | Out-Null
    $script:SBDgvSnapshots.Columns['Date'].FillWeight = 30
    $script:SBDgvSnapshots.Columns['Items'].FillWeight = 15
    $script:SBDgvSnapshots.Columns['Filename'].FillWeight = 55
    $grpSnapshots.Controls.Add($script:SBDgvSnapshots)

    $btnRestore = New-Object System.Windows.Forms.Button
    $btnRestore.Text = 'Restore Selected'
    $btnRestore.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRestore.ForeColor = [System.Drawing.Color]::White
    $btnRestore.BackColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
    $btnRestore.FlatStyle = 'Flat'; $btnRestore.FlatAppearance.BorderSize = 0
    $btnRestore.Size = New-Object System.Drawing.Size(130, 28)
    $btnRestore.Location = New-Object System.Drawing.Point(10, 298)
    $btnRestore.Cursor = 'Hand'
    $grpSnapshots.Controls.Add($btnRestore)

    $btnDeleteSnap = New-Object System.Windows.Forms.Button
    $btnDeleteSnap.Text = 'Delete Selected'
    $btnDeleteSnap.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnDeleteSnap.ForeColor = [System.Drawing.Color]::White
    $btnDeleteSnap.BackColor = [System.Drawing.Color]::FromArgb(180, 60, 60)
    $btnDeleteSnap.FlatStyle = 'Flat'; $btnDeleteSnap.FlatAppearance.BorderSize = 0
    $btnDeleteSnap.Size = New-Object System.Drawing.Size(130, 28)
    $btnDeleteSnap.Location = New-Object System.Drawing.Point(150, 298)
    $btnDeleteSnap.Cursor = 'Hand'
    $grpSnapshots.Controls.Add($btnDeleteSnap)

    $btnExportSnap = New-Object System.Windows.Forms.Button
    $btnExportSnap.Text = 'Export Snapshot'
    $btnExportSnap.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportSnap.ForeColor = [System.Drawing.Color]::White
    $btnExportSnap.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportSnap.FlatStyle = 'Flat'; $btnExportSnap.FlatAppearance.BorderSize = 0
    $btnExportSnap.Size = New-Object System.Drawing.Size(130, 28)
    $btnExportSnap.Location = New-Object System.Drawing.Point(290, 298)
    $btnExportSnap.Cursor = 'Hand'
    $grpSnapshots.Controls.Add($btnExportSnap)

    # ==================== Helper: Populate State DGV ====================
    $script:SBRefreshState = {
        $script:SBDgvState.Rows.Clear()
        $script:SBLblActionStatus.Text = 'Scanning...'
        $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50)
        $script:SBLblActionStatus.Parent.Parent.Refresh()

        try {
            $scanResults = & $script:SBScanBaseline
            foreach ($r in $scanResults) {
                $statusText = if ($r.Compliant) { 'PASS' } else { 'FAIL' }
                $idx = $script:SBDgvState.Rows.Add($r.Check, $statusText, $r.Details)
                if ($r.Compliant) {
                    $script:SBDgvState.Rows[$idx].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
                } else {
                    $script:SBDgvState.Rows[$idx].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
                }
            }
            $passCount = ($scanResults | Where-Object { $_.Compliant }).Count
            $script:SBLblActionStatus.Text = "$passCount / $($scanResults.Count) compliant"
            $script:SBLblActionStatus.ForeColor = if ($passCount -eq $scanResults.Count) {
                [System.Drawing.Color]::FromArgb(60, 190, 120)
            } else {
                [System.Drawing.Color]::FromArgb(220, 180, 50)
            }
            Write-WTLog -Message "Baseline scan: $passCount/$($scanResults.Count) compliant" -Module 'SecurityBaseline'
        } catch {
            $script:SBLblActionStatus.Text = "Error scanning"
            $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
            Write-WTLog -Message "Baseline scan error: $($_.Exception.Message)" -Level 'ERROR' -Module 'SecurityBaseline'
        }
    }

    # ==================== Helper: Refresh Snapshots DGV ====================
    $script:SBRefreshSnapshots = {
        $script:SBDgvSnapshots.Rows.Clear()
        if (-not (Test-Path $script:SBSnapshotPath)) { return }

        $files = Get-ChildItem -Path $script:SBSnapshotPath -Filter '*.json' -File -ErrorAction SilentlyContinue |
            Sort-Object LastWriteTime -Descending
        foreach ($f in $files) {
            try {
                $data = Get-Content $f.FullName -Raw | ConvertFrom-Json
                $changesCount = if ($data.Changes) { $data.Changes.Count } else { 0 }
                $timestamp = if ($data.Timestamp) { $data.Timestamp } else { $f.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss') }
                $script:SBDgvSnapshots.Rows.Add($timestamp, $changesCount, $f.Name) | Out-Null
            } catch {
                $script:SBDgvSnapshots.Rows.Add($f.LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss'), '?', $f.Name) | Out-Null
            }
        }
    }

    # ==================== Helper: Save Snapshot ====================
    $script:SBSaveSnapshot = {
        param($changes)
        if (-not (Test-Path $script:SBSnapshotPath)) {
            New-Item -ItemType Directory -Path $script:SBSnapshotPath -Force | Out-Null
        }
        $snapshot = @{
            Timestamp    = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss')
            ComputerName = $env:COMPUTERNAME
            Changes      = $changes
        }
        $fileName = "Baseline_{0}.json" -f (Get-Date -Format 'yyyyMMdd_HHmmss')
        $filePath = Join-Path $script:SBSnapshotPath $fileName
        $snapshot | ConvertTo-Json -Depth 5 | Out-File -FilePath $filePath -Encoding UTF8
        Write-WTLog -Message "Baseline snapshot saved: $fileName ($($changes.Count) changes)" -Module 'SecurityBaseline'
        return $filePath
    }

    # ==================== Scan Only ====================
    $btnScanOnly.Add_Click({ & $script:SBRefreshState })

    # ==================== Apply Full Baseline ====================
    $btnApplyAll.Add_Click({
        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "Apply all 7 security baseline checks?`nA rollback snapshot will be created first.",
            'Security Baseline', 'YesNo', 'Warning')
        if ($confirm -ne 'Yes') { return }

        $script:SBLblActionStatus.Text = 'Applying baseline...'
        $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50)
        $script:SBLblActionStatus.Parent.Parent.Refresh()

        $allChecks = @('SMBv1 Disabled', 'Firewall Enabled', 'Defender RTP', 'Password Policy',
                       'Audit Logon', 'Guest Disabled', 'UAC Enabled')
        $changes = & $script:SBApplyChecks $allChecks

        if ($changes.Count -gt 0) {
            & $script:SBSaveSnapshot $changes
        }

        & $script:SBRefreshState
        & $script:SBRefreshSnapshots
        $script:SBLblActionStatus.Text = "Applied: $($changes.Count) changes"
        Write-WTLog -Message "Full baseline applied: $($changes.Count) changes" -Module 'SecurityBaseline'
    })

    # ==================== Apply Selected ====================
    $btnApplySelected.Add_Click({
        $selected = @()
        for ($i = 0; $i -lt $script:SBClbChecks.Items.Count; $i++) {
            if ($script:SBClbChecks.GetItemChecked($i)) { $selected += $script:SBClbChecks.Items[$i] }
        }
        if ($selected.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No checks selected.', 'Security Baseline', 'OK', 'Warning')
            return
        }

        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "Apply $($selected.Count) selected check(s)?`nA rollback snapshot will be created.",
            'Security Baseline', 'YesNo', 'Question')
        if ($confirm -ne 'Yes') { return }

        $script:SBLblActionStatus.Text = 'Applying selected...'
        $script:SBLblActionStatus.Parent.Parent.Refresh()

        $changes = & $script:SBApplyChecks $selected

        if ($changes.Count -gt 0) {
            & $script:SBSaveSnapshot $changes
        }

        & $script:SBRefreshState
        & $script:SBRefreshSnapshots
        $script:SBLblActionStatus.Text = "Applied: $($changes.Count) changes"
        Write-WTLog -Message "Selected baseline applied ($($selected.Count) checks): $($changes.Count) changes" -Module 'SecurityBaseline'
    })

    # ==================== Restore Snapshot ====================
    $btnRestore.Add_Click({
        if ($script:SBDgvSnapshots.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a snapshot to restore.', 'Security Baseline', 'OK', 'Warning')
            return
        }

        $fileName = $script:SBDgvSnapshots.SelectedRows[0].Cells['Filename'].Value
        $filePath = Join-Path $script:SBSnapshotPath $fileName

        if (-not (Test-Path $filePath)) {
            [System.Windows.Forms.MessageBox]::Show('Snapshot file not found.', 'Error', 'OK', 'Error')
            return
        }

        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "Restore settings from snapshot:`n$fileName`n`nThis will revert the changes recorded in this snapshot.",
            'Restore Baseline', 'YesNo', 'Warning')
        if ($confirm -ne 'Yes') { return }

        $script:SBLblActionStatus.Text = 'Restoring...'
        $script:SBLblActionStatus.Parent.Parent.Refresh()

        try {
            $data = Get-Content $filePath -Raw | ConvertFrom-Json
            foreach ($change in $data.Changes) {
                try {
                    switch ($change.Check) {
                        'SMBv1 Disabled' {
                            if ($change.RegistryPath -and $change.RegistryName) {
                                Set-ItemProperty -Path $change.RegistryPath -Name $change.RegistryName -Value $change.PreviousValue -Force
                            }
                        }
                        { $_ -match '^Firewall' } {
                            $profileName = $change.RegistryName
                            Set-NetFirewallProfile -Name $profileName -Enabled ([bool]$change.PreviousValue)
                        }
                        'Defender RTP' {
                            $disable = -not [bool]$change.PreviousValue
                            Set-MpPreference -DisableRealtimeMonitoring $disable -ErrorAction Stop
                        }
                        'Password MinLength' {
                            & net accounts /minpwlen:$($change.PreviousValue) 2>&1 | Out-Null
                        }
                        'Password MaxAge' {
                            & net accounts /maxpwage:$($change.PreviousValue) 2>&1 | Out-Null
                        }
                        'Audit Logon' {
                            & auditpol /set /subcategory:"Logon" /success:disable /failure:disable 2>&1 | Out-Null
                        }
                        'Guest Disabled' {
                            if ($change.PreviousValue -eq $true) {
                                Enable-LocalUser -Name 'Guest' -ErrorAction SilentlyContinue
                            }
                        }
                        'UAC Enabled' {
                            if ($change.RegistryPath -and $change.RegistryName) {
                                Set-ItemProperty -Path $change.RegistryPath -Name $change.RegistryName -Value $change.PreviousValue -Force
                            }
                        }
                    }
                } catch {
                    Write-WTLog -Message "Restore failed for $($change.Check): $($_.Exception.Message)" -Level 'ERROR' -Module 'SecurityBaseline'
                }
            }

            & $script:SBRefreshState
            $script:SBLblActionStatus.Text = 'Snapshot restored'
            $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
            Write-WTLog -Message "Baseline snapshot restored: $fileName" -Module 'SecurityBaseline'
        } catch {
            $script:SBLblActionStatus.Text = 'Restore failed'
            $script:SBLblActionStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
            Write-WTLog -Message "Snapshot restore error: $($_.Exception.Message)" -Level 'ERROR' -Module 'SecurityBaseline'
        }
    })

    # ==================== Delete Snapshot ====================
    $btnDeleteSnap.Add_Click({
        if ($script:SBDgvSnapshots.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a snapshot to delete.', 'Security Baseline', 'OK', 'Warning')
            return
        }
        $fileName = $script:SBDgvSnapshots.SelectedRows[0].Cells['Filename'].Value
        $filePath = Join-Path $script:SBSnapshotPath $fileName

        $confirm = [System.Windows.Forms.MessageBox]::Show("Delete snapshot: $fileName ?", 'Confirm', 'YesNo', 'Warning')
        if ($confirm -ne 'Yes') { return }

        Remove-Item -Path $filePath -Force -ErrorAction SilentlyContinue
        & $script:SBRefreshSnapshots
        Write-WTLog -Message "Snapshot deleted: $fileName" -Module 'SecurityBaseline'
    })

    # ==================== Export Snapshot ====================
    $btnExportSnap.Add_Click({
        if ($script:SBDgvSnapshots.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a snapshot to export.', 'Security Baseline', 'OK', 'Warning')
            return
        }
        $fileName = $script:SBDgvSnapshots.SelectedRows[0].Cells['Filename'].Value
        $filePath = Join-Path $script:SBSnapshotPath $fileName

        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'JSON Files|*.json'
        $sfd.FileName = $fileName
        if ($sfd.ShowDialog() -eq 'OK') {
            Copy-Item -Path $filePath -Destination $sfd.FileName -Force
            Write-WTLog -Message "Snapshot exported: $($sfd.FileName)" -Module 'SecurityBaseline'
        }
    })

    # Initial load
    & $script:SBRefreshSnapshots

    return $panel
}
