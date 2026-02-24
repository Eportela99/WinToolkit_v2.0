#=======================================================
#  WinToolkit v2.0 - Network Tools Module
#=======================================================

# ==================== OUI Database ====================
$script:OUIDatabase = @{
    '00:50:56' = 'VMware'; '00:0C:29' = 'VMware'; '00:05:69' = 'VMware'; '00:1C:14' = 'VMware'
    '08:00:27' = 'Oracle VirtualBox'; '0A:00:27' = 'Oracle VirtualBox'
    '52:54:00' = 'QEMU/KVM'; '00:15:5D' = 'Microsoft Hyper-V'; '00:0D:3A' = 'Microsoft Azure'
    '00:02:B3' = 'Intel'; '00:03:47' = 'Intel'; '00:07:E9' = 'Intel'; '00:0E:0C' = 'Intel'
    '00:13:E8' = 'Intel'; '00:16:6F' = 'Intel'; '00:19:D1' = 'Intel'; '00:1B:21' = 'Intel'
    '00:1C:BF' = 'Intel'; '00:1E:64' = 'Intel'; '00:22:FA' = 'Intel'; '00:24:D6' = 'Intel'
    '3C:F0:11' = 'Intel'; '48:21:0B' = 'Intel'; '58:91:CF' = 'Intel'; '68:05:CA' = 'Intel'
    '80:86:F2' = 'Intel'; '8C:EC:4B' = 'Intel'; 'A4:C4:94' = 'Intel'; 'B4:D5:BD' = 'Intel'
    'D4:3B:04' = 'Intel'; 'E0:D5:5E' = 'Intel'; 'F8:63:3F' = 'Intel'; 'FC:44:82' = 'Intel'
    '00:E0:4C' = 'Realtek'; '52:54:AB' = 'Realtek'; '48:E2:44' = 'Realtek'; '80:EA:96' = 'Realtek'
    '00:10:18' = 'Broadcom'; '00:1B:E9' = 'Broadcom'; '20:10:7A' = 'Broadcom'
    '00:03:7F' = 'Qualcomm'; '04:E6:76' = 'Qualcomm'; '9C:28:40' = 'Qualcomm'
    '00:0C:E7' = 'MediaTek'; '78:02:F8' = 'MediaTek'; 'CC:96:E5' = 'MediaTek'
    '00:00:0C' = 'Cisco'; '00:01:42' = 'Cisco'; '00:0A:41' = 'Cisco'; '00:0B:45' = 'Cisco'
    '00:10:07' = 'Cisco'; '00:11:20' = 'Cisco'; '00:14:6A' = 'Cisco'; '00:16:46' = 'Cisco'
    '00:17:94' = 'Cisco'; '00:18:18' = 'Cisco'; '2C:31:24' = 'Cisco'; 'D0:72:DC' = 'Cisco'
    '00:18:0A' = 'Cisco Meraki'; 'AC:17:C8' = 'Cisco Meraki'; '34:56:FE' = 'Cisco Meraki'
    '14:CC:20' = 'TP-Link'; '30:B5:C2' = 'TP-Link'; '50:C7:BF' = 'TP-Link'; '64:70:02' = 'TP-Link'
    '90:F6:52' = 'TP-Link'; 'B0:BE:76' = 'TP-Link'; 'D8:07:B6' = 'TP-Link'; 'F4:F2:6D' = 'TP-Link'
    '00:09:5B' = 'Netgear'; '00:14:6C' = 'Netgear'; '10:DA:43' = 'Netgear'; '28:C6:8E' = 'Netgear'
    '44:94:FC' = 'Netgear'; '84:1B:5E' = 'Netgear'; 'C4:04:15' = 'Netgear'; 'E0:91:F5' = 'Netgear'
    '00:05:5D' = 'D-Link'; '00:0D:88' = 'D-Link'; '00:13:46' = 'D-Link'; '14:D6:4D' = 'D-Link'
    '00:04:5A' = 'Linksys'; '00:0C:41' = 'Linksys'; '00:14:BF' = 'Linksys'; 'C0:56:27' = 'Linksys'
    '04:18:D6' = 'Ubiquiti'; '18:E8:29' = 'Ubiquiti'; '24:5A:4C' = 'Ubiquiti'; '44:D9:E7' = 'Ubiquiti'
    '78:8A:20' = 'Ubiquiti'; 'AC:8B:A9' = 'Ubiquiti'; 'D0:21:F9' = 'Ubiquiti'; 'FC:EC:DA' = 'Ubiquiti'
    '00:0C:42' = 'MikroTik'; '48:8F:5A' = 'MikroTik'; '64:D1:54' = 'MikroTik'; 'CC:2D:E0' = 'MikroTik'
    '00:0B:86' = 'Aruba'; '00:24:6C' = 'Aruba'; '24:DE:C6' = 'Aruba'; '84:D4:7E' = 'Aruba'
    '00:25:C4' = 'Ruckus'; '58:B6:33' = 'Ruckus'; 'EC:8C:A2' = 'Ruckus'
    '00:05:85' = 'Juniper'; '00:12:1E' = 'Juniper'; '28:8A:1C' = 'Juniper'; '88:E0:F3' = 'Juniper'
    '00:09:0F' = 'Fortinet'; '70:4C:A5' = 'Fortinet'; '90:6C:AC' = 'Fortinet'
    '00:06:B1' = 'SonicWall'; 'C0:EA:E4' = 'SonicWall'
    '00:1B:17' = 'Palo Alto'; 'D4:F5:27' = 'Palo Alto'
    '00:06:5B' = 'Dell'; '00:14:22' = 'Dell'; '00:1E:4F' = 'Dell'; '14:FE:B5' = 'Dell'
    '24:6E:96' = 'Dell'; '54:9F:35' = 'Dell'; '74:86:7A' = 'Dell'; 'B8:2A:72' = 'Dell'
    'D4:BE:D9' = 'Dell'; 'F8:DB:88' = 'Dell'
    '00:01:E6' = 'HP'; '00:04:EA' = 'HP'; '00:0A:57' = 'HP'; '00:10:83' = 'HP'
    '00:17:A4' = 'HP'; '10:60:4B' = 'HP'; '3C:52:82' = 'HP'; '50:65:F3' = 'HP'
    '78:AC:C0' = 'HP'; '98:E7:F4' = 'HP'; 'B4:B5:2F' = 'HP'; 'F4:CE:46' = 'HP'
    '00:06:1B' = 'Lenovo'; '28:D2:44' = 'Lenovo'; '50:7B:9D' = 'Lenovo'; '78:E3:B5' = 'Lenovo'
    '98:FA:9B' = 'Lenovo'; 'E0:94:67' = 'Lenovo'; 'F0:03:8C' = 'Lenovo'
    '00:03:93' = 'Apple'; '00:0A:95' = 'Apple'; '00:14:51' = 'Apple'; '00:1B:63' = 'Apple'
    '00:1E:C2' = 'Apple'; '00:23:6C' = 'Apple'; '00:25:BC' = 'Apple'; '04:0C:CE' = 'Apple'
    '10:DD:B1' = 'Apple'; '18:E7:F4' = 'Apple'; '24:A2:E1' = 'Apple'; '28:CF:DA' = 'Apple'
    '34:C0:59' = 'Apple'; '44:D8:84' = 'Apple'; '54:EA:A8' = 'Apple'; '60:C5:47' = 'Apple'
    '70:DE:E2' = 'Apple'; '7C:D1:C3' = 'Apple'; '84:FC:FE' = 'Apple'; '8C:85:90' = 'Apple'
    '98:FE:94' = 'Apple'; 'A4:D1:8C' = 'Apple'; 'AC:BC:32' = 'Apple'; 'B8:E8:56' = 'Apple'
    'C0:D0:12' = 'Apple'; 'D0:C5:F3' = 'Apple'; 'E0:F5:C6' = 'Apple'; 'F0:D1:A9' = 'Apple'
    'F4:F9:51' = 'Apple'; 'FC:E9:98' = 'Apple'
    '00:0C:6E' = 'ASUS'; '00:11:D8' = 'ASUS'; '00:1F:C6' = 'ASUS'; '04:92:26' = 'ASUS'
    '10:BF:48' = 'ASUS'; '2C:4D:54' = 'ASUS'; '40:B0:76' = 'ASUS'; '90:E6:BA' = 'ASUS'
    'D4:5D:64' = 'ASUS'; 'F0:79:59' = 'ASUS'
    '00:07:AB' = 'Samsung'; '00:16:32' = 'Samsung'; '00:1D:F6' = 'Samsung'; '08:D4:2B' = 'Samsung'
    '18:67:B0' = 'Samsung'; '28:CC:01' = 'Samsung'; '34:C3:AC' = 'Samsung'; '50:01:BB' = 'Samsung'
    '64:77:91' = 'Samsung'; '78:52:1A' = 'Samsung'; '84:A4:66' = 'Samsung'; '94:35:0A' = 'Samsung'
    'A0:82:1F' = 'Samsung'; 'BC:72:B1' = 'Samsung'; 'D0:87:E2' = 'Samsung'; 'F4:42:8F' = 'Samsung'
    '00:50:F2' = 'Microsoft'; '28:18:78' = 'Microsoft'; '7C:ED:8D' = 'Microsoft'; 'DC:53:60' = 'Microsoft'
    '00:1B:A9' = 'Brother'; '30:05:5C' = 'Brother'; '40:B8:9A' = 'Brother'
    '00:00:85' = 'Canon'; '00:1E:8F' = 'Canon'; '18:0C:AC' = 'Canon'; '88:87:17' = 'Canon'
    '00:00:48' = 'Epson'; '00:26:AB' = 'Epson'; 'AC:18:26' = 'Epson'
    '00:00:AA' = 'Xerox'; '64:00:F1' = 'Xerox'; '00:26:73' = 'Ricoh'; '48:A4:72' = 'Ricoh'
    '3C:5A:B4' = 'Google'; 'F4:F5:D8' = 'Google'; '54:60:09' = 'Google'
    '74:C2:46' = 'Amazon'; 'A0:02:DC' = 'Amazon'; 'FC:65:DE' = 'Amazon'
    '54:2A:1B' = 'Sonos'; '78:28:CA' = 'Sonos'; 'B8:E9:37' = 'Sonos'
    'B0:A7:37' = 'Roku'; 'D0:4D:C6' = 'Roku'; 'DC:3A:5E' = 'Roku'
    '14:14:D6' = 'Ring'; '5C:47:5E' = 'Ring'
    '18:B4:30' = 'Nest'; '64:16:66' = 'Nest'
    '00:17:88' = 'Philips Hue'; 'EC:B5:FA' = 'Philips Hue'
    '00:11:32' = 'Synology'
    '00:08:9B' = 'QNAP'; '24:5E:BE' = 'QNAP'
    'C0:06:C3' = 'Hikvision'; '28:57:BE' = 'Hikvision'; '44:47:CC' = 'Hikvision'
    '3C:EF:8C' = 'Dahua'; 'A0:BD:1D' = 'Dahua'
    'B8:27:EB' = 'Raspberry Pi'; 'DC:A6:32' = 'Raspberry Pi'; 'E4:5F:01' = 'Raspberry Pi'
    '00:04:F2' = 'Polycom'; '64:16:7F' = 'Polycom'
    '00:15:65' = 'Yealink'; '80:5E:C0' = 'Yealink'
    '00:0B:82' = 'Grandstream'; 'C0:74:AD' = 'Grandstream'
    '00:04:0D' = 'Avaya'; '00:1B:4F' = 'Avaya'
    '00:01:24' = 'Acer'; '74:E5:F9' = 'Acer'
    '00:1E:75' = 'LG'; '10:68:3F' = 'LG'; 'A8:23:FE' = 'LG'
    '64:CC:2E' = 'Xiaomi'; '78:11:DC' = 'Xiaomi'; 'F8:A4:5F' = 'Xiaomi'
    '00:0E:C6' = 'Toshiba'; '08:00:70' = 'Toshiba'
    '00:04:1F' = 'Sony'; '00:13:A9' = 'Sony'; 'AC:9B:0A' = 'Sony'
    '00:D8:61' = 'MSI'; '4C:E1:73' = 'MSI'
    '1C:1B:0D' = 'Gigabyte'; '94:DE:80' = 'Gigabyte'
    '00:18:82' = 'Huawei'; '00:1E:10' = 'Huawei'; '48:46:FB' = 'Huawei'
    '00:19:C6' = 'ZTE'; '34:4B:50' = 'ZTE'
    '00:1C:63' = 'Motorola'; 'AC:37:43' = 'Motorola'
    '00:1A:CC' = 'Honeywell'
}

function Get-MacManufacturer {
    param([string]$MacAddress)
    if (-not $MacAddress -or $MacAddress.Length -lt 8) { return '' }
    $prefix = ($MacAddress -replace '[:-]', ':').Substring(0, 8).ToUpper()
    if ($script:OUIDatabase.ContainsKey($prefix)) { return $script:OUIDatabase[$prefix] }
    return ''
}

function Get-DeviceType {
    param([string]$IP, [string]$Hostname, [string]$Manufacturer, [string]$GatewayIP)
    if ($IP -eq $GatewayIP -and $GatewayIP) { return 'Router/Gateway' }
    if (-not $Manufacturer -and -not $Hostname) { return '' }
    $printerVendors = @('Brother', 'Canon', 'Epson', 'Xerox', 'Ricoh')
    $vmVendors = @('VMware', 'Oracle VirtualBox', 'QEMU/KVM', 'Microsoft Hyper-V', 'Microsoft Azure')
    $apVendors = @('Ubiquiti', 'Aruba', 'Ruckus')
    $firewallVendors = @('Fortinet', 'SonicWall', 'Palo Alto')
    $networkVendors = @('Cisco', 'Cisco Meraki', 'Netgear', 'TP-Link', 'D-Link', 'Linksys', 'MikroTik', 'Juniper', 'Huawei', 'ZTE')
    $computerVendors = @('Dell', 'Lenovo', 'HP', 'ASUS', 'Acer', 'Apple', 'Intel', 'Microsoft', 'Toshiba', 'Sony', 'MSI', 'Gigabyte', 'Realtek', 'Broadcom', 'Qualcomm', 'MediaTek', 'Motorola')
    $iotVendors = @('Google', 'Amazon', 'Sonos', 'Roku', 'Ring', 'Nest', 'Philips Hue', 'Raspberry Pi')
    foreach ($v in $printerVendors) { if ($Manufacturer -eq $v) { return 'Printer' } }
    foreach ($v in $vmVendors) { if ($Manufacturer -eq $v) { return 'Virtual Machine' } }
    foreach ($v in $firewallVendors) { if ($Manufacturer -eq $v) { return 'Firewall' } }
    foreach ($v in $apVendors) { if ($Manufacturer -eq $v) { return 'Access Point' } }
    foreach ($v in $networkVendors) { if ($Manufacturer -eq $v) { return 'Network Device' } }
    foreach ($v in $iotVendors) { if ($Manufacturer -eq $v) { return 'Smart Home/IoT' } }
    if ($Hostname) {
        $hn = $Hostname.ToLower()
        if ($hn -match 'print|prn|mfp') { return 'Printer' }
        if ($hn -match 'router|gateway|^gw') { return 'Router/Gateway' }
        if ($hn -match 'switch|^sw[\d-]') { return 'Switch' }
        if ($hn -match 'server|srv|^dc[\d-]') { return 'Server' }
        if ($hn -match 'cam|camera|nvr|dvr') { return 'Camera/NVR' }
        if ($hn -match 'phone|voip|sip') { return 'IP Phone' }
    }
    foreach ($v in $computerVendors) { if ($Manufacturer -eq $v) { return 'Computer' } }
    if ($Manufacturer -eq 'Samsung' -or $Manufacturer -eq 'LG' -or $Manufacturer -eq 'Xiaomi') { return 'Computer/Mobile' }
    if ($Manufacturer) { return 'Network Device' }
    return ''
}

# ==================== Main Panel Function ====================
function New-NetworkToolsPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    # ========== Outer container ==========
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
    $lblTitle.Text = 'Network Tools'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(400, 42)
    $lblTitle.Location = New-Object System.Drawing.Point(380, 5)
    $pnlHeader.Controls.Add($lblTitle)

    $panel.Controls.Add($pnlHeader)

    # ========== Scrollable content ==========
    $pnlContent = New-Object System.Windows.Forms.Panel
    $pnlContent.Location = New-Object System.Drawing.Point(0, 52)
    $pnlContent.Size = New-Object System.Drawing.Size(1184, 709)
    $pnlContent.AutoScroll = $true
    $pnlContent.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $panel.Controls.Add($pnlContent)

    # ==================== ROW 1: Network Info + Commands ====================
    $row1Y = 10

    # --- Network Information ---
    $grpNetInfo = New-Object System.Windows.Forms.GroupBox
    $grpNetInfo.Text = 'Network Information'
    $grpNetInfo.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpNetInfo.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpNetInfo.Location = New-Object System.Drawing.Point(10, $row1Y)
    $grpNetInfo.Size = New-Object System.Drawing.Size(560, 175)
    $grpNetInfo.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblAdapter = New-Object System.Windows.Forms.Label
    $lblAdapter.Text = 'Adapter:'
    $lblAdapter.Location = New-Object System.Drawing.Point(10, 22)
    $lblAdapter.Size = New-Object System.Drawing.Size(60, 20)
    $grpNetInfo.Controls.Add($lblAdapter)

    $script:NTCmbAdapter = New-Object System.Windows.Forms.ComboBox
    $script:NTCmbAdapter.Location = New-Object System.Drawing.Point(70, 20)
    $script:NTCmbAdapter.Size = New-Object System.Drawing.Size(300, 25)
    $script:NTCmbAdapter.DropDownStyle = 'DropDownList'
    $script:NTCmbAdapter.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTCmbAdapter.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpNetInfo.Controls.Add($script:NTCmbAdapter)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'
    $btnRefresh.Location = New-Object System.Drawing.Point(378, 20)
    $btnRefresh.Size = New-Object System.Drawing.Size(80, 25)
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'
    $btnRefresh.FlatAppearance.BorderSize = 0
    $grpNetInfo.Controls.Add($btnRefresh)

    $btnEditConfig = New-Object System.Windows.Forms.Button
    $btnEditConfig.Text = 'Edit Config'
    $btnEditConfig.Location = New-Object System.Drawing.Point(464, 20)
    $btnEditConfig.Size = New-Object System.Drawing.Size(85, 25)
    $btnEditConfig.BackColor = [System.Drawing.Color]::FromArgb(255, 200, 60)
    $grpNetInfo.Controls.Add($btnEditConfig)

    $script:NTLblNetInfo = New-Object System.Windows.Forms.Label
    $script:NTLblNetInfo.Location = New-Object System.Drawing.Point(10, 48)
    $script:NTLblNetInfo.Size = New-Object System.Drawing.Size(540, 120)
    $script:NTLblNetInfo.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:NTLblNetInfo.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpNetInfo.Controls.Add($script:NTLblNetInfo)

    $script:NTAllAdapters = @()
    $script:NTAdapterConfigMap = @{}

    $script:NTRefreshAdapterList = {
        $prevSelected = $script:NTCmbAdapter.SelectedItem
        $script:NTCmbAdapter.Items.Clear()
        $script:NTAllAdapters = @()
        $script:NTAdapterConfigMap = @{}
        try {
            $allNA = Get-NetAdapter -ErrorAction Stop
            foreach ($na in $allNA) {
                $script:NTAllAdapters += $na
                $script:NTAdapterConfigMap[$na.InterfaceDescription] = $na
                $null = $script:NTCmbAdapter.Items.Add($na.InterfaceDescription)
            }
        } catch {
            try {
                $configs = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction Stop | Where-Object { $_.Description }
                foreach ($config in $configs) {
                    $script:NTAllAdapters += $config
                    $script:NTAdapterConfigMap[$config.Description] = $config
                    $null = $script:NTCmbAdapter.Items.Add($config.Description)
                }
            } catch { }
        }
        if ($prevSelected -and $script:NTCmbAdapter.Items.Contains($prevSelected)) {
            $script:NTCmbAdapter.SelectedItem = $prevSelected
        } elseif ($script:NTCmbAdapter.Items.Count -gt 0) {
            $script:NTCmbAdapter.SelectedIndex = 0
        }
    }

    $script:NTUpdateNetworkInfo = {
        $ipv4 = 'N/A'; $subnetMask = 'N/A'; $gateway = 'N/A'; $dnsServers = 'N/A'
        $macAddress = 'N/A'; $networkType = 'N/A'; $dhcpEnabled = 'N/A'; $adapterStatus = 'Unknown'
        if ($script:NTCmbAdapter.SelectedItem) {
            $na = $script:NTAdapterConfigMap[$script:NTCmbAdapter.SelectedItem]
            if ($na) {
                if ($na.Status) { $adapterStatus = $na.Status }
                elseif ($na.NetEnabled -eq $true) { $adapterStatus = 'Up' }
                elseif ($na.NetEnabled -eq $false) { $adapterStatus = 'Disabled' }
                if ($na.MacAddress) { $macAddress = $na.MacAddress } elseif ($na.MACAddress) { $macAddress = $na.MACAddress }
                $adapterDesc = if ($na.InterfaceDescription) { $na.InterfaceDescription } else { $na.Description }
                $networkType = if ($adapterDesc -like '*Wireless*' -or $adapterDesc -like '*Wi-Fi*' -or $adapterDesc -like '*802.11*') { 'Wireless' } else { 'Ethernet' }
                $ifIndex = if ($na.ifIndex) { $na.ifIndex } elseif ($na.InterfaceIndex) { $na.InterfaceIndex } else { $null }
                if ($ifIndex -and $adapterStatus -ne 'Disabled') {
                    try {
                        $config = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceIndex -eq $ifIndex } | Select-Object -First 1
                        if ($config) {
                            if ($config.IPAddress) { $ipv4 = ($config.IPAddress | Where-Object { $_ -match '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$' }) | Select-Object -First 1 }
                            if (-not $ipv4) { $ipv4 = 'N/A' }
                            if ($config.IPSubnet) { $subnetMask = $config.IPSubnet | Select-Object -First 1 }
                            if ($config.DefaultIPGateway) { $gateway = $config.DefaultIPGateway | Select-Object -First 1 }
                            if ($config.DNSServerSearchOrder) { $dnsServers = ($config.DNSServerSearchOrder -join ', ') }
                            $dhcpEnabled = if ($config.DHCPEnabled) { 'Yes' } else { 'No' }
                        }
                    } catch { }
                }
            }
        }
        $script:NTLblNetInfo.Text = "IPv4: $ipv4    Subnet: $subnetMask`r`nGateway: $gateway    DHCP: $dhcpEnabled`r`nDNS: $dnsServers`r`nMAC: $macAddress`r`nType: $networkType    Status: $adapterStatus"
    }

    & $script:NTRefreshAdapterList
    & $script:NTUpdateNetworkInfo
    $script:NTCmbAdapter.Add_SelectedIndexChanged({ & $script:NTUpdateNetworkInfo })
    $btnRefresh.Add_Click({ & $script:NTRefreshAdapterList; & $script:NTUpdateNetworkInfo })

    # --- Edit Adapter Config ---
    $btnEditConfig.Add_Click({
        $selAdapter = $script:NTCmbAdapter.SelectedItem
        if (-not $selAdapter) { [System.Windows.Forms.MessageBox]::Show('Select an adapter first.', 'Edit Config', 'OK', 'Warning'); return }
        $na = $script:NTAdapterConfigMap[$selAdapter]
        if (-not $na) { return }
        $script:NTEditAdapterName = if ($na.Name) { $na.Name } else { $selAdapter }
        $ifIndex = if ($na.ifIndex) { $na.ifIndex } elseif ($na.InterfaceIndex) { $na.InterfaceIndex } else { $null }

        $script:NTEditForm = New-Object System.Windows.Forms.Form
        $script:NTEditForm.Text = "Edit Config - $selAdapter"
        $script:NTEditForm.Size = New-Object System.Drawing.Size(420, 340)
        $script:NTEditForm.StartPosition = 'CenterParent'
        $script:NTEditForm.FormBorderStyle = 'FixedDialog'
        $script:NTEditForm.MaximizeBox = $false; $script:NTEditForm.MinimizeBox = $false

        $fields = @('IP Address', 'Subnet Mask', 'Gateway', 'Primary DNS', 'Secondary DNS')
        $script:NTEditTBs = @{}
        $yPos = 15
        foreach ($field in $fields) {
            $lbl = New-Object System.Windows.Forms.Label
            $lbl.Text = "${field}:"; $lbl.Location = New-Object System.Drawing.Point(15, ($yPos + 3)); $lbl.Size = New-Object System.Drawing.Size(100, 20)
            $script:NTEditForm.Controls.Add($lbl)
            $tb = New-Object System.Windows.Forms.TextBox
            $tb.Location = New-Object System.Drawing.Point(120, $yPos); $tb.Size = New-Object System.Drawing.Size(260, 20)
            $tb.Font = New-Object System.Drawing.Font('Consolas', 9)
            $script:NTEditForm.Controls.Add($tb)
            $script:NTEditTBs[$field] = $tb
            $yPos += 30
        }

        if ($ifIndex) {
            try {
                $curConfig = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceIndex -eq $ifIndex } | Select-Object -First 1
                if ($curConfig) {
                    if ($curConfig.IPAddress) { $script:NTEditTBs['IP Address'].Text = ($curConfig.IPAddress | Where-Object { $_ -match '^\d+\.\d+\.\d+\.\d+$' }) | Select-Object -First 1 }
                    if ($curConfig.IPSubnet) { $script:NTEditTBs['Subnet Mask'].Text = $curConfig.IPSubnet | Select-Object -First 1 }
                    if ($curConfig.DefaultIPGateway) { $script:NTEditTBs['Gateway'].Text = $curConfig.DefaultIPGateway | Select-Object -First 1 }
                    if ($curConfig.DNSServerSearchOrder) {
                        $dnsList = @($curConfig.DNSServerSearchOrder)
                        if ($dnsList.Count -ge 1) { $script:NTEditTBs['Primary DNS'].Text = $dnsList[0] }
                        if ($dnsList.Count -ge 2) { $script:NTEditTBs['Secondary DNS'].Text = $dnsList[1] }
                    }
                }
            } catch { }
        }

        $btnApplyStatic = New-Object System.Windows.Forms.Button
        $btnApplyStatic.Text = 'Apply Static IP'
        $btnApplyStatic.Size = New-Object System.Drawing.Size(120, 35)
        $btnApplyStatic.Location = New-Object System.Drawing.Point(15, ($yPos + 15))
        $btnApplyStatic.BackColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
        $btnApplyStatic.ForeColor = [System.Drawing.Color]::White
        $script:NTEditForm.Controls.Add($btnApplyStatic)

        $btnEnableDHCP = New-Object System.Windows.Forms.Button
        $btnEnableDHCP.Text = 'Enable DHCP'
        $btnEnableDHCP.Size = New-Object System.Drawing.Size(120, 35)
        $btnEnableDHCP.Location = New-Object System.Drawing.Point(145, ($yPos + 15))
        $btnEnableDHCP.BackColor = [System.Drawing.Color]::FromArgb(40, 180, 120)
        $btnEnableDHCP.ForeColor = [System.Drawing.Color]::White
        $script:NTEditForm.Controls.Add($btnEnableDHCP)

        $btnCfgCancel = New-Object System.Windows.Forms.Button
        $btnCfgCancel.Text = 'Cancel'
        $btnCfgCancel.Size = New-Object System.Drawing.Size(120, 35)
        $btnCfgCancel.Location = New-Object System.Drawing.Point(275, ($yPos + 15))
        $btnCfgCancel.DialogResult = 'Cancel'
        $script:NTEditForm.Controls.Add($btnCfgCancel)

        $btnApplyStatic.Add_Click({
            $newIP = $script:NTEditTBs['IP Address'].Text.Trim()
            $newMask = $script:NTEditTBs['Subnet Mask'].Text.Trim()
            $newGW = $script:NTEditTBs['Gateway'].Text.Trim()
            $newDNS1 = $script:NTEditTBs['Primary DNS'].Text.Trim()
            $newDNS2 = $script:NTEditTBs['Secondary DNS'].Text.Trim()
            if ([string]::IsNullOrWhiteSpace($newIP) -or [string]::IsNullOrWhiteSpace($newMask)) {
                [System.Windows.Forms.MessageBox]::Show('IP Address and Subnet Mask are required.', 'Validation', 'OK', 'Warning'); return
            }
            $aName = $script:NTEditAdapterName
            $confirm = [System.Windows.Forms.MessageBox]::Show("Apply static IP config to ${aName}?`n`nIP: $newIP`nMask: $newMask`nGW: $newGW`nDNS: $newDNS1 $newDNS2", 'Confirm', 'YesNo', 'Question')
            if ($confirm -ne 'Yes') { return }
            try {
                $null = netsh interface ip set address name="$aName" static $newIP $newMask $newGW
                if ($newDNS1) { $null = netsh interface ip set dns name="$aName" static $newDNS1 }
                if ($newDNS2) { $null = netsh interface ip add dns name="$aName" $newDNS2 index=2 }
                & $script:NTWriteNetLog "Static IP applied to $aName - IP: $newIP Mask: $newMask GW: $newGW" $true
                [System.Windows.Forms.MessageBox]::Show('Static IP configuration applied.', 'Success', 'OK', 'Information')
                Start-Sleep -Milliseconds 500
                & $script:NTRefreshAdapterList; & $script:NTUpdateNetworkInfo
                $script:NTEditForm.Close()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to apply config.`n$_", 'Error', 'OK', 'Error')
            }
        })

        $btnEnableDHCP.Add_Click({
            $aName = $script:NTEditAdapterName
            $confirm = [System.Windows.Forms.MessageBox]::Show("Enable DHCP on ${aName}?", 'Confirm', 'YesNo', 'Question')
            if ($confirm -ne 'Yes') { return }
            try {
                $null = netsh interface ip set address name="$aName" dhcp
                $null = netsh interface ip set dns name="$aName" dhcp
                & $script:NTWriteNetLog "DHCP enabled on $aName" $true
                [System.Windows.Forms.MessageBox]::Show('DHCP enabled.', 'Success', 'OK', 'Information')
                Start-Sleep -Milliseconds 500
                & $script:NTRefreshAdapterList; & $script:NTUpdateNetworkInfo
                $script:NTEditForm.Close()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to enable DHCP.`n$_", 'Error', 'OK', 'Error')
            }
        })

        $script:NTEditForm.ShowDialog() | Out-Null
        $script:NTEditForm.Dispose()
    })

    $pnlContent.Controls.Add($grpNetInfo)

    # --- Network Commands ---
    $grpCmds = New-Object System.Windows.Forms.GroupBox
    $grpCmds.Text = 'Network Commands'
    $grpCmds.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpCmds.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpCmds.Location = New-Object System.Drawing.Point(580, $row1Y)
    $grpCmds.Size = New-Object System.Drawing.Size(560, 170)
    $grpCmds.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblTargetIP = New-Object System.Windows.Forms.Label
    $lblTargetIP.Text = 'Target IP/Host:'
    $lblTargetIP.Location = New-Object System.Drawing.Point(15, 25)
    $lblTargetIP.Size = New-Object System.Drawing.Size(90, 20)
    $grpCmds.Controls.Add($lblTargetIP)

    $script:NTTxtTarget = New-Object System.Windows.Forms.TextBox
    $script:NTTxtTarget.Location = New-Object System.Drawing.Point(110, 22)
    $script:NTTxtTarget.Size = New-Object System.Drawing.Size(150, 20)
    $script:NTTxtTarget.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTTxtTarget.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpCmds.Controls.Add($script:NTTxtTarget)

    $btnStopCommand = New-Object System.Windows.Forms.Button
    $btnStopCommand.Text = 'Stop All'
    $btnStopCommand.Location = New-Object System.Drawing.Point(270, 20)
    $btnStopCommand.Size = New-Object System.Drawing.Size(70, 25)
    $btnStopCommand.BackColor = [System.Drawing.Color]::LightCoral
    $grpCmds.Controls.Add($btnStopCommand)

    # Command buttons grid
    $bw = 125; $bh = 30; $bsx = 132; $bsy = 55
    $cmdButtons = @(
        @{Text='Ping';        X=15;         Y=$bsy}
        @{Text='Tracert';     X=15+$bsx;    Y=$bsy}
        @{Text='NSLookup';    X=15+2*$bsx;  Y=$bsy}
        @{Text='Netstat';     X=15+3*$bsx;  Y=$bsy}
        @{Text='DHCP Reset';  X=15;         Y=$bsy+38}
        @{Text='Flush DNS';   X=15+$bsx;    Y=$bsy+38}
        @{Text='Wake on LAN'; X=15+2*$bsx;  Y=$bsy+38}
        @{Text='Power Opts';  X=15+3*$bsx;  Y=$bsy+38}
        @{Text='Remote Info';  X=15;         Y=$bsy+76}
        @{Text='Remote Proc';  X=15+$bsx;    Y=$bsy+76}
        @{Text='Remote Svc';   X=15+2*$bsx;  Y=$bsy+76}
        @{Text='RDP';          X=15+3*$bsx;  Y=$bsy+76}
    )
    $script:NTBtnMap = @{}
    foreach ($def in $cmdButtons) {
        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $def.Text
        $btn.Size = New-Object System.Drawing.Size($bw, $bh)
        $btn.Location = New-Object System.Drawing.Point($def.X, $def.Y)
        $btn.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
        $btn.ForeColor = [System.Drawing.Color]::White
        $btn.FlatStyle = 'Flat'
        $btn.FlatAppearance.BorderSize = 0
        $grpCmds.Controls.Add($btn)
        $script:NTBtnMap[$def.Text] = $btn
    }

    $pnlContent.Controls.Add($grpCmds)

    # ==================== ROW 2: IP Scanner + Port Scanner + Log ====================
    $row2Y = $row1Y + 185

    # --- IP Scanner ---
    $grpScanner = New-Object System.Windows.Forms.GroupBox
    $grpScanner.Text = 'IP Scanner'
    $grpScanner.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpScanner.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpScanner.Location = New-Object System.Drawing.Point(10, $row2Y)
    $grpScanner.Size = New-Object System.Drawing.Size(560, 500)
    $grpScanner.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblStartIP = New-Object System.Windows.Forms.Label
    $lblStartIP.Text = 'Start IP:'
    $lblStartIP.Location = New-Object System.Drawing.Point(15, 25)
    $lblStartIP.Size = New-Object System.Drawing.Size(55, 20)
    $grpScanner.Controls.Add($lblStartIP)

    $script:NTTxtStartIP = New-Object System.Windows.Forms.TextBox
    $script:NTTxtStartIP.Location = New-Object System.Drawing.Point(75, 22)
    $script:NTTxtStartIP.Size = New-Object System.Drawing.Size(120, 20)
    $script:NTTxtStartIP.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTTxtStartIP.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpScanner.Controls.Add($script:NTTxtStartIP)

    $lblEndIP = New-Object System.Windows.Forms.Label
    $lblEndIP.Text = 'End IP:'
    $lblEndIP.Location = New-Object System.Drawing.Point(205, 25)
    $lblEndIP.Size = New-Object System.Drawing.Size(45, 20)
    $grpScanner.Controls.Add($lblEndIP)

    $script:NTTxtEndIP = New-Object System.Windows.Forms.TextBox
    $script:NTTxtEndIP.Location = New-Object System.Drawing.Point(255, 22)
    $script:NTTxtEndIP.Size = New-Object System.Drawing.Size(120, 20)
    $script:NTTxtEndIP.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTTxtEndIP.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpScanner.Controls.Add($script:NTTxtEndIP)

    # Auto-detect subnet
    try {
        $localIP = (Get-NetIPAddress -AddressFamily IPv4 -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceAlias -notlike '*Loopback*' -and $_.IPAddress -notlike '169.*' } | Select-Object -First 1).IPAddress
        if ($localIP) {
            $subnet = $localIP -replace '\d+$', ''
            $script:NTTxtStartIP.Text = $subnet + '1'
            $script:NTTxtEndIP.Text = $subnet + '254'
        } else { $script:NTTxtStartIP.Text = '192.168.1.1'; $script:NTTxtEndIP.Text = '192.168.1.254' }
    } catch { $script:NTTxtStartIP.Text = '192.168.1.1'; $script:NTTxtEndIP.Text = '192.168.1.254' }

    $script:NTBtnScan = New-Object System.Windows.Forms.Button
    $script:NTBtnScan.Text = 'Scan'
    $script:NTBtnScan.Location = New-Object System.Drawing.Point(385, 20)
    $script:NTBtnScan.Size = New-Object System.Drawing.Size(70, 25)
    $script:NTBtnScan.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $script:NTBtnScan.ForeColor = [System.Drawing.Color]::White
    $script:NTBtnScan.FlatStyle = 'Flat'
    $script:NTBtnScan.FlatAppearance.BorderSize = 0
    $grpScanner.Controls.Add($script:NTBtnScan)

    $script:NTBtnStopScan = New-Object System.Windows.Forms.Button
    $script:NTBtnStopScan.Text = 'Stop'
    $script:NTBtnStopScan.Location = New-Object System.Drawing.Point(460, 20)
    $script:NTBtnStopScan.Size = New-Object System.Drawing.Size(50, 25)
    $script:NTBtnStopScan.Enabled = $false
    $script:NTBtnStopScan.BackColor = [System.Drawing.Color]::LightCoral
    $grpScanner.Controls.Add($script:NTBtnStopScan)

    $script:NTLblScanStatus = New-Object System.Windows.Forms.Label
    $script:NTLblScanStatus.Text = ''
    $script:NTLblScanStatus.Location = New-Object System.Drawing.Point(15, 50)
    $script:NTLblScanStatus.Size = New-Object System.Drawing.Size(350, 20)
    $script:NTLblScanStatus.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpScanner.Controls.Add($script:NTLblScanStatus)

    $btnExportCSV = New-Object System.Windows.Forms.Button
    $btnExportCSV.Text = 'Export CSV'
    $btnExportCSV.Location = New-Object System.Drawing.Point(440, 48)
    $btnExportCSV.Size = New-Object System.Drawing.Size(80, 23)
    $btnExportCSV.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnExportCSV.ForeColor = [System.Drawing.Color]::White
    $btnExportCSV.FlatStyle = 'Flat'
    $btnExportCSV.FlatAppearance.BorderSize = 0
    $grpScanner.Controls.Add($btnExportCSV)

    $script:NTDgvScan = New-Object System.Windows.Forms.DataGridView
    $script:NTDgvScan.Location = New-Object System.Drawing.Point(10, 75)
    $script:NTDgvScan.Size = New-Object System.Drawing.Size(540, 410)
    $script:NTDgvScan.AllowUserToAddRows = $false
    $script:NTDgvScan.ReadOnly = $true
    $script:NTDgvScan.SelectionMode = 'FullRowSelect'
    $script:NTDgvScan.AutoSizeColumnsMode = 'Fill'
    $script:NTDgvScan.RowHeadersVisible = $false
    $script:NTDgvScan.BorderStyle = 'None'
    $script:NTDgvScan.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:NTDgvScan.Font = New-Object System.Drawing.Font('Consolas', 8.5)
    $script:NTDgvScan.ClipboardCopyMode = 'EnableAlwaysIncludeHeaderText'
    $script:NTDgvScan.MultiSelect = $true
    $null = $script:NTDgvScan.Columns.Add('IP', 'IP Address')
    $null = $script:NTDgvScan.Columns.Add('MAC', 'MAC Address')
    $null = $script:NTDgvScan.Columns.Add('Hostname', 'Hostname')
    $null = $script:NTDgvScan.Columns.Add('Manufacturer', 'Manufacturer')
    $null = $script:NTDgvScan.Columns.Add('Status', 'Status')
    $null = $script:NTDgvScan.Columns.Add('ResponseTime', 'Time')
    $script:NTDgvScan.Columns['Status'].Width = 55
    $script:NTDgvScan.Columns['Status'].AutoSizeMode = 'None'
    $script:NTDgvScan.Columns['ResponseTime'].Width = 55
    $script:NTDgvScan.Columns['ResponseTime'].AutoSizeMode = 'None'

    # Right-click context menu for copy
    $ctxMenu = New-Object System.Windows.Forms.ContextMenuStrip
    $ctxCopyIP = $ctxMenu.Items.Add('Copy IP Address')
    $ctxCopyMAC = $ctxMenu.Items.Add('Copy MAC Address')
    $ctxCopyHostname = $ctxMenu.Items.Add('Copy Hostname')
    $ctxCopyRow = $ctxMenu.Items.Add('Copy Entire Row')
    $null = $ctxMenu.Items.Add('-')
    $ctxSetTarget = $ctxMenu.Items.Add('Set as Target IP')
    $ctxSetPortHost = $ctxMenu.Items.Add('Set as Port Scan Host')

    $ctxCopyIP.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $val = $script:NTDgvScan.CurrentRow.Cells['IP'].Value
            if ($val) { [System.Windows.Forms.Clipboard]::SetText($val.ToString()) }
        }
    })
    $ctxCopyMAC.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $val = $script:NTDgvScan.CurrentRow.Cells['MAC'].Value
            if ($val -and $val.ToString().Length -gt 0) { [System.Windows.Forms.Clipboard]::SetText($val.ToString()) }
        }
    })
    $ctxCopyHostname.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $val = $script:NTDgvScan.CurrentRow.Cells['Hostname'].Value
            if ($val -and $val.ToString().Length -gt 0) { [System.Windows.Forms.Clipboard]::SetText($val.ToString()) }
        }
    })
    $ctxCopyRow.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $parts = @()
            foreach ($cell in $script:NTDgvScan.CurrentRow.Cells) {
                $v = $cell.Value; if ($v) { $parts += $v.ToString() } else { $parts += '' }
            }
            [System.Windows.Forms.Clipboard]::SetText(($parts -join "`t"))
        }
    })
    $ctxSetTarget.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $val = $script:NTDgvScan.CurrentRow.Cells['IP'].Value
            if ($val) { $script:NTTxtTarget.Text = $val.ToString() }
        }
    })
    $ctxSetPortHost.Add_Click({
        if ($script:NTDgvScan.CurrentRow) {
            $val = $script:NTDgvScan.CurrentRow.Cells['IP'].Value
            if ($val) { $script:NTTxtPortHost.Text = $val.ToString() }
        }
    })

    $script:NTDgvScan.ContextMenuStrip = $ctxMenu

    # Click to copy IP to target + port host; clicking IP column copies MAC to clipboard
    $script:NTDgvScan.Add_CellClick({
        param($sender, $e)
        if ($e.RowIndex -ge 0) {
            $row = $sender.Rows[$e.RowIndex]
            $ip = $row.Cells['IP'].Value
            if ($ip) {
                $script:NTTxtTarget.Text = $ip
                $script:NTTxtPortHost.Text = $ip
            }
            if ($e.ColumnIndex -eq $sender.Columns['IP'].Index) {
                $mac = $row.Cells['MAC'].Value
                if ($mac -and $mac.ToString().Length -gt 0) {
                    [System.Windows.Forms.Clipboard]::SetText($mac.ToString())
                }
            }
        }
    })

    $grpScanner.Controls.Add($script:NTDgvScan)
    $pnlContent.Controls.Add($grpScanner)

    # --- Port Scanner ---
    $grpPortScanner = New-Object System.Windows.Forms.GroupBox
    $grpPortScanner.Text = 'TCP/UDP Port Scanner'
    $grpPortScanner.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpPortScanner.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpPortScanner.Location = New-Object System.Drawing.Point(580, $row2Y)
    $grpPortScanner.Size = New-Object System.Drawing.Size(560, 60)
    $grpPortScanner.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $lblPortHost = New-Object System.Windows.Forms.Label
    $lblPortHost.Text = 'Host:'
    $lblPortHost.Location = New-Object System.Drawing.Point(15, 25)
    $lblPortHost.Size = New-Object System.Drawing.Size(35, 20)
    $grpPortScanner.Controls.Add($lblPortHost)

    $script:NTTxtPortHost = New-Object System.Windows.Forms.TextBox
    $script:NTTxtPortHost.Location = New-Object System.Drawing.Point(55, 22)
    $script:NTTxtPortHost.Size = New-Object System.Drawing.Size(120, 20)
    $script:NTTxtPortHost.Text = 'localhost'
    $script:NTTxtPortHost.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTTxtPortHost.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpPortScanner.Controls.Add($script:NTTxtPortHost)

    $lblPortRange = New-Object System.Windows.Forms.Label
    $lblPortRange.Text = 'Ports:'
    $lblPortRange.Location = New-Object System.Drawing.Point(180, 25)
    $lblPortRange.Size = New-Object System.Drawing.Size(35, 20)
    $grpPortScanner.Controls.Add($lblPortRange)

    $script:NTTxtPortRange = New-Object System.Windows.Forms.TextBox
    $script:NTTxtPortRange.Location = New-Object System.Drawing.Point(220, 22)
    $script:NTTxtPortRange.Size = New-Object System.Drawing.Size(80, 20)
    $script:NTTxtPortRange.Text = '1-1024'
    $script:NTTxtPortRange.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTTxtPortRange.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpPortScanner.Controls.Add($script:NTTxtPortRange)

    $script:NTCmbProtocol = New-Object System.Windows.Forms.ComboBox
    $script:NTCmbProtocol.Location = New-Object System.Drawing.Point(310, 22)
    $script:NTCmbProtocol.Size = New-Object System.Drawing.Size(55, 25)
    $script:NTCmbProtocol.DropDownStyle = 'DropDownList'
    $script:NTCmbProtocol.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:NTCmbProtocol.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $null = $script:NTCmbProtocol.Items.Add('TCP')
    $null = $script:NTCmbProtocol.Items.Add('UDP')
    $null = $script:NTCmbProtocol.Items.Add('Both')
    $script:NTCmbProtocol.SelectedIndex = 0
    $grpPortScanner.Controls.Add($script:NTCmbProtocol)

    $script:NTBtnPortScan = New-Object System.Windows.Forms.Button
    $script:NTBtnPortScan.Text = 'Scan'
    $script:NTBtnPortScan.Location = New-Object System.Drawing.Point(375, 20)
    $script:NTBtnPortScan.Size = New-Object System.Drawing.Size(50, 25)
    $script:NTBtnPortScan.BackColor = [System.Drawing.Color]::LightGreen
    $grpPortScanner.Controls.Add($script:NTBtnPortScan)

    $script:NTBtnStopPort = New-Object System.Windows.Forms.Button
    $script:NTBtnStopPort.Text = 'Stop'
    $script:NTBtnStopPort.Location = New-Object System.Drawing.Point(430, 20)
    $script:NTBtnStopPort.Size = New-Object System.Drawing.Size(45, 25)
    $script:NTBtnStopPort.BackColor = [System.Drawing.Color]::LightCoral
    $script:NTBtnStopPort.Enabled = $false
    $grpPortScanner.Controls.Add($script:NTBtnStopPort)

    $pnlContent.Controls.Add($grpPortScanner)

    # --- Command Output Log ---
    $grpLog = New-Object System.Windows.Forms.GroupBox
    $grpLog.Text = 'Command Output Log'
    $grpLog.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $grpLog.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $grpLog.Location = New-Object System.Drawing.Point(580, ($row2Y + 65))
    $grpLog.Size = New-Object System.Drawing.Size(560, 435)
    $grpLog.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

    $script:NTLog = New-Object System.Windows.Forms.RichTextBox
    $script:NTLog.Location = New-Object System.Drawing.Point(10, 20)
    $script:NTLog.Size = New-Object System.Drawing.Size(540, 375)
    $script:NTLog.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:NTLog.ReadOnly = $true
    $script:NTLog.WordWrap = $false
    $script:NTLog.DetectUrls = $false
    $script:NTLog.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:NTLog.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:NTLog.ScrollBars = 'Both'
    $grpLog.Controls.Add($script:NTLog)

    $btnClearLog = New-Object System.Windows.Forms.Button
    $btnClearLog.Text = 'Clear Log'
    $btnClearLog.Location = New-Object System.Drawing.Point(10, 400)
    $btnClearLog.Size = New-Object System.Drawing.Size(100, 28)
    $btnClearLog.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnClearLog.ForeColor = [System.Drawing.Color]::White
    $btnClearLog.FlatStyle = 'Flat'
    $btnClearLog.FlatAppearance.BorderSize = 0
    $btnClearLog.Add_Click({ $script:NTLog.Clear() })
    $grpLog.Controls.Add($btnClearLog)

    $pnlContent.Controls.Add($grpLog)

    # ==================== Write-NetLog scriptblock ====================
    $script:NTWriteNetLog = {
        param([string]$Text, [bool]$AddTimestamp = $false)
        if ($AddTimestamp) {
            $accentColor = [System.Drawing.Color]::FromArgb(60, 120, 215)
            $script:NTLog.SelectionStart = $script:NTLog.TextLength
            $script:NTLog.SelectionColor = $accentColor
            $script:NTLog.AppendText("`r`n========================================`r`n")
            $script:NTLog.SelectionStart = $script:NTLog.TextLength
            $script:NTLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9, [System.Drawing.FontStyle]::Bold)
            $script:NTLog.SelectionColor = $accentColor
            $script:NTLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] $Text`r`n")
            $script:NTLog.SelectionStart = $script:NTLog.TextLength
            $script:NTLog.SelectionColor = $accentColor
            $script:NTLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9)
            $script:NTLog.AppendText("========================================`r`n")
        } else {
            $color = [System.Drawing.Color]::FromArgb(210, 215, 225)
            if ($Text -match 'ONLINE:' -or $Text -match '\bOpen\b' -or $Text -match 'Reply from' -or $Text -match 'TTL=') {
                $color = [System.Drawing.Color]::FromArgb(80, 220, 120)
            } elseif ($Text -match 'timed out' -or $Text -match 'unreachable' -or $Text -match 'Error:' -or $Text -match '\bClosed\b') {
                $color = [System.Drawing.Color]::FromArgb(200, 45, 45)
            } elseif ($Text -match 'STOP' -or $Text -match '[Cc]ancelled') {
                $color = [System.Drawing.Color]::FromArgb(200, 140, 30)
            } elseif ($Text -match '^---.*---$') {
                $color = [System.Drawing.Color]::FromArgb(130, 140, 155)
            }
            $script:NTLog.SelectionStart = $script:NTLog.TextLength
            $script:NTLog.SelectionColor = $color
            $script:NTLog.AppendText("$Text`r`n")
        }
        $script:NTLog.ScrollToCaret()
    }

    # ==================== RunNetCommand scriptblock ====================
    $script:NTNetCommandProcess = $null
    $script:NTCancelOperation = $false

    $script:NTRunNetCommand = {
        param([string]$Exe, [string]$Arguments, [string]$Label)
        if ($script:NTNetCommandProcess -and -not $script:NTNetCommandProcess.HasExited) {
            [System.Windows.Forms.MessageBox]::Show('A command is already running. Stop it first.', 'Busy', 'OK', 'Warning')
            return
        }
        $script:NTCancelOperation = $false
        & $script:NTWriteNetLog $Label $true

        $tempFile = [System.IO.Path]::GetTempFileName()
        $tempErrFile = [System.IO.Path]::GetTempFileName()
        $lastLineCount = 0

        $psi = New-Object System.Diagnostics.ProcessStartInfo
        $psi.FileName = 'cmd.exe'
        $psi.Arguments = "/c $Exe $Arguments > `"$tempFile`" 2> `"$tempErrFile`""
        $psi.UseShellExecute = $false
        $psi.CreateNoWindow = $true

        $proc = [System.Diagnostics.Process]::Start($psi)
        $script:NTNetCommandProcess = $proc

        while (-not $proc.HasExited -and -not $script:NTCancelOperation) {
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 250
            try {
                $content = Get-Content $tempFile -ErrorAction SilentlyContinue
                if ($content -and $content.Count -gt $lastLineCount) {
                    $newLines = $content[$lastLineCount..($content.Count - 1)]
                    foreach ($line in $newLines) {
                        $trimmed = $line.Trim()
                        if ($trimmed.Length -gt 0) { & $script:NTWriteNetLog "  $trimmed" }
                    }
                    $lastLineCount = $content.Count
                }
            } catch { }
        }

        if ($script:NTCancelOperation -and -not $proc.HasExited) {
            try {
                $procId = $proc.Id
                Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue | ForEach-Object {
                    Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
                }
                $proc.Kill()
            } catch { }
            & $script:NTWriteNetLog "`r`n--- $Label Stopped ---"
        } else {
            Start-Sleep -Milliseconds 300
            try {
                $content = Get-Content $tempFile -ErrorAction SilentlyContinue
                if ($content -and $content.Count -gt $lastLineCount) {
                    foreach ($line in $content[$lastLineCount..($content.Count - 1)]) {
                        $trimmed = $line.Trim()
                        if ($trimmed.Length -gt 0) { & $script:NTWriteNetLog "  $trimmed" }
                    }
                }
                $errContent = Get-Content $tempErrFile -ErrorAction SilentlyContinue
                if ($errContent) {
                    foreach ($eLine in $errContent) {
                        $eTrimmed = $eLine.Trim()
                        if ($eTrimmed.Length -gt 0) { & $script:NTWriteNetLog "  $eTrimmed" }
                    }
                }
            } catch { }
            & $script:NTWriteNetLog "`r`n--- $Label Complete ---"
        }

        Remove-Item $tempFile -Force -ErrorAction SilentlyContinue
        Remove-Item $tempErrFile -Force -ErrorAction SilentlyContinue
        $script:NTNetCommandProcess = $null
    }

    # ==================== Wire Command Buttons ====================
    $btnStopCommand.Add_Click({
        $script:NTCancelOperation = $true
        if ($script:NTNetCommandProcess -and -not $script:NTNetCommandProcess.HasExited) {
            try {
                $procId = $script:NTNetCommandProcess.Id
                Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue | ForEach-Object {
                    Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
                }
                $script:NTNetCommandProcess.Kill()
            } catch { }
        }
        & $script:NTWriteNetLog "STOP REQUESTED" $true
    })

    $script:NTBtnMap['Ping'].Add_Click({
        $ip = $script:NTTxtTarget.Text
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        $pingForm = New-Object System.Windows.Forms.Form
        $pingForm.Text = 'Ping Options'; $pingForm.Size = New-Object System.Drawing.Size(300, 180)
        $pingForm.StartPosition = 'CenterParent'; $pingForm.FormBorderStyle = 'FixedDialog'
        $pingForm.MaximizeBox = $false; $pingForm.MinimizeBox = $false
        $rbNormal = New-Object System.Windows.Forms.RadioButton
        $rbNormal.Text = 'Normal Ping (4 packets)'; $rbNormal.Location = New-Object System.Drawing.Point(30, 20)
        $rbNormal.Size = New-Object System.Drawing.Size(230, 22); $rbNormal.Checked = $true
        $pingForm.Controls.Add($rbNormal)
        $rbContinuous = New-Object System.Windows.Forms.RadioButton
        $rbContinuous.Text = 'Continuous Ping (until stopped)'; $rbContinuous.Location = New-Object System.Drawing.Point(30, 50)
        $rbContinuous.Size = New-Object System.Drawing.Size(230, 22)
        $pingForm.Controls.Add($rbContinuous)
        $btnRun = New-Object System.Windows.Forms.Button
        $btnRun.Text = 'Run'; $btnRun.Size = New-Object System.Drawing.Size(80, 30)
        $btnRun.Location = New-Object System.Drawing.Point(50, 90); $btnRun.DialogResult = 'OK'
        $pingForm.Controls.Add($btnRun)
        $btnPingCancel = New-Object System.Windows.Forms.Button
        $btnPingCancel.Text = 'Cancel'; $btnPingCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnPingCancel.Location = New-Object System.Drawing.Point(150, 90); $btnPingCancel.DialogResult = 'Cancel'
        $pingForm.Controls.Add($btnPingCancel)
        $pingForm.AcceptButton = $btnRun
        if ($pingForm.ShowDialog() -ne 'OK') { $pingForm.Dispose(); return }
        $pingArgs = $ip; $pingLabel = "PING $ip"
        if ($rbContinuous.Checked) { $pingArgs = "$ip -t"; $pingLabel = "CONTINUOUS PING $ip (press Stop to end)" }
        $pingForm.Dispose()
        & $script:NTRunNetCommand 'ping' $pingArgs $pingLabel
    })

    $script:NTBtnMap['Tracert'].Add_Click({
        $ip = $script:NTTxtTarget.Text
        if ([string]::IsNullOrWhiteSpace($ip)) { [System.Windows.Forms.MessageBox]::Show('Please enter a target.', 'Required', 'OK', 'Warning'); return }
        & $script:NTRunNetCommand 'tracert' $ip "TRACERT $ip"
    })

    $script:NTBtnMap['NSLookup'].Add_Click({
        $ip = $script:NTTxtTarget.Text
        if ([string]::IsNullOrWhiteSpace($ip)) { [System.Windows.Forms.MessageBox]::Show('Please enter a target.', 'Required', 'OK', 'Warning'); return }
        & $script:NTRunNetCommand 'nslookup' $ip "NSLOOKUP $ip"
    })

    $script:NTBtnMap['Netstat'].Add_Click({ & $script:NTRunNetCommand 'netstat' '-an' 'NETSTAT -an' })
    $script:NTBtnMap['Flush DNS'].Add_Click({ & $script:NTRunNetCommand 'ipconfig' '/flushdns' 'IPCONFIG /flushdns' })

    # DHCP Reset
    $script:NTBtnMap['DHCP Reset'].Add_Click({
        $dhcpForm = New-Object System.Windows.Forms.Form
        $dhcpForm.Text = 'DHCP Reset'; $dhcpForm.Size = New-Object System.Drawing.Size(310, 210)
        $dhcpForm.StartPosition = 'CenterParent'; $dhcpForm.FormBorderStyle = 'FixedDialog'
        $dhcpForm.MaximizeBox = $false; $dhcpForm.MinimizeBox = $false
        $rbRelease = New-Object System.Windows.Forms.RadioButton
        $rbRelease.Text = 'Release IP Only'; $rbRelease.Location = New-Object System.Drawing.Point(30, 20); $rbRelease.Size = New-Object System.Drawing.Size(240, 22)
        $dhcpForm.Controls.Add($rbRelease)
        $rbRenew = New-Object System.Windows.Forms.RadioButton
        $rbRenew.Text = 'Renew IP Only'; $rbRenew.Location = New-Object System.Drawing.Point(30, 48); $rbRenew.Size = New-Object System.Drawing.Size(240, 22)
        $dhcpForm.Controls.Add($rbRenew)
        $rbBoth = New-Object System.Windows.Forms.RadioButton
        $rbBoth.Text = 'Release + Renew (Full Reset)'; $rbBoth.Location = New-Object System.Drawing.Point(30, 76); $rbBoth.Size = New-Object System.Drawing.Size(240, 22); $rbBoth.Checked = $true
        $dhcpForm.Controls.Add($rbBoth)
        $btnDhcpRun = New-Object System.Windows.Forms.Button
        $btnDhcpRun.Text = 'Execute'; $btnDhcpRun.Size = New-Object System.Drawing.Size(100, 30); $btnDhcpRun.Location = New-Object System.Drawing.Point(40, 120); $btnDhcpRun.DialogResult = 'OK'
        $dhcpForm.Controls.Add($btnDhcpRun)
        $btnDhcpCancel = New-Object System.Windows.Forms.Button
        $btnDhcpCancel.Text = 'Cancel'; $btnDhcpCancel.Size = New-Object System.Drawing.Size(100, 30); $btnDhcpCancel.Location = New-Object System.Drawing.Point(160, 120); $btnDhcpCancel.DialogResult = 'Cancel'
        $dhcpForm.Controls.Add($btnDhcpCancel)
        $dhcpForm.AcceptButton = $btnDhcpRun
        if ($dhcpForm.ShowDialog() -ne 'OK') { $dhcpForm.Dispose(); return }
        $doRelease = $rbRelease.Checked -or $rbBoth.Checked
        $doRenew = $rbRenew.Checked -or $rbBoth.Checked
        $dhcpForm.Dispose()
        if ($doRelease) { & $script:NTRunNetCommand 'ipconfig' '/release' 'IPCONFIG /release' }
        if ($doRenew) {
            if ($doRelease) { Start-Sleep -Seconds 1 }
            & $script:NTRunNetCommand 'ipconfig' '/renew' 'IPCONFIG /renew'
        }
    })

    # Wake on LAN
    $script:NTBtnMap['Wake on LAN'].Add_Click({
        $wolForm = New-Object System.Windows.Forms.Form
        $wolForm.Text = 'Wake on LAN'; $wolForm.Size = New-Object System.Drawing.Size(380, 180)
        $wolForm.StartPosition = 'CenterParent'; $wolForm.FormBorderStyle = 'FixedDialog'
        $wolForm.MaximizeBox = $false; $wolForm.MinimizeBox = $false
        $lblMAC = New-Object System.Windows.Forms.Label
        $lblMAC.Text = 'MAC Address (e.g. 3C-52-82-62-EC-87):'
        $lblMAC.Location = New-Object System.Drawing.Point(20, 20); $lblMAC.Size = New-Object System.Drawing.Size(320, 20)
        $wolForm.Controls.Add($lblMAC)
        $txtMAC = New-Object System.Windows.Forms.TextBox
        $txtMAC.Location = New-Object System.Drawing.Point(20, 45); $txtMAC.Size = New-Object System.Drawing.Size(320, 20)
        $txtMAC.Font = New-Object System.Drawing.Font('Consolas', 10)
        $wolForm.Controls.Add($txtMAC)
        $btnSendWOL = New-Object System.Windows.Forms.Button
        $btnSendWOL.Text = 'Send Wake Packet'; $btnSendWOL.Size = New-Object System.Drawing.Size(150, 35)
        $btnSendWOL.Location = New-Object System.Drawing.Point(105, 85); $btnSendWOL.BackColor = [System.Drawing.Color]::LightGreen
        $wolForm.Controls.Add($btnSendWOL)
        $wolForm.AcceptButton = $btnSendWOL
        $btnSendWOL.Add_Click({
            $macInput = $txtMAC.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($macInput)) {
                [System.Windows.Forms.MessageBox]::Show('Please enter a MAC address.', 'Required', 'OK', 'Warning'); return
            }
            $macClean = $macInput -replace '[^0-9A-Fa-f]', ''
            if ($macClean.Length -ne 12) {
                [System.Windows.Forms.MessageBox]::Show('Invalid MAC address.', 'Error', 'OK', 'Error'); return
            }
            try {
                $macBytes = [byte[]]::new(6)
                for ($i = 0; $i -lt 6; $i++) { $macBytes[$i] = [Convert]::ToByte($macClean.Substring($i * 2, 2), 16) }
                $magicPacket = [byte[]]::new(102)
                for ($i = 0; $i -lt 6; $i++) { $magicPacket[$i] = 0xFF }
                for ($i = 0; $i -lt 16; $i++) { [Array]::Copy($macBytes, 0, $magicPacket, 6 + ($i * 6), 6) }
                $udpClient = New-Object System.Net.Sockets.UdpClient
                $udpClient.EnableBroadcast = $true
                $udpClient.Send($magicPacket, $magicPacket.Length, [System.Net.IPEndPoint]::new([System.Net.IPAddress]::Broadcast, 9)) | Out-Null
                $udpClient.Close()
                & $script:NTWriteNetLog "WAKE ON LAN: Magic packet sent to $macInput" $true
                [System.Windows.Forms.MessageBox]::Show("Wake on LAN packet sent to:`n$macInput", 'WOL Sent', 'OK', 'Information')
                $wolForm.Close()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to send WOL packet.`n$_", 'Error', 'OK', 'Error')
            }
        })
        $wolForm.ShowDialog() | Out-Null; $wolForm.Dispose()
    })

    # Power Options
    $script:NTBtnMap['Power Opts'].Add_Click({
        $ip = $script:NTTxtTarget.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        $isLocal = ($ip -eq 'localhost') -or ($ip -eq '127.0.0.1') -or ($ip -eq $env:COMPUTERNAME)
        # For remote targets, prompt for credentials first
        $script:NTPwrCred = $null
        if (-not $isLocal) {
            $script:NTPwrCred = & $script:NTGetCredential $ip
            if (-not $script:NTPwrCred) { return }
        }
        $pwrForm = New-Object System.Windows.Forms.Form
        $pwrForm.Text = "Power Options - $ip"; $pwrForm.Size = New-Object System.Drawing.Size(320, 220)
        $pwrForm.StartPosition = 'CenterParent'; $pwrForm.FormBorderStyle = 'FixedDialog'
        $pwrForm.MaximizeBox = $false; $pwrForm.MinimizeBox = $false
        $rbShutdown = New-Object System.Windows.Forms.RadioButton
        $rbShutdown.Text = 'Shutdown'; $rbShutdown.Location = New-Object System.Drawing.Point(30, 20)
        $rbShutdown.Size = New-Object System.Drawing.Size(240, 22); $rbShutdown.Checked = $true
        $pwrForm.Controls.Add($rbShutdown)
        $rbRestart = New-Object System.Windows.Forms.RadioButton
        $rbRestart.Text = 'Restart'; $rbRestart.Location = New-Object System.Drawing.Point(30, 48)
        $rbRestart.Size = New-Object System.Drawing.Size(240, 22)
        $pwrForm.Controls.Add($rbRestart)
        $rbBios = New-Object System.Windows.Forms.RadioButton
        $rbBios.Text = 'Restart to BIOS/UEFI'; $rbBios.Location = New-Object System.Drawing.Point(30, 76)
        $rbBios.Size = New-Object System.Drawing.Size(240, 22)
        if (-not $isLocal) { $rbBios.Enabled = $false }
        $pwrForm.Controls.Add($rbBios)
        $btnExec = New-Object System.Windows.Forms.Button
        $btnExec.Text = 'Execute'; $btnExec.Size = New-Object System.Drawing.Size(100, 30)
        $btnExec.Location = New-Object System.Drawing.Point(40, 120); $btnExec.BackColor = [System.Drawing.Color]::LightCoral
        $btnExec.DialogResult = 'OK'; $pwrForm.Controls.Add($btnExec)
        $btnPwrCancel = New-Object System.Windows.Forms.Button
        $btnPwrCancel.Text = 'Cancel'; $btnPwrCancel.Size = New-Object System.Drawing.Size(100, 30)
        $btnPwrCancel.Location = New-Object System.Drawing.Point(160, 120); $btnPwrCancel.DialogResult = 'Cancel'
        $pwrForm.Controls.Add($btnPwrCancel)
        if ($pwrForm.ShowDialog() -ne 'OK') { $pwrForm.Dispose(); return }
        $action = 'Shutdown'
        if ($rbRestart.Checked) { $action = 'Restart' }
        elseif ($rbBios.Checked) { $action = 'BIOS' }
        $pwrForm.Dispose()
        if ([System.Windows.Forms.MessageBox]::Show("$action on $ip?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        & $script:NTWriteNetLog "$action $ip" $true
        try {
            if ($isLocal) {
                if ($action -eq 'Shutdown') { shutdown /s /t 0 /f }
                elseif ($action -eq 'Restart') { shutdown /r /t 0 /f }
                elseif ($action -eq 'BIOS') { shutdown /r /fw /t 0 /f }
            } else {
                # Remote: use CIM session with credentials
                $pwrSession = & $script:NTCreateCimSession $ip $script:NTPwrCred
                if (-not $pwrSession) {
                    & $script:NTWriteNetLog "  Failed to connect to $ip for $action."
                    [System.Windows.Forms.MessageBox]::Show("Could not connect to $ip.`nCheck WinRM/firewall/credentials.", 'Connection Failed', 'OK', 'Error')
                    return
                }
                # Win32Shutdown flags: 5=Forced Shutdown, 6=Forced Reboot
                $flags = if ($action -eq 'Shutdown') { 5 } else { 6 }
                $osInst = Get-CimInstance Win32_OperatingSystem -CimSession $pwrSession -ErrorAction Stop
                Invoke-CimMethod -InputObject $osInst -MethodName Win32Shutdown -Arguments @{Flags=$flags} -CimSession $pwrSession -ErrorAction Stop | Out-Null
                Remove-CimSession $pwrSession -ErrorAction SilentlyContinue
            }
            & $script:NTWriteNetLog "  $action command sent to $ip."
        } catch {
            & $script:NTWriteNetLog "  Error: $_"
            [System.Windows.Forms.MessageBox]::Show("Failed to execute $action.`n$_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Remote Helpers ====================
    $script:NTGetCredential = {
        param([string]$TargetIP)
        $credForm = New-Object System.Windows.Forms.Form
        $credForm.Text = "Credentials for $TargetIP"
        $credForm.Size = New-Object System.Drawing.Size(360, 230)
        $credForm.StartPosition = 'CenterParent'; $credForm.FormBorderStyle = 'FixedDialog'
        $credForm.MaximizeBox = $false; $credForm.MinimizeBox = $false
        $lblUser = New-Object System.Windows.Forms.Label
        $lblUser.Text = 'Username (DOMAIN\User or User):'; $lblUser.Location = New-Object System.Drawing.Point(20, 20); $lblUser.Size = New-Object System.Drawing.Size(300, 18)
        $credForm.Controls.Add($lblUser)
        $txtUser = New-Object System.Windows.Forms.TextBox
        $txtUser.Location = New-Object System.Drawing.Point(20, 42); $txtUser.Size = New-Object System.Drawing.Size(300, 22)
        $credForm.Controls.Add($txtUser)
        $lblPass = New-Object System.Windows.Forms.Label
        $lblPass.Text = 'Password:'; $lblPass.Location = New-Object System.Drawing.Point(20, 74); $lblPass.Size = New-Object System.Drawing.Size(300, 18)
        $credForm.Controls.Add($lblPass)
        $txtPass = New-Object System.Windows.Forms.TextBox
        $txtPass.Location = New-Object System.Drawing.Point(20, 96); $txtPass.Size = New-Object System.Drawing.Size(300, 22); $txtPass.UseSystemPasswordChar = $true
        $credForm.Controls.Add($txtPass)
        $btnOK = New-Object System.Windows.Forms.Button
        $btnOK.Text = 'Connect'; $btnOK.Size = New-Object System.Drawing.Size(100, 32); $btnOK.Location = New-Object System.Drawing.Point(70, 140)
        $btnOK.BackColor = [System.Drawing.Color]::FromArgb(80, 160, 255); $btnOK.ForeColor = [System.Drawing.Color]::White
        $btnOK.FlatStyle = 'Flat'; $btnOK.FlatAppearance.BorderSize = 0; $btnOK.DialogResult = 'OK'
        $credForm.Controls.Add($btnOK)
        $btnCancel = New-Object System.Windows.Forms.Button
        $btnCancel.Text = 'Cancel'; $btnCancel.Size = New-Object System.Drawing.Size(100, 32); $btnCancel.Location = New-Object System.Drawing.Point(185, 140); $btnCancel.DialogResult = 'Cancel'
        $credForm.Controls.Add($btnCancel)
        $credForm.AcceptButton = $btnOK
        if ($credForm.ShowDialog() -ne 'OK' -or [string]::IsNullOrWhiteSpace($txtUser.Text)) { $credForm.Dispose(); return $null }
        $user = $txtUser.Text.Trim()
        $secPass = ConvertTo-SecureString $txtPass.Text -AsPlainText -Force
        $cred = New-Object System.Management.Automation.PSCredential($user, $secPass)
        $credForm.Dispose()
        return $cred
    }

    $script:NTCreateCimSession = {
        param([string]$IP, [System.Management.Automation.PSCredential]$Credential)
        try {
            $so = New-CimSessionOption -Protocol Wsman
            $session = New-CimSession -ComputerName $IP -Credential $Credential -SessionOption $so -ErrorAction Stop
            return $session
        } catch {
            try {
                $so = New-CimSessionOption -Protocol Dcom
                $session = New-CimSession -ComputerName $IP -Credential $Credential -SessionOption $so -ErrorAction Stop
                return $session
            } catch {
                return $null
            }
        }
    }

    # Remote Info
    $script:NTBtnMap['Remote Info'].Add_Click({
        $ip = $script:NTTxtTarget.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        $cred = & $script:NTGetCredential $ip
        if (-not $cred) { return }
        & $script:NTWriteNetLog "REMOTE INFO: Connecting to $ip ..." $true
        $session = & $script:NTCreateCimSession $ip $cred
        if (-not $session) {
            & $script:NTWriteNetLog "  Failed to connect. Check WinRM/firewall/credentials."
            [System.Windows.Forms.MessageBox]::Show("Could not connect to $ip.`nEnsure WinRM is enabled and credentials are correct.", 'Connection Failed', 'OK', 'Error')
            return
        }
        & $script:NTWriteNetLog "  Connected via $($session.Protocol)."
        try {
            $os   = Get-CimInstance Win32_OperatingSystem -CimSession $session -ErrorAction Stop
            $cs   = Get-CimInstance Win32_ComputerSystem  -CimSession $session -ErrorAction SilentlyContinue
            $cpu  = Get-CimInstance Win32_Processor        -CimSession $session -ErrorAction SilentlyContinue
            $bios = Get-CimInstance Win32_BIOS             -CimSession $session -ErrorAction SilentlyContinue
            $mem  = Get-CimInstance Win32_PhysicalMemory    -CimSession $session -ErrorAction SilentlyContinue
            $disk = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" -CimSession $session -ErrorAction SilentlyContinue
            $nic  = Get-CimInstance Win32_NetworkAdapterConfiguration -Filter "IPEnabled=True" -CimSession $session -ErrorAction SilentlyContinue
            $gpu  = Get-CimInstance Win32_VideoController -CimSession $session -ErrorAction SilentlyContinue
            $uptime = if ($os.LastBootUpTime) { (Get-Date) - $os.LastBootUpTime } else { $null }

            $sb = New-Object System.Text.StringBuilder
            [void]$sb.AppendLine("====== SYSTEM INFO: $ip ======")
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Operating System ---")
            [void]$sb.AppendLine("  OS:          $($os.Caption) $($os.OSArchitecture)")
            [void]$sb.AppendLine("  Version:     $($os.Version)  Build $($os.BuildNumber)")
            [void]$sb.AppendLine("  Install:     $($os.InstallDate)")
            if ($uptime) { [void]$sb.AppendLine("  Uptime:      $($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m") }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Computer ---")
            if ($cs) {
                [void]$sb.AppendLine("  Name:        $($cs.Name)")
                [void]$sb.AppendLine("  Domain:      $($cs.Domain)")
                [void]$sb.AppendLine("  Model:       $($cs.Manufacturer) $($cs.Model)")
                $totalRAM = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
                [void]$sb.AppendLine("  Total RAM:   $totalRAM GB")
                [void]$sb.AppendLine("  Logged User: $($cs.UserName)")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- BIOS ---")
            if ($bios) {
                [void]$sb.AppendLine("  Manufacturer: $($bios.Manufacturer)")
                [void]$sb.AppendLine("  Version:      $($bios.SMBIOSBIOSVersion)")
                [void]$sb.AppendLine("  Serial:       $($bios.SerialNumber)")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Processor ---")
            foreach ($p in $cpu) {
                [void]$sb.AppendLine("  $($p.Name)")
                [void]$sb.AppendLine("  Cores: $($p.NumberOfCores)  Threads: $($p.NumberOfLogicalProcessors)  Speed: $($p.MaxClockSpeed) MHz")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Memory DIMMs ---")
            foreach ($m in $mem) {
                $capGB = [math]::Round($m.Capacity / 1GB, 1)
                [void]$sb.AppendLine("  $($m.BankLabel): $capGB GB  $($m.Speed) MHz  $($m.Manufacturer)")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- GPU ---")
            foreach ($g in $gpu) {
                $vram = if ($g.AdapterRAM) { [math]::Round($g.AdapterRAM / 1GB, 1) } else { '?' }
                [void]$sb.AppendLine("  $($g.Name)  VRAM: $vram GB  Driver: $($g.DriverVersion)")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Disks ---")
            foreach ($d in $disk) {
                $sizeGB = [math]::Round($d.Size / 1GB, 1)
                $freeGB = [math]::Round($d.FreeSpace / 1GB, 1)
                $pctFree = if ($d.Size -gt 0) { [math]::Round(($d.FreeSpace / $d.Size) * 100, 1) } else { 0 }
                [void]$sb.AppendLine("  $($d.DeviceID) [$($d.FileSystem)] $sizeGB GB total, $freeGB GB free ($pctFree%)")
            }
            [void]$sb.AppendLine("")
            [void]$sb.AppendLine("--- Network Adapters ---")
            foreach ($n in $nic) {
                [void]$sb.AppendLine("  $($n.Description)")
                [void]$sb.AppendLine("    IP:  $(($n.IPAddress | Where-Object { $_ -notmatch ':' }) -join ', ')")
                [void]$sb.AppendLine("    MAC: $($n.MACAddress)")
                [void]$sb.AppendLine("    GW:  $(($n.DefaultIPGateway) -join ', ')")
                [void]$sb.AppendLine("    DNS: $(($n.DNSServerSearchOrder) -join ', ')")
                [void]$sb.AppendLine("    DHCP: $($n.DHCPEnabled)")
            }

            # Show in a form with RichTextBox
            $infoForm = New-Object System.Windows.Forms.Form
            $infoForm.Text = "Remote System Info - $ip"; $infoForm.Size = New-Object System.Drawing.Size(680, 620)
            $infoForm.StartPosition = 'CenterParent'; $infoForm.MinimizeBox = $false
            $rtb = New-Object System.Windows.Forms.RichTextBox
            $rtb.Dock = 'Fill'; $rtb.ReadOnly = $true; $rtb.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
            $rtb.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
            $rtb.Font = New-Object System.Drawing.Font('Consolas', 9.5)
            $rtb.Text = $sb.ToString()
            $infoForm.Controls.Add($rtb)
            # Copy button panel
            $pnlBtn = New-Object System.Windows.Forms.Panel
            $pnlBtn.Dock = 'Bottom'; $pnlBtn.Height = 40
            $btnCopy = New-Object System.Windows.Forms.Button
            $btnCopy.Text = 'Copy to Clipboard'; $btnCopy.Size = New-Object System.Drawing.Size(150, 30)
            $btnCopy.Location = New-Object System.Drawing.Point(10, 5)
            $btnCopy.Add_Click({ [System.Windows.Forms.Clipboard]::SetText($rtb.Text); [System.Windows.Forms.MessageBox]::Show('Copied!', 'Info', 'OK', 'Information') })
            $pnlBtn.Controls.Add($btnCopy)
            $infoForm.Controls.Add($pnlBtn)
            $infoForm.ShowDialog() | Out-Null; $infoForm.Dispose()
            & $script:NTWriteNetLog "  Remote info retrieved successfully."
        } catch {
            & $script:NTWriteNetLog "  Error: $_"
            [System.Windows.Forms.MessageBox]::Show("Failed to retrieve remote info.`n$_", 'Error', 'OK', 'Error')
        } finally {
            Remove-CimSession $session -ErrorAction SilentlyContinue
        }
    })

    # Remote Processes
    $script:NTBtnMap['Remote Proc'].Add_Click({
        $ip = $script:NTTxtTarget.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        $cred = & $script:NTGetCredential $ip
        if (-not $cred) { return }
        & $script:NTWriteNetLog "REMOTE PROC: Connecting to $ip ..." $true
        $session = & $script:NTCreateCimSession $ip $cred
        if (-not $session) {
            & $script:NTWriteNetLog "  Failed to connect."
            [System.Windows.Forms.MessageBox]::Show("Could not connect to $ip.", 'Connection Failed', 'OK', 'Error'); return
        }
        & $script:NTWriteNetLog "  Connected. Loading processes..."
        $script:NTProcSession = $session
        $script:NTProcIP = $ip
        $script:NTProcCred = $cred

        $procForm = New-Object System.Windows.Forms.Form
        $procForm.Text = "Remote Processes - $ip"; $procForm.Size = New-Object System.Drawing.Size(900, 600)
        $procForm.StartPosition = 'CenterParent'; $procForm.MinimizeBox = $false
        $script:NTProcForm = $procForm

        # Toolbar
        $pnlTop = New-Object System.Windows.Forms.Panel
        $pnlTop.Dock = 'Top'; $pnlTop.Height = 40; $pnlTop.BackColor = [System.Drawing.Color]::FromArgb(240, 240, 245)
        $lblFilter = New-Object System.Windows.Forms.Label
        $lblFilter.Text = 'Filter:'; $lblFilter.Location = New-Object System.Drawing.Point(10, 10); $lblFilter.AutoSize = $true
        $pnlTop.Controls.Add($lblFilter)
        $txtFilter = New-Object System.Windows.Forms.TextBox
        $txtFilter.Location = New-Object System.Drawing.Point(55, 8); $txtFilter.Size = New-Object System.Drawing.Size(200, 22)
        $pnlTop.Controls.Add($txtFilter)
        $btnRefresh = New-Object System.Windows.Forms.Button
        $btnRefresh.Text = 'Refresh'; $btnRefresh.Location = New-Object System.Drawing.Point(270, 6); $btnRefresh.Size = New-Object System.Drawing.Size(80, 26)
        $pnlTop.Controls.Add($btnRefresh)
        $btnKill = New-Object System.Windows.Forms.Button
        $btnKill.Text = 'Kill Process'; $btnKill.Location = New-Object System.Drawing.Point(360, 6); $btnKill.Size = New-Object System.Drawing.Size(100, 26)
        $btnKill.BackColor = [System.Drawing.Color]::FromArgb(220, 60, 60); $btnKill.ForeColor = [System.Drawing.Color]::White
        $btnKill.FlatStyle = 'Flat'; $btnKill.FlatAppearance.BorderSize = 0
        $pnlTop.Controls.Add($btnKill)
        $lblCount = New-Object System.Windows.Forms.Label
        $lblCount.Text = ''; $lblCount.Location = New-Object System.Drawing.Point(680, 10); $lblCount.AutoSize = $true
        $pnlTop.Controls.Add($lblCount)
        # DataGridView (add Fill before Top so docking works correctly)
        $dgv = New-Object System.Windows.Forms.DataGridView
        $dgv.Dock = 'Fill'; $dgv.ReadOnly = $true; $dgv.AllowUserToAddRows = $false
        $dgv.AllowUserToDeleteRows = $false; $dgv.SelectionMode = 'FullRowSelect'
        $dgv.MultiSelect = $false; $dgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $dgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $dgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $dgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
        $dgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
        $dgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
        $dgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
        $dgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $dgv.EnableHeadersVisualStyles = $false; $dgv.RowHeadersVisible = $false
        $dgv.AutoSizeColumnsMode = 'Fill'
        @('Name','PID','Memory (MB)','CPU (s)','Handles','User','CommandLine') | ForEach-Object { $dgv.Columns.Add($_, $_) | Out-Null }
        $dgv.Columns['PID'].Width = 60; $dgv.Columns['Memory (MB)'].Width = 85
        $dgv.Columns['CPU (s)'].Width = 65; $dgv.Columns['Handles'].Width = 65
        $procForm.Controls.Add($dgv)
        $procForm.Controls.Add($pnlTop)
        $script:NTProcDgv = $dgv

        # Load processes function
        $script:NTLoadProcs = {
            param([string]$Filter)
            $script:NTProcDgv.Rows.Clear()
            try {
                $procs = Get-CimInstance Win32_Process -CimSession $script:NTProcSession -ErrorAction Stop
                foreach ($p in $procs) {
                    if ($Filter -and $p.Name -notlike "*$Filter*" -and "$($p.ProcessId)" -ne $Filter) { continue }
                    $memMB = if ($p.WorkingSetSize) { [math]::Round($p.WorkingSetSize / 1MB, 1) } else { 0 }
                    $cpuS = 0
                    if ($p.KernelModeTime -or $p.UserModeTime) {
                        $cpuS = [math]::Round(([long]$p.KernelModeTime + [long]$p.UserModeTime) / 10000000, 1)
                    }
                    $owner = ''
                    try { $ownerResult = Invoke-CimMethod -InputObject $p -MethodName GetOwner -CimSession $script:NTProcSession -ErrorAction SilentlyContinue
                        if ($ownerResult -and $ownerResult.User) { $owner = "$($ownerResult.Domain)\$($ownerResult.User)" }
                    } catch { }
                    $script:NTProcDgv.Rows.Add($p.Name, $p.ProcessId, $memMB, $cpuS, $p.HandleCount, $owner, $p.CommandLine) | Out-Null
                }
                $lblCount.Text = "$($script:NTProcDgv.Rows.Count) processes"
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to list processes.`n$_", 'Error', 'OK', 'Error')
            }
        }

        # Wire events
        $btnRefresh.Add_Click({ & $script:NTLoadProcs $txtFilter.Text.Trim() })
        $txtFilter.Add_KeyDown({
            if ($_.KeyCode -eq 'Enter') { & $script:NTLoadProcs $txtFilter.Text.Trim(); $_.SuppressKeyPress = $true }
        })
        $btnKill.Add_Click({
            if ($script:NTProcDgv.SelectedRows.Count -eq 0) {
                [System.Windows.Forms.MessageBox]::Show('Select a process to kill.', 'Info', 'OK', 'Information'); return
            }
            $procName = $script:NTProcDgv.SelectedRows[0].Cells['Name'].Value
            $pid2 = $script:NTProcDgv.SelectedRows[0].Cells['PID'].Value
            if ([System.Windows.Forms.MessageBox]::Show("Kill process $procName (PID $pid2) on $($script:NTProcIP)?", 'Confirm Kill', 'YesNo', 'Warning') -ne 'Yes') { return }
            try {
                $procObj = Get-CimInstance Win32_Process -Filter "ProcessId = $pid2" -CimSession $script:NTProcSession -ErrorAction Stop
                Invoke-CimMethod -InputObject $procObj -MethodName Terminate -CimSession $script:NTProcSession -ErrorAction Stop | Out-Null
                & $script:NTWriteNetLog "  Killed $procName (PID $pid2) on $($script:NTProcIP)"
                [System.Windows.Forms.MessageBox]::Show("Process $procName (PID $pid2) terminated.", 'Done', 'OK', 'Information')
                & $script:NTLoadProcs $txtFilter.Text.Trim()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to kill process.`n$_", 'Error', 'OK', 'Error')
            }
        })

        # Initial load
        & $script:NTLoadProcs ''
        $procForm.ShowDialog() | Out-Null
        $procForm.Dispose()
        Remove-CimSession $script:NTProcSession -ErrorAction SilentlyContinue
        & $script:NTWriteNetLog "  Remote processes session closed."
    })

    # Remote Services
    $script:NTBtnMap['Remote Svc'].Add_Click({
        $ip = $script:NTTxtTarget.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        $cred = & $script:NTGetCredential $ip
        if (-not $cred) { return }
        & $script:NTWriteNetLog "REMOTE SVC: Connecting to $ip ..." $true
        $session = & $script:NTCreateCimSession $ip $cred
        if (-not $session) {
            & $script:NTWriteNetLog "  Failed to connect."
            [System.Windows.Forms.MessageBox]::Show("Could not connect to $ip.", 'Connection Failed', 'OK', 'Error'); return
        }
        & $script:NTWriteNetLog "  Connected. Loading services..."
        $script:NTSvcSession = $session
        $script:NTSvcIP = $ip
        $script:NTSvcCred = $cred

        $svcForm = New-Object System.Windows.Forms.Form
        $svcForm.Text = "Remote Services - $ip"; $svcForm.Size = New-Object System.Drawing.Size(920, 600)
        $svcForm.StartPosition = 'CenterParent'; $svcForm.MinimizeBox = $false
        $script:NTSvcForm = $svcForm

        # Toolbar
        $pnlTop = New-Object System.Windows.Forms.Panel
        $pnlTop.Dock = 'Top'; $pnlTop.Height = 40; $pnlTop.BackColor = [System.Drawing.Color]::FromArgb(240, 240, 245)
        $lblF = New-Object System.Windows.Forms.Label
        $lblF.Text = 'Filter:'; $lblF.Location = New-Object System.Drawing.Point(10, 10); $lblF.AutoSize = $true
        $pnlTop.Controls.Add($lblF)
        $txtSvcFilter = New-Object System.Windows.Forms.TextBox
        $txtSvcFilter.Location = New-Object System.Drawing.Point(55, 8); $txtSvcFilter.Size = New-Object System.Drawing.Size(180, 22)
        $pnlTop.Controls.Add($txtSvcFilter)
        $btnSvcRefresh = New-Object System.Windows.Forms.Button
        $btnSvcRefresh.Text = 'Refresh'; $btnSvcRefresh.Location = New-Object System.Drawing.Point(245, 6); $btnSvcRefresh.Size = New-Object System.Drawing.Size(70, 26)
        $pnlTop.Controls.Add($btnSvcRefresh)
        $btnStart = New-Object System.Windows.Forms.Button
        $btnStart.Text = 'Start'; $btnStart.Location = New-Object System.Drawing.Point(325, 6); $btnStart.Size = New-Object System.Drawing.Size(65, 26)
        $btnStart.BackColor = [System.Drawing.Color]::FromArgb(40, 180, 120); $btnStart.ForeColor = [System.Drawing.Color]::White
        $btnStart.FlatStyle = 'Flat'; $btnStart.FlatAppearance.BorderSize = 0
        $pnlTop.Controls.Add($btnStart)
        $btnStop2 = New-Object System.Windows.Forms.Button
        $btnStop2.Text = 'Stop'; $btnStop2.Location = New-Object System.Drawing.Point(395, 6); $btnStop2.Size = New-Object System.Drawing.Size(65, 26)
        $btnStop2.BackColor = [System.Drawing.Color]::FromArgb(220, 60, 60); $btnStop2.ForeColor = [System.Drawing.Color]::White
        $btnStop2.FlatStyle = 'Flat'; $btnStop2.FlatAppearance.BorderSize = 0
        $pnlTop.Controls.Add($btnStop2)
        $btnRestart2 = New-Object System.Windows.Forms.Button
        $btnRestart2.Text = 'Restart'; $btnRestart2.Location = New-Object System.Drawing.Point(465, 6); $btnRestart2.Size = New-Object System.Drawing.Size(70, 26)
        $btnRestart2.BackColor = [System.Drawing.Color]::FromArgb(80, 160, 255); $btnRestart2.ForeColor = [System.Drawing.Color]::White
        $btnRestart2.FlatStyle = 'Flat'; $btnRestart2.FlatAppearance.BorderSize = 0
        $pnlTop.Controls.Add($btnRestart2)
        $lblSvcCount = New-Object System.Windows.Forms.Label
        $lblSvcCount.Text = ''; $lblSvcCount.Location = New-Object System.Drawing.Point(730, 10); $lblSvcCount.AutoSize = $true
        $pnlTop.Controls.Add($lblSvcCount)
        # DataGridView (add Fill before Top so docking works correctly)
        $dgvSvc = New-Object System.Windows.Forms.DataGridView
        $dgvSvc.Dock = 'Fill'; $dgvSvc.ReadOnly = $true; $dgvSvc.AllowUserToAddRows = $false
        $dgvSvc.AllowUserToDeleteRows = $false; $dgvSvc.SelectionMode = 'FullRowSelect'
        $dgvSvc.MultiSelect = $false; $dgvSvc.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $dgvSvc.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $dgvSvc.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $dgvSvc.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
        $dgvSvc.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
        $dgvSvc.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
        $dgvSvc.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
        $dgvSvc.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $dgvSvc.EnableHeadersVisualStyles = $false; $dgvSvc.RowHeadersVisible = $false
        $dgvSvc.AutoSizeColumnsMode = 'Fill'
        @('Name','DisplayName','State','StartMode','ProcessId','Description') | ForEach-Object { $dgvSvc.Columns.Add($_, $_) | Out-Null }
        $dgvSvc.Columns['Name'].Width = 120; $dgvSvc.Columns['State'].Width = 70
        $dgvSvc.Columns['StartMode'].Width = 70; $dgvSvc.Columns['ProcessId'].Width = 60
        $svcForm.Controls.Add($dgvSvc)
        $svcForm.Controls.Add($pnlTop)
        $script:NTSvcDgv = $dgvSvc

        # Load services function
        $script:NTLoadSvcs = {
            param([string]$Filter)
            $script:NTSvcDgv.Rows.Clear()
            try {
                $svcs = Get-CimInstance Win32_Service -CimSession $script:NTSvcSession -ErrorAction Stop
                foreach ($s in $svcs) {
                    if ($Filter -and $s.Name -notlike "*$Filter*" -and $s.DisplayName -notlike "*$Filter*") { continue }
                    $ri = $script:NTSvcDgv.Rows.Add($s.Name, $s.DisplayName, $s.State, $s.StartMode, $s.ProcessId, $s.Description)
                    # Color-code state
                    if ($s.State -eq 'Running') {
                        $script:NTSvcDgv.Rows[$ri].Cells['State'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                    } elseif ($s.State -eq 'Stopped') {
                        $script:NTSvcDgv.Rows[$ri].Cells['State'].Style.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
                    }
                }
                $lblSvcCount.Text = "$($script:NTSvcDgv.Rows.Count) services"
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to list services.`n$_", 'Error', 'OK', 'Error')
            }
        }

        # Wire events
        $btnSvcRefresh.Add_Click({ & $script:NTLoadSvcs $txtSvcFilter.Text.Trim() })
        $txtSvcFilter.Add_KeyDown({
            if ($_.KeyCode -eq 'Enter') { & $script:NTLoadSvcs $txtSvcFilter.Text.Trim(); $_.SuppressKeyPress = $true }
        })

        $script:NTSvcAction = {
            param([string]$Action)
            if ($script:NTSvcDgv.SelectedRows.Count -eq 0) {
                [System.Windows.Forms.MessageBox]::Show('Select a service first.', 'Info', 'OK', 'Information'); return
            }
            $svcName = $script:NTSvcDgv.SelectedRows[0].Cells['Name'].Value
            $svcDisplay = $script:NTSvcDgv.SelectedRows[0].Cells['DisplayName'].Value
            if ([System.Windows.Forms.MessageBox]::Show("$Action service '$svcDisplay' on $($script:NTSvcIP)?", "Confirm $Action", 'YesNo', 'Question') -ne 'Yes') { return }
            try {
                $svcObj = Get-CimInstance Win32_Service -Filter "Name='$svcName'" -CimSession $script:NTSvcSession -ErrorAction Stop
                $result = $null
                switch ($Action) {
                    'Start'   { $result = Invoke-CimMethod -InputObject $svcObj -MethodName StartService -CimSession $script:NTSvcSession }
                    'Stop'    { $result = Invoke-CimMethod -InputObject $svcObj -MethodName StopService  -CimSession $script:NTSvcSession }
                    'Restart' {
                        Invoke-CimMethod -InputObject $svcObj -MethodName StopService -CimSession $script:NTSvcSession | Out-Null
                        Start-Sleep -Seconds 2
                        $svcObj = Get-CimInstance Win32_Service -Filter "Name='$svcName'" -CimSession $script:NTSvcSession -ErrorAction Stop
                        $result = Invoke-CimMethod -InputObject $svcObj -MethodName StartService -CimSession $script:NTSvcSession
                    }
                }
                $retVal = if ($result) { $result.ReturnValue } else { '?' }
                & $script:NTWriteNetLog "  $Action '$svcDisplay' on $($script:NTSvcIP) - return code: $retVal"
                if ($retVal -eq 0) {
                    [System.Windows.Forms.MessageBox]::Show("$Action completed successfully.", 'Done', 'OK', 'Information')
                } else {
                    [System.Windows.Forms.MessageBox]::Show("$Action returned code $retVal.`n0=Success, 2=Access Denied, 5=Already stopped, 10=Already running", 'Result', 'OK', 'Warning')
                }
                Start-Sleep -Milliseconds 500
                & $script:NTLoadSvcs $txtSvcFilter.Text.Trim()
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Failed to $Action service.`n$_", 'Error', 'OK', 'Error')
            }
        }

        $btnStart.Add_Click({ & $script:NTSvcAction 'Start' })
        $btnStop2.Add_Click({ & $script:NTSvcAction 'Stop' })
        $btnRestart2.Add_Click({ & $script:NTSvcAction 'Restart' })

        # Initial load
        & $script:NTLoadSvcs ''
        $svcForm.ShowDialog() | Out-Null
        $svcForm.Dispose()
        Remove-CimSession $script:NTSvcSession -ErrorAction SilentlyContinue
        & $script:NTWriteNetLog "  Remote services session closed."
    })

    # RDP
    $script:NTBtnMap['RDP'].Add_Click({
        $ip = $script:NTTxtTarget.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($ip)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning'); return
        }
        & $script:NTWriteNetLog "RDP: Launching Remote Desktop to $ip" $true
        try { Start-Process 'mstsc.exe' -ArgumentList "/v:$ip" } catch {
            & $script:NTWriteNetLog "Error launching RDP: $_"
            [System.Windows.Forms.MessageBox]::Show("Failed to launch Remote Desktop.`n$_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== IP Scanner Logic ====================
    $script:NTCancelScan = $false

    $script:NTBtnStopScan.Add_Click({
        $script:NTCancelScan = $true
        $script:NTLblScanStatus.Text = 'Scan cancelled.'
        $script:NTBtnStopScan.Enabled = $false
        $script:NTBtnScan.Enabled = $true
    })

    $script:NTBtnScan.Add_Click({
        $script:NTCancelScan = $false
        $script:NTDgvScan.Rows.Clear()
        $script:NTBtnScan.Enabled = $false
        $script:NTBtnStopScan.Enabled = $true

        $startIP = $script:NTTxtStartIP.Text; $endIP = $script:NTTxtEndIP.Text
        if ([string]::IsNullOrWhiteSpace($startIP) -or [string]::IsNullOrWhiteSpace($endIP)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter start and end IP addresses.', 'Required', 'OK', 'Warning')
            $script:NTBtnScan.Enabled = $true; $script:NTBtnStopScan.Enabled = $false; return
        }
        $startParts = $startIP -split '\.'; $endParts = $endIP -split '\.'
        $baseIP = $startParts[0..2] -join '.'
        $startNum = [int]$startParts[3]; $endNum = [int]$endParts[3]
        $total = $endNum - $startNum + 1

        & $script:NTWriteNetLog "NETWORK SCAN: $startIP to $endIP" $true

        $runspacePool = [runspacefactory]::CreateRunspacePool(1, 50)
        $runspacePool.Open()
        $jobs = @()

        for ($i = $startNum; $i -le $endNum; $i++) {
            $currentIP = "$baseIP.$i"
            $powershell = [powershell]::Create().AddScript({
                param($ip)
                $result = [PSCustomObject]@{ IP = $ip; Hostname = ''; Status = 'Offline'; ResponseTime = 0; IsWindows = $false }
                try {
                    $ping = New-Object System.Net.NetworkInformation.Ping
                    $reply = $ping.Send($ip, 200)
                    if ($reply.Status -eq 'Success') {
                        $result.Status = 'Online'
                        $result.ResponseTime = $reply.RoundtripTime
                        try { $result.Hostname = [System.Net.Dns]::GetHostEntry($ip).HostName } catch { }
                        try {
                            $tcp = New-Object System.Net.Sockets.TcpClient
                            $ar = $tcp.BeginConnect($ip, 445, $null, $null)
                            $wait = $ar.AsyncWaitHandle.WaitOne(150, $false)
                            if ($wait -and $tcp.Connected) { $result.IsWindows = $true }
                            $tcp.Close()
                        } catch { }
                    }
                } catch { }
                return $result
            }).AddArgument($currentIP)
            $powershell.RunspacePool = $runspacePool
            $jobs += @{ PowerShell = $powershell; Handle = $powershell.BeginInvoke(); IP = $currentIP }
        }

        $completed = 0; $allResults = @()
        while ($jobs.Count -gt 0 -and -not $script:NTCancelScan) {
            $completedJobs = $jobs | Where-Object { $_.Handle.IsCompleted }
            foreach ($job in $completedJobs) {
                $completed++
                $script:NTLblScanStatus.Text = "Scanning... ($completed of $total)"
                try { $allResults += $job.PowerShell.EndInvoke($job.Handle) } catch { }
                $job.PowerShell.Dispose()
                $jobs = @($jobs | Where-Object { $_ -ne $job })
            }
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 50
        }

        if ($script:NTCancelScan) {
            foreach ($job in $jobs) { $job.PowerShell.Stop(); $job.PowerShell.Dispose() }
        }
        $runspacePool.Close(); $runspacePool.Dispose()

        # Resolve MACs from ARP cache
        $arpEntries = @{}
        try {
            $arpOutput = arp -a 2>&1
            foreach ($line in $arpOutput) {
                if ($line -match '^\s*([\d\.]+)\s+([\w-]{17})\s+') {
                    $arpEntries[$Matches[1]] = ($Matches[2] -replace '-', ':').ToUpper()
                }
            }
        } catch { }

        # Get gateway for device type detection
        $gatewayIP = ''
        try {
            $gwConfig = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.DefaultIPGateway } | Select-Object -First 1
            if ($gwConfig) { $gatewayIP = $gwConfig.DefaultIPGateway | Select-Object -First 1 }
        } catch { }

        # Sort: online first, then by IP numerically
        $sortedResults = $allResults | Sort-Object @{
            Expression = { if ($_.Status -eq 'Online') { 0 } else { 1 } }
        }, @{
            Expression = {
                $octets = $_.IP -split '\.'
                [long]([int]$octets[0]) * 16777216 + [long]([int]$octets[1]) * 65536 + [long]([int]$octets[2]) * 256 + [long]([int]$octets[3])
            }; Ascending = $true
        }

        foreach ($result in $sortedResults) {
            $mac = if ($result.Status -eq 'Online' -and $arpEntries[$result.IP]) { $arpEntries[$result.IP] } else { '' }
            $mfg = Get-MacManufacturer $mac
            $responseStr = if ($result.Status -eq 'Online') { "$($result.ResponseTime) ms" } else { '-' }
            $rowIndex = $script:NTDgvScan.Rows.Add($result.IP, $mac, $result.Hostname, $mfg, $result.Status, $responseStr)

            if ($result.Status -eq 'Online') {
                if ($result.IsWindows) {
                    $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 220, 255)
                    $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(20, 60, 140)
                } else {
                    $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200)
                    $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkGreen
                }
                $hostInfo = if ($result.Hostname) { " ($($result.Hostname))" } else { '' }
                $macInfo = if ($mac) { " [$mac]" } else { '' }
                $mfgInfo = if ($mfg) { " {$mfg}" } else { '' }
                & $script:NTWriteNetLog "  ONLINE: $($result.IP)$hostInfo$macInfo$mfgInfo"
            } else {
                $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 220, 220)
                $script:NTDgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkRed
            }
        }

        $onlineCount = ($allResults | Where-Object { $_.Status -eq 'Online' }).Count
        $windowsCount = ($allResults | Where-Object { $_.IsWindows -eq $true }).Count
        $statusMsg = if ($script:NTCancelScan) { 'Cancelled' } else { 'Complete' }
        $winInfo = if ($windowsCount -gt 0) { " ($windowsCount Windows)" } else { '' }
        $script:NTLblScanStatus.Text = "Scan $statusMsg. Found $onlineCount online$winInfo."
        & $script:NTWriteNetLog "IP Scan $statusMsg. Found $onlineCount online hosts$winInfo."
        $script:NTBtnScan.Enabled = $true; $script:NTBtnStopScan.Enabled = $false
    })

    # ==================== Export CSV ====================
    $btnExportCSV.Add_Click({
        if ($script:NTDgvScan.Rows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No scan results to export.', 'Export', 'OK', 'Warning'); return
        }
        $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
        $saveDialog.Filter = 'CSV Files (*.csv)|*.csv'
        $saveDialog.FileName = "IPScan_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        if ($saveDialog.ShowDialog() -eq 'OK') {
            $sb = New-Object System.Text.StringBuilder
            $headers = @(); for ($c = 0; $c -lt $script:NTDgvScan.Columns.Count; $c++) { $headers += $script:NTDgvScan.Columns[$c].HeaderText }
            [void]$sb.AppendLine(($headers -join ','))
            foreach ($row in $script:NTDgvScan.Rows) {
                $values = @(); for ($c = 0; $c -lt $script:NTDgvScan.Columns.Count; $c++) {
                    $val = $row.Cells[$c].Value; if ($null -eq $val) { $val = '' }
                    $values += "`"$($val.ToString().Replace('"', '""'))`""
                }
                [void]$sb.AppendLine(($values -join ','))
            }
            [System.IO.File]::WriteAllText($saveDialog.FileName, $sb.ToString())
            [System.Windows.Forms.MessageBox]::Show("Exported to:`n$($saveDialog.FileName)", 'Export Complete', 'OK', 'Information')
        }
    })

    # ==================== Port Scanner Logic ====================
    $script:NTCancelPortScan = $false

    $script:NTBtnStopPort.Add_Click({
        $script:NTCancelPortScan = $true
        & $script:NTWriteNetLog "Port scan cancelled by user."
    })

    $script:NTBtnPortScan.Add_Click({
        $script:NTCancelPortScan = $false
        $host_ = $script:NTTxtPortHost.Text.Trim()
        $portRange = $script:NTTxtPortRange.Text.Trim()
        $protocol = $script:NTCmbProtocol.SelectedItem
        if ([string]::IsNullOrWhiteSpace($host_)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a host.', 'Required', 'OK', 'Warning'); return
        }
        $ports = @()
        if ($portRange -match '^(\d+)-(\d+)$') {
            $sp = [int]$Matches[1]; $ep = [int]$Matches[2]
            if ($sp -gt $ep) { $sp, $ep = $ep, $sp }
            if ($ep -gt 65535) { $ep = 65535 }
            $ports = $sp..$ep
        } elseif ($portRange -match '^[\d,\s]+$') {
            $ports = $portRange -split '[,\s]+' | ForEach-Object { [int]$_ } | Where-Object { $_ -gt 0 -and $_ -le 65535 }
        } else {
            [System.Windows.Forms.MessageBox]::Show('Invalid port format.', 'Error', 'OK', 'Error'); return
        }
        if ($ports.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show('No valid ports.', 'Error', 'OK', 'Error'); return }

        $script:NTBtnPortScan.Enabled = $false; $script:NTBtnStopPort.Enabled = $true
        & $script:NTWriteNetLog "PORT SCAN: $host_ ($protocol) - $($ports.Count) ports..." $true
        [System.Windows.Forms.Application]::DoEvents()

        $runspacePool = [runspacefactory]::CreateRunspacePool(1, 100)
        $runspacePool.Open()
        $jobs = @()

        foreach ($port in $ports) {
            if ($protocol -eq 'TCP' -or $protocol -eq 'Both') {
                $ps = [powershell]::Create().AddScript({
                    param($targetHost, $targetPort, $timeoutMs)
                    $result = [PSCustomObject]@{ Port = $targetPort; Protocol = 'TCP'; Status = 'Closed' }
                    try {
                        $tcpClient = New-Object System.Net.Sockets.TcpClient
                        $asyncResult = $tcpClient.BeginConnect($targetHost, $targetPort, $null, $null)
                        $wait = $asyncResult.AsyncWaitHandle.WaitOne($timeoutMs, $false)
                        if ($wait -and $tcpClient.Connected) { $result.Status = 'Open' }
                        $tcpClient.Close()
                    } catch { }
                    return $result
                }).AddArgument($host_).AddArgument($port).AddArgument(200)
                $ps.RunspacePool = $runspacePool
                $jobs += @{ PowerShell = $ps; Handle = $ps.BeginInvoke() }
            }
            if ($protocol -eq 'UDP' -or $protocol -eq 'Both') {
                $ps = [powershell]::Create().AddScript({
                    param($targetHost, $targetPort, $timeoutMs)
                    $result = [PSCustomObject]@{ Port = $targetPort; Protocol = 'UDP'; Status = 'Closed' }
                    try {
                        $udpClient = New-Object System.Net.Sockets.UdpClient
                        $udpClient.Client.ReceiveTimeout = $timeoutMs
                        $udpClient.Connect($targetHost, $targetPort)
                        $bytes = [System.Text.Encoding]::ASCII.GetBytes("test")
                        $null = $udpClient.Send($bytes, $bytes.Length)
                        try {
                            $remoteEP = New-Object System.Net.IPEndPoint([System.Net.IPAddress]::Any, 0)
                            $null = $udpClient.Receive([ref]$remoteEP)
                            $result.Status = 'Open'
                        } catch [System.Net.Sockets.SocketException] {
                            if ($_.Exception.SocketErrorCode -ne 'ConnectionReset') { $result.Status = 'Open/Filtered' }
                        }
                        $udpClient.Close()
                    } catch { }
                    return $result
                }).AddArgument($host_).AddArgument($port).AddArgument(200)
                $ps.RunspacePool = $runspacePool
                $jobs += @{ PowerShell = $ps; Handle = $ps.BeginInvoke() }
            }
        }

        $completed = 0; $totalJobs = $jobs.Count
        while ($jobs.Count -gt 0 -and -not $script:NTCancelPortScan) {
            $completedJobs = $jobs | Where-Object { $_.Handle.IsCompleted }
            foreach ($job in $completedJobs) {
                $completed++
                try {
                    $result = $job.PowerShell.EndInvoke($job.Handle)
                    if ($result.Status -eq 'Open' -or $result.Status -eq 'Open/Filtered') {
                        & $script:NTWriteNetLog "$($result.Protocol) $($result.Port) - $($result.Status)"
                    }
                } catch { }
                $job.PowerShell.Dispose()
                $jobs = @($jobs | Where-Object { $_ -ne $job })
            }
            [System.Windows.Forms.Application]::DoEvents()
            Start-Sleep -Milliseconds 10
        }

        if ($script:NTCancelPortScan) {
            foreach ($job in $jobs) { $job.PowerShell.Stop(); $job.PowerShell.Dispose() }
            & $script:NTWriteNetLog "Port scan cancelled. Scanned $completed of $totalJobs."
        } else {
            & $script:NTWriteNetLog "Port scan complete."
        }
        $runspacePool.Close(); $runspacePool.Dispose()
        $script:NTBtnPortScan.Enabled = $true; $script:NTBtnStopPort.Enabled = $false
    })

    # ==================== Bottom spacer ====================
    $lblSpacer = New-Object System.Windows.Forms.Label
    $lblSpacer.Location = New-Object System.Drawing.Point(0, ($row2Y + 510))
    $lblSpacer.Size = New-Object System.Drawing.Size(1, 40)
    $pnlContent.Controls.Add($lblSpacer)

    return $panel
}
