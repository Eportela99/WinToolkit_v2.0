#=======================================================
#  WinToolkit v2.0 - Fleet Manager Module
#=======================================================

$script:FleetResults = @()
$script:FMCredential = $null
$script:FMComputers = @()

# ---------- Remote Execution Scriptblocks (self-contained for Invoke-Command) ----------

$script:FMHealthSnapshotSB = {
    $snapshot = [PSCustomObject]@{
        ComputerName    = $env:COMPUTERNAME
        Timestamp       = Get-Date
        OSVersion       = ''
        Uptime          = ''
        UptimeDays      = 0
        Disks           = @()
        TopCPU          = @()
        TopMemory       = @()
        CriticalEvents  = 0
        StaleServices   = @()
        DefenderStatus  = 'Unknown'
        DefenderRTP     = $false
        UpdateStatus    = ''
        NetworkAdapters = @()
    }
    try {
        $os = Get-CimInstance Win32_OperatingSystem
        $snapshot.OSVersion = "$($os.Caption) (Build $($os.BuildNumber))"
        $uptime = (Get-Date) - $os.LastBootUpTime
        $snapshot.Uptime = '{0}d {1}h {2}m' -f $uptime.Days, $uptime.Hours, $uptime.Minutes
        $snapshot.UptimeDays = $uptime.Days
    } catch { }
    try {
        $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
        $snapshot.Disks = @(foreach ($d in $disks) {
            $totalGB = [math]::Round($d.Size / 1GB, 1)
            $freeGB = [math]::Round($d.FreeSpace / 1GB, 1)
            $pctFree = if ($d.Size -gt 0) { [math]::Round(($d.FreeSpace / $d.Size) * 100, 1) } else { 0 }
            [PSCustomObject]@{ Drive = $d.DeviceID; Total = "$totalGB GB"; Free = "$freeGB GB"; PctFree = $pctFree; Warning = ($pctFree -lt 15) }
        })
    } catch { }
    try {
        $snapshot.TopCPU = @(Get-Process -ErrorAction SilentlyContinue | Sort-Object CPU -Descending | Select-Object -First 10 |
            ForEach-Object { [PSCustomObject]@{ Name = $_.ProcessName; CPU = [math]::Round($_.CPU, 1); Memory = '{0} MB' -f [math]::Round($_.WorkingSet64 / 1MB, 1) } })
    } catch { }
    try {
        $snapshot.TopMemory = @(Get-Process -ErrorAction SilentlyContinue | Sort-Object WorkingSet64 -Descending | Select-Object -First 10 |
            ForEach-Object { [PSCustomObject]@{ Name = $_.ProcessName; CPU = [math]::Round($_.CPU, 1); Memory = '{0} MB' -f [math]::Round($_.WorkingSet64 / 1MB, 1) } })
    } catch { }
    try {
        $events = Get-WinEvent -FilterHashtable @{LogName='System';Level=@(1,2);StartTime=(Get-Date).AddHours(-24)} -MaxEvents 20 -ErrorAction SilentlyContinue
        $snapshot.CriticalEvents = if ($events) { $events.Count } else { 0 }
    } catch { $snapshot.CriticalEvents = 0 }
    try {
        $snapshot.StaleServices = @(Get-Service -ErrorAction SilentlyContinue |
            Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' } |
            ForEach-Object { [PSCustomObject]@{ Name = $_.Name; DisplayName = $_.DisplayName; Status = $_.Status.ToString() } })
    } catch { }
    try {
        $defender = Get-MpComputerStatus -ErrorAction Stop
        $snapshot.DefenderStatus = if ($defender.AntivirusEnabled) { 'Enabled' } else { 'Disabled' }
        $snapshot.DefenderRTP = [bool]$defender.RealTimeProtectionEnabled
    } catch { $snapshot.DefenderStatus = 'Unknown' }
    try {
        $lastHF = Get-HotFix -ErrorAction SilentlyContinue | Sort-Object InstalledOn -Descending -ErrorAction SilentlyContinue | Select-Object -First 1
        if ($lastHF -and $lastHF.InstalledOn) {
            $days = ((Get-Date) - $lastHF.InstalledOn).Days
            $snapshot.UpdateStatus = "Last: $($lastHF.InstalledOn.ToString('yyyy-MM-dd')) ($days days ago)"
        } else { $snapshot.UpdateStatus = 'Unknown' }
    } catch { $snapshot.UpdateStatus = 'Unknown' }
    try {
        $adapters = Get-NetAdapter -ErrorAction Stop
        $snapshot.NetworkAdapters = @(foreach ($a in $adapters) {
            $ip4 = ''; try { $ipI = Get-NetIPAddress -InterfaceIndex $a.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue | Select-Object -First 1; if ($ipI) { $ip4 = $ipI.IPAddress } } catch { }
            [PSCustomObject]@{ Name = $a.Name; Status = $a.Status.ToString(); IPv4 = $ip4; Speed = if ($a.LinkSpeed) { $a.LinkSpeed } else { 'N/A' } }
        })
    } catch { }
    return $snapshot
}

$script:FMSecurityScanSB = {
    $results = @()
    try {
        $smb1Disabled = $false
        try { $smbConfig = Get-SmbServerConfiguration -ErrorAction Stop; $smb1Disabled = -not $smbConfig.EnableSMB1Protocol } catch {
            $val = Get-ItemProperty -Path 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters' -Name 'SMB1' -ErrorAction SilentlyContinue
            if ($val -and $val.SMB1 -eq 0) { $smb1Disabled = $true }
        }
        $results += [PSCustomObject]@{ Check = 'SMBv1 Disabled'; Compliant = $smb1Disabled; Details = if ($smb1Disabled) { 'Disabled' } else { 'ENABLED' } }
    } catch { $results += [PSCustomObject]@{ Check = 'SMBv1 Disabled'; Compliant = $false; Details = 'Error' } }
    try {
        $profiles = Get-NetFirewallProfile -ErrorAction Stop; $allOn = $true; $off = @()
        foreach ($p in $profiles) { if (-not $p.Enabled) { $allOn = $false; $off += $p.Name } }
        $results += [PSCustomObject]@{ Check = 'Firewall'; Compliant = $allOn; Details = if ($allOn) { 'All enabled' } else { "Off: $($off -join ', ')" } }
    } catch { $results += [PSCustomObject]@{ Check = 'Firewall'; Compliant = $false; Details = 'Error' } }
    try {
        $mp = Get-MpPreference -ErrorAction Stop; $rtp = [bool]$mp.RealTimeMonitoringEnabled
        $results += [PSCustomObject]@{ Check = 'Defender RTP'; Compliant = $rtp; Details = if ($rtp) { 'Enabled' } else { 'Disabled' } }
    } catch { $results += [PSCustomObject]@{ Check = 'Defender RTP'; Compliant = $false; Details = 'N/A' } }
    try {
        $na = & net accounts 2>&1; $ml = 0; $ma = 999
        foreach ($l in $na) { if ($l -match 'Minimum password length\s*:\s*(\d+)') { $ml = [int]$Matches[1] }; if ($l -match 'Maximum password age.*?:\s*(\d+)') { $ma = [int]$Matches[1] } }
        $results += [PSCustomObject]@{ Check = 'Password Policy'; Compliant = ($ml -ge 8 -and $ma -le 90); Details = "Min=$ml, MaxAge=$ma" }
    } catch { $results += [PSCustomObject]@{ Check = 'Password Policy'; Compliant = $false; Details = 'Error' } }
    try {
        $ao = & auditpol /get /subcategory:"Logon" 2>&1; $ae = $false
        $al = ($ao | Where-Object { $_ -match 'Logon' -and $_ -notmatch 'Subcategory' }) | Select-Object -First 1
        if ($al -match 'Success|Failure') { $ae = $true }
        $results += [PSCustomObject]@{ Check = 'Audit Logon'; Compliant = $ae; Details = if ($ae) { 'Configured' } else { 'Not configured' } }
    } catch { $results += [PSCustomObject]@{ Check = 'Audit Logon'; Compliant = $false; Details = 'Error' } }
    try {
        $g = Get-LocalUser -Name 'Guest' -ErrorAction Stop; $gd = -not $g.Enabled
        $results += [PSCustomObject]@{ Check = 'Guest Disabled'; Compliant = $gd; Details = if ($gd) { 'Disabled' } else { 'ENABLED' } }
    } catch { $results += [PSCustomObject]@{ Check = 'Guest Disabled'; Compliant = $true; Details = 'Not found' } }
    try {
        $uac = Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -Name 'EnableLUA' -ErrorAction Stop
        $uacOn = ($uac.EnableLUA -eq 1)
        $results += [PSCustomObject]@{ Check = 'UAC Enabled'; Compliant = $uacOn; Details = if ($uacOn) { 'Enabled' } else { 'Disabled' } }
    } catch { $results += [PSCustomObject]@{ Check = 'UAC Enabled'; Compliant = $false; Details = 'Error' } }
    return $results
}

$script:FMInstalledSoftwareSB = {
    $apps = @()
    $regPaths = @(
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    foreach ($rp in $regPaths) {
        try {
            $items = Get-ItemProperty -Path $rp -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName }
            foreach ($item in $items) {
                $apps += [PSCustomObject]@{
                    Name      = $item.DisplayName
                    Version   = $item.DisplayVersion
                    Publisher = $item.Publisher
                    InstallDate = $item.InstallDate
                }
            }
        } catch { }
    }
    return ($apps | Sort-Object Name -Unique)
}

$script:FMUpdateStatusSB = {
    $result = [PSCustomObject]@{
        ComputerName = $env:COMPUTERNAME
        LastHotfix   = ''
        HotfixDate   = $null
        DaysSince    = 0
        RecentHotfixes = @()
    }
    try {
        $hotfixes = Get-HotFix -ErrorAction SilentlyContinue | Sort-Object InstalledOn -Descending -ErrorAction SilentlyContinue
        if ($hotfixes -and $hotfixes.Count -gt 0) {
            $latest = $hotfixes | Select-Object -First 1
            $result.LastHotfix = $latest.HotFixID
            $result.HotfixDate = $latest.InstalledOn
            $result.DaysSince = if ($latest.InstalledOn) { ((Get-Date) - $latest.InstalledOn).Days } else { 0 }
            $result.RecentHotfixes = @($hotfixes | Select-Object -First 10 | ForEach-Object {
                [PSCustomObject]@{ ID = $_.HotFixID; InstalledOn = $_.InstalledOn; Description = $_.Description }
            })
        }
    } catch { }
    return $result
}

# ---------- Panel Builder ----------

function New-FleetManagerPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:FMOnBack = $OnBack

    # DGV styling helper
    $script:FMStyleDgv = {
        param($dgv)
        $dgv.ReadOnly = $true; $dgv.AllowUserToAddRows = $false
        $dgv.AllowUserToDeleteRows = $false; $dgv.SelectionMode = 'FullRowSelect'
        $dgv.MultiSelect = $true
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
    $btnBack.Add_Click({ & $script:FMOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Fleet Manager'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(140, 100, 220)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Top-Left: Computers GroupBox ====================
    $grpComputers = New-Object System.Windows.Forms.GroupBox
    $grpComputers.Text = 'Computers'
    $grpComputers.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpComputers.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpComputers.Location = New-Object System.Drawing.Point(10, 55)
    $grpComputers.Size = New-Object System.Drawing.Size(560, 280)
    $panel.Controls.Add($grpComputers)

    $script:FMDgvComputers = New-Object System.Windows.Forms.DataGridView
    $script:FMDgvComputers.Location = New-Object System.Drawing.Point(10, 22)
    $script:FMDgvComputers.Size = New-Object System.Drawing.Size(536, 200)
    & $script:FMStyleDgv $script:FMDgvComputers
    $script:FMDgvComputers.MultiSelect = $true
    $script:FMDgvComputers.Columns.Add('Computer', 'Computer') | Out-Null
    $script:FMDgvComputers.Columns.Add('Status', 'Status') | Out-Null
    $script:FMDgvComputers.Columns.Add('LastResult', 'Last Result') | Out-Null
    $script:FMDgvComputers.Columns['Computer'].FillWeight = 40
    $script:FMDgvComputers.Columns['Status'].FillWeight = 20
    $script:FMDgvComputers.Columns['LastResult'].FillWeight = 40
    $grpComputers.Controls.Add($script:FMDgvComputers)

    # Computer management buttons
    $btnAdd = New-Object System.Windows.Forms.Button
    $btnAdd.Text = 'Add'
    $btnAdd.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnAdd.ForeColor = [System.Drawing.Color]::White
    $btnAdd.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnAdd.FlatStyle = 'Flat'; $btnAdd.FlatAppearance.BorderSize = 0
    $btnAdd.Size = New-Object System.Drawing.Size(60, 26)
    $btnAdd.Location = New-Object System.Drawing.Point(10, 228)
    $btnAdd.Cursor = 'Hand'
    $grpComputers.Controls.Add($btnAdd)

    $btnImportCSV = New-Object System.Windows.Forms.Button
    $btnImportCSV.Text = 'Import CSV'
    $btnImportCSV.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnImportCSV.ForeColor = [System.Drawing.Color]::White
    $btnImportCSV.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnImportCSV.FlatStyle = 'Flat'; $btnImportCSV.FlatAppearance.BorderSize = 0
    $btnImportCSV.Size = New-Object System.Drawing.Size(85, 26)
    $btnImportCSV.Location = New-Object System.Drawing.Point(75, 228)
    $btnImportCSV.Cursor = 'Hand'
    $grpComputers.Controls.Add($btnImportCSV)

    $btnDetectAD = New-Object System.Windows.Forms.Button
    $btnDetectAD.Text = 'Detect AD'
    $btnDetectAD.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnDetectAD.ForeColor = [System.Drawing.Color]::White
    $btnDetectAD.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnDetectAD.FlatStyle = 'Flat'; $btnDetectAD.FlatAppearance.BorderSize = 0
    $btnDetectAD.Size = New-Object System.Drawing.Size(80, 26)
    $btnDetectAD.Location = New-Object System.Drawing.Point(165, 228)
    $btnDetectAD.Cursor = 'Hand'
    $grpComputers.Controls.Add($btnDetectAD)

    $btnRemove = New-Object System.Windows.Forms.Button
    $btnRemove.Text = 'Remove'
    $btnRemove.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnRemove.ForeColor = [System.Drawing.Color]::White
    $btnRemove.BackColor = [System.Drawing.Color]::FromArgb(180, 60, 60)
    $btnRemove.FlatStyle = 'Flat'; $btnRemove.FlatAppearance.BorderSize = 0
    $btnRemove.Size = New-Object System.Drawing.Size(70, 26)
    $btnRemove.Location = New-Object System.Drawing.Point(250, 228)
    $btnRemove.Cursor = 'Hand'
    $grpComputers.Controls.Add($btnRemove)

    $btnTestAll = New-Object System.Windows.Forms.Button
    $btnTestAll.Text = 'Test All'
    $btnTestAll.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnTestAll.ForeColor = [System.Drawing.Color]::White
    $btnTestAll.BackColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
    $btnTestAll.FlatStyle = 'Flat'; $btnTestAll.FlatAppearance.BorderSize = 0
    $btnTestAll.Size = New-Object System.Drawing.Size(70, 26)
    $btnTestAll.Location = New-Object System.Drawing.Point(325, 228)
    $btnTestAll.Cursor = 'Hand'
    $grpComputers.Controls.Add($btnTestAll)

    $script:FMLblCompCount = New-Object System.Windows.Forms.Label
    $script:FMLblCompCount.Text = '0 computers'
    $script:FMLblCompCount.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $script:FMLblCompCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:FMLblCompCount.Location = New-Object System.Drawing.Point(405, 232)
    $script:FMLblCompCount.Size = New-Object System.Drawing.Size(130, 18)
    $grpComputers.Controls.Add($script:FMLblCompCount)

    # ==================== Top-Right: Actions GroupBox ====================
    $grpActions = New-Object System.Windows.Forms.GroupBox
    $grpActions.Text = 'Actions'
    $grpActions.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpActions.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpActions.Location = New-Object System.Drawing.Point(580, 55)
    $grpActions.Size = New-Object System.Drawing.Size(594, 280)
    $panel.Controls.Add($grpActions)

    $lblAction = New-Object System.Windows.Forms.Label
    $lblAction.Text = 'Select Action:'
    $lblAction.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblAction.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblAction.Location = New-Object System.Drawing.Point(10, 25)
    $lblAction.Size = New-Object System.Drawing.Size(90, 22)
    $grpActions.Controls.Add($lblAction)

    $script:FMCmbAction = New-Object System.Windows.Forms.ComboBox
    $script:FMCmbAction.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $script:FMCmbAction.Location = New-Object System.Drawing.Point(105, 22)
    $script:FMCmbAction.Size = New-Object System.Drawing.Size(280, 28)
    $script:FMCmbAction.DropDownStyle = 'DropDownList'
    $script:FMCmbAction.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:FMCmbAction.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    @('Health Snapshot', 'Security Baseline Scan', 'Installed Software', 'Update Status') | ForEach-Object {
        $script:FMCmbAction.Items.Add($_) | Out-Null
    }
    $script:FMCmbAction.SelectedIndex = 0
    $grpActions.Controls.Add($script:FMCmbAction)

    $btnCredentials = New-Object System.Windows.Forms.Button
    $btnCredentials.Text = 'Credentials'
    $btnCredentials.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnCredentials.ForeColor = [System.Drawing.Color]::White
    $btnCredentials.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnCredentials.FlatStyle = 'Flat'; $btnCredentials.FlatAppearance.BorderSize = 0
    $btnCredentials.Size = New-Object System.Drawing.Size(100, 28)
    $btnCredentials.Location = New-Object System.Drawing.Point(395, 22)
    $btnCredentials.Cursor = 'Hand'
    $grpActions.Controls.Add($btnCredentials)

    $lblThrottle = New-Object System.Windows.Forms.Label
    $lblThrottle.Text = 'Throttle Limit:'
    $lblThrottle.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblThrottle.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblThrottle.Location = New-Object System.Drawing.Point(10, 60)
    $lblThrottle.Size = New-Object System.Drawing.Size(90, 22)
    $grpActions.Controls.Add($lblThrottle)

    $script:FMNudThrottle = New-Object System.Windows.Forms.NumericUpDown
    $script:FMNudThrottle.Location = New-Object System.Drawing.Point(105, 58)
    $script:FMNudThrottle.Size = New-Object System.Drawing.Size(60, 24)
    $script:FMNudThrottle.Minimum = 1; $script:FMNudThrottle.Maximum = 50; $script:FMNudThrottle.Value = 5
    $script:FMNudThrottle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:FMNudThrottle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpActions.Controls.Add($script:FMNudThrottle)

    $script:FMBtnExecAll = New-Object System.Windows.Forms.Button
    $script:FMBtnExecAll.Text = 'Execute on All Online'
    $script:FMBtnExecAll.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $script:FMBtnExecAll.ForeColor = [System.Drawing.Color]::White
    $script:FMBtnExecAll.BackColor = [System.Drawing.Color]::FromArgb(140, 100, 220)
    $script:FMBtnExecAll.FlatStyle = 'Flat'; $script:FMBtnExecAll.FlatAppearance.BorderSize = 0
    $script:FMBtnExecAll.Size = New-Object System.Drawing.Size(200, 35)
    $script:FMBtnExecAll.Location = New-Object System.Drawing.Point(10, 95)
    $script:FMBtnExecAll.Cursor = 'Hand'
    $grpActions.Controls.Add($script:FMBtnExecAll)

    $script:FMBtnExecSelected = New-Object System.Windows.Forms.Button
    $script:FMBtnExecSelected.Text = 'Execute on Selected'
    $script:FMBtnExecSelected.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $script:FMBtnExecSelected.ForeColor = [System.Drawing.Color]::White
    $script:FMBtnExecSelected.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $script:FMBtnExecSelected.FlatStyle = 'Flat'; $script:FMBtnExecSelected.FlatAppearance.BorderSize = 0
    $script:FMBtnExecSelected.Size = New-Object System.Drawing.Size(200, 35)
    $script:FMBtnExecSelected.Location = New-Object System.Drawing.Point(220, 95)
    $script:FMBtnExecSelected.Cursor = 'Hand'
    $grpActions.Controls.Add($script:FMBtnExecSelected)

    $script:FMPrgExec = New-Object System.Windows.Forms.ProgressBar
    $script:FMPrgExec.Location = New-Object System.Drawing.Point(10, 145)
    $script:FMPrgExec.Size = New-Object System.Drawing.Size(570, 20)
    $script:FMPrgExec.Style = 'Continuous'
    $grpActions.Controls.Add($script:FMPrgExec)

    $script:FMLblExecStatus = New-Object System.Windows.Forms.Label
    $script:FMLblExecStatus.Text = 'Ready'
    $script:FMLblExecStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:FMLblExecStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:FMLblExecStatus.Location = New-Object System.Drawing.Point(10, 170)
    $script:FMLblExecStatus.Size = New-Object System.Drawing.Size(570, 22)
    $grpActions.Controls.Add($script:FMLblExecStatus)

    $script:FMLblCredStatus = New-Object System.Windows.Forms.Label
    $script:FMLblCredStatus.Text = 'Credentials: Current User'
    $script:FMLblCredStatus.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $script:FMLblCredStatus.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 140)
    $script:FMLblCredStatus.Location = New-Object System.Drawing.Point(10, 200)
    $script:FMLblCredStatus.Size = New-Object System.Drawing.Size(300, 18)
    $grpActions.Controls.Add($script:FMLblCredStatus)

    # ==================== Bottom: Results GroupBox ====================
    $grpResults = New-Object System.Windows.Forms.GroupBox
    $grpResults.Text = 'Results'
    $grpResults.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpResults.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpResults.Location = New-Object System.Drawing.Point(10, 340)
    $grpResults.Size = New-Object System.Drawing.Size(1164, 410)
    $panel.Controls.Add($grpResults)

    $script:FMDgvResults = New-Object System.Windows.Forms.DataGridView
    $script:FMDgvResults.Location = New-Object System.Drawing.Point(10, 22)
    $script:FMDgvResults.Size = New-Object System.Drawing.Size(1140, 340)
    & $script:FMStyleDgv $script:FMDgvResults
    $script:FMDgvResults.Columns.Add('RComputer', 'Computer') | Out-Null
    $script:FMDgvResults.Columns.Add('RStatus', 'Status') | Out-Null
    $script:FMDgvResults.Columns.Add('RAction', 'Action') | Out-Null
    $script:FMDgvResults.Columns.Add('RSummary', 'Summary') | Out-Null
    $script:FMDgvResults.Columns.Add('RTimestamp', 'Timestamp') | Out-Null
    $script:FMDgvResults.Columns['RComputer'].FillWeight = 18
    $script:FMDgvResults.Columns['RStatus'].FillWeight = 10
    $script:FMDgvResults.Columns['RAction'].FillWeight = 15
    $script:FMDgvResults.Columns['RSummary'].FillWeight = 40
    $script:FMDgvResults.Columns['RTimestamp'].FillWeight = 17
    $grpResults.Controls.Add($script:FMDgvResults)

    $btnExportCSV = New-Object System.Windows.Forms.Button
    $btnExportCSV.Text = 'Export CSV'
    $btnExportCSV.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportCSV.ForeColor = [System.Drawing.Color]::White
    $btnExportCSV.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportCSV.FlatStyle = 'Flat'; $btnExportCSV.FlatAppearance.BorderSize = 0
    $btnExportCSV.Size = New-Object System.Drawing.Size(100, 28)
    $btnExportCSV.Location = New-Object System.Drawing.Point(10, 368)
    $btnExportCSV.Cursor = 'Hand'
    $grpResults.Controls.Add($btnExportCSV)

    $btnExportHTML = New-Object System.Windows.Forms.Button
    $btnExportHTML.Text = 'Export HTML'
    $btnExportHTML.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportHTML.ForeColor = [System.Drawing.Color]::White
    $btnExportHTML.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportHTML.FlatStyle = 'Flat'; $btnExportHTML.FlatAppearance.BorderSize = 0
    $btnExportHTML.Size = New-Object System.Drawing.Size(100, 28)
    $btnExportHTML.Location = New-Object System.Drawing.Point(118, 368)
    $btnExportHTML.Cursor = 'Hand'
    $grpResults.Controls.Add($btnExportHTML)

    $btnClearResults = New-Object System.Windows.Forms.Button
    $btnClearResults.Text = 'Clear Results'
    $btnClearResults.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnClearResults.ForeColor = [System.Drawing.Color]::White
    $btnClearResults.BackColor = [System.Drawing.Color]::FromArgb(180, 60, 60)
    $btnClearResults.FlatStyle = 'Flat'; $btnClearResults.FlatAppearance.BorderSize = 0
    $btnClearResults.Size = New-Object System.Drawing.Size(100, 28)
    $btnClearResults.Location = New-Object System.Drawing.Point(226, 368)
    $btnClearResults.Cursor = 'Hand'
    $grpResults.Controls.Add($btnClearResults)

    # ==================== Helper: Update computer count ====================
    $script:FMUpdateCount = {
        $script:FMLblCompCount.Text = "$($script:FMDgvComputers.Rows.Count) computer(s)"
    }

    # ==================== Helper: Add computer to DGV ====================
    $script:FMAddComputer = {
        param([string]$Name)
        $trimmed = $Name.Trim()
        if ([string]::IsNullOrEmpty($trimmed)) { return }
        # Check for duplicates
        foreach ($row in $script:FMDgvComputers.Rows) {
            if ($row.Cells['Computer'].Value -eq $trimmed) { return }
        }
        $script:FMDgvComputers.Rows.Add($trimmed, 'Unknown', '') | Out-Null
        & $script:FMUpdateCount
    }

    # ==================== Helper: Generate summary from result data ====================
    $script:FMSummarize = {
        param($action, $data)
        switch ($action) {
            'Health Snapshot' {
                if ($data.OSVersion) {
                    $diskWarn = ($data.Disks | Where-Object { $_.Warning }).Count
                    "OS: $($data.OSVersion) | Uptime: $($data.Uptime) | DiskWarnings: $diskWarn | Events: $($data.CriticalEvents)"
                } else { 'No data returned' }
            }
            'Security Baseline Scan' {
                if ($data -is [array]) {
                    $pass = ($data | Where-Object { $_.Compliant }).Count
                    "$pass/$($data.Count) compliant"
                } else { 'No data returned' }
            }
            'Installed Software' {
                if ($data -is [array]) { "$($data.Count) applications found" } else { 'No data returned' }
            }
            'Update Status' {
                if ($data.LastHotfix) {
                    "Last: $($data.LastHotfix) on $($data.HotfixDate) ($($data.DaysSince) days ago)"
                } else { 'No data returned' }
            }
            default { 'Completed' }
        }
    }

    # ==================== Helper: Execute on computers ====================
    $script:FMExecuteOnComputers = {
        param([string[]]$Computers)

        $action = $script:FMCmbAction.SelectedItem.ToString()
        $throttle = [int]$script:FMNudThrottle.Value

        $scriptBlock = switch ($action) {
            'Health Snapshot'         { $script:FMHealthSnapshotSB }
            'Security Baseline Scan' { $script:FMSecurityScanSB }
            'Installed Software'     { $script:FMInstalledSoftwareSB }
            'Update Status'          { $script:FMUpdateStatusSB }
        }

        $script:FMBtnExecAll.Enabled = $false
        $script:FMBtnExecSelected.Enabled = $false
        $script:FMPrgExec.Value = 0
        $script:FMPrgExec.Maximum = $Computers.Count
        $script:FMLblExecStatus.Text = "Executing '$action' on $($Computers.Count) computer(s)..."
        $script:FMLblExecStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50)
        $script:FMLblExecStatus.Parent.Parent.Refresh()

        $remoteErrors = $null
        $params = @{
            ComputerName  = $Computers
            ScriptBlock   = $scriptBlock
            ThrottleLimit = $throttle
            ErrorAction   = 'SilentlyContinue'
            ErrorVariable = 'remoteErrors'
        }
        if ($script:FMCredential) { $params.Credential = $script:FMCredential }

        try {
            $results = Invoke-Command @params

            # Process successful results
            $processedComputers = @()
            foreach ($r in $results) {
                $computerName = $r.PSComputerName
                if (-not $computerName) { $computerName = 'Unknown' }
                $processedComputers += $computerName

                $fleetResult = [PSCustomObject]@{
                    ComputerName = $computerName
                    Status       = 'Success'
                    Action       = $action
                    Timestamp    = Get-Date
                    Data         = $r
                    Error        = ''
                }
                $script:FleetResults += $fleetResult

                $summary = & $script:FMSummarize $action $r
                $idx = $script:FMDgvResults.Rows.Add($computerName, 'Success', $action, $summary, (Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))
                $script:FMDgvResults.Rows[$idx].Cells['RStatus'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)

                # Update computer DGV last result
                foreach ($crow in $script:FMDgvComputers.Rows) {
                    if ($crow.Cells['Computer'].Value -eq $computerName) {
                        $crow.Cells['LastResult'].Value = 'Success'
                        $crow.Cells['Status'].Value = 'Online'
                        $crow.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
                    }
                }
            }

            # Mark unreachable computers
            foreach ($comp in $Computers) {
                if ($comp -notin $processedComputers) {
                    $errorMsg = ''
                    if ($remoteErrors) {
                        $relErr = $remoteErrors | Where-Object { $_.TargetObject -eq $comp -or $_.Exception.Message -match [regex]::Escape($comp) } | Select-Object -First 1
                        if ($relErr) { $errorMsg = $relErr.Exception.Message }
                    }
                    if (-not $errorMsg) { $errorMsg = 'Unreachable or WinRM not configured' }

                    $fleetResult = [PSCustomObject]@{
                        ComputerName = $comp; Status = 'Unreachable'; Action = $action
                        Timestamp = Get-Date; Data = $null; Error = $errorMsg
                    }
                    $script:FleetResults += $fleetResult

                    $idx = $script:FMDgvResults.Rows.Add($comp, 'Unreachable', $action, $errorMsg, (Get-Date).ToString('yyyy-MM-dd HH:mm:ss'))
                    $script:FMDgvResults.Rows[$idx].Cells['RStatus'].Style.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
                    $script:FMDgvResults.Rows[$idx].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)

                    foreach ($crow in $script:FMDgvComputers.Rows) {
                        if ($crow.Cells['Computer'].Value -eq $comp) {
                            $crow.Cells['Status'].Value = 'Offline'
                            $crow.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
                            $crow.Cells['LastResult'].Value = 'Unreachable'
                        }
                    }
                }
            }

            $successCount = ($results | Measure-Object).Count
            $failCount = $Computers.Count - $successCount
            $script:FMPrgExec.Value = $script:FMPrgExec.Maximum
            $script:FMLblExecStatus.Text = "Done: $successCount success, $failCount failed/unreachable"
            $script:FMLblExecStatus.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
            Write-WTLog -Message "Fleet execution '$action': $successCount success, $failCount failed on $($Computers.Count) computers" -Module 'FleetManager'
        } catch {
            $script:FMLblExecStatus.Text = "Error: $($_.Exception.Message)"
            $script:FMLblExecStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
            Write-WTLog -Message "Fleet execution error: $($_.Exception.Message)" -Level 'ERROR' -Module 'FleetManager'
        }

        $script:FMBtnExecAll.Enabled = $true
        $script:FMBtnExecSelected.Enabled = $true
    }

    # ==================== Button: Add Computer ====================
    $btnAdd.Add_Click({
        $inputForm = New-Object System.Windows.Forms.Form
        $inputForm.Text = 'Add Computer'
        $inputForm.Size = New-Object System.Drawing.Size(350, 150)
        $inputForm.StartPosition = 'CenterParent'
        $inputForm.FormBorderStyle = 'FixedDialog'
        $inputForm.MaximizeBox = $false; $inputForm.MinimizeBox = $false
        $inputForm.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

        $lblInput = New-Object System.Windows.Forms.Label
        $lblInput.Text = 'Computer Name or IP:'
        $lblInput.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblInput.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblInput.Location = New-Object System.Drawing.Point(15, 15)
        $lblInput.Size = New-Object System.Drawing.Size(300, 20)
        $inputForm.Controls.Add($lblInput)

        $txtInput = New-Object System.Windows.Forms.TextBox
        $txtInput.Location = New-Object System.Drawing.Point(15, 38)
        $txtInput.Size = New-Object System.Drawing.Size(300, 22)
        $txtInput.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $txtInput.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $inputForm.Controls.Add($txtInput)

        $btnOK = New-Object System.Windows.Forms.Button
        $btnOK.Text = 'Add'
        $btnOK.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnOK.ForeColor = [System.Drawing.Color]::White
        $btnOK.BackColor = [System.Drawing.Color]::FromArgb(140, 100, 220)
        $btnOK.FlatStyle = 'Flat'; $btnOK.FlatAppearance.BorderSize = 0
        $btnOK.Size = New-Object System.Drawing.Size(80, 28)
        $btnOK.Location = New-Object System.Drawing.Point(100, 72)
        $btnOK.DialogResult = 'OK'
        $inputForm.Controls.Add($btnOK)
        $inputForm.AcceptButton = $btnOK

        $btnCancel = New-Object System.Windows.Forms.Button
        $btnCancel.Text = 'Cancel'
        $btnCancel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCancel.ForeColor = [System.Drawing.Color]::White
        $btnCancel.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
        $btnCancel.FlatStyle = 'Flat'; $btnCancel.FlatAppearance.BorderSize = 0
        $btnCancel.Size = New-Object System.Drawing.Size(80, 28)
        $btnCancel.Location = New-Object System.Drawing.Point(190, 72)
        $btnCancel.DialogResult = 'Cancel'
        $inputForm.Controls.Add($btnCancel)

        if ($inputForm.ShowDialog() -eq 'OK' -and $txtInput.Text.Trim()) {
            # Support multiple entries separated by comma
            $entries = $txtInput.Text -split '[,;]'
            foreach ($entry in $entries) { & $script:FMAddComputer $entry.Trim() }
        }
        $inputForm.Dispose()
    })

    # ==================== Button: Import CSV ====================
    $btnImportCSV.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Filter = 'CSV Files|*.csv|Text Files|*.txt|All Files|*.*'
        if ($ofd.ShowDialog() -ne 'OK') { return }

        try {
            $csv = Import-Csv -Path $ofd.FileName -ErrorAction Stop
            $colName = ($csv | Get-Member -MemberType NoteProperty | Select-Object -First 1).Name
            if ($csv[0].PSObject.Properties.Name -contains 'ComputerName') { $colName = 'ComputerName' }
            foreach ($row in $csv) { & $script:FMAddComputer $row.$colName }
            $script:FMLblExecStatus.Text = "Imported $($csv.Count) entries from CSV"
            Write-WTLog -Message "Imported $($csv.Count) computers from CSV" -Module 'FleetManager'
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error importing CSV: $($_.Exception.Message)", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Button: Detect AD ====================
    $btnDetectAD.Add_Click({
        $script:FMLblExecStatus.Text = 'Detecting AD computers...'
        $script:FMLblExecStatus.Parent.Parent.Refresh()
        try {
            $adComputers = Get-ADComputer -Filter * -ErrorAction Stop | Select-Object -ExpandProperty Name
            foreach ($c in $adComputers) { & $script:FMAddComputer $c }
            $script:FMLblExecStatus.Text = "Found $($adComputers.Count) AD computers"
            Write-WTLog -Message "Detected $($adComputers.Count) AD computers" -Module 'FleetManager'
        } catch {
            [System.Windows.Forms.MessageBox]::Show(
                "AD detection failed. Ensure RSAT ActiveDirectory module is installed.`n`n$($_.Exception.Message)",
                'AD Detection', 'OK', 'Warning')
            $script:FMLblExecStatus.Text = 'AD detection failed'
        }
    })

    # ==================== Button: Remove ====================
    $btnRemove.Add_Click({
        if ($script:FMDgvComputers.SelectedRows.Count -eq 0) { return }
        $toRemove = @()
        foreach ($row in $script:FMDgvComputers.SelectedRows) { $toRemove += $row.Index }
        $toRemove | Sort-Object -Descending | ForEach-Object { $script:FMDgvComputers.Rows.RemoveAt($_) }
        & $script:FMUpdateCount
    })

    # ==================== Button: Test All ====================
    $btnTestAll.Add_Click({
        if ($script:FMDgvComputers.Rows.Count -eq 0) { return }

        $script:FMLblExecStatus.Text = 'Testing connectivity...'
        $script:FMLblExecStatus.Parent.Parent.Refresh()
        $online = 0; $offline = 0

        foreach ($row in $script:FMDgvComputers.Rows) {
            $comp = $row.Cells['Computer'].Value
            $reachable = Test-Connection -ComputerName $comp -Count 1 -Quiet -ErrorAction SilentlyContinue
            if ($reachable) {
                $row.Cells['Status'].Value = 'Online'
                $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
                $online++
            } else {
                $row.Cells['Status'].Value = 'Offline'
                $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
                $offline++
            }
        }

        $script:FMLblExecStatus.Text = "Test complete: $online online, $offline offline"
        Write-WTLog -Message "Connectivity test: $online online, $offline offline" -Module 'FleetManager'
    })

    # ==================== Button: Credentials ====================
    $btnCredentials.Add_Click({
        try {
            $cred = Get-Credential -Message 'Enter credentials for remote execution'
            if ($cred) {
                $script:FMCredential = $cred
                $script:FMLblCredStatus.Text = "Credentials: $($cred.UserName)"
            }
        } catch { }
    })

    # ==================== Button: Execute on All Online ====================
    $script:FMBtnExecAll.Add_Click({
        $online = @()
        foreach ($row in $script:FMDgvComputers.Rows) {
            $status = $row.Cells['Status'].Value
            $comp = $row.Cells['Computer'].Value
            if ($status -eq 'Online' -or $status -eq 'Unknown') { $online += $comp }
        }
        if ($online.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No online computers. Run "Test All" first.', 'Fleet Manager', 'OK', 'Warning')
            return
        }
        & $script:FMExecuteOnComputers $online
    })

    # ==================== Button: Execute on Selected ====================
    $script:FMBtnExecSelected.Add_Click({
        if ($script:FMDgvComputers.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select computers first.', 'Fleet Manager', 'OK', 'Warning')
            return
        }
        $selected = @()
        foreach ($row in $script:FMDgvComputers.SelectedRows) { $selected += $row.Cells['Computer'].Value }
        & $script:FMExecuteOnComputers $selected
    })

    # ==================== Button: Export CSV ====================
    $btnExportCSV.Add_Click({
        if ($script:FleetResults.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No results to export.', 'Fleet Manager', 'OK', 'Warning')
            return
        }
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'CSV Files|*.csv'
        $sfd.FileName = "FleetResults_{0}.csv" -f (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $export = $script:FleetResults | Select-Object ComputerName, Status, Action, Timestamp, Error
        $export | Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8
        $script:FMLblExecStatus.Text = "Exported to $($sfd.FileName)"
        Write-WTLog -Message "Fleet results exported to CSV: $($sfd.FileName)" -Module 'FleetManager'
    })

    # ==================== Button: Export HTML ====================
    $btnExportHTML.Add_Click({
        if ($script:FleetResults.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No results to export.', 'Fleet Manager', 'OK', 'Warning')
            return
        }
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'HTML Files|*.html'
        $sfd.FileName = "FleetResults_{0}.html" -f (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $rows = ''
        foreach ($r in $script:FleetResults) {
            $cls = switch ($r.Status) { 'Success' { 'ok' }; 'Failed' { 'critical' }; default { 'warn' } }
            $rows += "<tr><td>$($r.ComputerName)</td><td class='$cls'>$($r.Status)</td><td>$($r.Action)</td>"
            $rows += "<td>$($r.Timestamp.ToString('yyyy-MM-dd HH:mm:ss'))</td></tr>`n"
        }

        $html = @"
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Fleet Manager Results</title>
<style>
body { font-family: 'Segoe UI', sans-serif; background: #1a1a2e; color: #d2d7e1; padding: 20px; }
h1 { color: #8c64dc; } table { width: 100%; border-collapse: collapse; margin: 10px 0; }
th { background: #28283a; color: #b4bed2; text-align: left; padding: 8px; }
td { padding: 8px; border-bottom: 1px solid #2a2a3c; }
.ok { color: #3cbe78; } .warn { color: #dcb432; } .critical { color: #dc4646; }
</style></head><body>
<h1>Fleet Manager Results</h1>
<p>Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') | Total: $($script:FleetResults.Count) results</p>
<table><tr><th>Computer</th><th>Status</th><th>Action</th><th>Timestamp</th></tr>
$rows
</table>
<p style="color:#666;font-size:12px;">Generated by WinToolkit v2.0</p>
</body></html>
"@
        $html | Out-File -FilePath $sfd.FileName -Encoding UTF8
        $script:FMLblExecStatus.Text = "HTML exported: $($sfd.FileName)"
        Write-WTLog -Message "Fleet results exported to HTML: $($sfd.FileName)" -Module 'FleetManager'
    })

    # ==================== Button: Clear Results ====================
    $btnClearResults.Add_Click({
        $script:FMDgvResults.Rows.Clear()
        $script:FleetResults = @()
        $script:FMLblExecStatus.Text = 'Results cleared'
    })

    return $panel
}
