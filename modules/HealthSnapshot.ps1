#=======================================================
#  WinToolkit v2.0 - Health Snapshot Module
#=======================================================

# ---------- Data Collection Scriptblock (reusable by FleetManager) ----------

$script:HSCollectSnapshot = {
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
        RecentEvents    = @()
        StaleServices   = @()
        DefenderStatus  = 'Unknown'
        DefenderRTP     = $false
        UpdateStatus    = ''
        NetworkAdapters = @()
    }

    # 1. OS info and uptime
    try {
        $os = Get-CimInstance Win32_OperatingSystem
        $snapshot.OSVersion = "$($os.Caption) (Build $($os.BuildNumber))"
        $uptime = (Get-Date) - $os.LastBootUpTime
        $snapshot.Uptime = '{0}d {1}h {2}m' -f $uptime.Days, $uptime.Hours, $uptime.Minutes
        $snapshot.UptimeDays = $uptime.Days
    } catch { }

    # 2. Disk usage
    try {
        $disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
        $snapshot.Disks = @(foreach ($d in $disks) {
            $totalGB = [math]::Round($d.Size / 1GB, 1)
            $freeGB  = [math]::Round($d.FreeSpace / 1GB, 1)
            $pctFree = if ($d.Size -gt 0) { [math]::Round(($d.FreeSpace / $d.Size) * 100, 1) } else { 0 }
            [PSCustomObject]@{
                Drive   = $d.DeviceID
                Total   = "$totalGB GB"
                Free    = "$freeGB GB"
                PctFree = $pctFree
                Warning = ($pctFree -lt 15)
            }
        })
    } catch { }

    # 3. Top 10 CPU processes
    try {
        $snapshot.TopCPU = @(Get-Process -ErrorAction SilentlyContinue |
            Sort-Object CPU -Descending | Select-Object -First 10 |
            ForEach-Object {
                [PSCustomObject]@{
                    Name   = $_.ProcessName
                    CPU    = [math]::Round($_.CPU, 1)
                    Memory = '{0} MB' -f [math]::Round($_.WorkingSet64 / 1MB, 1)
                }
            })
    } catch { }

    # 4. Top 10 Memory processes
    try {
        $snapshot.TopMemory = @(Get-Process -ErrorAction SilentlyContinue |
            Sort-Object WorkingSet64 -Descending | Select-Object -First 10 |
            ForEach-Object {
                [PSCustomObject]@{
                    Name   = $_.ProcessName
                    CPU    = [math]::Round($_.CPU, 1)
                    Memory = '{0} MB' -f [math]::Round($_.WorkingSet64 / 1MB, 1)
                }
            })
    } catch { }

    # 5. Critical/Error events (last 24h)
    try {
        $evtFilter = @{
            LogName   = 'System'
            Level     = @(1, 2)
            StartTime = (Get-Date).AddHours(-24)
        }
        $events = Get-WinEvent -FilterHashtable $evtFilter -MaxEvents 20 -ErrorAction SilentlyContinue
        $snapshot.CriticalEvents = if ($events) { $events.Count } else { 0 }
        $snapshot.RecentEvents = @(if ($events) {
            $events | ForEach-Object {
                [PSCustomObject]@{
                    TimeCreated = $_.TimeCreated
                    Id          = $_.Id
                    Level       = $_.LevelDisplayName
                    Message     = ($_.Message -split "`n")[0]
                }
            }
        })
    } catch {
        $snapshot.CriticalEvents = 0
        $snapshot.RecentEvents = @()
    }

    # 6. Stale services (Automatic but not running)
    try {
        $snapshot.StaleServices = @(Get-Service -ErrorAction SilentlyContinue |
            Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' } |
            ForEach-Object {
                [PSCustomObject]@{
                    Name        = $_.Name
                    DisplayName = $_.DisplayName
                    Status      = $_.Status.ToString()
                }
            })
    } catch { }

    # 7. Defender status
    try {
        $defender = Get-MpComputerStatus -ErrorAction Stop
        $snapshot.DefenderStatus = if ($defender.AntivirusEnabled) { 'Enabled' } else { 'Disabled' }
        $snapshot.DefenderRTP = [bool]$defender.RealTimeProtectionEnabled
    } catch {
        $snapshot.DefenderStatus = 'Unknown'
        $snapshot.DefenderRTP = $false
    }

    # 8. Last update info
    try {
        $lastHotfix = Get-HotFix -ErrorAction SilentlyContinue |
            Sort-Object InstalledOn -Descending -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($lastHotfix -and $lastHotfix.InstalledOn) {
            $daysSince = ((Get-Date) - $lastHotfix.InstalledOn).Days
            $snapshot.UpdateStatus = "Last: $($lastHotfix.InstalledOn.ToString('yyyy-MM-dd')) ($daysSince days ago)"
        } else {
            $snapshot.UpdateStatus = 'Unknown'
        }
    } catch {
        $snapshot.UpdateStatus = 'Unknown'
    }

    # 9. Network adapters
    try {
        $adapters = Get-NetAdapter -ErrorAction Stop
        $snapshot.NetworkAdapters = @(foreach ($a in $adapters) {
            $ip4 = ''
            try {
                $ipInfo = Get-NetIPAddress -InterfaceIndex $a.ifIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue |
                    Select-Object -First 1
                if ($ipInfo) { $ip4 = $ipInfo.IPAddress }
            } catch { }
            [PSCustomObject]@{
                Name   = $a.Name
                Status = $a.Status.ToString()
                IPv4   = $ip4
                Speed  = if ($a.LinkSpeed) { $a.LinkSpeed } else { 'N/A' }
            }
        })
    } catch {
        # Fallback to WMI
        try {
            $wmiAdapters = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "IPEnabled=True"
            $snapshot.NetworkAdapters = @(foreach ($w in $wmiAdapters) {
                [PSCustomObject]@{
                    Name   = $w.Description
                    Status = 'Up'
                    IPv4   = if ($w.IPAddress) { ($w.IPAddress | Where-Object { $_ -match '^\d+\.\d+' } | Select-Object -First 1) } else { '' }
                    Speed  = 'N/A'
                }
            })
        } catch { }
    }

    return $snapshot
}

# ---------- Panel Builder ----------

function New-HealthSnapshotPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:HSOnBack = $OnBack
    $script:HSCurrentSnapshot = $null

    # DGV styling helper
    $script:HSStyleDgv = {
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
    $btnBack.Add_Click({ & $script:HSOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Health Snapshot'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Toolbar ====================
    $pnlToolbar = New-Object System.Windows.Forms.Panel
    $pnlToolbar.Size = New-Object System.Drawing.Size(1184, 40)
    $pnlToolbar.Location = New-Object System.Drawing.Point(0, 50)
    $pnlToolbar.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $btnGenerate = New-Object System.Windows.Forms.Button
    $btnGenerate.Text = 'Generate Snapshot'
    $btnGenerate.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $btnGenerate.ForeColor = [System.Drawing.Color]::White
    $btnGenerate.BackColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
    $btnGenerate.FlatStyle = 'Flat'; $btnGenerate.FlatAppearance.BorderSize = 0
    $btnGenerate.Size = New-Object System.Drawing.Size(140, 28)
    $btnGenerate.Location = New-Object System.Drawing.Point(10, 6)
    $btnGenerate.Cursor = 'Hand'
    $pnlToolbar.Controls.Add($btnGenerate)

    $btnExportHTML = New-Object System.Windows.Forms.Button
    $btnExportHTML.Text = 'Export HTML'
    $btnExportHTML.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportHTML.ForeColor = [System.Drawing.Color]::White
    $btnExportHTML.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportHTML.FlatStyle = 'Flat'; $btnExportHTML.FlatAppearance.BorderSize = 0
    $btnExportHTML.Size = New-Object System.Drawing.Size(100, 28)
    $btnExportHTML.Location = New-Object System.Drawing.Point(160, 6)
    $btnExportHTML.Cursor = 'Hand'
    $pnlToolbar.Controls.Add($btnExportHTML)

    $btnExportJSON = New-Object System.Windows.Forms.Button
    $btnExportJSON.Text = 'Export JSON'
    $btnExportJSON.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportJSON.ForeColor = [System.Drawing.Color]::White
    $btnExportJSON.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportJSON.FlatStyle = 'Flat'; $btnExportJSON.FlatAppearance.BorderSize = 0
    $btnExportJSON.Size = New-Object System.Drawing.Size(100, 28)
    $btnExportJSON.Location = New-Object System.Drawing.Point(270, 6)
    $btnExportJSON.Cursor = 'Hand'
    $pnlToolbar.Controls.Add($btnExportJSON)

    $script:HSLblStatus = New-Object System.Windows.Forms.Label
    $script:HSLblStatus.Text = 'Ready'
    $script:HSLblStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:HSLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:HSLblStatus.TextAlign = 'MiddleLeft'
    $script:HSLblStatus.Size = New-Object System.Drawing.Size(600, 28)
    $script:HSLblStatus.Location = New-Object System.Drawing.Point(400, 6)
    $pnlToolbar.Controls.Add($script:HSLblStatus)
    $panel.Controls.Add($pnlToolbar)

    # ==================== Results DataGridView (left) ====================
    $script:HSDgvResults = New-Object System.Windows.Forms.DataGridView
    $script:HSDgvResults.Location = New-Object System.Drawing.Point(10, 100)
    $script:HSDgvResults.Size = New-Object System.Drawing.Size(575, 650)
    & $script:HSStyleDgv $script:HSDgvResults

    $script:HSDgvResults.Columns.Add('Category', 'Category') | Out-Null
    $script:HSDgvResults.Columns.Add('Item', 'Item') | Out-Null
    $script:HSDgvResults.Columns.Add('Value', 'Value') | Out-Null
    $script:HSDgvResults.Columns.Add('Status', 'Status') | Out-Null
    $script:HSDgvResults.Columns['Category'].FillWeight = 20
    $script:HSDgvResults.Columns['Item'].FillWeight = 25
    $script:HSDgvResults.Columns['Value'].FillWeight = 40
    $script:HSDgvResults.Columns['Status'].FillWeight = 15
    $panel.Controls.Add($script:HSDgvResults)

    # ==================== Summary Panel (right) ====================
    $script:HSRtbSummary = New-Object System.Windows.Forms.RichTextBox
    $script:HSRtbSummary.Location = New-Object System.Drawing.Point(595, 100)
    $script:HSRtbSummary.Size = New-Object System.Drawing.Size(580, 650)
    $script:HSRtbSummary.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:HSRtbSummary.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:HSRtbSummary.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:HSRtbSummary.ReadOnly = $true
    $script:HSRtbSummary.BorderStyle = 'None'
    $panel.Controls.Add($script:HSRtbSummary)

    # ==================== Populate DGV from snapshot ====================
    $script:HSPopulateDgv = {
        param($dgv, $rtb, $snap)
        $dgv.Rows.Clear()
        $rtb.Clear()

        if (-not $snap) { return }

        # --- OS / Uptime ---
        $dgv.Rows.Add('System', 'Computer', $snap.ComputerName, 'OK') | Out-Null
        $dgv.Rows.Add('System', 'OS Version', $snap.OSVersion, 'OK') | Out-Null
        $uptimeStatus = if ($snap.UptimeDays -gt 30) { 'Warning' } else { 'OK' }
        $dgv.Rows.Add('System', 'Uptime', $snap.Uptime, $uptimeStatus) | Out-Null

        # --- Disks ---
        foreach ($d in $snap.Disks) {
            $status = if ($d.Warning) { 'Critical' } else { 'OK' }
            $dgv.Rows.Add('Disk', $d.Drive, "$($d.Free) / $($d.Total) ($($d.PctFree)% free)", $status) | Out-Null
        }

        # --- Top CPU ---
        foreach ($p in $snap.TopCPU) {
            $dgv.Rows.Add('Top CPU', $p.Name, "CPU: $($p.CPU)s | $($p.Memory)", 'Info') | Out-Null
        }

        # --- Top Memory ---
        foreach ($p in $snap.TopMemory) {
            $dgv.Rows.Add('Top Memory', $p.Name, "$($p.Memory)", 'Info') | Out-Null
        }

        # --- Events ---
        $evtStatus = if ($snap.CriticalEvents -gt 0) { 'Warning' } else { 'OK' }
        $dgv.Rows.Add('Events', 'Critical/Error (24h)', $snap.CriticalEvents, $evtStatus) | Out-Null
        foreach ($e in $snap.RecentEvents) {
            $msg = if ($e.Message.Length -gt 60) { $e.Message.Substring(0, 57) + '...' } else { $e.Message }
            $dgv.Rows.Add('Events', "ID $($e.Id)", "$($e.TimeCreated.ToString('HH:mm')) $msg", $e.Level) | Out-Null
        }

        # --- Stale Services ---
        if ($snap.StaleServices.Count -gt 0) {
            foreach ($s in $snap.StaleServices) {
                $dgv.Rows.Add('Services', $s.Name, "$($s.DisplayName) [$($s.Status)]", 'Warning') | Out-Null
            }
        } else {
            $dgv.Rows.Add('Services', 'All Auto Services', 'Running', 'OK') | Out-Null
        }

        # --- Defender ---
        $defStatus = if ($snap.DefenderStatus -eq 'Enabled' -and $snap.DefenderRTP) { 'OK' }
                     elseif ($snap.DefenderStatus -eq 'Unknown') { 'Info' }
                     else { 'Critical' }
        $dgv.Rows.Add('Security', 'Defender', $snap.DefenderStatus, $defStatus) | Out-Null
        $rtpStatus = if ($snap.DefenderRTP) { 'OK' } else { 'Critical' }
        $dgv.Rows.Add('Security', 'Real-Time Protection', $snap.DefenderRTP.ToString(), $rtpStatus) | Out-Null

        # --- Updates ---
        $dgv.Rows.Add('Updates', 'Last Update', $snap.UpdateStatus, 'Info') | Out-Null

        # --- Network ---
        foreach ($n in $snap.NetworkAdapters) {
            $netStatus = if ($n.Status -eq 'Up') { 'OK' } else { 'Warning' }
            $dgv.Rows.Add('Network', $n.Name, "$($n.IPv4) ($($n.Speed))", $netStatus) | Out-Null
        }

        # Color-code Status column
        foreach ($row in $dgv.Rows) {
            $statusVal = $row.Cells['Status'].Value
            switch ($statusVal) {
                'OK'       { $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120) }
                'Warning'  { $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50) }
                'Critical' { $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70) }
                'Info'     { $row.Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(100, 160, 220) }
            }
        }

        # --- Build summary text ---
        $sb = [System.Text.StringBuilder]::new()
        [void]$sb.AppendLine("=== HEALTH SNAPSHOT REPORT ===")
        [void]$sb.AppendLine("Computer : $($snap.ComputerName)")
        [void]$sb.AppendLine("Date     : $($snap.Timestamp.ToString('yyyy-MM-dd HH:mm:ss'))")
        [void]$sb.AppendLine("OS       : $($snap.OSVersion)")
        [void]$sb.AppendLine("Uptime   : $($snap.Uptime)")
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- DISK USAGE ---")
        foreach ($d in $snap.Disks) {
            $warn = if ($d.Warning) { ' [LOW SPACE]' } else { '' }
            [void]$sb.AppendLine("  $($d.Drive) $($d.Free) / $($d.Total) ($($d.PctFree)% free)$warn")
        }
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- TOP 10 CPU PROCESSES ---")
        foreach ($p in $snap.TopCPU) {
            [void]$sb.AppendLine("  $($p.Name) - CPU: $($p.CPU)s | $($p.Memory)")
        }
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- TOP 10 MEMORY PROCESSES ---")
        foreach ($p in $snap.TopMemory) {
            [void]$sb.AppendLine("  $($p.Name) - $($p.Memory)")
        }
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- CRITICAL/ERROR EVENTS (24h): $($snap.CriticalEvents) ---")
        foreach ($e in $snap.RecentEvents) {
            $msg = if ($e.Message.Length -gt 80) { $e.Message.Substring(0, 77) + '...' } else { $e.Message }
            [void]$sb.AppendLine("  [$($e.TimeCreated.ToString('HH:mm'))] ID $($e.Id) - $msg")
        }
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- STALE SERVICES ($($snap.StaleServices.Count)) ---")
        foreach ($s in $snap.StaleServices) {
            [void]$sb.AppendLine("  $($s.Name) - $($s.DisplayName) [$($s.Status)]")
        }
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- SECURITY ---")
        [void]$sb.AppendLine("  Defender  : $($snap.DefenderStatus)")
        [void]$sb.AppendLine("  RTP       : $($snap.DefenderRTP)")
        [void]$sb.AppendLine("  Updates   : $($snap.UpdateStatus)")
        [void]$sb.AppendLine("")
        [void]$sb.AppendLine("--- NETWORK ADAPTERS ---")
        foreach ($n in $snap.NetworkAdapters) {
            [void]$sb.AppendLine("  $($n.Name) | $($n.Status) | $($n.IPv4) | $($n.Speed)")
        }

        $rtb.Text = $sb.ToString()
    }

    # ==================== Generate Snapshot Button ====================
    $btnGenerate.Add_Click({
        $script:HSLblStatus.Text = 'Collecting snapshot data...'
        $script:HSLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50)
        $script:HSLblStatus.Parent.Parent.Refresh()

        try {
            $script:HSCurrentSnapshot = & $script:HSCollectSnapshot
            & $script:HSPopulateDgv $script:HSDgvResults $script:HSRtbSummary $script:HSCurrentSnapshot
            $script:HSLblStatus.Text = "Snapshot generated at $((Get-Date).ToString('HH:mm:ss'))"
            $script:HSLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
            Write-WTLog -Message 'Health snapshot generated' -Module 'HealthSnapshot'
        } catch {
            $script:HSLblStatus.Text = "Error: $($_.Exception.Message)"
            $script:HSLblStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
            Write-WTLog -Message "Snapshot error: $($_.Exception.Message)" -Level 'ERROR' -Module 'HealthSnapshot'
        }
    })

    # ==================== Export HTML ====================
    $btnExportHTML.Add_Click({
        if (-not $script:HSCurrentSnapshot) {
            [System.Windows.Forms.MessageBox]::Show('Generate a snapshot first.', 'Health Snapshot', 'OK', 'Warning')
            return
        }

        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'HTML Files|*.html'
        $sfd.FileName = "HealthSnapshot_{0}_{1}.html" -f $env:COMPUTERNAME, (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $snap = $script:HSCurrentSnapshot
        $html = @"
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Health Snapshot - $($snap.ComputerName)</title>
<style>
body { font-family: 'Segoe UI', sans-serif; background: #1a1a2e; color: #d2d7e1; padding: 20px; }
h1 { color: #3cbe78; } h2 { color: #64a0dc; border-bottom: 1px solid #333; padding-bottom: 5px; }
table { width: 100%; border-collapse: collapse; margin: 10px 0 20px 0; }
th { background: #28283a; color: #b4bed2; text-align: left; padding: 8px; }
td { padding: 8px; border-bottom: 1px solid #2a2a3c; }
.ok { color: #3cbe78; } .warn { color: #dcb432; } .critical { color: #dc4646; } .info { color: #64a0dc; }
.summary { background: #22223a; padding: 15px; border-radius: 8px; margin: 10px 0; }
</style></head><body>
<h1>Health Snapshot Report</h1>
<div class="summary">
<strong>Computer:</strong> $($snap.ComputerName) &nbsp; | &nbsp;
<strong>Date:</strong> $($snap.Timestamp.ToString('yyyy-MM-dd HH:mm:ss')) &nbsp; | &nbsp;
<strong>OS:</strong> $($snap.OSVersion) &nbsp; | &nbsp;
<strong>Uptime:</strong> $($snap.Uptime)
</div>

<h2>Disk Usage</h2>
<table><tr><th>Drive</th><th>Total</th><th>Free</th><th>% Free</th><th>Status</th></tr>
$(foreach ($d in $snap.Disks) {
    $cls = if ($d.Warning) { 'critical' } else { 'ok' }
    "<tr><td>$($d.Drive)</td><td>$($d.Total)</td><td>$($d.Free)</td><td>$($d.PctFree)%</td><td class='$cls'>$(if($d.Warning){'LOW'}else{'OK'})</td></tr>"
})
</table>

<h2>Top 10 CPU Processes</h2>
<table><tr><th>Process</th><th>CPU (s)</th><th>Memory</th></tr>
$(foreach ($p in $snap.TopCPU) { "<tr><td>$($p.Name)</td><td>$($p.CPU)</td><td>$($p.Memory)</td></tr>" })
</table>

<h2>Top 10 Memory Processes</h2>
<table><tr><th>Process</th><th>CPU (s)</th><th>Memory</th></tr>
$(foreach ($p in $snap.TopMemory) { "<tr><td>$($p.Name)</td><td>$($p.CPU)</td><td>$($p.Memory)</td></tr>" })
</table>

<h2>Critical/Error Events (24h): $($snap.CriticalEvents)</h2>
<table><tr><th>Time</th><th>ID</th><th>Level</th><th>Message</th></tr>
$(foreach ($e in $snap.RecentEvents) { "<tr><td>$($e.TimeCreated.ToString('HH:mm:ss'))</td><td>$($e.Id)</td><td>$($e.Level)</td><td>$([System.Net.WebUtility]::HtmlEncode(($e.Message -split "`n")[0]))</td></tr>" })
</table>

<h2>Stale Services ($($snap.StaleServices.Count))</h2>
<table><tr><th>Name</th><th>Display Name</th><th>Status</th></tr>
$(foreach ($s in $snap.StaleServices) { "<tr><td>$($s.Name)</td><td>$($s.DisplayName)</td><td class='warn'>$($s.Status)</td></tr>" })
</table>

<h2>Security</h2>
<table><tr><th>Item</th><th>Value</th></tr>
<tr><td>Defender</td><td class='$(if($snap.DefenderStatus -eq "Enabled"){"ok"}else{"critical"})'>$($snap.DefenderStatus)</td></tr>
<tr><td>Real-Time Protection</td><td class='$(if($snap.DefenderRTP){"ok"}else{"critical"})'>$($snap.DefenderRTP)</td></tr>
<tr><td>Updates</td><td class='info'>$($snap.UpdateStatus)</td></tr>
</table>

<h2>Network Adapters</h2>
<table><tr><th>Name</th><th>Status</th><th>IPv4</th><th>Speed</th></tr>
$(foreach ($n in $snap.NetworkAdapters) { "<tr><td>$($n.Name)</td><td class='$(if($n.Status -eq "Up"){"ok"}else{"warn"})'>$($n.Status)</td><td>$($n.IPv4)</td><td>$($n.Speed)</td></tr>" })
</table>

<p style="color:#666;font-size:12px;">Generated by WinToolkit v2.0</p>
</body></html>
"@
        $html | Out-File -FilePath $sfd.FileName -Encoding UTF8
        $script:HSLblStatus.Text = "HTML exported: $($sfd.FileName)"
        Write-WTLog -Message "Snapshot exported to HTML: $($sfd.FileName)" -Module 'HealthSnapshot'
    })

    # ==================== Export JSON ====================
    $btnExportJSON.Add_Click({
        if (-not $script:HSCurrentSnapshot) {
            [System.Windows.Forms.MessageBox]::Show('Generate a snapshot first.', 'Health Snapshot', 'OK', 'Warning')
            return
        }

        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'JSON Files|*.json'
        $sfd.FileName = "HealthSnapshot_{0}_{1}.json" -f $env:COMPUTERNAME, (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $script:HSCurrentSnapshot | ConvertTo-Json -Depth 5 | Out-File -FilePath $sfd.FileName -Encoding UTF8
        $script:HSLblStatus.Text = "JSON exported: $($sfd.FileName)"
        Write-WTLog -Message "Snapshot exported to JSON: $($sfd.FileName)" -Module 'HealthSnapshot'
    })

    return $panel
}
