#=======================================================
#  WinToolkit v2.0 - Details View Module
#=======================================================

function New-DetailsPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    # ========== Outer container (fixed size, no scroll) ==========
    $panel = New-Object System.Windows.Forms.Panel
    $panel.Location = New-Object System.Drawing.Point(0, 0)
    $panel.Size = New-Object System.Drawing.Size(1184, 761)
    $panel.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $panel.Visible = $false

    # ========== Sticky header bar ==========
    $pnlHeader = New-Object System.Windows.Forms.Panel
    $pnlHeader.Size = New-Object System.Drawing.Size(1184, 52)
    $pnlHeader.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    $btnBack = New-Object System.Windows.Forms.Button
    $btnBack.Text = [char]0x2190 + '  Back'
    $btnBack.Font = New-Object System.Drawing.Font('Segoe UI', 11, [System.Drawing.FontStyle]::Bold)
    $btnBack.ForeColor = [System.Drawing.Color]::White
    $btnBack.FlatStyle = 'Flat'
    $btnBack.FlatAppearance.BorderSize = 0
    $btnBack.Size = New-Object System.Drawing.Size(100, 40)
    $btnBack.Location = New-Object System.Drawing.Point(10, 6)
    $btnBack.Cursor = 'Hand'
    $btnBack.Add_Click($OnBack)
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'System Details'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(400, 42)
    $lblTitle.Location = New-Object System.Drawing.Point(380, 5)
    $pnlHeader.Controls.Add($lblTitle)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'
    $btnRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'
    $btnRefresh.FlatAppearance.BorderSize = 1
    $btnRefresh.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $btnRefresh.Size = New-Object System.Drawing.Size(80, 32)
    $btnRefresh.Location = New-Object System.Drawing.Point(1070, 10)
    $btnRefresh.Cursor = 'Hand'
    $pnlHeader.Controls.Add($btnRefresh)

    $panel.Controls.Add($pnlHeader)

    # ========== Scrollable content area (below the sticky header) ==========
    $pnlContent = New-Object System.Windows.Forms.Panel
    $pnlContent.Location = New-Object System.Drawing.Point(0, 52)
    $pnlContent.Size = New-Object System.Drawing.Size(1184, 709)
    $pnlContent.AutoScroll = $true
    $pnlContent.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $panel.Controls.Add($pnlContent)

    # ---- Helper: GroupBox with Consolas label ----
    function New-InfoGroup {
        param([string]$Title, [int]$X, [int]$Y, [int]$W, [int]$H, [string]$Content)
        $grp = New-Object System.Windows.Forms.GroupBox
        $grp.Text = $Title
        $grp.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $grp.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
        $grp.Location = New-Object System.Drawing.Point($X, $Y)
        $grp.Size = New-Object System.Drawing.Size($W, $H)
        $grp.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $lbl = New-Object System.Windows.Forms.Label
        $lbl.Location = New-Object System.Drawing.Point(12, 22)
        $lbl.Size = New-Object System.Drawing.Size(($W - 24), ($H - 32))
        $lbl.Text = $Content
        $lbl.Font = New-Object System.Drawing.Font('Consolas', 9)
        $lbl.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $grp.Controls.Add($lbl)
        return $grp
    }

    # ======== Gather system data ========
    $cs   = Get-CimInstance Win32_ComputerSystem
    $os   = Get-CimInstance Win32_OperatingSystem
    $cpu  = Get-CimInstance Win32_Processor | Select-Object -First 1
    $gpu  = Get-CimInstance Win32_VideoController | Select-Object -First 1
    $mb   = Get-CimInstance Win32_BaseBoard
    $bios = Get-CimInstance Win32_BIOS
    $tz   = Get-CimInstance Win32_TimeZone | Select-Object -First 1
    $uptime = (Get-Date) - $os.LastBootUpTime

    # Memory
    $memoryModules = Get-CimInstance Win32_PhysicalMemory
    $memorySlots   = Get-CimInstance Win32_PhysicalMemoryArray | Select-Object -First 1
    $totalMemorySlots = if ($memorySlots.MemoryDevices) { $memorySlots.MemoryDevices } else { 'Unknown' }
    $usedMemorySlots  = ($memoryModules | Measure-Object).Count
    $memoryType = switch (($memoryModules | Select-Object -First 1).SMBIOSMemoryType) {
        20 { 'DDR' }; 21 { 'DDR2' }; 24 { 'DDR3' }; 26 { 'DDR4' }; 34 { 'DDR5' }
        default { 'DDR4/DDR5' }
    }
    $memorySpeed = ($memoryModules | Select-Object -First 1).Speed
    $totalRAM = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)

    # Storage
    $physicalDisks = @()
    try { $physicalDisks = @(Get-PhysicalDisk -ErrorAction SilentlyContinue) } catch {}
    $nvmeDisks = @($physicalDisks | Where-Object { $_.BusType -eq 'NVMe' })
    $ssdDisks  = @($physicalDisks | Where-Object { $_.MediaType -eq 'SSD' -and $_.BusType -ne 'NVMe' })
    $hddDisks  = @($physicalDisks | Where-Object { $_.MediaType -eq 'HDD' })
    $storageInfo = "$($nvmeDisks.Count) NVMe | $($ssdDisks.Count) SSD | $($hddDisks.Count) HDD"

    # Peripheral counts
    $usbCount = @(Get-CimInstance Win32_USBController -ErrorAction SilentlyContinue).Count
    $networkAdapters = @(Get-CimInstance Win32_NetworkAdapter -Filter "PhysicalAdapter=True" -ErrorAction SilentlyContinue)
    $hasWireless = if ($networkAdapters | Where-Object { $_.Name -like '*Wireless*' -or $_.Name -like '*Wi-Fi*' -or $_.Name -like '*802.11*' }) { 'Yes' } else { 'Not Detected' }

    # Admin check
    $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    $adminStatus = if ($isAdmin) { 'Yes' } else { 'No' }

    # Windows activation status
    $licenseStatus = 'Unknown'
    try {
        $lic = Get-CimInstance SoftwareLicensingProduct -Filter "PartialProductKey IS NOT NULL" -ErrorAction SilentlyContinue | Select-Object -First 1
        $licenseStatus = switch ($lic.LicenseStatus) {
            0 { 'Unlicensed' }; 1 { 'Licensed' }; 2 { 'OOBGrace' }; 3 { 'OOTGrace' }
            4 { 'NonGenuineGrace' }; 5 { 'Notification' }; 6 { 'ExtendedGrace' }
            default { 'Unknown' }
        }
    } catch {}

    $installDate = try { $os.InstallDate.ToString('yyyy-MM-dd HH:mm') } catch { 'Unknown' }

    $lastUpdate = 'Unknown'
    try {
        $lastHotfix = Get-HotFix -ErrorAction SilentlyContinue | Sort-Object InstalledOn -Descending | Select-Object -First 1
        if ($lastHotfix.InstalledOn) { $lastUpdate = "$($lastHotfix.HotFixID) on $($lastHotfix.InstalledOn.ToString('yyyy-MM-dd'))" }
    } catch {}

    # ======== Row 1: General | CPU | GPU ========
    $row1Y = 10

    $generalText = @"
Computer Name:    $($cs.Name)
Domain/Workgroup: $($cs.Domain)
OS:               $($os.Caption)
Architecture:     $($os.OSArchitecture)
Build:            $($os.BuildNumber)
Install Date:     $installDate
Uptime:           $($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m
Time Zone:        $($tz.Caption)
License:          $licenseStatus
Last Update:      $lastUpdate
"@
    $pnlContent.Controls.Add((New-InfoGroup -Title 'General' -X 10 -Y $row1Y -W 380 -H 200 -Content $generalText))

    $cpuText = @"
Name:       $($cpu.Name)
Cores:      $($cpu.NumberOfCores)
Threads:    $($cpu.NumberOfLogicalProcessors)
Max Speed:  $($cpu.MaxClockSpeed) MHz
Socket:     $($cpu.SocketDesignation)
L2 Cache:   $([math]::Round($cpu.L2CacheSize/1024, 1)) MB
L3 Cache:   $([math]::Round($cpu.L3CacheSize/1024, 1)) MB
"@
    $pnlContent.Controls.Add((New-InfoGroup -Title 'CPU' -X 400 -Y $row1Y -W 370 -H 200 -Content $cpuText))

    $gpuVRAM = 'N/A'
    if ($gpu.AdapterRAM -and $gpu.AdapterRAM -gt 0) {
        $gpuVRAM = "$([math]::Round($gpu.AdapterRAM / 1GB, 1)) GB"
    }
    $gpuText = @"
Name:           $($gpu.Name)
Driver Version: $($gpu.DriverVersion)
VRAM:           $gpuVRAM
Resolution:     $($gpu.CurrentHorizontalResolution)x$($gpu.CurrentVerticalResolution)
Refresh Rate:   $($gpu.CurrentRefreshRate) Hz
Driver Date:    $(try { $gpu.DriverDate.ToString('yyyy-MM-dd') } catch { 'N/A' })
"@
    $pnlContent.Controls.Add((New-InfoGroup -Title 'GPU' -X 780 -Y $row1Y -W 370 -H 200 -Content $gpuText))

    # ======== Row 2: Motherboard | Users | RAM ========
    $row2Y = $row1Y + 210

    $mbText = @"
Manufacturer:  $($mb.Manufacturer)
Model:         $($mb.Product)
Serial:        $($mb.SerialNumber)
BIOS:          $($bios.Manufacturer) - $($bios.SMBIOSBIOSVersion)
Socket:        $($cpu.SocketDesignation)
Memory Slots:  $usedMemorySlots / $totalMemorySlots used
Memory Type:   $memoryType @ $memorySpeed MHz
Storage:       $storageInfo
USB Ctrl:      $usbCount | Wireless: $hasWireless
"@
    $pnlContent.Controls.Add((New-InfoGroup -Title 'Motherboard' -X 10 -Y $row2Y -W 560 -H 190 -Content $mbText))

    $usersText = @"
Current User:    $($env:USERNAME)
Domain:          $($env:USERDOMAIN)
Profile Path:
  $($env:USERPROFILE)
Running as Admin: $adminStatus
Home Drive:       $($env:HOMEDRIVE)
Logon Server:     $($env:LOGONSERVER)
"@
    $pnlContent.Controls.Add((New-InfoGroup -Title 'User Info' -X 580 -Y $row2Y -W 280 -H 190 -Content $usersText))

    $ramDetailLines = @("Total: $totalRAM GB  |  Type: $memoryType  |  Speed: $memorySpeed MHz", "Slots: $usedMemorySlots / $totalMemorySlots", "")
    $moduleIndex = 1
    foreach ($mod in $memoryModules) {
        $modSize = [math]::Round($mod.Capacity / 1GB, 1)
        $ramDetailLines += "Slot $moduleIndex : $modSize GB  $($mod.Manufacturer)"
        $moduleIndex++
    }
    $ramText = $ramDetailLines -join "`n"
    $pnlContent.Controls.Add((New-InfoGroup -Title 'Memory (RAM)' -X 870 -Y $row2Y -W 280 -H 190 -Content $ramText))

    # ======== Row 3: Hard Drives table | Network Adapters ========
    $row3Y = $row2Y + 200

    # --- Hard Drives ---
    $grpDrives = New-Object System.Windows.Forms.GroupBox
    $grpDrives.Text = 'Hard Drives'
    $grpDrives.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpDrives.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpDrives.Location = New-Object System.Drawing.Point(10, $row3Y)
    $grpDrives.Size = New-Object System.Drawing.Size(560, 180)
    $grpDrives.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $dgvDrives = New-Object System.Windows.Forms.DataGridView
    $dgvDrives.Location = New-Object System.Drawing.Point(10, 22)
    $dgvDrives.Size = New-Object System.Drawing.Size(540, 148)
    $dgvDrives.AllowUserToAddRows = $false
    $dgvDrives.ReadOnly = $true
    $dgvDrives.SelectionMode = 'FullRowSelect'
    $dgvDrives.AutoSizeColumnsMode = 'Fill'
    $dgvDrives.RowHeadersVisible = $false
    $dgvDrives.BorderStyle = 'None'
    $dgvDrives.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $dgvDrives.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $dgvDrives.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $dgvDrives.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $dgvDrives.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $dgvDrives.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $dgvDrives.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $dgvDrives.EnableHeadersVisualStyles = $false
    $dgvDrives.Font = New-Object System.Drawing.Font('Consolas', 9)

    $null = $dgvDrives.Columns.Add('Drive', 'Drive')
    $null = $dgvDrives.Columns.Add('Label', 'Label')
    $null = $dgvDrives.Columns.Add('Type', 'Type')
    $null = $dgvDrives.Columns.Add('FileSystem', 'FS')
    $null = $dgvDrives.Columns.Add('Total', 'Total')
    $null = $dgvDrives.Columns.Add('Free', 'Free')
    $null = $dgvDrives.Columns.Add('Used', 'Used %')
    $null = $dgvDrives.Columns.Add('Health', 'Health')
    $dgvDrives.Columns['Type'].Width = 55
    $dgvDrives.Columns['FileSystem'].Width = 45
    $dgvDrives.Columns['Health'].Width = 55

    $driveTypeMap = @{}
    try {
        Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
            $logicalDisk = $_
            $partition = Get-CimAssociatedInstance -InputObject $logicalDisk -ResultClassName Win32_DiskPartition -ErrorAction SilentlyContinue
            if ($partition) {
                $disk = Get-CimAssociatedInstance -InputObject $partition -ResultClassName Win32_DiskDrive -ErrorAction SilentlyContinue
                if ($disk) {
                    $physDisk = $physicalDisks | Where-Object { $_.DeviceId -eq $disk.Index } | Select-Object -First 1
                    if ($physDisk) {
                        if ($physDisk.BusType -eq 'NVMe') { $driveTypeMap[$logicalDisk.DeviceID] = 'NVMe' }
                        elseif ($physDisk.MediaType -eq 'SSD') { $driveTypeMap[$logicalDisk.DeviceID] = 'SSD' }
                        elseif ($physDisk.MediaType -eq 'HDD') { $driveTypeMap[$logicalDisk.DeviceID] = 'HDD' }
                        else { $driveTypeMap[$logicalDisk.DeviceID] = '?' }
                    }
                }
            }
        }
    } catch {}

    Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
        $total    = [math]::Round($_.Size / 1GB, 1)
        $free     = [math]::Round($_.FreeSpace / 1GB, 1)
        $usedPct  = if ($_.Size -gt 0) { [math]::Round((($_.Size - $_.FreeSpace) / $_.Size) * 100, 0) } else { 0 }
        $driveType = if ($driveTypeMap[$_.DeviceID]) { $driveTypeMap[$_.DeviceID] } else { '?' }
        $volLabel  = if ([string]::IsNullOrWhiteSpace($_.VolumeName)) { '(No Label)' } else { $_.VolumeName }
        $fs        = if ($_.FileSystem) { $_.FileSystem } else { '?' }
        $null = $dgvDrives.Rows.Add($_.DeviceID, $volLabel, $driveType, $fs, "$total GB", "$free GB", "$usedPct%", 'OK')
    }

    foreach ($row in $dgvDrives.Rows) {
        $val = $row.Cells['Used'].Value -replace '%', ''
        if ([int]$val -ge 90) {
            $row.Cells['Used'].Style.ForeColor = [System.Drawing.Color]::Red
            $row.Cells['Used'].Style.Font = New-Object System.Drawing.Font('Consolas', 9, [System.Drawing.FontStyle]::Bold)
        } elseif ([int]$val -ge 75) {
            $row.Cells['Used'].Style.ForeColor = [System.Drawing.Color]::DarkOrange
        }
    }

    $grpDrives.Controls.Add($dgvDrives)
    $pnlContent.Controls.Add($grpDrives)

    # --- Network Adapters ---
    $grpNetwork = New-Object System.Windows.Forms.GroupBox
    $grpNetwork.Text = 'Network Adapters'
    $grpNetwork.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpNetwork.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpNetwork.Location = New-Object System.Drawing.Point(580, $row3Y)
    $grpNetwork.Size = New-Object System.Drawing.Size(570, 180)
    $grpNetwork.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $dgvNet = New-Object System.Windows.Forms.DataGridView
    $dgvNet.Location = New-Object System.Drawing.Point(10, 22)
    $dgvNet.Size = New-Object System.Drawing.Size(550, 148)
    $dgvNet.AllowUserToAddRows = $false
    $dgvNet.ReadOnly = $true
    $dgvNet.SelectionMode = 'FullRowSelect'
    $dgvNet.AutoSizeColumnsMode = 'Fill'
    $dgvNet.RowHeadersVisible = $false
    $dgvNet.BorderStyle = 'None'
    $dgvNet.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $dgvNet.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $dgvNet.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $dgvNet.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $dgvNet.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $dgvNet.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $dgvNet.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $dgvNet.EnableHeadersVisualStyles = $false
    $dgvNet.Font = New-Object System.Drawing.Font('Consolas', 8.5)

    $null = $dgvNet.Columns.Add('Name', 'Adapter')
    $null = $dgvNet.Columns.Add('Status', 'Status')
    $null = $dgvNet.Columns.Add('IP', 'IPv4 Address')
    $null = $dgvNet.Columns.Add('MAC', 'MAC Address')
    $dgvNet.Columns['Status'].Width = 55
    $dgvNet.Columns['MAC'].Width = 120

    try {
        $adapters = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "IPEnabled=True" -ErrorAction SilentlyContinue
        foreach ($adapter in $adapters) {
            $adapterInfo = Get-CimInstance Win32_NetworkAdapter -Filter "Index=$($adapter.Index)" -ErrorAction SilentlyContinue
            $status = if ($adapterInfo.NetConnectionStatus -eq 2) { 'Up' } else { 'Down' }
            $ip = ($adapter.IPAddress | Where-Object { $_ -match '^\d+\.\d+\.\d+\.\d+$' }) -join ', '
            $mac = $adapter.MACAddress
            $name = if ($adapterInfo.NetConnectionID) { $adapterInfo.NetConnectionID } else { $adapter.Description }
            $null = $dgvNet.Rows.Add($name, $status, $ip, $mac)
        }
    } catch {}

    $grpNetwork.Controls.Add($dgvNet)
    $pnlContent.Controls.Add($grpNetwork)

    # ======== Row 4: Performance Snapshot | Export ========
    $row4Y = $row3Y + 190

    $grpPerf = New-Object System.Windows.Forms.GroupBox
    $grpPerf.Text = 'Performance Snapshot (Live)'
    $grpPerf.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpPerf.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpPerf.Location = New-Object System.Drawing.Point(10, $row4Y)
    $grpPerf.Size = New-Object System.Drawing.Size(740, 120)
    $grpPerf.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblPerf = New-Object System.Windows.Forms.Label
    $lblPerf.Location = New-Object System.Drawing.Point(12, 22)
    $lblPerf.Size = New-Object System.Drawing.Size(716, 90)
    $lblPerf.Font = New-Object System.Drawing.Font('Consolas', 9)
    $lblPerf.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)

    # Store perf function in script scope so the refresh button closure can find it
    $script:GetPerfText = {
        $cpuLoad = [math]::Round((Get-CimInstance Win32_Processor | Measure-Object -Property LoadPercentage -Average).Average, 0)
        $osPerf  = Get-CimInstance Win32_OperatingSystem
        $freeMemGB  = [math]::Round($osPerf.FreePhysicalMemory / 1MB, 2)
        $totalMemGB = [math]::Round($osPerf.TotalVisibleMemorySize / 1MB, 2)
        $usedMemGB  = [math]::Round($totalMemGB - $freeMemGB, 2)
        $memPct     = [math]::Round(($usedMemGB / $totalMemGB) * 100, 0)
        $processes  = (Get-Process).Count
        $threads    = (Get-Process | Measure-Object -Property Threads -Sum).Sum
        $topCPUProcs = Get-Process | Sort-Object CPU -Descending | Select-Object -First 3
        $topNames = ($topCPUProcs | ForEach-Object { "$($_.ProcessName) ($([math]::Round($_.WorkingSet64/1MB,0)) MB)" }) -join '  |  '
        return "CPU Load: $cpuLoad%    |    RAM: $usedMemGB / $totalMemGB GB ($memPct%)    |    Processes: $processes    |    Threads: $threads`nTop Consumers:  $topNames"
    }

    $lblPerf.Text = & $script:GetPerfText
    $grpPerf.Controls.Add($lblPerf)
    $pnlContent.Controls.Add($grpPerf)

    # --- Export ---
    $grpExport = New-Object System.Windows.Forms.GroupBox
    $grpExport.Text = 'Export'
    $grpExport.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpExport.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpExport.Location = New-Object System.Drawing.Point(760, $row4Y)
    $grpExport.Size = New-Object System.Drawing.Size(390, 120)
    $grpExport.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblExportDesc = New-Object System.Windows.Forms.Label
    $lblExportDesc.Text = "Save a full system report to a text file`nfor documentation or support purposes."
    $lblExportDesc.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblExportDesc.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $lblExportDesc.Location = New-Object System.Drawing.Point(12, 22)
    $lblExportDesc.Size = New-Object System.Drawing.Size(366, 40)
    $grpExport.Controls.Add($lblExportDesc)

    $btnExport = New-Object System.Windows.Forms.Button
    $btnExport.Text = 'Export System Report'
    $btnExport.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $btnExport.Size = New-Object System.Drawing.Size(200, 38)
    $btnExport.Location = New-Object System.Drawing.Point(95, 68)
    $btnExport.BackColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $btnExport.ForeColor = [System.Drawing.Color]::White
    $btnExport.FlatStyle = 'Flat'
    $btnExport.FlatAppearance.BorderSize = 0
    $btnExport.Cursor = 'Hand'
    $btnExport.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'Text Files (*.txt)|*.txt|All Files (*.*)|*.*'
        $sfd.FileName = "SystemReport_$($env:COMPUTERNAME)_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
        if ($sfd.ShowDialog() -eq 'OK') {
            try {
                $reportLines = @()
                $reportLines += "============================================"
                $reportLines += "  WinToolkit v2.0 - System Report"
                $reportLines += "  Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
                $reportLines += "  Computer:  $($env:COMPUTERNAME)"
                $reportLines += "============================================"
                $reportLines += ""
                $reportLines += "--- GENERAL ---"
                $reportLines += $generalText
                $reportLines += ""
                $reportLines += "--- CPU ---"
                $reportLines += $cpuText
                $reportLines += ""
                $reportLines += "--- GPU ---"
                $reportLines += $gpuText
                $reportLines += ""
                $reportLines += "--- MOTHERBOARD ---"
                $reportLines += $mbText
                $reportLines += ""
                $reportLines += "--- USER ---"
                $reportLines += $usersText
                $reportLines += ""
                $reportLines += "--- MEMORY ---"
                $reportLines += $ramText
                $reportLines += ""
                $reportLines += "--- DRIVES ---"
                foreach ($row in $dgvDrives.Rows) {
                    $reportLines += "$($row.Cells['Drive'].Value)  $($row.Cells['Label'].Value)  $($row.Cells['Type'].Value)  $($row.Cells['Total'].Value)  $($row.Cells['Free'].Value)  $($row.Cells['Used'].Value)"
                }
                $reportLines += ""
                $reportLines += "--- PERFORMANCE ---"
                $reportLines += $lblPerf.Text
                $reportLines | Out-File -FilePath $sfd.FileName -Encoding UTF8
                [System.Windows.Forms.MessageBox]::Show("Report saved to:`n$($sfd.FileName)", 'Export Complete', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to export: $_", 'Error', 'OK', 'Error')
            }
        }
    })
    $grpExport.Controls.Add($btnExport)
    $pnlContent.Controls.Add($grpExport)

    # ======== Bottom spacer so last row scrolls fully into view ========
    $lblSpacer = New-Object System.Windows.Forms.Label
    $lblSpacer.Location = New-Object System.Drawing.Point(0, ($row4Y + 130))
    $lblSpacer.Size = New-Object System.Drawing.Size(1, 40)
    $pnlContent.Controls.Add($lblSpacer)

    # ========== Refresh button wiring (uses script-scope scriptblock) ==========
    $script:DetailsPerfLabel = $lblPerf
    $btnRefresh.Add_Click({
        $script:DetailsPerfLabel.Text = "Refreshing..."
        [System.Windows.Forms.Application]::DoEvents()
        $script:DetailsPerfLabel.Text = & $script:GetPerfText
    })

    return $panel
}
