#=======================================================
#====== Created By Enrique_P.F | WinToolkit_v4.5 =======
#========== Requires: Run as Administrator =============
#========== Requires: Version 5.1 ======================
#=======================================================

# Allows use of uninitialized variables without throwing errors
# Suppresses non-terminating errors and Prevents popups or red error messages
Set-StrictMode -Off
$ErrorActionPreference = 'SilentlyContinue'

# Load assemblies
# Loads .NET libraries required for: UI, Graphics, fonts, colors, images
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Enable visual styles and optimize rendering
[System.Windows.Forms.Application]::EnableVisualStyles()
[System.Windows.Forms.Application]::SetCompatibleTextRenderingDefault($false)

# Add double-buffering support for smoother rendering
# This makes the UI look like a modern Windows application instead of classic XP-style controls
Add-Type @'
using System;
using System.Windows.Forms;
using System.Reflection;
public class DoubleBufferHelper {
    public static void EnableDoubleBuffering(Control control) {
        typeof(Control).InvokeMember("DoubleBuffered",
            BindingFlags.SetProperty | BindingFlags.Instance | BindingFlags.NonPublic,
            null, control, new object[] { true });
    }
}
'@

# ============== SPLASH SCREEN ==============

# Loading Screen Creation
$splash = New-Object System.Windows.Forms.Form
$splash.Text = ''
$splash.Size = New-Object System.Drawing.Size(480, 280)
$splash.StartPosition = 'CenterScreen'
$splash.FormBorderStyle = 'None'
$splash.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
$splash.TopMost = $true
$splash.ShowInTaskbar = $false

# Windows Icon png Converted to Base64 Format
$script:SplashIconBase64 = 'iVBORw0KGgoAAAANSUhEUgAAAgAAAAIACAMAAADDpiTIAAAC8VBMVEUAAAAA//8Aqv
8AgP8Av/8Amf8Atv8Aqv8Av98AquMAuegAs+YUsesVquoStu0Rqu4PtPAQr+8OuPENrvIMtvMNs/ILsekMrugLteoKresJs
+wKsesJtu0JsO0Ite8Js+4IsvAIr+8ItPAPr/AOs+oOseoNsesNs+wMsu0MsO0MtO4LsO4Lse4Lte8Kse8KtOsKs+sKsuwKs
esJs+wJsOwJs+0Jsu0Nse4JsO0NtO4Ns+4Msu8Mse8Ms+sMsesLs+wMsuwLse0LsOwLtO0Ls+0Ksu4Lse0Ks+4Kse4Ks+4Ks
u4KsuwKsesKs+wJs+wMsu0MsewMs+0Mse0Msu0Lsu4Mse4Ls+4Ls+4LsuwLse4Ls+wLsewLs+0LsuwKsu0Kse0Ks+0Kse0Ks
u4Ksu4Ks+4Mse4Ms+wMsu4MsuwMsewMs+wLse0Lsu0Lsu0Ls+0Lse0Ls+4Lsu0Lsu4Lse4Ls+4KsuwKsuwKs+wKse0Ks+0Ks
u0Msu0Mse0Ms+0Mse0Msu4Msu4Ls+4LsuwLs+wLsuwLsu0Lse0Ls+0Lse0Lsu0Lsu0Ls+0Lsu0Ks+4Ksu4KsuwKse4Ks+wMs
ewMsu0Msu0Msu0Mse0Ls+0Lsu0Lsu0Lsu0Ls+0Lse4Lsu4LsuwLsuwLsewLs+0Lsu0Lsu0Lsu0Ls+0Kse0Ksu0Ksu0Msu4Ms
e0Ms+4Msu4LsuwLsuwLs+0Lsu0Lsu0Lsu0Lsu0Lse0Ls+0Lsu0Lsu0Lsu0Ls+4Lsu4Lsu0LsuwKsu0Lse0Ks+0Ksu0Msu0Ms
u0Ls+0Lsu0Lsu0Lsu0Lsu4Lsu4LsuwLse0Lsu0Lsu0Ls+0Lsu0Lsu0Lsu0Lsu0Lsu0Lsu0Lse0Lsu0Ksu4Msu0Ks+wLsu0Ls
u0Lsu0Lsu0Lsu0Lse0Lsu0Lsu0Ls+0Lsu0Lsu0Lsu0Lsu0LsuwLsu0Lsu0Lsu0Lsu0Ls+0Lsu0Lsu0Ksu0Lsu0Lsu0Lsu0Ls
u0Lsu0LsuwLs+0Lsu0Lsu0Lsu0Lsu0Lsu2u/ZnBAAAA+nRSTlMAAQMCBAUHBggJCwoNDA4PERASExUUFxYYGRsaHB0fHiEgI
iMlJCcoKyosLS4wMTMyNTQ2Nzk4Ozo9PD8+QEFDQkVER0ZJSEpLTUxPTlBRU1JUVVZZWFpbXVxeX2FgY2JkZWZnaGlram1sb
m9wcXJzdXR3dnh6e3x9f36BgIKDhIWGh4mIi4qMjY6PkJGTkpWUlpeYmZuanZyen6ChoqOlpKemqKmqq6ytr66xsLKztLW2t7
m4u7q8vb6/wcDDwsXExsfIycrLzM3Oz9DR0tPU1dbX2Nna293c3t/g4eLj5OXm5+jp6+rs7e7v8PHy8/T19vf5+Pr7/P3+gcH
SygAADDRJREFUeNrs3T1v00Acx/GLe2natGmatPSBoEpt+hQndXx35nFgqMTGBG+hIxIbL4ERsTIzsbCzwztgYGRjqMSMYAAU
CV1U2tLiJPXdfT9TYnXy/6e/z/lfbQEAAAAAAAAAAAAAAAAAAAAAAAAAAICrUdppchJC1X78/N3x94/RpUPDqXPehjKZaYiBw
/cEICStxOibq8J69lJcjuQkOmpdaZ2tiRNiQQD8V+8qbU4v9QYB8NtCT2nTKYmzXCcA3qoro0xbnG+VAPio3jfKbJfEv9W4Df
Sx5+9HF//7bwTAq7Ve55IVah0TgABrb+1+Zg3gtkbH1v4/zLMIdNdibO/vCUBYWkmna2KR3xwBcM2NfpqZNTEiCwTAsVlOtiZ
GaYoAODXHG7lpAuBE7W+tiPGQBKDotb+zbL/TAcKq/e1r9jsdIKza312y3+kAYdX+XtN+pwMEI9rVupM1xISVCcDVk/sq1apq
D9ABgiG3tc7SU2vPGsBz5bbWmZq1B+gAYdVez9gDdIBgVJNU61jaA3SAYNQOlI57FZEXwyD3zCd2q2axRARgzOpdW/sCKhGAC
W7XowMEYzE+s/asAfz/Ob/TjYVFB2DLFgFgyxaLQLbt0AHYusEi0KPxfRwPb92gA4Q1wu3PDT4TAMb3w1gEMr6nAzC+ZxHoj9
pWV2emYg/QAcIa4e5NDT4TgD8kT1r6jUWgx+5nxmwJiw4QWADeLPFLxzkiTgEBgEciAgACAAJwGm4DfQtAaevhkzmKHmQAmod
PX334+unti0cUPQ/p6FM17Rbt7DVVDCYA0V6SaNUUwwxFDOKn4OleqtJkVvylTdHzkM6P75vlH5TR2wBUNrXOsmlxjtLyF8ro
YwBqBxcc3y8RAN+mgfW+MmonEhezQtVzkO5v3VigijlI91+UNEMVh/zMEQBHn7wwT9VzkO6/LIdhgKsBaCVGm/XBRwIQ2P8Fb
CYq08viBC4Bkyfdf2HKLFV0JQDtVKmsIUasShULfhdgn7rBQLNwpPsvyylTxRyk+09cmaKKee4CJvWyHDpAMckJ1J4OEEwAot
3B03aYaHtyF5C/9lwCik6O7UlLXAKcIEdcezpAMDuC5PaJp2zRAVwkc9SegWaQAdBHqldhoh3uP4Y8OBLDuASE1gGqv9i7m9y
2rSgMw5/s/ACdBd1LV9FxgW6i466j++gGuoSOOuisCyjQQURRokiJItmGBGHAKdK4dhjFfN6JZMsT677+zrmXOrQr2gQgwIrH
w7+KEnDNrE+AV1Zx0QR4LQHW3QO80AOsW4ANASQAAVZ8EHRLAAmgCXw23DxJxrgcvIJt4NW+3xurvmwCEEAPgBWXgNuIgFWXg
Ft3PCcAlIArYrDsy+4CnAStOgFuJIAEsAvwP4MIoARACYAS4HeQAHoAAmA1AtwoAesWYHAQJAEcBdsFQBOoBBBAihEABHAQRA
AlgACaQNtASAASE0ATSAAQQAkggF2Aq4GuBtoGwgdClAAlQIopAc4BJAAkgASQAJAAcBIIAoAAIAAIALsASAAQAE4C4fMAkAD
QA8A2EAQAAUAAEAAEAAFAABAABAABQAAQAAQAAUAAEAAEAAFAABAABAABQAAQAAQAAUAAEAAEAAFAABAABCAACAACgAAgAAgA
AoAAIAAIAAKAACAACAACgAAgAAgAAoAAIAAIAAKAACAACAACgAAgAL4UXngLlqRuMjNs8z7nYx7JHwR4SvpdcqqSqk3eJpdDc
jwlx3OSdp8kZZ+kPmV6Mdn2SXLsMlJeMlKfJMAjqc7HpmlO/zy0h8uh3Q+7vhx2Kbpj91cewKFNdUp9yrFJ06Spcz6mrtNW75
60VdoyfZVhm5S9ErDMH1m7z6lOXedwSTGkyKVMW6Vpst1s+6ovL1Wb/8t3L7O7pOpTXlK1Qu0emzyUn+71jWMcvs8cf90+7zi
MX/Rl3rE/J6kv2bcpLAEAAAAAAAAAAAAAAAAAAAAAAMBCgyEvfkiKJGmrJNl3SbrpG03mcZDN1jv7XAV4vc/Hcp4UaZMMu2Qa
s8w0n9Xv5kGhup4Hh4p5wrJqklR9MmxH0yzTNSXA8TPNhiYp+rTV+HA8pysz7Or6cPn913yIH893k9fzOO8s3yzb3Txvt5vHe
Qnw79zWuTJ+/j4f4s+v8wi2GTmOmuyGaSp8jqyhSJJmeq0bg+5Onu0myXk/fuMypV99egbTwX2ujVf5hLyZH56KskveTgF0Pk
z2HNoxl/piGqU91dPEbdkm+/GHi2tKgJw2uS5++fbRCXD9bGcTij67Ibs+2838fBifdzkMKfq+/MQJkP7WLQ6W583HptBv3+R
B3OSLrwGvtPL3WJkAL63iovnZu8vNuhNgyJWxsYrLlgACEIAABAABJMAqBegIsG4BNgSQAATQAxCAACCABCAAAQhAABeDCCABQ
AAJ4CCIAHqAhRms4rIlgAAEIAABCEAAAmgCCSABCEAAEEAC6AEIIAEIQAACuBhEAD0AASQAAfQABFACCCABCEAAaAIlgAQggPsD
EEAJ+C80JUqAuQACPIDOKhoOhQSA2UAskgB2AXoAKAEOgpQAAigBBJAAmkA9gG2gBHAQpAeQAATQAygBdgEEgBIgASQAAZwDEEA
CEIAAtoGaQAdBegBHwSaDJIAE0ANoAu0CNIEggARQAgigCSSABCAAAWwDCUAAAjgJtA10LUACaAIJoAdwDqAESIC/2zu3lyjCMA5
/rZsdjNI0O0ElWbma6+7sdtCb7D4ShMrKKCsEUSIjSIK8UC8UoiAyQjEks8DKCoQN77Oboq7EiwgqxIgOhJmHUnMsmhJZD6vrzLz
P8yesD7/3/X7zOcMSyBLICGAEIAA3ghCABOAYyA6AAJwCGAEIgACMAARgCWQHIAFIAHYABGAEIAAJwA6AAAjADgAkAHApFHhbOLAD
AAIASyBwJUwmwzwNBJ4GAksgI4ARANwKBkYAI4AEAD4cSQLwvQBgBwDuAzAC6AGAEQAcAxkBjABgCUQAEoARMDXmkQCcAmgCWQJJAJ
ZAegCRAvS/YQSIFuD7phWZxQ3tQySAsB3A4Gtb9QlPnG7BIAIISwCDb7oF0e5jV9oG6AEsvBE5VCj0d9w+mxmjW9BLAghLAIMfugWx
ugU9HAOFCWDw87cFOWUtnzgFWOlM5JjRMO5orshenZBV1vKRESAnAcbSGajIXqNb8B4Bws/gnAtgWLBuxIK77ewAohJgrAWHPSv1wm
CYBBAmgMEXvTCIHy0PWQLtsQSGVh6SADISIHh5yA4gUQCjPIzbUVDzbIARIEwAg74XdUUZo1nQQwJY/xgYennIwyAZCRC8PGQJtP4pI
PTykBEgIAGCl4clDe0kQPhwKnPR2RlQKsbl1XyueZwCTHohJJzlISNAwggIXh4+72cEmOtSaJjLw/Q4vTDoQwBhCWDQ//fOWS89gAwB
gt88RAABIyBYeZiUNVIeIoCwBDAYeh34Ux5+QABL9wChFwZr3T7NzzHwX4ZlCGBYQBEU9hHAK2IQAKiCgQQA7gMACWB28ipaP/N3lv0w
Xe8L0jOilARa9yDA+DiTNL8vLVLZnEAWAgTBmahpfu8iZV9ashFAtAWP9iGAaAseHEAA0RY05yCAaAvuHUIA0RY05SJAaBZoC5WVuXMUA
URb0JiHAKItuHUcAURbcPMkAoi2oD4fAURbUFeAALPE/I1WsKC2EAFEW1BThACiLbh+CgFEW1BdjACiLbh6BgHmxAJ/pDIFl0oQQLQFlaU
IINqC8nIEEG1BaSUCiLbg/EUEMA2LUjSfL9mpwsm5ywgg+qR4+hoCiL5xVliLAKa2wLNYzSr59QhgahybRyxIi1KzRV4jApgfx4YtPi1juZ
oFcpsQwCJEbPR4NW2ZmlkO3kcAq/3nurYzTs0Yex8jgDUt2LZSzQS7nyCAhS3wr1Ihsv0lAljcAldKspo+ya8QwPJEJxufzJkq67sQwB7EuK
ZlQWw3AtiIZSkjFiQ51KQZihpEALuxdOvkLeiO5TVxNrUgVfNqWyLUBLxNRAAbsyBhooeKT3chgN2Z7/K6fe4lalwe7kcAObXR9ng1lqoLCCC
IhNQ0r7bm/6fBCCCNeI87NW2zU+kMJ77jBxFJpOdIVaBr4Aa/hGiiI/gNAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAbM4vccmeRf6x4dEA
AAAASUVORK5CYII='

# Windows Icon Converted to an Image again
$splashIconBytes = [Convert]::FromBase64String($script:SplashIconBase64)
$splashIconStream = New-Object System.IO.MemoryStream(,$splashIconBytes)
$splashIconImage = [System.Drawing.Image]::FromStream($splashIconStream)

$picSplashIcon = New-Object System.Windows.Forms.PictureBox
$picSplashIcon.Image = $splashIconImage
$picSplashIcon.SizeMode = 'Zoom'
$picSplashIcon.Size = New-Object System.Drawing.Size(42, 42)
$picSplashIcon.Location = New-Object System.Drawing.Point(115, 34)
$picSplashIcon.BackColor = [System.Drawing.Color]::Transparent
$splash.Controls.Add($picSplashIcon)

# Title Label
$lblSplashTitle = New-Object System.Windows.Forms.Label
$lblSplashTitle.Text = 'WinToolkit'
$lblSplashTitle.Font = New-Object System.Drawing.Font('Segoe UI', 26, [System.Drawing.FontStyle]::Bold)
$lblSplashTitle.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
$lblSplashTitle.TextAlign = 'MiddleCenter'
$lblSplashTitle.Location = New-Object System.Drawing.Point(30, 30)
$lblSplashTitle.Size = New-Object System.Drawing.Size(480, 50)
$splash.Controls.Add($lblSplashTitle)

# Subtitle
$lblSplashVer = New-Object System.Windows.Forms.Label
$lblSplashVer.Text = 'Version: 1.0  |  Created By Enrique_P.F'
$lblSplashVer.Font = New-Object System.Drawing.Font('Segoe UI', 10)
$lblSplashVer.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
$lblSplashVer.TextAlign = 'MiddleCenter'
$lblSplashVer.Location = New-Object System.Drawing.Point(0, 82)
$lblSplashVer.Size = New-Object System.Drawing.Size(480, 25)
$splash.Controls.Add($lblSplashVer)

$lblSplashStatus = New-Object System.Windows.Forms.Label
$lblSplashStatus.Text = 'Initializing...'
$lblSplashStatus.Font = New-Object System.Drawing.Font('Consolas', 9)
$lblSplashStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 200, 210)
$lblSplashStatus.Location = New-Object System.Drawing.Point(40, 150)
$lblSplashStatus.Size = New-Object System.Drawing.Size(400, 20)
$splash.Controls.Add($lblSplashStatus)

$prgSplash = New-Object System.Windows.Forms.ProgressBar
$prgSplash.Location = New-Object System.Drawing.Point(40, 175)
$prgSplash.Size = New-Object System.Drawing.Size(400, 18)
$prgSplash.Style = 'Continuous'
$prgSplash.Minimum = 0
$prgSplash.Maximum = 100
$prgSplash.Value = 0
$splash.Controls.Add($prgSplash)

$lblSplashPct = New-Object System.Windows.Forms.Label
$lblSplashPct.Text = '0%'
$lblSplashPct.Font = New-Object System.Drawing.Font('Consolas', 8)
$lblSplashPct.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
$lblSplashPct.TextAlign = 'MiddleCenter'
$lblSplashPct.Location = New-Object System.Drawing.Point(0, 198)
$lblSplashPct.Size = New-Object System.Drawing.Size(480, 18)
$splash.Controls.Add($lblSplashPct)

# Footer
$lblSplashFooter = New-Object System.Windows.Forms.Label
$lblSplashFooter.Text = 'System Administration Toolkit'
$lblSplashFooter.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Italic)
$lblSplashFooter.ForeColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
$lblSplashFooter.TextAlign = 'MiddleCenter'
$lblSplashFooter.Location = New-Object System.Drawing.Point(0, 240)
$lblSplashFooter.Size = New-Object System.Drawing.Size(480, 20)
$splash.Controls.Add($lblSplashFooter)

# Show Splash Screen
$splash.Show()
[System.Windows.Forms.Application]::DoEvents()

function Update-Splash {
    param([string]$Status, [int]$Percent)
    $lblSplashStatus.Text = $Status
    $prgSplash.Value = [Math]::Min($Percent, 100)
    $lblSplashPct.Text = "$Percent%"
    [System.Windows.Forms.Application]::DoEvents()
}

# Global variables
$script:CancelOperation = $false
$script:CancelRepair = $false
$script:CancelTransfer = $false
$script:TransferCredentials = @{}
$script:TransferMappings = [System.Collections.ArrayList]::new()
$script:ScriptDirectory = $PSScriptRoot
if (-not $script:ScriptDirectory) { $script:ScriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path }
$script:SettingsPath = [System.IO.Path]::Combine($env:APPDATA, 'SystemUtility')
$script:SettingsFile = [System.IO.Path]::Combine($script:SettingsPath, 'settings.json')

# Create settings folder if not exists
if (-not (Test-Path $script:SettingsPath)) {
    New-Item -ItemType Directory -Path $script:SettingsPath -Force | Out-Null
}

# Load or create settings
function Load-Settings {
    if (Test-Path $script:SettingsFile) {
        try {
            $content = Get-Content $script:SettingsFile -Raw
            return $content | ConvertFrom-Json
        } catch {
            return @{ CustomShortcuts = @(); FavoriteIPs = @() }
        }
    }
    return @{ CustomShortcuts = @(); FavoriteIPs = @() }
}

function Save-Settings {
    param($settings)
    $settings | ConvertTo-Json -Depth 10 | Set-Content $script:SettingsFile -Force
}

$script:Settings = Load-Settings

# Create Main Form with optimizations
$form = New-Object System.Windows.Forms.Form
$form.Text = 'Created By Enrique_P.F | WinToolkit_v4.5'
$form.Size = New-Object System.Drawing.Size(1200, 800)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedSingle'
$form.MaximizeBox = $false
$form.SuspendLayout()
[DoubleBufferHelper]::EnableDoubleBuffering($form)

# Create TabControl with optimizations
$tabControl = New-Object System.Windows.Forms.TabControl
$tabControl.Location = New-Object System.Drawing.Point(10, 10)
$tabControl.Size = New-Object System.Drawing.Size(1165, 740)
$tabControl.Font = New-Object System.Drawing.Font('Segoe UI', 10)
[DoubleBufferHelper]::EnableDoubleBuffering($tabControl)

Update-Splash 'Building System Info...' 15

# ============== TAB 1: SYSTEM INFO ==============
$tabSystemInfo = New-Object System.Windows.Forms.TabPage
$tabSystemInfo.Text = 'System'

Update-Splash 'Querying system hardware...' 5

# Get core system information
$cs = Get-CimInstance Win32_ComputerSystem
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpu = Get-CimInstance Win32_VideoController | Select-Object -First 1
$mb = Get-CimInstance Win32_BaseBoard
$bios = Get-CimInstance Win32_BIOS
$uptime = (Get-Date) - $os.LastBootUpTime

# Memory info
$memoryModules = Get-CimInstance Win32_PhysicalMemory
$memorySlots = Get-CimInstance Win32_PhysicalMemoryArray | Select-Object -First 1

# Storage detection
$script:PhysicalDisks = @()
try { $script:PhysicalDisks = @(Get-PhysicalDisk -ErrorAction SilentlyContinue) } catch { }

$nvmeDisks = @($script:PhysicalDisks | Where-Object { $_.BusType -eq 'NVMe' })
$ssdDisks = @($script:PhysicalDisks | Where-Object { $_.MediaType -eq 'SSD' -and $_.BusType -ne 'NVMe' })
$hddDisks = @($script:PhysicalDisks | Where-Object { $_.MediaType -eq 'HDD' })

$storageInfo = "$($nvmeDisks.Count) NVMe | $($ssdDisks.Count) SSD | $($hddDisks.Count) HDD"

$nvmeDriveNames = ($nvmeDisks | ForEach-Object { $_.FriendlyName }) -join ", "
if ([string]::IsNullOrWhiteSpace($nvmeDriveNames)) { $nvmeDriveNames = "N/A" }

# Motherboard peripheral counts - use server-side WMI filters
$sataCount = @(Get-CimInstance Win32_IDEController -ErrorAction SilentlyContinue).Count
$usbCount = @(Get-CimInstance Win32_USBController -ErrorAction SilentlyContinue).Count
$networkAdapters = @(Get-CimInstance Win32_NetworkAdapter -Filter "PhysicalAdapter=True" -ErrorAction SilentlyContinue)

$hasWireless = if ($networkAdapters | Where-Object { $_.Name -like '*Wireless*' -or $_.Name -like '*Wi-Fi*' -or $_.Name -like '*802.11*' }) { "Yes" } else { "Not Detected" }
$hasRaid = if (Get-CimInstance Win32_PnPEntity -Filter "Name LIKE '%RAID%'" -ErrorAction SilentlyContinue) { "Yes" } else { "Not Detected" }

$totalMemorySlots = if ($memorySlots.MemoryDevices) { $memorySlots.MemoryDevices } else { "Unknown" }
$usedMemorySlots = ($memoryModules | Measure-Object).Count
$memoryType = switch (($memoryModules | Select-Object -First 1).SMBIOSMemoryType) {
    20 { "DDR" }
    21 { "DDR2" }
    24 { "DDR3" }
    26 { "DDR4" }
    34 { "DDR5" }
    default { "DDR4/DDR5" }
}
$memorySpeed = ($memoryModules | Select-Object -First 1).Speed

# === GENERAL SECTION ===
$grpGeneral = New-Object System.Windows.Forms.GroupBox
$grpGeneral.Text = 'General'
$grpGeneral.Location = New-Object System.Drawing.Point(10, 10)
$grpGeneral.Size = New-Object System.Drawing.Size(370, 150)

$generalText = @"
Computer Name: $($cs.Name)
Domain/Workgroup: $($cs.Domain)
OS: $($os.Caption)
Architecture: $($os.OSArchitecture)
Build: $($os.BuildNumber)
Uptime: $($uptime.Days)d $($uptime.Hours)h $($uptime.Minutes)m
"@

$lblGeneral = New-Object System.Windows.Forms.Label
$lblGeneral.Location = New-Object System.Drawing.Point(10, 20)
$lblGeneral.Size = New-Object System.Drawing.Size(350, 120)
$lblGeneral.Text = $generalText
$lblGeneral.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpGeneral.Controls.Add($lblGeneral)

# === CPU SECTION ===
$grpCPU = New-Object System.Windows.Forms.GroupBox
$grpCPU.Text = 'CPU'
$grpCPU.Location = New-Object System.Drawing.Point(390, 10)
$grpCPU.Size = New-Object System.Drawing.Size(370, 150)

$cpuText = @"
Name: $($cpu.Name)
Cores: $($cpu.NumberOfCores)
Threads: $($cpu.NumberOfLogicalProcessors)
Max Speed: $($cpu.MaxClockSpeed) MHz
Socket: $($cpu.SocketDesignation)
L2 Cache: $([math]::Round($cpu.L2CacheSize/1024, 1)) MB
L3 Cache: $([math]::Round($cpu.L3CacheSize/1024, 1)) MB
"@

$lblCPU = New-Object System.Windows.Forms.Label
$lblCPU.Location = New-Object System.Drawing.Point(10, 20)
$lblCPU.Size = New-Object System.Drawing.Size(350, 120)
$lblCPU.Text = $cpuText
$lblCPU.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpCPU.Controls.Add($lblCPU)

# === GPU SECTION ===
$grpGPU = New-Object System.Windows.Forms.GroupBox
$grpGPU.Text = 'GPU'
$grpGPU.Location = New-Object System.Drawing.Point(770, 10)
$grpGPU.Size = New-Object System.Drawing.Size(370, 150)

$gpuText = @"
Name: $($gpu.Name)
Driver Version: $($gpu.DriverVersion)
Resolution: $($gpu.CurrentHorizontalResolution)x$($gpu.CurrentVerticalResolution)
Refresh Rate: $($gpu.CurrentRefreshRate) Hz
"@

$lblGPU = New-Object System.Windows.Forms.Label
$lblGPU.Location = New-Object System.Drawing.Point(10, 20)
$lblGPU.Size = New-Object System.Drawing.Size(350, 120)
$lblGPU.Text = $gpuText
$lblGPU.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpGPU.Controls.Add($lblGPU)

# === MOTHERBOARD SECTION ===
$grpMotherboard = New-Object System.Windows.Forms.GroupBox
$grpMotherboard.Text = 'Motherboard'
$grpMotherboard.Location = New-Object System.Drawing.Point(10, 165)
$grpMotherboard.Size = New-Object System.Drawing.Size(560, 150)

$mbText = @"
Manufacturer: $($mb.Manufacturer)
Model: $($mb.Product)
Serial: $($mb.SerialNumber)
BIOS: $($bios.Manufacturer) - $($bios.SMBIOSBIOSVersion)
Socket: $($cpu.SocketDesignation)
Memory Slots: $usedMemorySlots / $totalMemorySlots used
Memory Type: $memoryType @ $memorySpeed MHz
Storage: $storageInfo
USB Controllers: $usbCount | Wireless: $hasWireless | RAID: $hasRaid
"@

$lblMotherboard = New-Object System.Windows.Forms.Label
$lblMotherboard.Location = New-Object System.Drawing.Point(10, 18)
$lblMotherboard.Size = New-Object System.Drawing.Size(540, 125)
$lblMotherboard.Text = $mbText
$lblMotherboard.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpMotherboard.Controls.Add($lblMotherboard)

# === USERS SECTION ===
$grpUsers = New-Object System.Windows.Forms.GroupBox
$grpUsers.Text = 'Users'
$grpUsers.Location = New-Object System.Drawing.Point(580, 165)
$grpUsers.Size = New-Object System.Drawing.Size(280, 150)

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$adminStatus = if ($isAdmin) { "Yes" } else { "No" }

$usersText = @"
Current User: $($env:USERNAME)
Domain: $($env:USERDOMAIN)
Profile Path:
$($env:USERPROFILE)
Running as Admin: $adminStatus
"@

$lblUsers = New-Object System.Windows.Forms.Label
$lblUsers.Location = New-Object System.Drawing.Point(10, 18)
$lblUsers.Size = New-Object System.Drawing.Size(260, 125)
$lblUsers.Text = $usersText
$lblUsers.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpUsers.Controls.Add($lblUsers)

# === MEMORY/RAM SECTION ===
$grpRAM = New-Object System.Windows.Forms.GroupBox
$grpRAM.Text = 'Memory (RAM)'
$grpRAM.Location = New-Object System.Drawing.Point(870, 165)
$grpRAM.Size = New-Object System.Drawing.Size(270, 150)

$totalRAM = [math]::Round($cs.TotalPhysicalMemory/1GB, 2)

$ramText = @"
Total: $totalRAM GB
Type: $memoryType
Speed: $memorySpeed MHz
Slots: $usedMemorySlots / $totalMemorySlots
"@

$lblRAM = New-Object System.Windows.Forms.Label
$lblRAM.Location = New-Object System.Drawing.Point(10, 18)
$lblRAM.Size = New-Object System.Drawing.Size(250, 125)
$lblRAM.Text = $ramText
$lblRAM.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpRAM.Controls.Add($lblRAM)

# === HARD DRIVES SECTION ===
$grpDrives = New-Object System.Windows.Forms.GroupBox
$grpDrives.Text = 'Hard Drives'
$grpDrives.Location = New-Object System.Drawing.Point(10, 320)
$grpDrives.Size = New-Object System.Drawing.Size(450, 140)

$dgvDrives = New-Object System.Windows.Forms.DataGridView
$dgvDrives.Location = New-Object System.Drawing.Point(10, 18)
$dgvDrives.Size = New-Object System.Drawing.Size(430, 115)
$dgvDrives.AllowUserToAddRows = $false
$dgvDrives.ReadOnly = $true
$dgvDrives.SelectionMode = 'FullRowSelect'
$dgvDrives.AutoSizeColumnsMode = 'Fill'
$dgvDrives.RowHeadersVisible = $false

$null = $dgvDrives.Columns.Add('Drive', 'Drive')
$null = $dgvDrives.Columns.Add('Label', 'Label')
$null = $dgvDrives.Columns.Add('Type', 'Type')
$null = $dgvDrives.Columns.Add('Total', 'Total')
$null = $dgvDrives.Columns.Add('Free', 'Free')
$null = $dgvDrives.Columns.Add('Used', 'Used %')
$dgvDrives.Columns['Type'].Width = 60

# Build mapping of logical drives to physical disk types
$driveTypeMap = @{}
try {
    Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
        $logicalDisk = $_
        $partition = Get-CimAssociatedInstance -InputObject $logicalDisk -ResultClassName Win32_DiskPartition -ErrorAction SilentlyContinue
        if ($partition) {
            $disk = Get-CimAssociatedInstance -InputObject $partition -ResultClassName Win32_DiskDrive -ErrorAction SilentlyContinue
            if ($disk) {
                $physDisk = $script:PhysicalDisks | Where-Object { $_.DeviceId -eq $disk.Index } | Select-Object -First 1
                if ($physDisk) {
                    if ($physDisk.BusType -eq 'NVMe') {
                        $driveTypeMap[$logicalDisk.DeviceID] = 'NVMe'
                    } elseif ($physDisk.MediaType -eq 'SSD') {
                        $driveTypeMap[$logicalDisk.DeviceID] = 'SSD'
                    } elseif ($physDisk.MediaType -eq 'HDD') {
                        $driveTypeMap[$logicalDisk.DeviceID] = 'HDD'
                    } else {
                        $driveTypeMap[$logicalDisk.DeviceID] = 'Unknown'
                    }
                }
            }
        }
    }
} catch { }

Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | ForEach-Object {
    $total = [math]::Round($_.Size/1GB, 1)
    $free = [math]::Round($_.FreeSpace/1GB, 1)
    $usedPct = if($_.Size -gt 0){[math]::Round((($_.Size - $_.FreeSpace)/$_.Size)*100, 0)}else{0}
    $driveType = if ($driveTypeMap[$_.DeviceID]) { $driveTypeMap[$_.DeviceID] } else { 'Unknown' }
    $volumeLabel = if ([string]::IsNullOrWhiteSpace($_.VolumeName)) { '(No Label)' } else { $_.VolumeName }
    $null = $dgvDrives.Rows.Add($_.DeviceID, $volumeLabel, $driveType, "$total GB", "$free GB", "$usedPct%")
}
$grpDrives.Controls.Add($dgvDrives)

# === QUICK ACCESS SECTION ===
$grpQuickAccess = New-Object System.Windows.Forms.GroupBox
$grpQuickAccess.Text = 'Quick Access'
$grpQuickAccess.Location = New-Object System.Drawing.Point(470, 320)
$grpQuickAccess.Size = New-Object System.Drawing.Size(670, 380)

$script:btnWidth = 125
$script:btnHeight = 32
$script:btnSpacingX = 132
$script:btnSpacingY = 38
$script:startX = 10
$script:startY = 20
$script:CustomButtons = @()

# Define default shortcuts
$defaultShortcuts = @(
    @{Name='Control Panel'; Cmd='control'; Check=$false; Special=$false},
    @{Name='Task Manager'; Cmd='taskmgr'; Check=$false; Special=$false},
    @{Name='Device Manager'; Cmd='devmgmt.msc'; Check=$false; Special=$false},
    @{Name='Disk Manager'; Cmd='diskmgmt.msc'; Check=$false; Special=$false},
    @{Name='Computer Mgmt'; Cmd='compmgmt.msc'; Check=$false; Special=$false},
    @{Name='Services'; Cmd='services.msc'; Check=$false; Special=$false},
    @{Name='Event Viewer'; Cmd='eventvwr.msc'; Check=$false; Special=$false},
    @{Name='Devices & Printers'; Cmd='DEVICES_PRINTERS'; Check=$false; Special=$true},
    @{Name='Network Center'; Cmd='NETWORK_CENTER'; Check=$false; Special=$true},
    @{Name='File Explorer'; Cmd='explorer.exe'; Check=$false; Special=$false},
    @{Name='CMD'; Cmd='cmd'; Check=$false; Special=$false},
    @{Name='PowerShell'; Cmd='powershell'; Check=$false; Special=$false},
    @{Name='Startup Folder'; Cmd='STARTUP_FOLDER'; Check=$false; Special=$true},
    @{Name='Temp Folders'; Cmd='TEMP_FOLDERS'; Check=$false; Special=$true},
    @{Name='Installed Apps'; Cmd='INSTALLED_APPS'; Check=$false; Special=$true},
    @{Name='SQL Client Config'; Cmd='cliconfg'; Check=$false; Special=$false},
    @{Name='Power Options'; Cmd='powercfg.cpl'; Check=$false; Special=$false},
    @{Name='Resource Monitor'; Cmd='resmon'; Check=$false; Special=$false},
    @{Name='ODBC Sources'; Cmd='odbcad32.exe'; Check=$false; Special=$false},
    @{Name='Performance Opts'; Cmd='SystemPropertiesPerformance.exe'; Check=$false; Special=$false},
    @{Name='Features'; Cmd='WINDOWS_FEATURES'; Check=$false; Special=$true},
    @{Name='Windows Update'; Cmd='WINDOWS_UPDATE'; Check=$false; Special=$true}
)

$col = 0
$row = 0
foreach ($sc in $defaultShortcuts) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = $sc.Name
    $btn.Size = New-Object System.Drawing.Size($script:btnWidth, $script:btnHeight)
    $btn.Location = New-Object System.Drawing.Point(($script:startX + $col * $script:btnSpacingX), ($script:startY + $row * $script:btnSpacingY))
    $btn.Tag = $sc
    $btn.Add_Click({
        $tag = $this.Tag
        if ($tag.Special) {
            switch ($tag.Cmd) {
                'STARTUP_FOLDER' {
                    $startupPath = [System.IO.Path]::Combine($env:APPDATA, 'Microsoft\Windows\Start Menu\Programs\Startup')
                    if (Test-Path $startupPath) { Start-Process 'explorer.exe' -ArgumentList $startupPath }
                }
                'TEMP_FOLDERS' {
                    if (Test-Path $env:TEMP) { Start-Process 'explorer.exe' -ArgumentList $env:TEMP }
                    if (Test-Path 'C:\Windows\Temp') { Start-Process 'explorer.exe' -ArgumentList 'C:\Windows\Temp' }
                }
                'DEVICES_PRINTERS' {
                    Start-Process 'explorer.exe' -ArgumentList 'shell:::{A8A91A66-3A7D-4424-8D24-04E180695C7A}'
                }
                'NETWORK_CENTER' {
                    Start-Process 'explorer.exe' -ArgumentList 'shell:::{8E908FC9-BECC-40f6-915B-F4CA0E70D03D}'
                }
                'WINDOWS_FEATURES' {
                    Start-Process "$env:SystemRoot\System32\OptionalFeatures.exe"
                }
                'WINDOWS_UPDATE' {
                    Start-Process 'ms-settings:windowsupdate'
                }
                'INSTALLED_APPS' {
                    Start-Process 'ms-settings:appsfeatures'
                }
            }
        }
        elseif ($tag.Check -and -not (Test-Path $tag.Cmd)) {
            [System.Windows.Forms.MessageBox]::Show("$($tag.Name) is not installed at:`n$($tag.Cmd)", 'Not Found', 'OK', 'Warning')
        }
        else {
            try { Start-Process $tag.Cmd } catch { [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error') }
        }
    })
    $grpQuickAccess.Controls.Add($btn)
    $col++
    if ($col -ge 5) { $col = 0; $row++ }
}

# Function to recalculate button positions
function Update-ButtonPositions {
    $totalButtons = $defaultShortcuts.Count + $script:CustomButtons.Count
    $addBtnIndex = $totalButtons
    $removeBtnIndex = $totalButtons + 1

    $addCol = $addBtnIndex % 5
    $addRow = [math]::Floor($addBtnIndex / 5)
    $btnAddShortcut.Location = New-Object System.Drawing.Point(($script:startX + $addCol * $script:btnSpacingX), ($script:startY + $addRow * $script:btnSpacingY))

    $removeCol = $removeBtnIndex % 5
    $removeRow = [math]::Floor($removeBtnIndex / 5)
    $btnRemoveShortcut.Location = New-Object System.Drawing.Point(($script:startX + $removeCol * $script:btnSpacingX), ($script:startY + $removeRow * $script:btnSpacingY))
}

# Load saved custom shortcuts
function Load-CustomShortcuts {
    if ($script:Settings.CustomShortcuts) {
        $index = $defaultShortcuts.Count
        foreach ($sc in $script:Settings.CustomShortcuts) {
            $newBtn = New-Object System.Windows.Forms.Button
            $newBtn.Text = $sc.Name
            $newBtn.Size = New-Object System.Drawing.Size($script:btnWidth, $script:btnHeight)
            $newBtn.Tag = @{Name=$sc.Name; Cmd=$sc.Cmd; Check=$false; Special=$false; IsCustom=$true}
            $newBtn.BackColor = [System.Drawing.Color]::LightBlue

            $btnCol = $index % 5
            $btnRow = [math]::Floor($index / 5)
            $newBtn.Location = New-Object System.Drawing.Point(($script:startX + $btnCol * $script:btnSpacingX), ($script:startY + $btnRow * $script:btnSpacingY))

            $newBtn.Add_Click({
                $t = $this.Tag
                try { Start-Process $t.Cmd } catch { [System.Windows.Forms.MessageBox]::Show("Error opening '$($t.Name)':`n$_", 'Error', 'OK', 'Error') }
            })

            $grpQuickAccess.Controls.Add($newBtn)
            $script:CustomButtons += $newBtn
            $index++
        }
    }
}

# Add button position
$addBtnCol = $col
$addBtnRow = $row

$btnAddShortcut = New-Object System.Windows.Forms.Button
$btnAddShortcut.Text = '+ Add Shortcut'
$btnAddShortcut.Size = New-Object System.Drawing.Size($script:btnWidth, $script:btnHeight)
$btnAddShortcut.Location = New-Object System.Drawing.Point(($script:startX + $addBtnCol * $script:btnSpacingX), ($script:startY + $addBtnRow * $script:btnSpacingY))
$btnAddShortcut.BackColor = [System.Drawing.Color]::LightGreen
$btnAddShortcut.Add_Click({
    $addForm = New-Object System.Windows.Forms.Form
    $addForm.Text = 'Add New Shortcut'
    $addForm.Size = New-Object System.Drawing.Size(480, 200)
    $addForm.StartPosition = 'CenterParent'
    $addForm.FormBorderStyle = 'FixedDialog'
    $addForm.MaximizeBox = $false
    $addForm.MinimizeBox = $false

    $lblName = New-Object System.Windows.Forms.Label
    $lblName.Text = 'Shortcut Name:'
    $lblName.Location = New-Object System.Drawing.Point(20, 20)
    $lblName.Size = New-Object System.Drawing.Size(100, 20)
    $addForm.Controls.Add($lblName)

    $txtName = New-Object System.Windows.Forms.TextBox
    $txtName.Location = New-Object System.Drawing.Point(130, 18)
    $txtName.Size = New-Object System.Drawing.Size(280, 20)
    $addForm.Controls.Add($txtName)

    $lblPath = New-Object System.Windows.Forms.Label
    $lblPath.Text = 'Path/Command:'
    $lblPath.Location = New-Object System.Drawing.Point(20, 55)
    $lblPath.Size = New-Object System.Drawing.Size(100, 20)
    $addForm.Controls.Add($lblPath)

    $txtPath = New-Object System.Windows.Forms.TextBox
    $txtPath.Location = New-Object System.Drawing.Point(130, 53)
    $txtPath.Size = New-Object System.Drawing.Size(200, 20)
    $addForm.Controls.Add($txtPath)

    $btnBrowseFile = New-Object System.Windows.Forms.Button
    $btnBrowseFile.Text = 'File...'
    $btnBrowseFile.Location = New-Object System.Drawing.Point(340, 51)
    $btnBrowseFile.Size = New-Object System.Drawing.Size(50, 25)
    $btnBrowseFile.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Title = 'Select Application'
        $ofd.Filter = 'Executables (*.exe)|*.exe|All Files (*.*)|*.*'
        $ofd.InitialDirectory = 'C:\Program Files'
        if ($ofd.ShowDialog() -eq 'OK') { $txtPath.Text = $ofd.FileName }
    })
    $addForm.Controls.Add($btnBrowseFile)

    $btnBrowseFolder = New-Object System.Windows.Forms.Button
    $btnBrowseFolder.Text = 'Folder...'
    $btnBrowseFolder.Location = New-Object System.Drawing.Point(395, 51)
    $btnBrowseFolder.Size = New-Object System.Drawing.Size(55, 25)
    $btnBrowseFolder.Add_Click({
        $fbd = New-Object System.Windows.Forms.FolderBrowserDialog
        $fbd.Description = 'Select Folder'
        $fbd.RootFolder = 'MyComputer'
        if ($fbd.ShowDialog() -eq 'OK') { $txtPath.Text = $fbd.SelectedPath }
    })
    $addForm.Controls.Add($btnBrowseFolder)

    $btnCreate = New-Object System.Windows.Forms.Button
    $btnCreate.Text = 'Create'
    $btnCreate.Location = New-Object System.Drawing.Point(130, 100)
    $btnCreate.Size = New-Object System.Drawing.Size(100, 35)
    $btnCreate.DialogResult = 'OK'
    $addForm.Controls.Add($btnCreate)

    $btnCancelAdd = New-Object System.Windows.Forms.Button
    $btnCancelAdd.Text = 'Cancel'
    $btnCancelAdd.Location = New-Object System.Drawing.Point(240, 100)
    $btnCancelAdd.Size = New-Object System.Drawing.Size(80, 35)
    $btnCancelAdd.DialogResult = 'Cancel'
    $addForm.Controls.Add($btnCancelAdd)

    $addForm.AcceptButton = $btnCreate
    $addForm.CancelButton = $btnCancelAdd

    if ($addForm.ShowDialog() -eq 'OK') {
        $shortcutName = $txtName.Text.Trim()
        $shortcutPath = $txtPath.Text.Trim()

        if ([string]::IsNullOrWhiteSpace($shortcutName) -or [string]::IsNullOrWhiteSpace($shortcutPath)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter both name and path.', 'Required', 'OK', 'Warning')
            return
        }

        $newBtn = New-Object System.Windows.Forms.Button
        $newBtn.Text = $shortcutName
        $newBtn.Size = New-Object System.Drawing.Size($script:btnWidth, $script:btnHeight)
        $newBtn.Tag = @{Name=$shortcutName; Cmd=$shortcutPath; Check=$false; Special=$false; IsCustom=$true}
        $newBtn.BackColor = [System.Drawing.Color]::LightBlue

        $index = $defaultShortcuts.Count + $script:CustomButtons.Count
        $btnCol = $index % 5
        $btnRow = [math]::Floor($index / 5)
        $newBtn.Location = New-Object System.Drawing.Point(($script:startX + $btnCol * $script:btnSpacingX), ($script:startY + $btnRow * $script:btnSpacingY))

        $newBtn.Add_Click({
            $t = $this.Tag
            try { Start-Process $t.Cmd } catch { [System.Windows.Forms.MessageBox]::Show("Error opening '$($t.Name)':`n$_", 'Error', 'OK', 'Error') }
        })

        $grpQuickAccess.Controls.Add($newBtn)
        $script:CustomButtons += $newBtn

        # Save to settings
        if (-not $script:Settings.CustomShortcuts) { $script:Settings.CustomShortcuts = @() }
        $script:Settings.CustomShortcuts += @{Name=$shortcutName; Cmd=$shortcutPath}
        Save-Settings $script:Settings

        Update-ButtonPositions
        [System.Windows.Forms.MessageBox]::Show("Shortcut '$shortcutName' created and saved!", 'Success', 'OK', 'Information')
    }
})
$grpQuickAccess.Controls.Add($btnAddShortcut)

$addBtnCol++
if ($addBtnCol -ge 5) { $addBtnCol = 0; $addBtnRow++ }

$btnRemoveShortcut = New-Object System.Windows.Forms.Button
$btnRemoveShortcut.Text = '- Remove Shortcut'
$btnRemoveShortcut.Size = New-Object System.Drawing.Size($script:btnWidth, $script:btnHeight)
$btnRemoveShortcut.Location = New-Object System.Drawing.Point(($script:startX + $addBtnCol * $script:btnSpacingX), ($script:startY + $addBtnRow * $script:btnSpacingY))
$btnRemoveShortcut.BackColor = [System.Drawing.Color]::LightCoral
$btnRemoveShortcut.Font = New-Object System.Drawing.Font('Segoe UI', 8)
$btnRemoveShortcut.Add_Click({
    if ($script:CustomButtons.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('No custom shortcuts to remove.', 'Info', 'OK', 'Information')
        return
    }

    $removeForm = New-Object System.Windows.Forms.Form
    $removeForm.Text = 'Remove Shortcut'
    $removeForm.Size = New-Object System.Drawing.Size(350, 180)
    $removeForm.StartPosition = 'CenterParent'
    $removeForm.FormBorderStyle = 'FixedDialog'
    $removeForm.MaximizeBox = $false
    $removeForm.MinimizeBox = $false

    $lblSelect = New-Object System.Windows.Forms.Label
    $lblSelect.Text = 'Select shortcut to remove:'
    $lblSelect.Location = New-Object System.Drawing.Point(20, 20)
    $lblSelect.Size = New-Object System.Drawing.Size(200, 20)
    $removeForm.Controls.Add($lblSelect)

    $cmbShortcuts = New-Object System.Windows.Forms.ComboBox
    $cmbShortcuts.Location = New-Object System.Drawing.Point(20, 45)
    $cmbShortcuts.Size = New-Object System.Drawing.Size(290, 25)
    $cmbShortcuts.DropDownStyle = 'DropDownList'
    foreach ($btn in $script:CustomButtons) {
        $null = $cmbShortcuts.Items.Add($btn.Text)
    }
    if ($cmbShortcuts.Items.Count -gt 0) { $cmbShortcuts.SelectedIndex = 0 }
    $removeForm.Controls.Add($cmbShortcuts)

    $btnDoRemove = New-Object System.Windows.Forms.Button
    $btnDoRemove.Text = 'Remove'
    $btnDoRemove.Location = New-Object System.Drawing.Point(80, 90)
    $btnDoRemove.Size = New-Object System.Drawing.Size(80, 35)
    $btnDoRemove.DialogResult = 'OK'
    $removeForm.Controls.Add($btnDoRemove)

    $btnCancelRemove = New-Object System.Windows.Forms.Button
    $btnCancelRemove.Text = 'Cancel'
    $btnCancelRemove.Location = New-Object System.Drawing.Point(170, 90)
    $btnCancelRemove.Size = New-Object System.Drawing.Size(80, 35)
    $btnCancelRemove.DialogResult = 'Cancel'
    $removeForm.Controls.Add($btnCancelRemove)

    if ($removeForm.ShowDialog() -eq 'OK' -and $cmbShortcuts.SelectedItem) {
        $selectedName = $cmbShortcuts.SelectedItem
        $btnToRemove = $script:CustomButtons | Where-Object { $_.Text -eq $selectedName } | Select-Object -First 1

        if ($btnToRemove) {
            $grpQuickAccess.Controls.Remove($btnToRemove)
            $script:CustomButtons = @($script:CustomButtons | Where-Object { $_ -ne $btnToRemove })

            # Remove from settings
            $script:Settings.CustomShortcuts = @($script:Settings.CustomShortcuts | Where-Object { $_.Name -ne $selectedName })
            Save-Settings $script:Settings

            # Reposition remaining custom buttons
            $index = $defaultShortcuts.Count
            foreach ($btn in $script:CustomButtons) {
                $btnCol = $index % 5
                $btnRow = [math]::Floor($index / 5)
                $btn.Location = New-Object System.Drawing.Point(($script:startX + $btnCol * $script:btnSpacingX), ($script:startY + $btnRow * $script:btnSpacingY))
                $index++
            }

            Update-ButtonPositions
            [System.Windows.Forms.MessageBox]::Show("Shortcut '$selectedName' removed.", 'Removed', 'OK', 'Information')
        }
    }
})
$grpQuickAccess.Controls.Add($btnRemoveShortcut)

# Load custom shortcuts from settings
Load-CustomShortcuts
Update-ButtonPositions

# === SCHEDULED TASK SECTION ===
$grpTask = New-Object System.Windows.Forms.GroupBox
$grpTask.Text = 'Scheduled Tasks'
$grpTask.Location = New-Object System.Drawing.Point(10, 465)
$grpTask.Size = New-Object System.Drawing.Size(450, 95)

$btnCreateTask = New-Object System.Windows.Forms.Button
$btnCreateTask.Text = 'Create Scheduled Task'
$btnCreateTask.Location = New-Object System.Drawing.Point(15, 25)
$btnCreateTask.Size = New-Object System.Drawing.Size(180, 40)
$btnCreateTask.BackColor = [System.Drawing.Color]::LightBlue
$btnCreateTask.Add_Click({
    $taskForm = New-Object System.Windows.Forms.Form
    $taskForm.Text = 'Create Scheduled Task'
    $taskForm.Size = New-Object System.Drawing.Size(500, 350)
    $taskForm.StartPosition = 'CenterParent'
    $taskForm.FormBorderStyle = 'FixedDialog'
    $taskForm.MaximizeBox = $false
    $taskForm.MinimizeBox = $false

    # Task Name
    $lblTaskName = New-Object System.Windows.Forms.Label
    $lblTaskName.Text = 'Task Name:'
    $lblTaskName.Location = New-Object System.Drawing.Point(20, 20)
    $lblTaskName.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblTaskName)

    $txtTaskName = New-Object System.Windows.Forms.TextBox
    $txtTaskName.Location = New-Object System.Drawing.Point(130, 18)
    $txtTaskName.Size = New-Object System.Drawing.Size(330, 20)
    $taskForm.Controls.Add($txtTaskName)

    # Script Path
    $lblScriptPath = New-Object System.Windows.Forms.Label
    $lblScriptPath.Text = 'Script Path:'
    $lblScriptPath.Location = New-Object System.Drawing.Point(20, 55)
    $lblScriptPath.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblScriptPath)

    $txtScriptPath = New-Object System.Windows.Forms.TextBox
    $txtScriptPath.Location = New-Object System.Drawing.Point(130, 53)
    $txtScriptPath.Size = New-Object System.Drawing.Size(250, 20)
    $taskForm.Controls.Add($txtScriptPath)

    $btnBrowseScript = New-Object System.Windows.Forms.Button
    $btnBrowseScript.Text = 'Browse...'
    $btnBrowseScript.Location = New-Object System.Drawing.Point(390, 51)
    $btnBrowseScript.Size = New-Object System.Drawing.Size(70, 25)
    $btnBrowseScript.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Title = 'Select Script'
        $ofd.Filter = 'Scripts (*.ps1;*.bat;*.cmd;*.exe)|*.ps1;*.bat;*.cmd;*.exe|All Files (*.*)|*.*'
        if ($ofd.ShowDialog() -eq 'OK') { $txtScriptPath.Text = $ofd.FileName }
    })
    $taskForm.Controls.Add($btnBrowseScript)

    # Date
    $lblDate = New-Object System.Windows.Forms.Label
    $lblDate.Text = 'Start Date:'
    $lblDate.Location = New-Object System.Drawing.Point(20, 95)
    $lblDate.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblDate)

    $dtpDate = New-Object System.Windows.Forms.DateTimePicker
    $dtpDate.Location = New-Object System.Drawing.Point(130, 93)
    $dtpDate.Size = New-Object System.Drawing.Size(200, 20)
    $dtpDate.Format = 'Short'
    $taskForm.Controls.Add($dtpDate)

    # Time
    $lblTime = New-Object System.Windows.Forms.Label
    $lblTime.Text = 'Start Time:'
    $lblTime.Location = New-Object System.Drawing.Point(20, 130)
    $lblTime.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblTime)

    $dtpTime = New-Object System.Windows.Forms.DateTimePicker
    $dtpTime.Location = New-Object System.Drawing.Point(130, 128)
    $dtpTime.Size = New-Object System.Drawing.Size(120, 20)
    $dtpTime.Format = 'Time'
    $dtpTime.ShowUpDown = $true
    $taskForm.Controls.Add($dtpTime)

    # Recurrence
    $lblRecur = New-Object System.Windows.Forms.Label
    $lblRecur.Text = 'Recurrence:'
    $lblRecur.Location = New-Object System.Drawing.Point(20, 165)
    $lblRecur.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblRecur)

    $cmbRecur = New-Object System.Windows.Forms.ComboBox
    $cmbRecur.Location = New-Object System.Drawing.Point(130, 163)
    $cmbRecur.Size = New-Object System.Drawing.Size(150, 25)
    $cmbRecur.DropDownStyle = 'DropDownList'
    $null = $cmbRecur.Items.AddRange(@('Once', 'Daily', 'Weekly', 'Monthly'))
    $cmbRecur.SelectedIndex = 0
    $taskForm.Controls.Add($cmbRecur)

    # Description
    $lblDesc = New-Object System.Windows.Forms.Label
    $lblDesc.Text = 'Description:'
    $lblDesc.Location = New-Object System.Drawing.Point(20, 200)
    $lblDesc.Size = New-Object System.Drawing.Size(100, 20)
    $taskForm.Controls.Add($lblDesc)

    $txtDesc = New-Object System.Windows.Forms.TextBox
    $txtDesc.Location = New-Object System.Drawing.Point(130, 198)
    $txtDesc.Size = New-Object System.Drawing.Size(330, 20)
    $taskForm.Controls.Add($txtDesc)

    # Create Button
    $btnCreateTaskOK = New-Object System.Windows.Forms.Button
    $btnCreateTaskOK.Text = 'Create Task'
    $btnCreateTaskOK.Location = New-Object System.Drawing.Point(130, 250)
    $btnCreateTaskOK.Size = New-Object System.Drawing.Size(120, 40)
    $btnCreateTaskOK.BackColor = [System.Drawing.Color]::LightGreen
    $taskForm.Controls.Add($btnCreateTaskOK)

    $btnCancelTask = New-Object System.Windows.Forms.Button
    $btnCancelTask.Text = 'Cancel'
    $btnCancelTask.Location = New-Object System.Drawing.Point(260, 250)
    $btnCancelTask.Size = New-Object System.Drawing.Size(100, 40)
    $btnCancelTask.DialogResult = 'Cancel'
    $taskForm.Controls.Add($btnCancelTask)

    $btnCreateTaskOK.Add_Click({
        $taskName = $txtTaskName.Text.Trim()
        $scriptPath = $txtScriptPath.Text.Trim()

        if ([string]::IsNullOrWhiteSpace($taskName)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a task name.', 'Required', 'OK', 'Warning')
            return
        }
        if ([string]::IsNullOrWhiteSpace($scriptPath) -or -not (Test-Path $scriptPath)) {
            [System.Windows.Forms.MessageBox]::Show('Please select a valid script path.', 'Required', 'OK', 'Warning')
            return
        }

        $startDate = $dtpDate.Value.Date
        $startTime = $dtpTime.Value.TimeOfDay
        $startDateTime = $startDate.Add($startTime)
        $recurrence = $cmbRecur.SelectedItem
        $description = $txtDesc.Text

        try {
            # Determine the program and arguments based on file type
            $extension = [System.IO.Path]::GetExtension($scriptPath).ToLower()
            if ($extension -eq '.ps1') {
                $program = 'powershell.exe'
                $arguments = "-ExecutionPolicy Bypass -File `"$scriptPath`""
            } else {
                $program = $scriptPath
                $arguments = ''
            }

            # Build schtasks command
            $scheduleType = switch ($recurrence) {
                'Once' { 'ONCE' }
                'Daily' { 'DAILY' }
                'Weekly' { 'WEEKLY' }
                'Monthly' { 'MONTHLY' }
            }

            $timeStr = $startDateTime.ToString('HH:mm')
            $dateStr = $startDateTime.ToString('MM/dd/yyyy')

            $cmd = "schtasks /Create /TN `"$taskName`" /TR `"$program $arguments`" /SC $scheduleType /ST $timeStr /SD $dateStr /F"

            if (-not [string]::IsNullOrWhiteSpace($description)) {
                # Note: schtasks doesn't directly support description, we use /RU for current user
            }

            $result = cmd /c $cmd 2>&1
            if ($LASTEXITCODE -eq 0) {
                [System.Windows.Forms.MessageBox]::Show("Task '$taskName' created successfully!`n`nScheduled for: $startDateTime`nRecurrence: $recurrence", 'Success', 'OK', 'Information')
                $taskForm.DialogResult = 'OK'
                $taskForm.Close()
            } else {
                [System.Windows.Forms.MessageBox]::Show("Error creating task:`n$result", 'Error', 'OK', 'Error')
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $taskForm.ShowDialog()
})
$grpTask.Controls.Add($btnCreateTask)

$btnOpenTaskScheduler = New-Object System.Windows.Forms.Button
$btnOpenTaskScheduler.Text = 'Open Task Scheduler'
$btnOpenTaskScheduler.Location = New-Object System.Drawing.Point(210, 25)
$btnOpenTaskScheduler.Size = New-Object System.Drawing.Size(150, 40)
$btnOpenTaskScheduler.Add_Click({
    Start-Process 'taskschd.msc'
})
$grpTask.Controls.Add($btnOpenTaskScheduler)

# App Password GroupBox
$grpAppPassword = New-Object System.Windows.Forms.GroupBox
$grpAppPassword.Text = 'App Protection'
$grpAppPassword.Location = New-Object System.Drawing.Point(10, 565)
$grpAppPassword.Size = New-Object System.Drawing.Size(450, 70)

$btnSetPassword = New-Object System.Windows.Forms.Button
$btnSetPassword.Text = 'Set Password'
$btnSetPassword.Location = New-Object System.Drawing.Point(15, 25)
$btnSetPassword.Size = New-Object System.Drawing.Size(180, 30)
$btnSetPassword.BackColor = [System.Drawing.Color]::LightBlue
$btnSetPassword.Add_Click({
    $passForm = New-Object System.Windows.Forms.Form
    $passForm.Text = 'Set App Password'
    $passForm.Size = New-Object System.Drawing.Size(380, 220)
    $passForm.StartPosition = 'CenterParent'
    $passForm.FormBorderStyle = 'FixedDialog'
    $passForm.MaximizeBox = $false
    $passForm.MinimizeBox = $false

    $lblNewPass = New-Object System.Windows.Forms.Label
    $lblNewPass.Text = 'New Password:'
    $lblNewPass.Location = New-Object System.Drawing.Point(20, 20)
    $lblNewPass.Size = New-Object System.Drawing.Size(320, 20)
    $passForm.Controls.Add($lblNewPass)

    $txtNewPass = New-Object System.Windows.Forms.TextBox
    $txtNewPass.Location = New-Object System.Drawing.Point(20, 42)
    $txtNewPass.Size = New-Object System.Drawing.Size(320, 20)
    $txtNewPass.UseSystemPasswordChar = $true
    $passForm.Controls.Add($txtNewPass)

    $lblConfirm = New-Object System.Windows.Forms.Label
    $lblConfirm.Text = 'Confirm Password:'
    $lblConfirm.Location = New-Object System.Drawing.Point(20, 72)
    $lblConfirm.Size = New-Object System.Drawing.Size(320, 20)
    $passForm.Controls.Add($lblConfirm)

    $txtConfirm = New-Object System.Windows.Forms.TextBox
    $txtConfirm.Location = New-Object System.Drawing.Point(20, 94)
    $txtConfirm.Size = New-Object System.Drawing.Size(320, 20)
    $txtConfirm.UseSystemPasswordChar = $true
    $passForm.Controls.Add($txtConfirm)

    $btnSavePass = New-Object System.Windows.Forms.Button
    $btnSavePass.Text = 'Save'
    $btnSavePass.Size = New-Object System.Drawing.Size(100, 30)
    $btnSavePass.Location = New-Object System.Drawing.Point(80, 135)
    $btnSavePass.BackColor = [System.Drawing.Color]::LightGreen
    $passForm.Controls.Add($btnSavePass)
    $passForm.AcceptButton = $btnSavePass

    $btnCancelPass = New-Object System.Windows.Forms.Button
    $btnCancelPass.Text = 'Cancel'
    $btnCancelPass.Size = New-Object System.Drawing.Size(100, 30)
    $btnCancelPass.Location = New-Object System.Drawing.Point(195, 135)
    $btnCancelPass.DialogResult = 'Cancel'
    $passForm.Controls.Add($btnCancelPass)

    $btnSavePass.Add_Click({
        if ([string]::IsNullOrWhiteSpace($txtNewPass.Text)) {
            [System.Windows.Forms.MessageBox]::Show('Password cannot be empty.', 'Error', 'OK', 'Warning')
            return
        }
        if ($txtNewPass.Text -ne $txtConfirm.Text) {
            [System.Windows.Forms.MessageBox]::Show('Passwords do not match.', 'Error', 'OK', 'Warning')
            return
        }
        $hashBytes = [System.Security.Cryptography.SHA256]::Create().ComputeHash(
            [System.Text.Encoding]::UTF8.GetBytes($txtNewPass.Text)
        )
        $hashString = [BitConverter]::ToString($hashBytes) -replace '-', ''
        $script:Settings | Add-Member -NotePropertyName 'AppPasswordHash' -NotePropertyValue $hashString -Force
        Save-Settings $script:Settings
        [System.Windows.Forms.MessageBox]::Show('Password has been set. It will be required next time you open the app.', 'Password Set', 'OK', 'Information')
        $passForm.Close()
    })

    $passForm.ShowDialog() | Out-Null
    $passForm.Dispose()
})
$grpAppPassword.Controls.Add($btnSetPassword)

$btnRemovePassword = New-Object System.Windows.Forms.Button
$btnRemovePassword.Text = 'Remove Password'
$btnRemovePassword.Location = New-Object System.Drawing.Point(210, 25)
$btnRemovePassword.Size = New-Object System.Drawing.Size(180, 30)
$btnRemovePassword.BackColor = [System.Drawing.Color]::LightCoral
$btnRemovePassword.Add_Click({
    $hasPassword = $false
    try { $hasPassword = -not [string]::IsNullOrWhiteSpace($script:Settings.AppPasswordHash) } catch {}
    if (-not $hasPassword) {
        [System.Windows.Forms.MessageBox]::Show('No password is currently set.', 'Info', 'OK', 'Information')
        return
    }
    if ([System.Windows.Forms.MessageBox]::Show('Remove the app password?', 'Confirm', 'YesNo', 'Question') -eq 'Yes') {
        $script:Settings | Add-Member -NotePropertyName 'AppPasswordHash' -NotePropertyValue '' -Force
        Save-Settings $script:Settings
        [System.Windows.Forms.MessageBox]::Show('Password has been removed.', 'Done', 'OK', 'Information')
    }
})
$grpAppPassword.Controls.Add($btnRemovePassword)

$tabSystemInfo.Controls.AddRange(@($grpGeneral, $grpCPU, $grpGPU, $grpMotherboard, $grpUsers, $grpRAM, $grpDrives, $grpQuickAccess, $grpTask, $grpAppPassword))

Update-Splash 'Loading Network Tools...' 25

# ============== TAB 2: NETWORK TOOLS ==============
$tabNetwork = New-Object System.Windows.Forms.TabPage
$tabNetwork.Text = 'Network Tools'

# Network Info GroupBox
$grpNetInfo = New-Object System.Windows.Forms.GroupBox
$grpNetInfo.Text = 'Network Information'
$grpNetInfo.Location = New-Object System.Drawing.Point(10, 10)
$grpNetInfo.Size = New-Object System.Drawing.Size(560, 175)

# Adapter selector
$lblAdapter = New-Object System.Windows.Forms.Label
$lblAdapter.Text = 'Adapter:'
$lblAdapter.Location = New-Object System.Drawing.Point(10, 22)
$lblAdapter.Size = New-Object System.Drawing.Size(60, 20)
$lblAdapter.AutoSize = $false
$grpNetInfo.Controls.Add($lblAdapter)

$cmbAdapter = New-Object System.Windows.Forms.ComboBox
$cmbAdapter.Location = New-Object System.Drawing.Point(70, 20)
$cmbAdapter.Size = New-Object System.Drawing.Size(300, 25)
$cmbAdapter.DropDownStyle = 'DropDownList'
$grpNetInfo.Controls.Add($cmbAdapter)

# Get all network adapters (including disabled)
$script:AllNetAdapters = @()
$script:AdapterConfigMap = @{}
$script:RefreshAdapterList = {
    $prevSelected = $cmbAdapter.SelectedItem
    $cmbAdapter.Items.Clear()
    $script:AllNetAdapters = @()
    $script:AdapterConfigMap = @{}
    try {
        $allNA = Get-NetAdapter -ErrorAction Stop
        foreach ($na in $allNA) {
            $script:AllNetAdapters += $na
            $script:AdapterConfigMap[$na.InterfaceDescription] = $na
            $null = $cmbAdapter.Items.Add($na.InterfaceDescription)
        }
    } catch {
        try {
            $configs = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction Stop | Where-Object { $_.Description }
            foreach ($config in $configs) {
                $script:AllNetAdapters += $config
                $script:AdapterConfigMap[$config.Description] = $config
                $null = $cmbAdapter.Items.Add($config.Description)
            }
        } catch { }
    }
    if ($prevSelected -and $cmbAdapter.Items.Contains($prevSelected)) {
        $cmbAdapter.SelectedItem = $prevSelected
    } elseif ($cmbAdapter.Items.Count -gt 0) {
        $cmbAdapter.SelectedIndex = 0
    }
}
& $script:RefreshAdapterList

$lblNetInfo = New-Object System.Windows.Forms.Label
$lblNetInfo.Location = New-Object System.Drawing.Point(10, 48)
$lblNetInfo.Size = New-Object System.Drawing.Size(370, 120)
$lblNetInfo.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpNetInfo.Controls.Add($lblNetInfo)

$script:UpdateNetworkInfo = {
    $ipv4 = 'N/A'
    $subnetMask = 'N/A'
    $gateway = 'N/A'
    $dnsServers = 'N/A'
    $macAddress = 'N/A'
    $networkType = 'N/A'
    $dhcpEnabled = 'N/A'
    $adapterStatus = 'Unknown'

    if ($cmbAdapter.SelectedItem) {
        $na = $script:AdapterConfigMap[$cmbAdapter.SelectedItem]

        if ($na) {
            # Status from Get-NetAdapter object
            if ($na.Status) {
                $adapterStatus = $na.Status
            } elseif ($na.NetEnabled -eq $true) {
                $adapterStatus = 'Up'
            } elseif ($na.NetEnabled -eq $false) {
                $adapterStatus = 'Disabled'
            }

            # MAC address
            if ($na.MacAddress) {
                $macAddress = $na.MacAddress
            } elseif ($na.MACAddress) {
                $macAddress = $na.MACAddress
            }

            # Determine network type
            $adapterDesc = if ($na.InterfaceDescription) { $na.InterfaceDescription } else { $na.Description }
            if ($adapterDesc -like '*Wireless*' -or $adapterDesc -like '*Wi-Fi*' -or $adapterDesc -like '*WiFi*' -or $adapterDesc -like '*802.11*' -or $adapterDesc -like '*WLAN*') {
                $networkType = 'Wireless'
            } else {
                $networkType = 'Ethernet'
            }

            # Get IP config from CIM if adapter is up
            $ifIndex = if ($na.ifIndex) { $na.ifIndex } elseif ($na.InterfaceIndex) { $na.InterfaceIndex } else { $null }
            if ($ifIndex -and $adapterStatus -ne 'Disabled') {
                try {
                    $config = Get-CimInstance Win32_NetworkAdapterConfiguration -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceIndex -eq $ifIndex } | Select-Object -First 1
                    if ($config) {
                        if ($config.IPAddress) {
                            $ipv4 = ($config.IPAddress | Where-Object { $_ -match '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$' }) | Select-Object -First 1
                        }
                        if (-not $ipv4) { $ipv4 = 'N/A' }
                        if ($config.IPSubnet) { $subnetMask = $config.IPSubnet | Select-Object -First 1 }
                        if (-not $subnetMask) { $subnetMask = 'N/A' }
                        if ($config.DefaultIPGateway) { $gateway = $config.DefaultIPGateway | Select-Object -First 1 }
                        if (-not $gateway) { $gateway = 'N/A' }
                        if ($config.DNSServerSearchOrder) { $dnsServers = ($config.DNSServerSearchOrder -join ', ') }
                        if ([string]::IsNullOrWhiteSpace($dnsServers)) { $dnsServers = 'N/A' }
                        $dhcpEnabled = if ($config.DHCPEnabled) { 'Yes' } else { 'No' }
                    }
                } catch { }
            }
        }
    }

    $lblNetInfo.Text = @"
IPv4: $ipv4  Subnet: $subnetMask
Gateway: $gateway  DHCP: $dhcpEnabled
DNS: $dnsServers
MAC: $macAddress
Type: $networkType  Status: $adapterStatus
"@
}

& $script:UpdateNetworkInfo
$cmbAdapter.Add_SelectedIndexChanged({ & $script:UpdateNetworkInfo })

$btnRefreshNet = New-Object System.Windows.Forms.Button
$btnRefreshNet.Text = 'Refresh'
$btnRefreshNet.Location = New-Object System.Drawing.Point(380, 20)
$btnRefreshNet.Size = New-Object System.Drawing.Size(65, 25)
$btnRefreshNet.Add_Click({
    & $script:RefreshAdapterList
    & $script:UpdateNetworkInfo
})
$grpNetInfo.Controls.Add($btnRefreshNet)

$btnEditNetConfig = New-Object System.Windows.Forms.Button
$btnEditNetConfig.Text = 'Edit Config'
$btnEditNetConfig.Location = New-Object System.Drawing.Point(450, 20)
$btnEditNetConfig.Size = New-Object System.Drawing.Size(90, 25)
$btnEditNetConfig.BackColor = [System.Drawing.Color]::LightBlue
$btnEditNetConfig.Add_Click({
    if (-not $cmbAdapter.SelectedItem) {
        [System.Windows.Forms.MessageBox]::Show('Please select a network adapter.', 'No Adapter', 'OK', 'Warning')
        return
    }

    $selectedAdapter = $script:AdapterConfigMap[$cmbAdapter.SelectedItem]
    if (-not $selectedAdapter) {
        $selectedAdapter = $script:AllAdapters | Where-Object { $_.Description -eq $cmbAdapter.SelectedItem } | Select-Object -First 1
    }

    # Get adapter name for netsh commands
    $adapterName = ''
    try {
        $netAdapter = Get-CimInstance Win32_NetworkAdapter | Where-Object { $_.Index -eq $selectedAdapter.Index }
        if ($netAdapter) { $adapterName = $netAdapter.NetConnectionID }
    } catch { }

    if (-not $adapterName) {
        [System.Windows.Forms.MessageBox]::Show('Could not determine adapter name.', 'Error', 'OK', 'Error')
        return
    }

    # Create config dialog
    $configForm = New-Object System.Windows.Forms.Form
    $configForm.Text = "Network Configuration - $adapterName"
    $configForm.Size = New-Object System.Drawing.Size(450, 380)
    $configForm.StartPosition = 'CenterParent'
    $configForm.FormBorderStyle = 'FixedDialog'
    $configForm.MaximizeBox = $false
    $configForm.MinimizeBox = $false

    # Get current values
    $currentIP = ($selectedAdapter.IPAddress | Where-Object { $_ -match '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$' }) | Select-Object -First 1
    $currentSubnet = $selectedAdapter.IPSubnet | Select-Object -First 1
    $currentGateway = $selectedAdapter.DefaultIPGateway | Select-Object -First 1
    $currentDNS1 = ''
    $currentDNS2 = ''
    if ($selectedAdapter.DNSServerSearchOrder) {
        $currentDNS1 = $selectedAdapter.DNSServerSearchOrder | Select-Object -First 1
        $currentDNS2 = $selectedAdapter.DNSServerSearchOrder | Select-Object -Skip 1 -First 1
    }
    $isDHCP = $selectedAdapter.DHCPEnabled

    # DHCP Radio buttons
    $rbDHCP = New-Object System.Windows.Forms.RadioButton
    $rbDHCP.Text = 'Obtain IP address automatically (DHCP)'
    $rbDHCP.Location = New-Object System.Drawing.Point(20, 20)
    $rbDHCP.Size = New-Object System.Drawing.Size(300, 25)
    $rbDHCP.Checked = $isDHCP

    $rbStatic = New-Object System.Windows.Forms.RadioButton
    $rbStatic.Text = 'Use the following IP address:'
    $rbStatic.Location = New-Object System.Drawing.Point(20, 50)
    $rbStatic.Size = New-Object System.Drawing.Size(300, 25)
    $rbStatic.Checked = -not $isDHCP

    # IP Address
    $lblIP = New-Object System.Windows.Forms.Label
    $lblIP.Text = 'IP Address:'
    $lblIP.Location = New-Object System.Drawing.Point(40, 85)
    $lblIP.Size = New-Object System.Drawing.Size(100, 20)

    $txtIP = New-Object System.Windows.Forms.TextBox
    $txtIP.Location = New-Object System.Drawing.Point(150, 83)
    $txtIP.Size = New-Object System.Drawing.Size(150, 23)
    $txtIP.Text = $currentIP
    $txtIP.Enabled = -not $isDHCP

    # Subnet Mask
    $lblSubnet = New-Object System.Windows.Forms.Label
    $lblSubnet.Text = 'Subnet Mask:'
    $lblSubnet.Location = New-Object System.Drawing.Point(40, 115)
    $lblSubnet.Size = New-Object System.Drawing.Size(100, 20)

    $txtSubnet = New-Object System.Windows.Forms.TextBox
    $txtSubnet.Location = New-Object System.Drawing.Point(150, 113)
    $txtSubnet.Size = New-Object System.Drawing.Size(150, 23)
    $txtSubnet.Text = $currentSubnet
    $txtSubnet.Enabled = -not $isDHCP

    # Gateway
    $lblGateway = New-Object System.Windows.Forms.Label
    $lblGateway.Text = 'Default Gateway:'
    $lblGateway.Location = New-Object System.Drawing.Point(40, 145)
    $lblGateway.Size = New-Object System.Drawing.Size(100, 20)

    $txtGateway = New-Object System.Windows.Forms.TextBox
    $txtGateway.Location = New-Object System.Drawing.Point(150, 143)
    $txtGateway.Size = New-Object System.Drawing.Size(150, 23)
    $txtGateway.Text = $currentGateway
    $txtGateway.Enabled = -not $isDHCP

    # DNS Section
    $lblDNSSection = New-Object System.Windows.Forms.Label
    $lblDNSSection.Text = 'DNS Servers:'
    $lblDNSSection.Location = New-Object System.Drawing.Point(20, 185)
    $lblDNSSection.Size = New-Object System.Drawing.Size(100, 20)
    $lblDNSSection.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)

    $lblDNS1 = New-Object System.Windows.Forms.Label
    $lblDNS1.Text = 'Preferred DNS:'
    $lblDNS1.Location = New-Object System.Drawing.Point(40, 215)
    $lblDNS1.Size = New-Object System.Drawing.Size(100, 20)

    $txtDNS1 = New-Object System.Windows.Forms.TextBox
    $txtDNS1.Location = New-Object System.Drawing.Point(150, 213)
    $txtDNS1.Size = New-Object System.Drawing.Size(150, 23)
    $txtDNS1.Text = $currentDNS1

    $lblDNS2 = New-Object System.Windows.Forms.Label
    $lblDNS2.Text = 'Alternate DNS:'
    $lblDNS2.Location = New-Object System.Drawing.Point(40, 245)
    $lblDNS2.Size = New-Object System.Drawing.Size(100, 20)

    $txtDNS2 = New-Object System.Windows.Forms.TextBox
    $txtDNS2.Location = New-Object System.Drawing.Point(150, 243)
    $txtDNS2.Size = New-Object System.Drawing.Size(150, 23)
    $txtDNS2.Text = $currentDNS2

    # Enable/disable fields based on DHCP selection
    $rbDHCP.Add_CheckedChanged({
        $txtIP.Enabled = -not $rbDHCP.Checked
        $txtSubnet.Enabled = -not $rbDHCP.Checked
        $txtGateway.Enabled = -not $rbDHCP.Checked
    })

    # Apply button
    $btnApply = New-Object System.Windows.Forms.Button
    $btnApply.Text = 'Apply'
    $btnApply.Location = New-Object System.Drawing.Point(150, 290)
    $btnApply.Size = New-Object System.Drawing.Size(80, 35)
    $btnApply.BackColor = [System.Drawing.Color]::LightGreen
    $btnApply.Add_Click({
        try {
            if ($rbDHCP.Checked) {
                # Set to DHCP
                $result = netsh interface ip set address name="$adapterName" source=dhcp 2>&1
                $resultDNS = netsh interface ip set dns name="$adapterName" source=dhcp 2>&1
                [System.Windows.Forms.MessageBox]::Show("Adapter '$adapterName' set to DHCP.", 'Success', 'OK', 'Information')
            } else {
                # Validate inputs
                $ipPattern = '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$'
                if ($txtIP.Text -notmatch $ipPattern) {
                    [System.Windows.Forms.MessageBox]::Show('Invalid IP address format.', 'Error', 'OK', 'Error')
                    return
                }
                if ($txtSubnet.Text -notmatch $ipPattern) {
                    [System.Windows.Forms.MessageBox]::Show('Invalid subnet mask format.', 'Error', 'OK', 'Error')
                    return
                }

                # Set static IP
                $cmd = "netsh interface ip set address name=`"$adapterName`" static $($txtIP.Text) $($txtSubnet.Text)"
                if ($txtGateway.Text -match $ipPattern) {
                    $cmd += " $($txtGateway.Text)"
                }
                $result = Invoke-Expression $cmd 2>&1

                # Set DNS
                if ($txtDNS1.Text -match $ipPattern) {
                    netsh interface ip set dns name="$adapterName" static $($txtDNS1.Text) primary 2>&1 | Out-Null
                    if ($txtDNS2.Text -match $ipPattern) {
                        netsh interface ip add dns name="$adapterName" $($txtDNS2.Text) index=2 2>&1 | Out-Null
                    }
                }

                [System.Windows.Forms.MessageBox]::Show("Network configuration applied to '$adapterName'.", 'Success', 'OK', 'Information')
            }

            # Refresh the network info
            Start-Sleep -Milliseconds 500
            & $script:UpdateNetworkInfo

        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error applying configuration: $_", 'Error', 'OK', 'Error')
        }
    })

    # Cancel button
    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Location = New-Object System.Drawing.Point(240, 290)
    $btnCancel.Size = New-Object System.Drawing.Size(80, 35)
    $btnCancel.Add_Click({ $configForm.Close() })

    $configForm.Controls.AddRange(@($rbDHCP, $rbStatic, $lblIP, $txtIP, $lblSubnet, $txtSubnet, $lblGateway, $txtGateway, $lblDNSSection, $lblDNS1, $txtDNS1, $lblDNS2, $txtDNS2, $btnApply, $btnCancel))
    $configForm.ShowDialog()

    # Refresh after dialog closes
    $btnRefreshNet.PerformClick()
})
$grpNetInfo.Controls.Add($btnEditNetConfig)

$btnEnableAdapter = New-Object System.Windows.Forms.Button
$btnEnableAdapter.Text = 'Enable'
$btnEnableAdapter.Location = New-Object System.Drawing.Point(380, 50)
$btnEnableAdapter.Size = New-Object System.Drawing.Size(75, 25)
$btnEnableAdapter.BackColor = [System.Drawing.Color]::LightGreen
$btnEnableAdapter.Add_Click({
    if (-not $cmbAdapter.SelectedItem) {
        [System.Windows.Forms.MessageBox]::Show('Please select a network adapter.', 'No Adapter', 'OK', 'Warning')
        return
    }
    $adapterDesc = $cmbAdapter.SelectedItem
    try {
        $netAdapter = Get-NetAdapter -IncludeHidden -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceDescription -eq $adapterDesc }
        if (-not $netAdapter) { $netAdapter = Get-NetAdapter -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceDescription -eq $adapterDesc } }
        if ($netAdapter) {
            Enable-NetAdapter -Name $netAdapter.Name -Confirm:$false -ErrorAction Stop
            Start-Sleep -Seconds 2
            [System.Windows.Forms.MessageBox]::Show("Adapter '$adapterDesc' enabled.", 'Success', 'OK', 'Information')
            & $script:RefreshAdapterList
            & $script:UpdateNetworkInfo
        } else {
            [System.Windows.Forms.MessageBox]::Show("Could not find adapter.", 'Error', 'OK', 'Error')
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error enabling adapter: $_", 'Error', 'OK', 'Error')
    }
})
$grpNetInfo.Controls.Add($btnEnableAdapter)

$btnDisableAdapter = New-Object System.Windows.Forms.Button
$btnDisableAdapter.Text = 'Disable'
$btnDisableAdapter.Location = New-Object System.Drawing.Point(460, 50)
$btnDisableAdapter.Size = New-Object System.Drawing.Size(85, 25)
$btnDisableAdapter.BackColor = [System.Drawing.Color]::LightCoral
$btnDisableAdapter.Add_Click({
    if (-not $cmbAdapter.SelectedItem) {
        [System.Windows.Forms.MessageBox]::Show('Please select a network adapter.', 'No Adapter', 'OK', 'Warning')
        return
    }
    $adapterDesc = $cmbAdapter.SelectedItem
    if ([System.Windows.Forms.MessageBox]::Show("Disable adapter '$adapterDesc'?`nYou may lose network connectivity.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
    try {
        $netAdapter = Get-NetAdapter -ErrorAction SilentlyContinue | Where-Object { $_.InterfaceDescription -eq $adapterDesc }
        if ($netAdapter) {
            Disable-NetAdapter -Name $netAdapter.Name -Confirm:$false -ErrorAction Stop
            Start-Sleep -Seconds 1
            [System.Windows.Forms.MessageBox]::Show("Adapter '$adapterDesc' disabled.", 'Success', 'OK', 'Information')
            & $script:RefreshAdapterList
            & $script:UpdateNetworkInfo
        } else {
            [System.Windows.Forms.MessageBox]::Show("Could not find adapter.", 'Error', 'OK', 'Error')
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error disabling adapter: $_", 'Error', 'OK', 'Error')
    }
})
$grpNetInfo.Controls.Add($btnDisableAdapter)

# IP Scanner GroupBox
$grpScanner = New-Object System.Windows.Forms.GroupBox
$grpScanner.Text = 'IP Scanner'
$grpScanner.Location = New-Object System.Drawing.Point(10, 190)
$grpScanner.Size = New-Object System.Drawing.Size(560, 505)

$lblStartIP = New-Object System.Windows.Forms.Label
$lblStartIP.Text = 'Start IP:'
$lblStartIP.Location = New-Object System.Drawing.Point(15, 25)
$lblStartIP.Size = New-Object System.Drawing.Size(60, 20)
$grpScanner.Controls.Add($lblStartIP)

$txtStartIP = New-Object System.Windows.Forms.TextBox
$txtStartIP.Location = New-Object System.Drawing.Point(80, 22)
$txtStartIP.Size = New-Object System.Drawing.Size(120, 20)
$localIP = (Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike '*Loopback*' -and $_.IPAddress -notlike '169.*' } | Select-Object -First 1).IPAddress
if ($localIP) {
    $subnet = $localIP -replace '\d+$', ''
    $txtStartIP.Text = $subnet + '1'
} else {
    $txtStartIP.Text = '192.168.1.1'
}
$grpScanner.Controls.Add($txtStartIP)

$lblEndIP = New-Object System.Windows.Forms.Label
$lblEndIP.Text = 'End IP:'
$lblEndIP.Location = New-Object System.Drawing.Point(210, 25)
$lblEndIP.Size = New-Object System.Drawing.Size(50, 20)
$grpScanner.Controls.Add($lblEndIP)

$txtEndIP = New-Object System.Windows.Forms.TextBox
$txtEndIP.Location = New-Object System.Drawing.Point(265, 22)
$txtEndIP.Size = New-Object System.Drawing.Size(120, 20)
if ($localIP) { $txtEndIP.Text = $subnet + '254' } else { $txtEndIP.Text = '192.168.1.254' }
$grpScanner.Controls.Add($txtEndIP)

$btnScan = New-Object System.Windows.Forms.Button
$btnScan.Text = 'Scan'
$btnScan.Location = New-Object System.Drawing.Point(395, 20)
$btnScan.Size = New-Object System.Drawing.Size(70, 25)
$grpScanner.Controls.Add($btnScan)

$btnStopScan = New-Object System.Windows.Forms.Button
$btnStopScan.Text = 'Stop'
$btnStopScan.Location = New-Object System.Drawing.Point(470, 20)
$btnStopScan.Size = New-Object System.Drawing.Size(50, 25)
$btnStopScan.Enabled = $false
$btnStopScan.BackColor = [System.Drawing.Color]::LightCoral
$grpScanner.Controls.Add($btnStopScan)

$lblScanStatus = New-Object System.Windows.Forms.Label
$lblScanStatus.Text = ''
$lblScanStatus.Location = New-Object System.Drawing.Point(15, 50)
$lblScanStatus.Size = New-Object System.Drawing.Size(400, 20)
$grpScanner.Controls.Add($lblScanStatus)

# Favorite buttons
$btnAddFavorite = New-Object System.Windows.Forms.Button
$btnAddFavorite.Text = 'Add Favorite'
$btnAddFavorite.Location = New-Object System.Drawing.Point(420, 48)
$btnAddFavorite.Size = New-Object System.Drawing.Size(100, 23)
$btnAddFavorite.BackColor = [System.Drawing.Color]::LightYellow
$grpScanner.Controls.Add($btnAddFavorite)

$dgvScan = New-Object System.Windows.Forms.DataGridView
$dgvScan.Location = New-Object System.Drawing.Point(10, 75)
$dgvScan.Size = New-Object System.Drawing.Size(540, 375)
$dgvScan.AllowUserToAddRows = $false
$dgvScan.ReadOnly = $true
$dgvScan.SelectionMode = 'FullRowSelect'
$dgvScan.AutoSizeColumnsMode = 'Fill'
$dgvScan.ClipboardCopyMode = 'EnableWithoutHeaderText'
$null = $dgvScan.Columns.Add('Fav', '*')
$null = $dgvScan.Columns.Add('IP', 'IP Address')
$null = $dgvScan.Columns.Add('MAC', 'MAC Address')
$null = $dgvScan.Columns.Add('Hostname', 'Hostname')
$null = $dgvScan.Columns.Add('Status', 'Status')
$null = $dgvScan.Columns.Add('ResponseTime', 'Response Time')
$dgvScan.Columns['Fav'].Width = 25
$dgvScan.Columns['Fav'].AutoSizeMode = 'None'
$dgvScan.Columns['Status'].Width = 55
$dgvScan.Columns['Status'].AutoSizeMode = 'None'
$dgvScan.Columns['ResponseTime'].Width = 75
$dgvScan.Columns['ResponseTime'].AutoSizeMode = 'None'
$grpScanner.Controls.Add($dgvScan)
$dgvScan.Add_CellClick({
    param($sender, $e)
    if ($e.RowIndex -ge 0) {
        if ($e.ColumnIndex -ge 0 -and $sender.Columns[$e.ColumnIndex].Name -eq 'MAC') {
            $mac = $sender.Rows[$e.RowIndex].Cells['MAC'].Value
            if ($mac) {
                [System.Windows.Forms.Clipboard]::SetText($mac)
                $lblScanStatus.Text = "MAC copied: $mac"
            }
        } else {
            $ip = $sender.Rows[$e.RowIndex].Cells['IP'].Value
            if ($ip) { $txtTargetIP.Text = $ip }
        }
    }
})

# Manage Favorites Button
$btnManageFavorites = New-Object System.Windows.Forms.Button
$btnManageFavorites.Text = 'Manage Favorites'
$btnManageFavorites.Location = New-Object System.Drawing.Point(10, 460)
$btnManageFavorites.Size = New-Object System.Drawing.Size(130, 30)
$grpScanner.Controls.Add($btnManageFavorites)

$lblFavInfo = New-Object System.Windows.Forms.Label
$lblFavInfo.Text = '* = Favorites (shown first)'
$lblFavInfo.Location = New-Object System.Drawing.Point(150, 467)
$lblFavInfo.Size = New-Object System.Drawing.Size(200, 20)
$lblFavInfo.ForeColor = [System.Drawing.Color]::Gray
$grpScanner.Controls.Add($lblFavInfo)

$btnExportCSV = New-Object System.Windows.Forms.Button
$btnExportCSV.Text = 'Export CSV'
$btnExportCSV.Location = New-Object System.Drawing.Point(440, 460)
$btnExportCSV.Size = New-Object System.Drawing.Size(100, 30)
$grpScanner.Controls.Add($btnExportCSV)

$btnExportCSV.Add_Click({
    if ($dgvScan.Rows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('No scan results to export.', 'Export', 'OK', 'Warning')
        return
    }
    $saveDialog = New-Object System.Windows.Forms.SaveFileDialog
    $saveDialog.Filter = 'CSV Files (*.csv)|*.csv'
    $saveDialog.DefaultExt = 'csv'
    $saveDialog.FileName = "IPScan_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
    if ($saveDialog.ShowDialog() -eq 'OK') {
        $sb = New-Object System.Text.StringBuilder
        $headers = @()
        for ($c = 1; $c -lt $dgvScan.Columns.Count; $c++) {
            $headers += $dgvScan.Columns[$c].HeaderText
        }
        [void]$sb.AppendLine(($headers -join ','))
        foreach ($row in $dgvScan.Rows) {
            $values = @()
            for ($c = 1; $c -lt $dgvScan.Columns.Count; $c++) {
                $val = $row.Cells[$c].Value
                if ($null -eq $val) { $val = '' }
                $val = $val.ToString().Replace('"', '""')
                $values += "`"$val`""
            }
            [void]$sb.AppendLine(($values -join ','))
        }
        [System.IO.File]::WriteAllText($saveDialog.FileName, $sb.ToString())
        [System.Windows.Forms.MessageBox]::Show("Exported $($dgvScan.Rows.Count) rows to:`n$($saveDialog.FileName)", 'Export Complete', 'OK', 'Information')
    }
})

# Add Favorite handler
$btnAddFavorite.Add_Click({
    if ($dgvScan.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select an IP from the scan results.', 'Required', 'OK', 'Warning')
        return
    }
    $selectedIP = $dgvScan.SelectedRows[0].Cells['IP'].Value
    $selectedHostname = $dgvScan.SelectedRows[0].Cells['Hostname'].Value

    if (-not $script:Settings.FavoriteIPs) { $script:Settings.FavoriteIPs = @() }

    $existingFav = $script:Settings.FavoriteIPs | Where-Object { $_.IP -eq $selectedIP }
    if ($existingFav) {
        [System.Windows.Forms.MessageBox]::Show("$selectedIP is already a favorite.", 'Info', 'OK', 'Information')
        return
    }

    $script:Settings.FavoriteIPs += @{IP=$selectedIP; Hostname=$selectedHostname}
    Save-Settings $script:Settings

    # Update the row to show favorite
    $dgvScan.SelectedRows[0].Cells['Fav'].Value = '*'
    $dgvScan.SelectedRows[0].DefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)

    [System.Windows.Forms.MessageBox]::Show("$selectedIP added to favorites.", 'Success', 'OK', 'Information')
})

# Manage Favorites handler
$btnManageFavorites.Add_Click({
    $favForm = New-Object System.Windows.Forms.Form
    $favForm.Text = 'Manage Favorite IPs'
    $favForm.Size = New-Object System.Drawing.Size(400, 350)
    $favForm.StartPosition = 'CenterParent'
    $favForm.FormBorderStyle = 'FixedDialog'
    $favForm.MaximizeBox = $false
    $favForm.MinimizeBox = $false

    $lstFavorites = New-Object System.Windows.Forms.ListBox
    $lstFavorites.Location = New-Object System.Drawing.Point(20, 20)
    $lstFavorites.Size = New-Object System.Drawing.Size(340, 200)
    if ($script:Settings.FavoriteIPs) {
        foreach ($fav in $script:Settings.FavoriteIPs) {
            $displayText = if ($fav.Hostname) { "$($fav.IP) - $($fav.Hostname)" } else { $fav.IP }
            $null = $lstFavorites.Items.Add($displayText)
        }
    }
    $favForm.Controls.Add($lstFavorites)

    $btnRemoveFav = New-Object System.Windows.Forms.Button
    $btnRemoveFav.Text = 'Remove Selected'
    $btnRemoveFav.Location = New-Object System.Drawing.Point(20, 230)
    $btnRemoveFav.Size = New-Object System.Drawing.Size(120, 35)
    $btnRemoveFav.BackColor = [System.Drawing.Color]::LightCoral
    $btnRemoveFav.Add_Click({
        if ($lstFavorites.SelectedIndex -ge 0) {
            $selectedText = $lstFavorites.SelectedItem
            $selectedIP = ($selectedText -split ' - ')[0]

            $script:Settings.FavoriteIPs = @($script:Settings.FavoriteIPs | Where-Object { $_.IP -ne $selectedIP })
            Save-Settings $script:Settings

            $lstFavorites.Items.RemoveAt($lstFavorites.SelectedIndex)
            [System.Windows.Forms.MessageBox]::Show("$selectedIP removed from favorites.", 'Removed', 'OK', 'Information')
        }
    })
    $favForm.Controls.Add($btnRemoveFav)

    $btnClearAllFav = New-Object System.Windows.Forms.Button
    $btnClearAllFav.Text = 'Clear All'
    $btnClearAllFav.Location = New-Object System.Drawing.Point(150, 230)
    $btnClearAllFav.Size = New-Object System.Drawing.Size(100, 35)
    $btnClearAllFav.Add_Click({
        if ([System.Windows.Forms.MessageBox]::Show('Clear all favorite IPs?', 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
            $script:Settings.FavoriteIPs = @()
            Save-Settings $script:Settings
            $lstFavorites.Items.Clear()
        }
    })
    $favForm.Controls.Add($btnClearAllFav)

    $btnCloseFav = New-Object System.Windows.Forms.Button
    $btnCloseFav.Text = 'Close'
    $btnCloseFav.Location = New-Object System.Drawing.Point(260, 230)
    $btnCloseFav.Size = New-Object System.Drawing.Size(100, 35)
    $btnCloseFav.DialogResult = 'OK'
    $favForm.Controls.Add($btnCloseFav)

    $favForm.ShowDialog()
})

# IP Tools GroupBox
$grpIPTools = New-Object System.Windows.Forms.GroupBox
$grpIPTools.Text = 'Network Commands'
$grpIPTools.Location = New-Object System.Drawing.Point(580, 10)
$grpIPTools.Size = New-Object System.Drawing.Size(560, 170)

$lblTargetIP = New-Object System.Windows.Forms.Label
$lblTargetIP.Text = 'Target IP/Host:'
$lblTargetIP.Location = New-Object System.Drawing.Point(15, 25)
$lblTargetIP.Size = New-Object System.Drawing.Size(90, 20)
$grpIPTools.Controls.Add($lblTargetIP)

$txtTargetIP = New-Object System.Windows.Forms.TextBox
$txtTargetIP.Location = New-Object System.Drawing.Point(110, 22)
$txtTargetIP.Size = New-Object System.Drawing.Size(150, 20)
$grpIPTools.Controls.Add($txtTargetIP)

$btnStopCommand = New-Object System.Windows.Forms.Button
$btnStopCommand.Text = 'Stop All'
$btnStopCommand.Location = New-Object System.Drawing.Point(270, 20)
$btnStopCommand.Size = New-Object System.Drawing.Size(70, 25)
$btnStopCommand.BackColor = [System.Drawing.Color]::LightCoral
$grpIPTools.Controls.Add($btnStopCommand)

# Port Scanner
$grpPortScanner = New-Object System.Windows.Forms.GroupBox
$grpPortScanner.Text = 'TCP/UDP Port Scanner'
$grpPortScanner.Location = New-Object System.Drawing.Point(580, 185)
$grpPortScanner.Size = New-Object System.Drawing.Size(560, 60)

$lblPortHost = New-Object System.Windows.Forms.Label
$lblPortHost.Text = 'Host/IP:'
$lblPortHost.Location = New-Object System.Drawing.Point(15, 25)
$lblPortHost.Size = New-Object System.Drawing.Size(50, 20)
$grpPortScanner.Controls.Add($lblPortHost)

$txtPortHost = New-Object System.Windows.Forms.TextBox
$txtPortHost.Location = New-Object System.Drawing.Point(70, 22)
$txtPortHost.Size = New-Object System.Drawing.Size(120, 20)
$txtPortHost.Text = 'localhost'
$grpPortScanner.Controls.Add($txtPortHost)

$lblPortRange = New-Object System.Windows.Forms.Label
$lblPortRange.Text = 'Ports:'
$lblPortRange.Location = New-Object System.Drawing.Point(195, 25)
$lblPortRange.Size = New-Object System.Drawing.Size(35, 20)
$grpPortScanner.Controls.Add($lblPortRange)

$txtPortRange = New-Object System.Windows.Forms.TextBox
$txtPortRange.Location = New-Object System.Drawing.Point(235, 22)
$txtPortRange.Size = New-Object System.Drawing.Size(90, 20)
$txtPortRange.Text = '1-1024'
$grpPortScanner.Controls.Add($txtPortRange)

$lblProtocol = New-Object System.Windows.Forms.Label
$lblProtocol.Text = 'Protocol:'
$lblProtocol.Location = New-Object System.Drawing.Point(330, 25)
$lblProtocol.Size = New-Object System.Drawing.Size(55, 20)
$grpPortScanner.Controls.Add($lblProtocol)

$cmbProtocol = New-Object System.Windows.Forms.ComboBox
$cmbProtocol.Location = New-Object System.Drawing.Point(390, 22)
$cmbProtocol.Size = New-Object System.Drawing.Size(55, 25)
$cmbProtocol.DropDownStyle = 'DropDownList'
$null = $cmbProtocol.Items.AddRange(@('TCP', 'UDP', 'Both'))
$cmbProtocol.SelectedIndex = 0
$grpPortScanner.Controls.Add($cmbProtocol)

$btnPortScan = New-Object System.Windows.Forms.Button
$btnPortScan.Text = 'Scan'
$btnPortScan.Location = New-Object System.Drawing.Point(450, 20)
$btnPortScan.Size = New-Object System.Drawing.Size(50, 25)
$btnPortScan.BackColor = [System.Drawing.Color]::LightGreen
$grpPortScanner.Controls.Add($btnPortScan)

$btnStopPortScan = New-Object System.Windows.Forms.Button
$btnStopPortScan.Text = 'Stop'
$btnStopPortScan.Location = New-Object System.Drawing.Point(505, 20)
$btnStopPortScan.Size = New-Object System.Drawing.Size(45, 25)
$btnStopPortScan.BackColor = [System.Drawing.Color]::LightCoral
$btnStopPortScan.Enabled = $false
$grpPortScanner.Controls.Add($btnStopPortScan)

$script:CancelPortScan = $false

$btnStopPortScan.Add_Click({
    $script:CancelPortScan = $true
    Write-NetLog "Port scan cancelled by user."
})

$btnPortScan.Add_Click({
    $script:CancelPortScan = $false
    $host_ = $txtPortHost.Text.Trim()
    $portRange = $txtPortRange.Text.Trim()
    $protocol = $cmbProtocol.SelectedItem

    if ([string]::IsNullOrWhiteSpace($host_)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a host or IP address.', 'Required', 'OK', 'Warning')
        return
    }

    # Parse port range
    $ports = @()
    if ($portRange -match '^(\d+)-(\d+)$') {
        $startPort = [int]$Matches[1]
        $endPort = [int]$Matches[2]
        if ($startPort -gt $endPort) { $startPort, $endPort = $endPort, $startPort }
        if ($endPort -gt 65535) { $endPort = 65535 }
        $ports = $startPort..$endPort
    } elseif ($portRange -match '^[\d,\s]+$') {
        $ports = $portRange -split '[,\s]+' | ForEach-Object { [int]$_ } | Where-Object { $_ -gt 0 -and $_ -le 65535 }
    } else {
        [System.Windows.Forms.MessageBox]::Show('Invalid port format. Use range (e.g., 1-100) or comma-separated (e.g., 80,443,8080).', 'Error', 'OK', 'Error')
        return
    }

    if ($ports.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('No valid ports specified.', 'Error', 'OK', 'Error')
        return
    }

    $btnPortScan.Enabled = $false
    $btnStopPortScan.Enabled = $true

    Write-NetLog "PORT SCAN: $host_ ($protocol) - Scanning $($ports.Count) ports..." $true
    $form.Refresh()
    [System.Windows.Forms.Application]::DoEvents()

    $openPorts = [System.Collections.ArrayList]::Synchronized([System.Collections.ArrayList]::new())
    $timeout = 200

    # Use runspace pool for parallel scanning
    $runspacePool = [runspacefactory]::CreateRunspacePool(1, 100)
    $runspacePool.Open()
    $jobs = @()

    foreach ($port in $ports) {
        if ($protocol -eq 'TCP' -or $protocol -eq 'Both') {
            $powershell = [powershell]::Create().AddScript({
                param($targetHost, $targetPort, $timeoutMs)
                $result = [PSCustomObject]@{ Port = $targetPort; Protocol = 'TCP'; Status = 'Closed' }
                try {
                    $tcpClient = New-Object System.Net.Sockets.TcpClient
                    $asyncResult = $tcpClient.BeginConnect($targetHost, $targetPort, $null, $null)
                    $wait = $asyncResult.AsyncWaitHandle.WaitOne($timeoutMs, $false)
                    if ($wait -and $tcpClient.Connected) {
                        $result.Status = 'Open'
                    }
                    $tcpClient.Close()
                } catch { }
                return $result
            }).AddArgument($host_).AddArgument($port).AddArgument($timeout)
            $powershell.RunspacePool = $runspacePool
            $jobs += @{ PowerShell = $powershell; Handle = $powershell.BeginInvoke() }
        }

        if ($protocol -eq 'UDP' -or $protocol -eq 'Both') {
            $powershell = [powershell]::Create().AddScript({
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
                        if ($_.Exception.SocketErrorCode -ne 'ConnectionReset') {
                            $result.Status = 'Open/Filtered'
                        }
                    }
                    $udpClient.Close()
                } catch { }
                return $result
            }).AddArgument($host_).AddArgument($port).AddArgument($timeout)
            $powershell.RunspacePool = $runspacePool
            $jobs += @{ PowerShell = $powershell; Handle = $powershell.BeginInvoke() }
        }
    }

    $completed = 0
    $total = $jobs.Count
    while ($jobs.Count -gt 0 -and -not $script:CancelPortScan) {
        $completedJobs = $jobs | Where-Object { $_.Handle.IsCompleted }
        foreach ($job in $completedJobs) {
            $completed++
            try {
                $result = $job.PowerShell.EndInvoke($job.Handle)
                if ($result.Status -eq 'Open' -or $result.Status -eq 'Open/Filtered') {
                    $null = $openPorts.Add($result)
                    Write-NetLog "$($result.Protocol) $($result.Port) - $($result.Status)"
                }
            } catch { }
            $job.PowerShell.Dispose()
            $jobs = @($jobs | Where-Object { $_ -ne $job })
        }
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 10
    }

    if ($script:CancelPortScan) {
        foreach ($job in $jobs) { $job.PowerShell.Stop(); $job.PowerShell.Dispose() }
        Write-NetLog "Port scan cancelled. Scanned $completed of $total."
    } else {
        Write-NetLog "Port scan complete. Found $($openPorts.Count) open port(s)."
    }

    $runspacePool.Close()
    $runspacePool.Dispose()

    $btnPortScan.Enabled = $true
    $btnStopPortScan.Enabled = $false
})

# Network Log
$grpNetLog = New-Object System.Windows.Forms.GroupBox
$grpNetLog.Text = 'Command Output Log'
$grpNetLog.Location = New-Object System.Drawing.Point(580, 250)
$grpNetLog.Size = New-Object System.Drawing.Size(560, 445)

$txtNetLog = New-Object System.Windows.Forms.RichTextBox
$txtNetLog.Location = New-Object System.Drawing.Point(10, 20)
$txtNetLog.Size = New-Object System.Drawing.Size(540, 380)
$txtNetLog.ScrollBars = 'Both'
$txtNetLog.Font = New-Object System.Drawing.Font('Consolas', 9)
$txtNetLog.ReadOnly = $true
$txtNetLog.WordWrap = $false
$txtNetLog.DetectUrls = $false
$txtNetLog.BackColor = [System.Drawing.Color]::FromArgb(250, 251, 253)
$grpNetLog.Controls.Add($txtNetLog)

$btnClearNetLog = New-Object System.Windows.Forms.Button
$btnClearNetLog.Text = 'Clear Log'
$btnClearNetLog.Location = New-Object System.Drawing.Point(10, 405)
$btnClearNetLog.Size = New-Object System.Drawing.Size(100, 30)
$btnClearNetLog.Add_Click({ $txtNetLog.Clear() })
$grpNetLog.Controls.Add($btnClearNetLog)

function Write-NetLog {
    param([string]$Text, [bool]$AddTimestamp = $false)
    if ($AddTimestamp) {
        $accentColor = [System.Drawing.Color]::FromArgb(60, 120, 215)
        $txtNetLog.SelectionStart = $txtNetLog.TextLength
        $txtNetLog.SelectionColor = $accentColor
        $txtNetLog.AppendText("`r`n========================================`r`n")
        $txtNetLog.SelectionStart = $txtNetLog.TextLength
        $txtNetLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9, [System.Drawing.FontStyle]::Bold)
        $txtNetLog.SelectionColor = $accentColor
        $txtNetLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] $Text`r`n")
        $txtNetLog.SelectionStart = $txtNetLog.TextLength
        $txtNetLog.SelectionColor = $accentColor
        $txtNetLog.SelectionFont = New-Object System.Drawing.Font('Consolas', 9)
        $txtNetLog.AppendText("========================================`r`n")
    } else {
        $color = [System.Drawing.Color]::FromArgb(50, 50, 60)
        if ($Text -match 'ONLINE:' -or $Text -match '\bOpen\b' -or $Text -match 'Reply from' -or $Text -match 'TTL=') {
            $color = [System.Drawing.Color]::FromArgb(20, 130, 50)
        } elseif ($Text -match 'Request timed out' -or $Text -match 'host unreachable' -or $Text -match 'Error:' -or $Text -match '\bClosed\b' -or $Text -match '\bFiltered\b') {
            $color = [System.Drawing.Color]::FromArgb(200, 45, 45)
        } elseif ($Text -match 'STOP REQUESTED' -or $Text -match '[Cc]ancelled') {
            $color = [System.Drawing.Color]::FromArgb(200, 140, 30)
        } elseif ($Text -match '^---.*---$' -or $Text -match '^\s*$') {
            $color = [System.Drawing.Color]::FromArgb(130, 140, 155)
        }
        $txtNetLog.SelectionStart = $txtNetLog.TextLength
        $txtNetLog.SelectionColor = $color
        $txtNetLog.AppendText("$Text`r`n")
    }
    $txtNetLog.ScrollToCaret()
}

function Resolve-TransferDest {
    param([string]$ComputerName, [string]$ShareName)
    # Clean up share name - strip leading/trailing backslashes and whitespace
    $share = $ShareName.Trim().Trim('\').Trim('/')
    if ([string]::IsNullOrWhiteSpace($share)) { $share = '' }

    # Try the user-specified shared folder first
    if ($share -ne '') {
        $sharePath = "\\$ComputerName\$share"
        if (Test-Path $sharePath -ErrorAction SilentlyContinue) {
            return @{ Path = $sharePath; UsedFallback = $false; Error = $null }
        }
    }

    # Fallback: C$\Transferred Files via admin share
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
    $credForm.Size = New-Object System.Drawing.Size(350, 200)
    $credForm.StartPosition = 'CenterParent'
    $credForm.FormBorderStyle = 'FixedDialog'
    $credForm.MaximizeBox = $false
    $credForm.MinimizeBox = $false

    $lblU = New-Object System.Windows.Forms.Label
    $lblU.Text = 'Username (DOMAIN\User or leave blank):'
    $lblU.Location = New-Object System.Drawing.Point(20, 20)
    $lblU.Size = New-Object System.Drawing.Size(290, 20)
    $credForm.Controls.Add($lblU)

    $txtUser = New-Object System.Windows.Forms.TextBox
    $txtUser.Location = New-Object System.Drawing.Point(20, 45)
    $txtUser.Size = New-Object System.Drawing.Size(290, 20)
    $credForm.Controls.Add($txtUser)

    $lblP = New-Object System.Windows.Forms.Label
    $lblP.Text = 'Password:'
    $lblP.Location = New-Object System.Drawing.Point(20, 75)
    $credForm.Controls.Add($lblP)

    $txtPass = New-Object System.Windows.Forms.TextBox
    $txtPass.Location = New-Object System.Drawing.Point(20, 100)
    $txtPass.Size = New-Object System.Drawing.Size(290, 20)
    $txtPass.UseSystemPasswordChar = $true
    $credForm.Controls.Add($txtPass)

    $btnOK = New-Object System.Windows.Forms.Button
    $btnOK.Text = 'OK'
    $btnOK.Location = New-Object System.Drawing.Point(80, 130)
    $btnOK.DialogResult = 'OK'
    $credForm.Controls.Add($btnOK)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Location = New-Object System.Drawing.Point(180, 130)
    $btnCancel.DialogResult = 'Cancel'
    $credForm.Controls.Add($btnCancel)

    $credForm.AcceptButton = $btnOK
    $credForm.CancelButton = $btnCancel

    if ($credForm.ShowDialog() -eq 'OK') {
        return @{ Username = $txtUser.Text; Password = $txtPass.Text }
    }
    return $null
}

function Show-RemoteInfoDialog {
    param([string]$TargetIP)

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = "Remote PC Info - $TargetIP"
    $dlg.Size = New-Object System.Drawing.Size(520, 560)
    $dlg.StartPosition = 'CenterParent'
    $dlg.FormBorderStyle = 'FixedDialog'
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false

    # Target label
    $lblTarget = New-Object System.Windows.Forms.Label
    $lblTarget.Text = "Target: $TargetIP"
    $lblTarget.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $lblTarget.Location = New-Object System.Drawing.Point(15, 12)
    $lblTarget.Size = New-Object System.Drawing.Size(480, 22)
    $dlg.Controls.Add($lblTarget)

    # Credentials
    $lblUser = New-Object System.Windows.Forms.Label
    $lblUser.Text = 'Username (optional):'
    $lblUser.Location = New-Object System.Drawing.Point(15, 40)
    $lblUser.Size = New-Object System.Drawing.Size(130, 20)
    $dlg.Controls.Add($lblUser)

    $txtRIUser = New-Object System.Windows.Forms.TextBox
    $txtRIUser.Location = New-Object System.Drawing.Point(150, 38)
    $txtRIUser.Size = New-Object System.Drawing.Size(140, 20)
    $dlg.Controls.Add($txtRIUser)

    $lblPass = New-Object System.Windows.Forms.Label
    $lblPass.Text = 'Password:'
    $lblPass.Location = New-Object System.Drawing.Point(300, 40)
    $lblPass.Size = New-Object System.Drawing.Size(65, 20)
    $dlg.Controls.Add($lblPass)

    $txtRIPass = New-Object System.Windows.Forms.TextBox
    $txtRIPass.Location = New-Object System.Drawing.Point(370, 38)
    $txtRIPass.Size = New-Object System.Drawing.Size(120, 20)
    $txtRIPass.UseSystemPasswordChar = $true
    $dlg.Controls.Add($txtRIPass)

    # Select All checkbox
    $chkAll = New-Object System.Windows.Forms.CheckBox
    $chkAll.Text = 'Select All'
    $chkAll.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $chkAll.Location = New-Object System.Drawing.Point(15, 68)
    $chkAll.Size = New-Object System.Drawing.Size(200, 22)
    $dlg.Controls.Add($chkAll)

    # Checkboxes - 2 columns
    $chkNames = @('OS Information','BIOS Information','Logged-in User','Uptime','Hardware (CPU/GPU/RAM)','Disk Space','Installed Software','Event Viewer (Today)','USB History')
    $checks = @()
    $colX = @(15, 250)
    $startY = 94
    for ($ci = 0; $ci -lt $chkNames.Count; $ci++) {
        $col = [math]::Floor($ci / 5)
        $row = $ci % 5
        $chk = New-Object System.Windows.Forms.CheckBox
        $chk.Text = $chkNames[$ci]
        $chk.Location = New-Object System.Drawing.Point($colX[$col], ($startY + $row * 24))
        $chk.Size = New-Object System.Drawing.Size(220, 22)
        $dlg.Controls.Add($chk)
        $checks += $chk
    }

    $chkAll.Add_CheckedChanged({
        foreach ($c in $checks) { $c.Checked = $chkAll.Checked }
    })

    # Buttons
    $btnRun = New-Object System.Windows.Forms.Button
    $btnRun.Text = 'Run'
    $btnRun.Size = New-Object System.Drawing.Size(90, 30)
    $btnRun.Location = New-Object System.Drawing.Point(120, 220)
    $dlg.Controls.Add($btnRun)

    $btnExport = New-Object System.Windows.Forms.Button
    $btnExport.Text = 'Export TXT'
    $btnExport.Size = New-Object System.Drawing.Size(90, 30)
    $btnExport.Location = New-Object System.Drawing.Point(220, 220)
    $dlg.Controls.Add($btnExport)

    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = 'Cancel'
    $btnClose.Size = New-Object System.Drawing.Size(90, 30)
    $btnClose.Location = New-Object System.Drawing.Point(320, 220)
    $btnClose.DialogResult = 'Cancel'
    $dlg.Controls.Add($btnClose)
    $dlg.CancelButton = $btnClose

    # Status label
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = 'Ready'
    $lblStatus.Location = New-Object System.Drawing.Point(15, 258)
    $lblStatus.Size = New-Object System.Drawing.Size(480, 20)
    $dlg.Controls.Add($lblStatus)

    # Preview RichTextBox
    $rtbPreview = New-Object System.Windows.Forms.RichTextBox
    $rtbPreview.Location = New-Object System.Drawing.Point(15, 280)
    $rtbPreview.Size = New-Object System.Drawing.Size(475, 230)
    $rtbPreview.ReadOnly = $true
    $rtbPreview.Font = New-Object System.Drawing.Font('Consolas', 9)
    $rtbPreview.BackColor = [System.Drawing.Color]::FromArgb(245, 245, 250)
    $dlg.Controls.Add($rtbPreview)

    # ---- Query helper ----
    $script:riAllText = ''
    $appendResult = {
        param([string]$section, [string]$body)
        $header = "`r`n--- $section ---`r`n"
        $rtbPreview.AppendText($header)
        $rtbPreview.AppendText($body + "`r`n")
        $script:riAllText += $header + $body + "`r`n"
    }

    $script:riSession = $null

    $runQueries = {
        $ip = $TargetIP
        $script:riAllText = ''
        $rtbPreview.Clear()

        $selected = @()
        for ($qi = 0; $qi -lt $checks.Count; $qi++) {
            if ($checks[$qi].Checked) { $selected += $qi }
        }
        if ($selected.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select at least one query.', 'Info', 'OK', 'Information')
            return
        }

        # Reuse existing CimSession or create one
        $needNew = $true
        if ($script:riSession) {
            try {
                $testId = $script:riSession.InstanceId
                if ($testId) { $needNew = $false }
            } catch { $needNew = $true }
        }
        if ($needNew) {
            $lblStatus.Text = "Connecting to $ip..."
            $dlg.Refresh()
            $cimParams = @{ ComputerName = $ip; SessionOption = (New-CimSessionOption -Protocol Dcom) }
            if ($txtRIUser.Text -ne '' -and $txtRIPass.Text -ne '') {
                $secPass = ConvertTo-SecureString $txtRIPass.Text -AsPlainText -Force
                $cred = New-Object System.Management.Automation.PSCredential($txtRIUser.Text, $secPass)
                $cimParams['Credential'] = $cred
            }
            try {
                $script:riSession = New-CimSession @cimParams -ErrorAction Stop
            } catch {
                $lblStatus.Text = 'Connection failed.'
                $rtbPreview.AppendText("ERROR: Could not connect to $ip`r`n$($_.Exception.Message)`r`n")
                $script:riAllText = "ERROR: Could not connect to $ip`r`n$($_.Exception.Message)`r`n"
                return
            }
        }
        $session = $script:riSession

        $headerText = "============================================`r`n"
        $headerText += "REMOTE PC INFO REPORT`r`n"
        $headerText += "Target: $ip`r`n"
        $headerText += "Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')`r`n"
        $headerText += "============================================`r`n"
        $rtbPreview.AppendText($headerText)
        $script:riAllText = $headerText

        # 0 - OS Information
        if (0 -in $selected) {
            $lblStatus.Text = 'Querying OS Information...'
            $dlg.Refresh()
            try {
                $os = Get-CimInstance Win32_OperatingSystem -CimSession $session
                $hotfix = Get-CimInstance Win32_QuickFixEngineering -CimSession $session | Sort-Object InstalledOn -Descending | Select-Object -First 1
                $body = "  OS:            $($os.Caption)`r`n"
                $body += "  Version:       $($os.Version)`r`n"
                $body += "  Build:         $($os.BuildNumber)`r`n"
                $body += "  Install Date:  $($os.InstallDate.ToString('yyyy-MM-dd HH:mm'))`r`n"
                $body += "  Architecture:  $($os.OSArchitecture)`r`n"
                if ($hotfix) {
                    $body += "  Last Hotfix:   $($hotfix.HotFixID) ($($hotfix.InstalledOn.ToString('yyyy-MM-dd')))"
                }
                & $appendResult 'OS Information' $body
            } catch {
                & $appendResult 'OS Information' "  Error: $($_.Exception.Message)"
            }
        }

        # 1 - BIOS Information
        if (1 -in $selected) {
            $lblStatus.Text = 'Querying BIOS Information...'
            $dlg.Refresh()
            try {
                $bios = Get-CimInstance Win32_BIOS -CimSession $session
                $body = "  Manufacturer:  $($bios.Manufacturer)`r`n"
                $body += "  Version:       $($bios.SMBIOSBIOSVersion)`r`n"
                $body += "  Serial:        $($bios.SerialNumber)`r`n"
                $body += "  Release Date:  $($bios.ReleaseDate.ToString('yyyy-MM-dd'))"
                & $appendResult 'BIOS Information' $body
            } catch {
                & $appendResult 'BIOS Information' "  Error: $($_.Exception.Message)"
            }
        }

        # 2 - Logged-in User
        if (2 -in $selected) {
            $lblStatus.Text = 'Querying Logged-in User...'
            $dlg.Refresh()
            try {
                $cs = Get-CimInstance Win32_ComputerSystem -CimSession $session
                $body = "  Current User:  $($cs.UserName)`r`n"
                # Check admin membership
                $isAdmin = 'Unknown'
                try {
                    $grpUsers = Get-CimInstance Win32_GroupUser -CimSession $session | Where-Object { $_.GroupComponent.Name -eq 'Administrators' }
                    $userName = ($cs.UserName -split '\\')[-1]
                    if ($grpUsers | Where-Object { $_.PartComponent.Name -eq $userName }) { $isAdmin = 'Yes' } else { $isAdmin = 'No' }
                } catch { }
                $body += "  Is Admin:      $isAdmin"
                & $appendResult 'Logged-in User' $body
            } catch {
                & $appendResult 'Logged-in User' "  Error: $($_.Exception.Message)"
            }
        }

        # 3 - Uptime
        if (3 -in $selected) {
            $lblStatus.Text = 'Querying Uptime...'
            $dlg.Refresh()
            try {
                $os2 = Get-CimInstance Win32_OperatingSystem -CimSession $session
                $boot = $os2.LastBootUpTime
                $uptime = (Get-Date) - $boot
                $body = "  Last Boot:     $($boot.ToString('yyyy-MM-dd HH:mm:ss'))`r`n"
                $body += "  Uptime:        $([int]$uptime.TotalDays)d $($uptime.Hours)h $($uptime.Minutes)m"
                & $appendResult 'Uptime' $body
            } catch {
                & $appendResult 'Uptime' "  Error: $($_.Exception.Message)"
            }
        }

        # 4 - Hardware
        if (4 -in $selected) {
            $lblStatus.Text = 'Querying Hardware...'
            $dlg.Refresh()
            try {
                $cpu = Get-CimInstance Win32_Processor -CimSession $session | Select-Object -First 1
                $gpu = Get-CimInstance Win32_VideoController -CimSession $session | Select-Object -First 1
                $ram = Get-CimInstance Win32_PhysicalMemory -CimSession $session
                $sys = Get-CimInstance Win32_ComputerSystem -CimSession $session
                $board = Get-CimInstance Win32_BaseBoard -CimSession $session | Select-Object -First 1
                $totalRAM = [math]::Round(($ram | Measure-Object Capacity -Sum).Sum / 1GB, 1)
                $body = "  Computer:      $($sys.Manufacturer) $($sys.Model)`r`n"
                $body += "  Motherboard:   $($board.Manufacturer) $($board.Product)`r`n"
                $body += "  Board Serial:  $($board.SerialNumber)`r`n"
                $body += "  CPU:           $($cpu.Name.Trim())`r`n"
                $body += "  CPU Cores:     $($cpu.NumberOfCores) cores / $($cpu.NumberOfLogicalProcessors) threads`r`n"
                $body += "  GPU:           $($gpu.Name)`r`n"
                $body += "  RAM Total:     $totalRAM GB ($($ram.Count) module(s))"
                & $appendResult 'Hardware' $body
            } catch {
                & $appendResult 'Hardware' "  Error: $($_.Exception.Message)"
            }
        }

        # 5 - Disk Space
        if (5 -in $selected) {
            $lblStatus.Text = 'Querying Disk Space...'
            $dlg.Refresh()
            try {
                $disks = Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -CimSession $session
                $body = ''
                foreach ($d in $disks) {
                    $sizeGB = [math]::Round($d.Size / 1GB, 1)
                    $freeGB = [math]::Round($d.FreeSpace / 1GB, 1)
                    $usedPct = if ($d.Size -gt 0) { [math]::Round((($d.Size - $d.FreeSpace) / $d.Size) * 100, 1) } else { 0 }
                    $body += "  $($d.DeviceID)  Size: $sizeGB GB  Free: $freeGB GB  Used: $usedPct%`r`n"
                }
                & $appendResult 'Disk Space' $body.TrimEnd()
            } catch {
                & $appendResult 'Disk Space' "  Error: $($_.Exception.Message)"
            }
        }

        # 6 - Installed Software
        if (6 -in $selected) {
            $lblStatus.Text = 'Querying Installed Software...'
            $dlg.Refresh()
            try {
                $regPaths = @(
                    'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall',
                    'SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall'
                )
                $swList = @()
                foreach ($regPath in $regPaths) {
                    try {
                        $enumResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'EnumKey' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = $regPath } -ErrorAction Stop
                        if ($enumResult.sNames) {
                            foreach ($subKey in $enumResult.sNames) {
                                $fullPath = "$regPath\$subKey"
                                $nameResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'GetStringValue' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = $fullPath; sValueName = 'DisplayName' }
                                if ($nameResult.sValue) {
                                    $verResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'GetStringValue' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = $fullPath; sValueName = 'DisplayVersion' }
                                    $ver = if ($verResult.sValue) { $verResult.sValue } else { '' }
                                    $swList += "$($nameResult.sValue) $ver"
                                }
                            }
                        }
                    } catch { }
                }
                $swList = $swList | Sort-Object -Unique
                $body = "  Total: $($swList.Count) programs`r`n"
                foreach ($sw in $swList) { $body += "  - $sw`r`n" }
                & $appendResult 'Installed Software' $body.TrimEnd()
            } catch {
                & $appendResult 'Installed Software' "  Error: $($_.Exception.Message)"
            }
        }

        # 7 - Event Viewer (Today) - try CIM first, fall back to Get-WinEvent (RPC)
        if (7 -in $selected) {
            $lblStatus.Text = 'Querying Event Viewer...'
            $dlg.Refresh()
            $evtBody = $null
            # Method 1: Win32_NTLogEvent via CIM session
            try {
                $todayStart = (Get-Date).Date
                $events = Get-CimInstance Win32_NTLogEvent -CimSession $session -Filter "(Logfile='System' OR Logfile='Application') AND TimeGenerated >= '$($todayStart.ToString('yyyyMMddHHmmss.000000+000'))' AND (EventType=1 OR EventType=2 OR EventType=3)" -ErrorAction Stop | Select-Object -First 50
                $evtBody = "  Events today (Error/Warning/Info, max 50): $(if ($events) { @($events).Count } else { 0 })`r`n"
                foreach ($ev in ($events | Select-Object -First 10)) {
                    $typeStr = switch ($ev.EventType) { 1 { 'Error' } 2 { 'Warning' } 3 { 'Info' } default { $ev.EventType } }
                    $evtBody += "  [$typeStr] $($ev.Logfile) - Source: $($ev.SourceName) - $($ev.TimeGenerated.ToString('HH:mm:ss'))`r`n"
                    if ($ev.Message) {
                        $msgSnip = if ($ev.Message.Length -gt 120) { $ev.Message.Substring(0, 120) + '...' } else { $ev.Message }
                        $evtBody += "    $($msgSnip -replace '\r?\n', ' ')`r`n"
                    }
                }
                if ($events -and @($events).Count -gt 10) { $evtBody += "  ... and $(@($events).Count - 10) more events" }
            } catch { }
            # Method 2: Get-WinEvent via RPC (no WMI dependency)
            if (-not $evtBody) {
                try {
                    $todayStart = (Get-Date).Date
                    $events = Get-WinEvent -ComputerName $ip -FilterHashtable @{ LogName = 'System','Application'; Level = 1,2,3; StartTime = $todayStart } -MaxEvents 50 -ErrorAction Stop
                    $evtBody = "  Events today (Critical/Error/Warning, max 50): $(@($events).Count)`r`n"
                    foreach ($ev in ($events | Select-Object -First 10)) {
                        $evtBody += "  [$($ev.LevelDisplayName)] $($ev.LogName) - Source: $($ev.ProviderName) - $($ev.TimeCreated.ToString('HH:mm:ss'))`r`n"
                        if ($ev.Message) {
                            $msgSnip = if ($ev.Message.Length -gt 120) { $ev.Message.Substring(0, 120) + '...' } else { $ev.Message }
                            $evtBody += "    $($msgSnip -replace '\r?\n', ' ')`r`n"
                        }
                    }
                    if (@($events).Count -gt 10) { $evtBody += "  ... and $(@($events).Count - 10) more events" }
                } catch {
                    $evtBody = "  Error: $($_.Exception.Message)"
                }
            }
            & $appendResult 'Event Viewer (Today)' $evtBody.TrimEnd()
        }

        # 8 - USB History - try StdRegProv first, fall back to Win32_PnPEntity (root\cimv2)
        if (8 -in $selected) {
            $lblStatus.Text = 'Querying USB History...'
            $dlg.Refresh()
            $usbBody = $null
            # Method 1: StdRegProv registry (works locally and over WsMan)
            try {
                $usbPath = 'SYSTEM\CurrentControlSet\Enum\USBSTOR'
                $enumResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'EnumKey' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = $usbPath } -ErrorAction Stop
                if ($enumResult.ReturnValue -ne 0) { throw 'Access denied to USBSTOR registry' }
                $usbBody = ''
                if ($enumResult.sNames) {
                    foreach ($devClass in $enumResult.sNames) {
                        $subEnum = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'EnumKey' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = "$usbPath\$devClass" }
                        if ($subEnum.sNames) {
                            foreach ($serial in $subEnum.sNames) {
                                $fnResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'GetStringValue' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = "$usbPath\$devClass\$serial"; sValueName = 'FriendlyName' }
                                $fname = if ($fnResult.sValue) { $fnResult.sValue } else { $devClass }
                                # Try to read LastArrivalDate from device properties
                                $dateStr = ''
                                try {
                                    $propPath = "$usbPath\$devClass\$serial\Properties\{83da6326-97a6-4088-9453-a1923f573b29}\0066"
                                    $binResult = Invoke-CimMethod -CimSession $session -Namespace 'root\default' -ClassName 'StdRegProv' -MethodName 'GetBinaryValue' -Arguments @{ hDefKey = [uint32]2147483650; sSubKeyName = $propPath; sValueName = '' }
                                    if ($binResult.uValue -and $binResult.uValue.Count -ge 8) {
                                        $ft = [BitConverter]::ToInt64([byte[]]$binResult.uValue[0..7], 0)
                                        if ($ft -gt 0) { $dateStr = "  Last: $([DateTime]::FromFileTime($ft).ToString('yyyy-MM-dd HH:mm'))" }
                                    }
                                } catch { }
                                $usbBody += "  $fname  (S/N: $serial)$dateStr`r`n"
                            }
                        }
                    }
                }
            } catch { }
            # Method 2: Win32_PnPEntity in root\cimv2 (works over DCOM)
            if (-not $usbBody) {
                try {
                    $usbDevices = Get-CimInstance Win32_PnPEntity -CimSession $session -Filter "PNPDeviceID LIKE 'USBSTOR%'" -ErrorAction Stop
                    $usbBody = ''
                    if ($usbDevices) {
                        foreach ($dev in $usbDevices) {
                            $parts = $dev.PNPDeviceID -split '\\'
                            $serial = if ($parts.Count -ge 3) { ($parts[2] -split '&')[0] } else { 'N/A' }
                            $devName = if ($dev.Name) { $dev.Name } else { $dev.Caption }
                            $usbBody += "  $devName  (S/N: $serial)`r`n"
                        }
                    }
                } catch {
                    $usbBody = "  Error: $($_.Exception.Message)"
                }
            }
            if (-not $usbBody -or $usbBody -eq '') { $usbBody = '  No USB storage history found.' }
            & $appendResult 'USB History' $usbBody.TrimEnd()
        }

        $lblStatus.Text = "Done - $($selected.Count) queries completed."
    }

    # ---- Button handlers ----
    $btnRun.Add_Click({
        & $runQueries
        # Also write to network log
        Write-NetLog "REMOTE INFO: $TargetIP" $true
        foreach ($line in ($script:riAllText -split '\r?\n')) {
            if ($line.Trim() -ne '') { Write-NetLog "  $line" }
        }
    })

    $btnExport.Add_Click({
        & $runQueries
        if ($script:riAllText -eq '') { return }
        $safeName = $TargetIP -replace '\.', '-'
        $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'Text Files (*.txt)|*.txt'
        $sfd.FileName = "RemoteInfo_${safeName}_${timestamp}.txt"
        if ($sfd.ShowDialog() -eq 'OK') {
            $script:riAllText | Out-File -FilePath $sfd.FileName -Encoding UTF8
            $lblStatus.Text = "Exported to $($sfd.FileName)"
            Write-NetLog "REMOTE INFO EXPORT: $TargetIP -> $($sfd.FileName)" $true
        }
    })

    $dlg.Add_FormClosed({
        if ($script:riSession) {
            try { Remove-CimSession $script:riSession -ErrorAction SilentlyContinue } catch { }
            $script:riSession = $null
        }
    })

    $dlg.ShowDialog()
    $dlg.Dispose()
}

function Show-RemoteProcessesDialog {
    param([string]$TargetIP)

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = "Remote Processes - $TargetIP"
    $dlg.Size = New-Object System.Drawing.Size(620, 520)
    $dlg.StartPosition = 'CenterParent'
    $dlg.FormBorderStyle = 'FixedDialog'
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false

    # Target label
    $lblTarget = New-Object System.Windows.Forms.Label
    $lblTarget.Text = "Target: $TargetIP"
    $lblTarget.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $lblTarget.Location = New-Object System.Drawing.Point(15, 12)
    $lblTarget.Size = New-Object System.Drawing.Size(575, 22)
    $dlg.Controls.Add($lblTarget)

    # Credentials
    $lblUser = New-Object System.Windows.Forms.Label
    $lblUser.Text = 'Username (optional):'
    $lblUser.Location = New-Object System.Drawing.Point(15, 40)
    $lblUser.Size = New-Object System.Drawing.Size(130, 20)
    $dlg.Controls.Add($lblUser)

    $txtProcUser = New-Object System.Windows.Forms.TextBox
    $txtProcUser.Location = New-Object System.Drawing.Point(150, 38)
    $txtProcUser.Size = New-Object System.Drawing.Size(140, 20)
    $dlg.Controls.Add($txtProcUser)

    $lblPass = New-Object System.Windows.Forms.Label
    $lblPass.Text = 'Password:'
    $lblPass.Location = New-Object System.Drawing.Point(300, 40)
    $lblPass.Size = New-Object System.Drawing.Size(65, 20)
    $dlg.Controls.Add($lblPass)

    $txtProcPass = New-Object System.Windows.Forms.TextBox
    $txtProcPass.Location = New-Object System.Drawing.Point(370, 38)
    $txtProcPass.Size = New-Object System.Drawing.Size(220, 20)
    $txtProcPass.UseSystemPasswordChar = $true
    $dlg.Controls.Add($txtProcPass)

    # Search / Filter
    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Filter:'
    $lblSearch.Location = New-Object System.Drawing.Point(15, 68)
    $lblSearch.Size = New-Object System.Drawing.Size(40, 20)
    $dlg.Controls.Add($lblSearch)

    $txtSearch = New-Object System.Windows.Forms.TextBox
    $txtSearch.Location = New-Object System.Drawing.Point(55, 66)
    $txtSearch.Size = New-Object System.Drawing.Size(535, 20)
    $dlg.Controls.Add($txtSearch)

    # DataGridView
    $dgv = New-Object System.Windows.Forms.DataGridView
    $dgv.Location = New-Object System.Drawing.Point(10, 94)
    $dgv.Size = New-Object System.Drawing.Size(585, 340)
    $dgv.ReadOnly = $true
    $dgv.AllowUserToAddRows = $false
    $dgv.AllowUserToDeleteRows = $false
    $dgv.SelectionMode = 'FullRowSelect'
    $dgv.MultiSelect = $false
    $dgv.RowHeadersVisible = $false
    $dgv.AutoSizeColumnsMode = 'Fill'
    $dgv.BackgroundColor = [System.Drawing.Color]::White

    $colName = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colName.Name = 'Name'
    $colName.HeaderText = 'Name'
    $colName.FillWeight = 30
    $dgv.Columns.Add($colName) | Out-Null

    $colPID = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colPID.Name = 'PID'
    $colPID.HeaderText = 'PID'
    $colPID.FillWeight = 10
    $dgv.Columns.Add($colPID) | Out-Null

    $colCPU = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colCPU.Name = 'CPU'
    $colCPU.HeaderText = 'CPU (%)'
    $colCPU.FillWeight = 10
    $dgv.Columns.Add($colCPU) | Out-Null

    $colMem = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colMem.Name = 'Memory'
    $colMem.HeaderText = 'Memory (MB)'
    $colMem.FillWeight = 15
    $dgv.Columns.Add($colMem) | Out-Null

    $colUser = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colUser.Name = 'User'
    $colUser.HeaderText = 'User'
    $colUser.FillWeight = 25
    $dgv.Columns.Add($colUser) | Out-Null

    $colSession = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colSession.Name = 'SessionId'
    $colSession.HeaderText = 'Session ID'
    $colSession.FillWeight = 10
    $dgv.Columns.Add($colSession) | Out-Null

    # Numeric sorting for PID, CPU, Memory, SessionId columns
    $dgv.Add_SortCompare({
        param($sortSender, $e)
        $numCols = @('PID', 'CPU', 'Memory', 'SessionId')
        if ($e.Column.Name -in $numCols) {
            $val1 = 0; $val2 = 0
            [double]::TryParse($e.CellValue1, [ref]$val1) | Out-Null
            [double]::TryParse($e.CellValue2, [ref]$val2) | Out-Null
            $e.SortResult = [Math]::Sign($val1 - $val2)
            $e.Handled = $true
        }
    })

    $dlg.Controls.Add($dgv)

    # Buttons row
    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'
    $btnRefresh.Size = New-Object System.Drawing.Size(90, 28)
    $btnRefresh.Location = New-Object System.Drawing.Point(310, 440)
    $dlg.Controls.Add($btnRefresh)

    $btnEndProc = New-Object System.Windows.Forms.Button
    $btnEndProc.Text = 'End Process'
    $btnEndProc.Size = New-Object System.Drawing.Size(90, 28)
    $btnEndProc.Location = New-Object System.Drawing.Point(410, 440)
    $dlg.Controls.Add($btnEndProc)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Size = New-Object System.Drawing.Size(90, 28)
    $btnCancel.Location = New-Object System.Drawing.Point(510, 440)
    $dlg.Controls.Add($btnCancel)

    # Status label
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = 'Ready. Click Refresh to load processes.'
    $lblStatus.Location = New-Object System.Drawing.Point(10, 445)
    $lblStatus.Size = New-Object System.Drawing.Size(295, 20)
    $dlg.Controls.Add($lblStatus)

    # CIM session variable
    $script:procSession = $null
    # Store all process data for filtering
    $script:procAllRows = @()

    # ---- Helper: detect local machine ----
    $script:procIsLocal = $false
    $isLocalTarget = {
        param([string]$ip)
        $localNames = @('localhost', '127.0.0.1', '.', $env:COMPUTERNAME, "$env:COMPUTERNAME.$env:USERDNSDOMAIN")
        return ($ip -in $localNames)
    }

    # ---- Helper: ensure CIM session ----
    $ensureSession = {
        $ip = $TargetIP
        $script:procIsLocal = (& $isLocalTarget $ip)
        $needNew = $true
        if ($script:procSession) {
            try {
                $testId = $script:procSession.InstanceId
                if ($testId) { $needNew = $false }
            } catch {
                try { Remove-CimSession $script:procSession -ErrorAction SilentlyContinue } catch { }
                $script:procSession = $null
                $needNew = $true
            }
        }
        if ($needNew) {
            $lblStatus.Text = "Connecting to $ip..."
            $dlg.Refresh()
            try {
                if ($script:procIsLocal) {
                    $script:procSession = New-CimSession -ErrorAction Stop
                } else {
                    $cimParams = @{ ComputerName = $ip; SessionOption = (New-CimSessionOption -Protocol Dcom) }
                    if ($txtProcUser.Text -ne '' -and $txtProcPass.Text -ne '') {
                        $secPass = ConvertTo-SecureString $txtProcPass.Text -AsPlainText -Force
                        $cred = New-Object System.Management.Automation.PSCredential($txtProcUser.Text, $secPass)
                        $cimParams['Credential'] = $cred
                    }
                    $script:procSession = New-CimSession @cimParams -ErrorAction Stop
                }
            } catch {
                $script:procSession = $null
                $lblStatus.Text = 'Connection failed.'
                [System.Windows.Forms.MessageBox]::Show("Could not connect to ${ip}:`n$($_.Exception.Message)", 'Connection Error', 'OK', 'Error')
                return $false
            }
        }
        return $true
    }

    # ---- Helper: load processes into grid ----
    $loadProcesses = {
        if (-not (& $ensureSession)) { return }
        $session = $script:procSession
        $lblStatus.Text = 'Querying processes...'
        $dlg.Refresh()

        try {
            $procs = Get-CimInstance Win32_Process -CimSession $session -ErrorAction Stop
        } catch {
            # Session may have gone stale — tear it down so next Refresh reconnects
            try { Remove-CimSession $script:procSession -ErrorAction SilentlyContinue } catch { }
            $script:procSession = $null
            $lblStatus.Text = 'Failed to query processes.'
            [System.Windows.Forms.MessageBox]::Show("Error querying processes:`n$($_.Exception.Message)`nClick Refresh to reconnect.", 'Query Error', 'OK', 'Error')
            return
        }

        # Get CPU usage via perf counters
        $cpuMap = @{}
        try {
            $perfData = Get-CimInstance Win32_PerfFormattedData_PerfProc_Process -CimSession $session -ErrorAction Stop
            foreach ($p in $perfData) {
                $cpuMap[$p.IDProcess] = $p.PercentProcessorTime
            }
        } catch { }

        # Get process owners (batched, errors silently caught)
        $ownerMap = @{}
        foreach ($proc in $procs) {
            try {
                $result = Invoke-CimMethod -CimSession $session -InputObject $proc -MethodName GetOwner -ErrorAction SilentlyContinue
                if ($result -and $result.ReturnValue -eq 0) {
                    $ownerMap[$proc.ProcessId] = if ($result.Domain) { "$($result.Domain)\$($result.User)" } else { $result.User }
                }
            } catch { }
        }

        # Build row data
        $script:procAllRows = @()
        foreach ($proc in $procs) {
            $memMB = [math]::Round($proc.WorkingSetSize / 1MB, 1)
            $cpu = if ($cpuMap.ContainsKey($proc.ProcessId)) { $cpuMap[$proc.ProcessId] } else { 0 }
            $owner = if ($ownerMap.ContainsKey($proc.ProcessId)) { $ownerMap[$proc.ProcessId] } else { '' }
            $isApp = ($owner -ne '' -and $proc.SessionId -gt 0)
            $script:procAllRows += [PSCustomObject]@{
                Name      = $proc.Name
                PID       = $proc.ProcessId
                CPU       = $cpu
                Memory    = $memMB
                User      = $owner
                SessionId = $proc.SessionId
                IsApp     = $isApp
            }
        }

        # Sort: apps (interactive user processes) first, then by name
        $script:procAllRows = @($script:procAllRows | Sort-Object @{Expression={-not $_.IsApp}}, Name)

        # Apply current filter and populate grid
        & $applyFilter
        $lblStatus.Text = "$($procs.Count) processes loaded."
    }

    # ---- Helper: apply search filter to grid ----
    $appRowColor = [System.Drawing.Color]::FromArgb(232, 245, 233)
    $applyFilter = {
        $filter = $txtSearch.Text.Trim()
        $dgv.Rows.Clear()
        foreach ($row in $script:procAllRows) {
            if ($filter -ne '' -and $row.Name -notlike "*$filter*") { continue }
            $idx = $dgv.Rows.Add($row.Name, $row.PID, $row.CPU, $row.Memory, $row.User, $row.SessionId)
            if ($row.IsApp) {
                $dgv.Rows[$idx].DefaultCellStyle.BackColor = $appRowColor
            }
        }
    }

    # ---- Search TextChanged event ----
    $txtSearch.Add_TextChanged({ & $applyFilter })

    # ---- Refresh click ----
    $btnRefresh.Add_Click({ & $loadProcesses })

    # ---- End Process click ----
    $btnEndProc.Add_Click({
        if ($dgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a process to end.', 'No Selection', 'OK', 'Warning')
            return
        }
        $selRow = $dgv.SelectedRows[0]
        $procName = $selRow.Cells['Name'].Value
        $procPid = $selRow.Cells['PID'].Value
        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "End process $procName (PID $procPid)?",
            'Confirm End Process',
            'YesNo',
            'Question'
        )
        if ($confirm -ne 'Yes') { return }

        if (-not (& $ensureSession)) { return }
        $session = $script:procSession

        try {
            $target = Get-CimInstance Win32_Process -CimSession $session -Filter "ProcessId = $procPid" -ErrorAction Stop
            if (-not $target) {
                [System.Windows.Forms.MessageBox]::Show("Process $procName (PID $procPid) no longer exists.", 'Not Found', 'OK', 'Information')
            } else {
                $result = Invoke-CimMethod -CimSession $session -InputObject $target -MethodName Terminate -ErrorAction Stop
                if ($result.ReturnValue -eq 0) {
                    $lblStatus.Text = "Process $procName (PID $procPid) terminated."
                    Write-NetLog "REMOTE PROCESSES: Terminated $procName (PID $procPid) on $TargetIP" $true
                } else {
                    [System.Windows.Forms.MessageBox]::Show("Failed to terminate $procName (PID $procPid). Return code: $($result.ReturnValue)", 'Error', 'OK', 'Error')
                }
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error terminating process:`n$($_.Exception.Message)", 'Error', 'OK', 'Error')
        }

        # Auto-refresh after termination attempt
        & $loadProcesses
    })

    # ---- Cancel click ----
    $btnCancel.Add_Click({ $dlg.Close() })

    # ---- Cleanup on close ----
    $dlg.Add_FormClosed({
        if ($script:procSession) {
            try { Remove-CimSession $script:procSession -ErrorAction SilentlyContinue } catch { }
            $script:procSession = $null
        }
    })

    $dlg.ShowDialog()
    $dlg.Dispose()
}

function Show-RemoteServicesDialog {
    param([string]$TargetIP)

    $dlg = New-Object System.Windows.Forms.Form
    $dlg.Text = "Remote Services - $TargetIP"
    $dlg.Size = New-Object System.Drawing.Size(700, 520)
    $dlg.StartPosition = 'CenterParent'
    $dlg.FormBorderStyle = 'FixedDialog'
    $dlg.MaximizeBox = $false
    $dlg.MinimizeBox = $false

    # Target label
    $lblTarget = New-Object System.Windows.Forms.Label
    $lblTarget.Text = "Target: $TargetIP"
    $lblTarget.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $lblTarget.Location = New-Object System.Drawing.Point(15, 12)
    $lblTarget.Size = New-Object System.Drawing.Size(660, 22)
    $dlg.Controls.Add($lblTarget)

    # Credentials
    $lblUser = New-Object System.Windows.Forms.Label
    $lblUser.Text = 'Username (optional):'
    $lblUser.Location = New-Object System.Drawing.Point(15, 40)
    $lblUser.Size = New-Object System.Drawing.Size(130, 20)
    $dlg.Controls.Add($lblUser)

    $txtSvcUser = New-Object System.Windows.Forms.TextBox
    $txtSvcUser.Location = New-Object System.Drawing.Point(150, 38)
    $txtSvcUser.Size = New-Object System.Drawing.Size(140, 20)
    $dlg.Controls.Add($txtSvcUser)

    $lblPass = New-Object System.Windows.Forms.Label
    $lblPass.Text = 'Password:'
    $lblPass.Location = New-Object System.Drawing.Point(300, 40)
    $lblPass.Size = New-Object System.Drawing.Size(65, 20)
    $dlg.Controls.Add($lblPass)

    $txtSvcPass = New-Object System.Windows.Forms.TextBox
    $txtSvcPass.Location = New-Object System.Drawing.Point(370, 38)
    $txtSvcPass.Size = New-Object System.Drawing.Size(300, 20)
    $txtSvcPass.UseSystemPasswordChar = $true
    $dlg.Controls.Add($txtSvcPass)

    # Search / Filter
    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Filter:'
    $lblSearch.Location = New-Object System.Drawing.Point(15, 68)
    $lblSearch.Size = New-Object System.Drawing.Size(40, 20)
    $dlg.Controls.Add($lblSearch)

    $txtSearch = New-Object System.Windows.Forms.TextBox
    $txtSearch.Location = New-Object System.Drawing.Point(55, 66)
    $txtSearch.Size = New-Object System.Drawing.Size(615, 20)
    $dlg.Controls.Add($txtSearch)

    # DataGridView
    $dgv = New-Object System.Windows.Forms.DataGridView
    $dgv.Location = New-Object System.Drawing.Point(10, 94)
    $dgv.Size = New-Object System.Drawing.Size(665, 340)
    $dgv.ReadOnly = $true
    $dgv.AllowUserToAddRows = $false
    $dgv.AllowUserToDeleteRows = $false
    $dgv.SelectionMode = 'FullRowSelect'
    $dgv.MultiSelect = $false
    $dgv.RowHeadersVisible = $false
    $dgv.AutoSizeColumnsMode = 'Fill'
    $dgv.BackgroundColor = [System.Drawing.Color]::White

    $colName = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colName.Name = 'DisplayName'
    $colName.HeaderText = 'Display Name'
    $colName.FillWeight = 30
    $dgv.Columns.Add($colName) | Out-Null

    $colSvcName = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colSvcName.Name = 'Name'
    $colSvcName.HeaderText = 'Service Name'
    $colSvcName.FillWeight = 20
    $dgv.Columns.Add($colSvcName) | Out-Null

    $colState = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colState.Name = 'State'
    $colState.HeaderText = 'Status'
    $colState.FillWeight = 10
    $dgv.Columns.Add($colState) | Out-Null

    $colStartMode = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colStartMode.Name = 'StartMode'
    $colStartMode.HeaderText = 'Startup Type'
    $colStartMode.FillWeight = 12
    $dgv.Columns.Add($colStartMode) | Out-Null

    $colAccount = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colAccount.Name = 'Account'
    $colAccount.HeaderText = 'Log On As'
    $colAccount.FillWeight = 18
    $dgv.Columns.Add($colAccount) | Out-Null

    $colPID = New-Object System.Windows.Forms.DataGridViewTextBoxColumn
    $colPID.Name = 'PID'
    $colPID.HeaderText = 'PID'
    $colPID.FillWeight = 8
    $dgv.Columns.Add($colPID) | Out-Null

    # Numeric sorting for PID column
    $dgv.Add_SortCompare({
        param($sortSender, $e)
        if ($e.Column.Name -eq 'PID') {
            $val1 = 0; $val2 = 0
            [int]::TryParse($e.CellValue1, [ref]$val1) | Out-Null
            [int]::TryParse($e.CellValue2, [ref]$val2) | Out-Null
            $e.SortResult = [Math]::Sign($val1 - $val2)
            $e.Handled = $true
        }
    })

    $dlg.Controls.Add($dgv)

    # Buttons row
    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'
    $btnRefresh.Size = New-Object System.Drawing.Size(75, 28)
    $btnRefresh.Location = New-Object System.Drawing.Point(295, 440)
    $dlg.Controls.Add($btnRefresh)

    $btnStart = New-Object System.Windows.Forms.Button
    $btnStart.Text = 'Start'
    $btnStart.Size = New-Object System.Drawing.Size(75, 28)
    $btnStart.Location = New-Object System.Drawing.Point(375, 440)
    $dlg.Controls.Add($btnStart)

    $btnStop = New-Object System.Windows.Forms.Button
    $btnStop.Text = 'Stop'
    $btnStop.Size = New-Object System.Drawing.Size(75, 28)
    $btnStop.Location = New-Object System.Drawing.Point(455, 440)
    $dlg.Controls.Add($btnStop)

    $btnRestart = New-Object System.Windows.Forms.Button
    $btnRestart.Text = 'Restart'
    $btnRestart.Size = New-Object System.Drawing.Size(75, 28)
    $btnRestart.Location = New-Object System.Drawing.Point(535, 440)
    $dlg.Controls.Add($btnRestart)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Close'
    $btnCancel.Size = New-Object System.Drawing.Size(75, 28)
    $btnCancel.Location = New-Object System.Drawing.Point(615, 440)
    $dlg.Controls.Add($btnCancel)

    # Status label
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = 'Ready. Click Refresh to load services.'
    $lblStatus.Location = New-Object System.Drawing.Point(10, 445)
    $lblStatus.Size = New-Object System.Drawing.Size(295, 20)
    $dlg.Controls.Add($lblStatus)

    # CIM session variable
    $script:svcSession = $null
    $script:svcAllRows = @()

    # Row colors
    $runningColor = [System.Drawing.Color]::FromArgb(232, 245, 233)
    $stoppedColor = [System.Drawing.Color]::FromArgb(255, 235, 238)

    # ---- Helper: detect local machine ----
    $script:svcIsLocal = $false
    $isLocalTarget = {
        param([string]$ip)
        $localNames = @('localhost', '127.0.0.1', '.', $env:COMPUTERNAME, "$env:COMPUTERNAME.$env:USERDNSDOMAIN")
        return ($ip -in $localNames)
    }

    # ---- Helper: ensure CIM session ----
    $ensureSession = {
        $ip = $TargetIP
        $script:svcIsLocal = (& $isLocalTarget $ip)
        $needNew = $true
        if ($script:svcSession) {
            try {
                $testId = $script:svcSession.InstanceId
                if ($testId) { $needNew = $false }
            } catch {
                try { Remove-CimSession $script:svcSession -ErrorAction SilentlyContinue } catch { }
                $script:svcSession = $null
                $needNew = $true
            }
        }
        if ($needNew) {
            $lblStatus.Text = "Connecting to $ip..."
            $dlg.Refresh()
            try {
                if ($script:svcIsLocal) {
                    $script:svcSession = New-CimSession -ErrorAction Stop
                } else {
                    $cimParams = @{ ComputerName = $ip; SessionOption = (New-CimSessionOption -Protocol Dcom) }
                    if ($txtSvcUser.Text -ne '' -and $txtSvcPass.Text -ne '') {
                        $secPass = ConvertTo-SecureString $txtSvcPass.Text -AsPlainText -Force
                        $cred = New-Object System.Management.Automation.PSCredential($txtSvcUser.Text, $secPass)
                        $cimParams['Credential'] = $cred
                    }
                    $script:svcSession = New-CimSession @cimParams -ErrorAction Stop
                }
            } catch {
                $script:svcSession = $null
                $lblStatus.Text = 'Connection failed.'
                [System.Windows.Forms.MessageBox]::Show("Could not connect to ${ip}:`n$($_.Exception.Message)", 'Connection Error', 'OK', 'Error')
                return $false
            }
        }
        return $true
    }

    # ---- Helper: load services into grid ----
    $loadServices = {
        if (-not (& $ensureSession)) { return }
        $session = $script:svcSession
        $lblStatus.Text = 'Querying services...'
        $dlg.Refresh()

        try {
            $svcs = Get-CimInstance Win32_Service -CimSession $session -ErrorAction Stop
        } catch {
            try { Remove-CimSession $script:svcSession -ErrorAction SilentlyContinue } catch { }
            $script:svcSession = $null
            $lblStatus.Text = 'Failed to query services.'
            [System.Windows.Forms.MessageBox]::Show("Error querying services:`n$($_.Exception.Message)`nClick Refresh to reconnect.", 'Query Error', 'OK', 'Error')
            return
        }

        $script:svcAllRows = @()
        foreach ($svc in $svcs) {
            $script:svcAllRows += [PSCustomObject]@{
                DisplayName = $svc.DisplayName
                Name        = $svc.Name
                State       = $svc.State
                StartMode   = $svc.StartMode
                Account     = $svc.StartName
                PID         = $svc.ProcessId
            }
        }

        # Sort: Running first, then by display name
        $script:svcAllRows = @($script:svcAllRows | Sort-Object @{Expression={$_.State -ne 'Running'}}, DisplayName)

        & $applyFilter
        $running = ($svcs | Where-Object { $_.State -eq 'Running' }).Count
        $stopped = $svcs.Count - $running
        $lblStatus.Text = "$($svcs.Count) services loaded ($running running, $stopped stopped)."
    }

    # ---- Helper: apply search filter to grid ----
    $applyFilter = {
        $filter = $txtSearch.Text.Trim()
        $dgv.Rows.Clear()
        foreach ($row in $script:svcAllRows) {
            if ($filter -ne '' -and $row.DisplayName -notlike "*$filter*" -and $row.Name -notlike "*$filter*") { continue }
            $idx = $dgv.Rows.Add($row.DisplayName, $row.Name, $row.State, $row.StartMode, $row.Account, $row.PID)
            if ($row.State -eq 'Running') {
                $dgv.Rows[$idx].DefaultCellStyle.BackColor = $runningColor
            } else {
                $dgv.Rows[$idx].DefaultCellStyle.BackColor = $stoppedColor
            }
        }
    }

    # ---- Helper: invoke service method ----
    $invokeServiceAction = {
        param([string]$Action)
        if ($dgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a service first.', 'No Selection', 'OK', 'Warning')
            return
        }
        $selRow = $dgv.SelectedRows[0]
        $svcDisplayName = $selRow.Cells['DisplayName'].Value
        $svcName = $selRow.Cells['Name'].Value
        $svcState = $selRow.Cells['State'].Value

        if ($Action -eq 'Start' -and $svcState -eq 'Running') {
            [System.Windows.Forms.MessageBox]::Show("$svcDisplayName is already running.", 'Already Running', 'OK', 'Information')
            return
        }
        if ($Action -eq 'Stop' -and $svcState -eq 'Stopped') {
            [System.Windows.Forms.MessageBox]::Show("$svcDisplayName is already stopped.", 'Already Stopped', 'OK', 'Information')
            return
        }

        $confirm = [System.Windows.Forms.MessageBox]::Show(
            "$Action service '$svcDisplayName' ($svcName)?",
            "Confirm $Action",
            'YesNo',
            'Question'
        )
        if ($confirm -ne 'Yes') { return }

        if (-not (& $ensureSession)) { return }
        $session = $script:svcSession

        try {
            $target = Get-CimInstance Win32_Service -CimSession $session -Filter "Name = '$svcName'" -ErrorAction Stop
            if (-not $target) {
                [System.Windows.Forms.MessageBox]::Show("Service '$svcName' not found.", 'Not Found', 'OK', 'Warning')
                return
            }

            if ($Action -eq 'Start') {
                $result = Invoke-CimMethod -CimSession $session -InputObject $target -MethodName StartService -ErrorAction Stop
            } elseif ($Action -eq 'Stop') {
                $result = Invoke-CimMethod -CimSession $session -InputObject $target -MethodName StopService -ErrorAction Stop
            } elseif ($Action -eq 'Restart') {
                $r1 = Invoke-CimMethod -CimSession $session -InputObject $target -MethodName StopService -ErrorAction Stop
                Start-Sleep -Seconds 2
                $target = Get-CimInstance Win32_Service -CimSession $session -Filter "Name = '$svcName'" -ErrorAction Stop
                $result = Invoke-CimMethod -CimSession $session -InputObject $target -MethodName StartService -ErrorAction Stop
            }

            if ($result.ReturnValue -eq 0) {
                $lblStatus.Text = "$Action on '$svcDisplayName' succeeded."
                Write-NetLog "REMOTE SERVICES: $Action '$svcDisplayName' ($svcName) on $TargetIP" $true
            } else {
                [System.Windows.Forms.MessageBox]::Show("$Action on '$svcDisplayName' returned code $($result.ReturnValue).", 'Service Error', 'OK', 'Error')
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error performing $Action on service:`n$($_.Exception.Message)", 'Error', 'OK', 'Error')
        }

        & $loadServices
    }

    # ---- Search TextChanged event ----
    $txtSearch.Add_TextChanged({ & $applyFilter })

    # ---- Button click events ----
    $btnRefresh.Add_Click({ & $loadServices })
    $btnStart.Add_Click({ & $invokeServiceAction 'Start' })
    $btnStop.Add_Click({ & $invokeServiceAction 'Stop' })
    $btnRestart.Add_Click({ & $invokeServiceAction 'Restart' })
    $btnCancel.Add_Click({ $dlg.Close() })

    # ---- Cleanup on close ----
    $dlg.Add_FormClosed({
        if ($script:svcSession) {
            try { Remove-CimSession $script:svcSession -ErrorAction SilentlyContinue } catch { }
            $script:svcSession = $null
        }
    })

    $dlg.ShowDialog()
    $dlg.Dispose()
}

# Network Command Buttons
$netBtnWidth = 125
$netBtnHeight = 30
$netBtnSpacingX = 132
$netBtnStartY = 55

$btnPing = New-Object System.Windows.Forms.Button
$btnPing.Text = 'Ping'
$btnPing.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnPing.Location = New-Object System.Drawing.Point(15, $netBtnStartY)
$grpIPTools.Controls.Add($btnPing)

$btnTracert = New-Object System.Windows.Forms.Button
$btnTracert.Text = 'Tracert'
$btnTracert.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnTracert.Location = New-Object System.Drawing.Point((15 + $netBtnSpacingX), $netBtnStartY)
$grpIPTools.Controls.Add($btnTracert)

$btnNslookup = New-Object System.Windows.Forms.Button
$btnNslookup.Text = 'NSLookup'
$btnNslookup.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnNslookup.Location = New-Object System.Drawing.Point((15 + 2*$netBtnSpacingX), $netBtnStartY)
$grpIPTools.Controls.Add($btnNslookup)

$btnNetstat = New-Object System.Windows.Forms.Button
$btnNetstat.Text = 'Netstat'
$btnNetstat.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnNetstat.Location = New-Object System.Drawing.Point((15 + 3*$netBtnSpacingX), $netBtnStartY)
$grpIPTools.Controls.Add($btnNetstat)

$btnRelease = New-Object System.Windows.Forms.Button
$btnRelease.Text = 'Release IP'
$btnRelease.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnRelease.Location = New-Object System.Drawing.Point(15, ($netBtnStartY + 38))
$grpIPTools.Controls.Add($btnRelease)

$btnRenew = New-Object System.Windows.Forms.Button
$btnRenew.Text = 'Renew IP'
$btnRenew.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnRenew.Location = New-Object System.Drawing.Point((15 + $netBtnSpacingX), ($netBtnStartY + 38))
$grpIPTools.Controls.Add($btnRenew)

$btnFlushDNS = New-Object System.Windows.Forms.Button
$btnFlushDNS.Text = 'Flush DNS'
$btnFlushDNS.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnFlushDNS.Location = New-Object System.Drawing.Point((15 + 2*$netBtnSpacingX), ($netBtnStartY + 38))
$grpIPTools.Controls.Add($btnFlushDNS)

$btnRemoteShutdown = New-Object System.Windows.Forms.Button
$btnRemoteShutdown.Text = 'Power Options'
$btnRemoteShutdown.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnRemoteShutdown.Location = New-Object System.Drawing.Point((15 + 3*$netBtnSpacingX), ($netBtnStartY + 38))
$grpIPTools.Controls.Add($btnRemoteShutdown)

$btnWOL = New-Object System.Windows.Forms.Button
$btnWOL.Text = 'Wake on LAN'
$btnWOL.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnWOL.Location = New-Object System.Drawing.Point(15, ($netBtnStartY + 76))
$grpIPTools.Controls.Add($btnWOL)

$btnRemoteInfo = New-Object System.Windows.Forms.Button
$btnRemoteInfo.Text = 'Remote Info'
$btnRemoteInfo.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnRemoteInfo.Location = New-Object System.Drawing.Point((15 + $netBtnSpacingX), ($netBtnStartY + 76))
$grpIPTools.Controls.Add($btnRemoteInfo)

$btnRemoteInfo.Add_Click({
    $ip = $txtTargetIP.Text.Trim()
    if ([string]::IsNullOrWhiteSpace($ip)) {
        # Try to get selected IP from scan grid
        if ($dgvScan.SelectedRows.Count -gt 0) {
            $ip = $dgvScan.SelectedRows[0].Cells[1].Value
        }
    }
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Enter a target IP/hostname or select one from the scan results.', 'No Target', 'OK', 'Warning')
        return
    }
    Show-RemoteInfoDialog -TargetIP $ip
})

$btnProcesses = New-Object System.Windows.Forms.Button
$btnProcesses.Text = 'Processes'
$btnProcesses.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnProcesses.Location = New-Object System.Drawing.Point((15 + 2*$netBtnSpacingX), ($netBtnStartY + 76))
$grpIPTools.Controls.Add($btnProcesses)

$btnProcesses.Add_Click({
    $ip = $txtTargetIP.Text.Trim()
    if ([string]::IsNullOrWhiteSpace($ip)) {
        if ($dgvScan.SelectedRows.Count -gt 0) {
            $ip = $dgvScan.SelectedRows[0].Cells[1].Value
        }
    }
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Enter a target IP/hostname or select one from the scan results.', 'No Target', 'OK', 'Warning')
        return
    }
    Show-RemoteProcessesDialog -TargetIP $ip
})

$btnServices = New-Object System.Windows.Forms.Button
$btnServices.Text = 'Services'
$btnServices.Size = New-Object System.Drawing.Size($netBtnWidth, $netBtnHeight)
$btnServices.Location = New-Object System.Drawing.Point((15 + 3*$netBtnSpacingX), ($netBtnStartY + 76))
$grpIPTools.Controls.Add($btnServices)

$btnServices.Add_Click({
    $ip = $txtTargetIP.Text.Trim()
    if ([string]::IsNullOrWhiteSpace($ip)) {
        if ($dgvScan.SelectedRows.Count -gt 0) {
            $ip = $dgvScan.SelectedRows[0].Cells[1].Value
        }
    }
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Enter a target IP/hostname or select one from the scan results.', 'No Target', 'OK', 'Warning')
        return
    }
    Show-RemoteServicesDialog -TargetIP $ip
})

# Helper: run a network command with live log streaming via cmd.exe wrapper
$script:NetCommandProcess = $null
$script:RunNetCommand = {
    param([string]$Exe, [string]$Arguments, [string]$Label)
    if ($script:NetCommandProcess -and -not $script:NetCommandProcess.HasExited) {
        [System.Windows.Forms.MessageBox]::Show('A command is already running. Stop it first.', 'Busy', 'OK', 'Warning')
        return
    }
    $script:CancelOperation = $false
    Write-NetLog "$Label" $true
    $form.Refresh()

    $tempFile = [System.IO.Path]::GetTempFileName()
    $tempErrFile = [System.IO.Path]::GetTempFileName()
    $lastLineCount = 0

    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = 'cmd.exe'
    $psi.Arguments = "/c $Exe $Arguments > `"$tempFile`" 2> `"$tempErrFile`""
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true

    $proc = [System.Diagnostics.Process]::Start($psi)
    $script:NetCommandProcess = $proc

    while (-not $proc.HasExited -and -not $script:CancelOperation) {
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 250
        try {
            $content = Get-Content $tempFile -ErrorAction SilentlyContinue
            if ($content -and $content.Count -gt $lastLineCount) {
                $newLines = $content[$lastLineCount..($content.Count - 1)]
                foreach ($line in $newLines) {
                    $trimmed = $line.Trim()
                    if ($trimmed.Length -gt 0) { Write-NetLog "  $trimmed" }
                }
                $lastLineCount = $content.Count
            }
        } catch { }
    }

    if ($script:CancelOperation -and -not $proc.HasExited) {
        try {
            $procId = $proc.Id
            Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue | ForEach-Object {
                Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
            }
            $proc.Kill()
        } catch { }
        Write-NetLog "`r`n--- $Label Stopped ---"
    } else {
        Start-Sleep -Milliseconds 300
        try {
            $content = Get-Content $tempFile -ErrorAction SilentlyContinue
            if ($content -and $content.Count -gt $lastLineCount) {
                $newLines = $content[$lastLineCount..($content.Count - 1)]
                foreach ($line in $newLines) {
                    $trimmed = $line.Trim()
                    if ($trimmed.Length -gt 0) { Write-NetLog "  $trimmed" }
                }
            }
        } catch { }
        try {
            $errContent = Get-Content $tempErrFile -ErrorAction SilentlyContinue
            if ($errContent) {
                foreach ($eLine in $errContent) {
                    $eTrimmed = $eLine.Trim()
                    if ($eTrimmed.Length -gt 0) { Write-NetLog "  $eTrimmed" }
                }
            }
        } catch { }
        Write-NetLog "`r`n--- $Label Complete ---"
    }

    Remove-Item $tempFile -Force -ErrorAction SilentlyContinue
    Remove-Item $tempErrFile -Force -ErrorAction SilentlyContinue
    $script:NetCommandProcess = $null
}

# Command handlers
$btnStopCommand.Add_Click({
    $script:CancelOperation = $true
    if ($script:NetCommandProcess -and -not $script:NetCommandProcess.HasExited) {
        try {
            $procId = $script:NetCommandProcess.Id
            Get-CimInstance Win32_Process -Filter "ParentProcessId = $procId" -ErrorAction SilentlyContinue | ForEach-Object {
                Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
            }
            $script:NetCommandProcess.Kill()
        } catch { }
    }
    Write-NetLog "STOP REQUESTED" $true
    Get-Job | Where-Object { $_.State -eq 'Running' } | Stop-Job
    Get-Job | Remove-Job -Force
})

$btnPing.Add_Click({
    $ip = $txtTargetIP.Text
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning')
        return
    }

    $pingForm = New-Object System.Windows.Forms.Form
    $pingForm.Text = 'Ping Options'
    $pingForm.Size = New-Object System.Drawing.Size(300, 180)
    $pingForm.StartPosition = 'CenterParent'
    $pingForm.FormBorderStyle = 'FixedDialog'
    $pingForm.MaximizeBox = $false
    $pingForm.MinimizeBox = $false

    $lblPingSelect = New-Object System.Windows.Forms.Label
    $lblPingSelect.Text = 'Select ping mode:'
    $lblPingSelect.Location = New-Object System.Drawing.Point(20, 15)
    $lblPingSelect.Size = New-Object System.Drawing.Size(250, 20)
    $pingForm.Controls.Add($lblPingSelect)

    $rbNormal = New-Object System.Windows.Forms.RadioButton
    $rbNormal.Text = 'Normal Ping  (4 packets)'
    $rbNormal.Location = New-Object System.Drawing.Point(30, 40)
    $rbNormal.Size = New-Object System.Drawing.Size(230, 22)
    $rbNormal.Checked = $true
    $pingForm.Controls.Add($rbNormal)

    $rbContinuous = New-Object System.Windows.Forms.RadioButton
    $rbContinuous.Text = 'Continuous Ping  (until stopped)'
    $rbContinuous.Location = New-Object System.Drawing.Point(30, 66)
    $rbContinuous.Size = New-Object System.Drawing.Size(230, 22)
    $pingForm.Controls.Add($rbContinuous)

    $btnPingRun = New-Object System.Windows.Forms.Button
    $btnPingRun.Text = 'Run'
    $btnPingRun.Size = New-Object System.Drawing.Size(80, 30)
    $btnPingRun.Location = New-Object System.Drawing.Point(50, 100)
    $btnPingRun.BackColor = [System.Drawing.Color]::LightGreen
    $btnPingRun.DialogResult = 'OK'
    $pingForm.Controls.Add($btnPingRun)
    $pingForm.AcceptButton = $btnPingRun

    $btnPingCancel = New-Object System.Windows.Forms.Button
    $btnPingCancel.Text = 'Cancel'
    $btnPingCancel.Size = New-Object System.Drawing.Size(80, 30)
    $btnPingCancel.Location = New-Object System.Drawing.Point(150, 100)
    $btnPingCancel.DialogResult = 'Cancel'
    $pingForm.Controls.Add($btnPingCancel)

    if ($pingForm.ShowDialog() -ne 'OK') { $pingForm.Dispose(); return }

    $pingArgs = $ip
    $pingLabel = "PING $ip"
    if ($rbContinuous.Checked) {
        $pingArgs = "$ip -t"
        $pingLabel = "CONTINUOUS PING $ip  (press Stop to end)"
    }
    $pingForm.Dispose()

    & $script:RunNetCommand 'ping' $pingArgs $pingLabel
})

$btnTracert.Add_Click({
    $ip = $txtTargetIP.Text
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning')
        return
    }
    & $script:RunNetCommand 'tracert' $ip "TRACERT $ip"
})

$btnNslookup.Add_Click({
    $ip = $txtTargetIP.Text
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning')
        return
    }
    & $script:RunNetCommand 'nslookup' $ip "NSLOOKUP $ip"
})

$btnNetstat.Add_Click({
    & $script:RunNetCommand 'netstat' '-an' 'NETSTAT -an'
})

$btnRelease.Add_Click({
    & $script:RunNetCommand 'ipconfig' '/release' 'IPCONFIG /release'
})

$btnRenew.Add_Click({
    & $script:RunNetCommand 'ipconfig' '/renew' 'IPCONFIG /renew'
})

$btnFlushDNS.Add_Click({
    & $script:RunNetCommand 'ipconfig' '/flushdns' 'IPCONFIG /flushdns'
})

$btnWOL.Add_Click({
    $wolForm = New-Object System.Windows.Forms.Form
    $wolForm.Text = 'Wake on LAN'
    $wolForm.Size = New-Object System.Drawing.Size(380, 180)
    $wolForm.StartPosition = 'CenterParent'
    $wolForm.FormBorderStyle = 'FixedDialog'
    $wolForm.MaximizeBox = $false
    $wolForm.MinimizeBox = $false

    $lblMAC = New-Object System.Windows.Forms.Label
    $lblMAC.Text = 'MAC Address (e.g. 3C-52-82-62-EC-87):'
    $lblMAC.Location = New-Object System.Drawing.Point(20, 20)
    $lblMAC.Size = New-Object System.Drawing.Size(320, 20)
    $wolForm.Controls.Add($lblMAC)

    $txtMAC = New-Object System.Windows.Forms.TextBox
    $txtMAC.Location = New-Object System.Drawing.Point(20, 45)
    $txtMAC.Size = New-Object System.Drawing.Size(320, 20)
    $txtMAC.Font = New-Object System.Drawing.Font('Consolas', 10)
    $wolForm.Controls.Add($txtMAC)

    $btnSendWOL = New-Object System.Windows.Forms.Button
    $btnSendWOL.Text = 'Send Wake Packet'
    $btnSendWOL.Size = New-Object System.Drawing.Size(150, 35)
    $btnSendWOL.Location = New-Object System.Drawing.Point(105, 85)
    $btnSendWOL.BackColor = [System.Drawing.Color]::LightGreen
    $wolForm.Controls.Add($btnSendWOL)
    $wolForm.AcceptButton = $btnSendWOL

    $btnSendWOL.Add_Click({
        $macInput = $txtMAC.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($macInput)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a MAC address.', 'Required', 'OK', 'Warning')
            return
        }
        # Normalize MAC: accept dashes, colons, or no separator
        $macClean = $macInput -replace '[^0-9A-Fa-f]', ''
        if ($macClean.Length -ne 12) {
            [System.Windows.Forms.MessageBox]::Show('Invalid MAC address. Please use format: 3C-52-82-62-EC-87', 'Error', 'OK', 'Error')
            return
        }
        try {
            # Build magic packet: 6x FF + 16x MAC
            $macBytes = [byte[]]::new(6)
            for ($i = 0; $i -lt 6; $i++) {
                $macBytes[$i] = [Convert]::ToByte($macClean.Substring($i * 2, 2), 16)
            }
            $magicPacket = [byte[]]::new(102)
            for ($i = 0; $i -lt 6; $i++) { $magicPacket[$i] = 0xFF }
            for ($i = 0; $i -lt 16; $i++) {
                [Array]::Copy($macBytes, 0, $magicPacket, 6 + ($i * 6), 6)
            }
            # Send via UDP broadcast on port 9
            $udpClient = New-Object System.Net.Sockets.UdpClient
            $udpClient.EnableBroadcast = $true
            $udpClient.Send($magicPacket, $magicPacket.Length, [System.Net.IPEndPoint]::new([System.Net.IPAddress]::Broadcast, 9)) | Out-Null
            $udpClient.Close()
            Write-NetLog "WAKE ON LAN: Magic packet sent to $macInput" $true
            [System.Windows.Forms.MessageBox]::Show("Wake on LAN packet sent to:`n$macInput`n`nThe target machine should power on if WOL is enabled in its BIOS/NIC settings.", 'WOL Sent', 'OK', 'Information')
            $wolForm.Close()
        } catch {
            Write-NetLog "WOL Error: $_"
            [System.Windows.Forms.MessageBox]::Show("Failed to send WOL packet.`n`nError: $_", 'Error', 'OK', 'Error')
        }
    })

    $wolForm.ShowDialog() | Out-Null
    $wolForm.Dispose()
})

$btnRemoteShutdown.Add_Click({
    $ip = $txtTargetIP.Text
    if ([string]::IsNullOrWhiteSpace($ip)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a target IP or hostname.', 'Required', 'OK', 'Warning')
        return
    }
    $isLocal = ($ip -eq 'localhost') -or ($ip -eq '127.0.0.1') -or ($ip -eq $env:COMPUTERNAME)

    # Power options prompt
    $pwrForm = New-Object System.Windows.Forms.Form
    $pwrForm.Text = "Power Options - $ip"
    $pwrForm.Size = New-Object System.Drawing.Size(320, 240)
    $pwrForm.StartPosition = 'CenterParent'
    $pwrForm.FormBorderStyle = 'FixedDialog'
    $pwrForm.MaximizeBox = $false
    $pwrForm.MinimizeBox = $false

    $lblPwrSelect = New-Object System.Windows.Forms.Label
    $lblPwrSelect.Text = 'Select action:'
    $lblPwrSelect.Location = New-Object System.Drawing.Point(20, 15)
    $lblPwrSelect.Size = New-Object System.Drawing.Size(260, 20)
    $pwrForm.Controls.Add($lblPwrSelect)

    $rbShutdown = New-Object System.Windows.Forms.RadioButton
    $rbShutdown.Text = 'Shutdown'
    $rbShutdown.Location = New-Object System.Drawing.Point(30, 40)
    $rbShutdown.Size = New-Object System.Drawing.Size(240, 22)
    $rbShutdown.Checked = $true
    $pwrForm.Controls.Add($rbShutdown)

    $rbRestart = New-Object System.Windows.Forms.RadioButton
    $rbRestart.Text = 'Restart'
    $rbRestart.Location = New-Object System.Drawing.Point(30, 65)
    $rbRestart.Size = New-Object System.Drawing.Size(240, 22)
    $pwrForm.Controls.Add($rbRestart)

    $rbBios = New-Object System.Windows.Forms.RadioButton
    $rbBios.Text = 'Restart to BIOS / UEFI'
    $rbBios.Location = New-Object System.Drawing.Point(30, 90)
    $rbBios.Size = New-Object System.Drawing.Size(240, 22)
    if (-not $isLocal) { $rbBios.Enabled = $false }
    $pwrForm.Controls.Add($rbBios)

    $rbBootMenu = New-Object System.Windows.Forms.RadioButton
    $rbBootMenu.Text = 'Restart to Boot Menu'
    $rbBootMenu.Location = New-Object System.Drawing.Point(30, 115)
    $rbBootMenu.Size = New-Object System.Drawing.Size(240, 22)
    if (-not $isLocal) { $rbBootMenu.Enabled = $false }
    $pwrForm.Controls.Add($rbBootMenu)

    $btnPwrOK = New-Object System.Windows.Forms.Button
    $btnPwrOK.Text = 'Execute'
    $btnPwrOK.Size = New-Object System.Drawing.Size(100, 30)
    $btnPwrOK.Location = New-Object System.Drawing.Point(40, 155)
    $btnPwrOK.BackColor = [System.Drawing.Color]::LightCoral
    $btnPwrOK.DialogResult = 'OK'
    $pwrForm.Controls.Add($btnPwrOK)
    $pwrForm.AcceptButton = $btnPwrOK

    $btnPwrCancel = New-Object System.Windows.Forms.Button
    $btnPwrCancel.Text = 'Cancel'
    $btnPwrCancel.Size = New-Object System.Drawing.Size(100, 30)
    $btnPwrCancel.Location = New-Object System.Drawing.Point(160, 155)
    $btnPwrCancel.DialogResult = 'Cancel'
    $pwrForm.Controls.Add($btnPwrCancel)

    if ($pwrForm.ShowDialog() -ne 'OK') { $pwrForm.Dispose(); return }

    $action = 'Shutdown'
    if ($rbRestart.Checked) { $action = 'Restart' }
    elseif ($rbBios.Checked) { $action = 'BIOS' }
    elseif ($rbBootMenu.Checked) { $action = 'BootMenu' }
    $pwrForm.Dispose()

    # For local BIOS/BootMenu, no credentials needed
    if ($isLocal -and ($action -eq 'BIOS' -or $action -eq 'BootMenu')) {
        if ([System.Windows.Forms.MessageBox]::Show("$action on this computer?`nThe system will restart immediately.", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
            Write-NetLog "$action on localhost" $true
            try {
                if ($action -eq 'BIOS') {
                    shutdown /r /fw /t 0 /f
                } else {
                    shutdown /r /o /t 0 /f
                }
                Write-NetLog "$action command sent."
            } catch { Write-NetLog "Error: $_" }
        }
        return
    }

    # For local shutdown/restart without credentials
    if ($isLocal) {
        if ([System.Windows.Forms.MessageBox]::Show("$action this computer?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
            Write-NetLog "$action localhost" $true
            try {
                if ($action -eq 'Shutdown') { shutdown /s /t 0 /f }
                else { shutdown /r /t 0 /f }
                Write-NetLog "$action command sent."
            } catch { Write-NetLog "Error: $_" }
        }
        return
    }

    # Remote: ask for credentials
    if ([System.Windows.Forms.MessageBox]::Show("$action $ip?`n`nRequires admin credentials.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
    $credForm = New-Object System.Windows.Forms.Form
    $credForm.Text = 'Credentials'
    $credForm.Size = New-Object System.Drawing.Size(350, 200)
    $credForm.StartPosition = 'CenterParent'
    $credForm.FormBorderStyle = 'FixedDialog'

    $txtUser = New-Object System.Windows.Forms.TextBox
    $txtUser.Location = New-Object System.Drawing.Point(20, 45)
    $txtUser.Size = New-Object System.Drawing.Size(290, 20)
    $credForm.Controls.Add($txtUser)

    $lblU = New-Object System.Windows.Forms.Label
    $lblU.Text = 'Username (DOMAIN\User or leave blank):'
    $lblU.Location = New-Object System.Drawing.Point(20, 20)
    $lblU.Size = New-Object System.Drawing.Size(290, 20)
    $credForm.Controls.Add($lblU)

    $txtPass = New-Object System.Windows.Forms.TextBox
    $txtPass.Location = New-Object System.Drawing.Point(20, 100)
    $txtPass.Size = New-Object System.Drawing.Size(290, 20)
    $txtPass.UseSystemPasswordChar = $true
    $credForm.Controls.Add($txtPass)

    $lblP = New-Object System.Windows.Forms.Label
    $lblP.Text = 'Password:'
    $lblP.Location = New-Object System.Drawing.Point(20, 75)
    $credForm.Controls.Add($lblP)

    $btnOK = New-Object System.Windows.Forms.Button
    $btnOK.Text = 'OK'
    $btnOK.Location = New-Object System.Drawing.Point(80, 130)
    $btnOK.DialogResult = 'OK'
    $credForm.Controls.Add($btnOK)

    $btnC = New-Object System.Windows.Forms.Button
    $btnC.Text = 'Cancel'
    $btnC.Location = New-Object System.Drawing.Point(180, 130)
    $btnC.DialogResult = 'Cancel'
    $credForm.Controls.Add($btnC)

    if ($credForm.ShowDialog() -eq 'OK') {
        Write-NetLog "REMOTE $action $ip" $true
        try {
            if (-not [string]::IsNullOrWhiteSpace($txtUser.Text)) {
                net use \\$ip\IPC$ /user:$($txtUser.Text) $($txtPass.Text) 2>&1 | Out-Null
            }
            if ($action -eq 'Shutdown') { shutdown /s /m \\$ip /t 0 /f }
            else { shutdown /r /m \\$ip /t 0 /f }
            Write-NetLog "$action command sent to $ip"
            if (-not [string]::IsNullOrWhiteSpace($txtUser.Text)) {
                net use \\$ip\IPC$ /delete 2>&1 | Out-Null
            }
        } catch { Write-NetLog "Error: $_" }
    }
})

# Stop scan handler
$btnStopScan.Add_Click({
    $script:CancelOperation = $true
    $lblScanStatus.Text = 'Scan cancelled.'
    $btnStopScan.Enabled = $false
    $btnScan.Enabled = $true
})

# OUI Database for manufacturer lookup (common MAC address prefixes)
$script:OUIDatabase = @{
    # VMware / Virtualization
    '00:50:56' = 'VMware'; '00:0C:29' = 'VMware'; '00:05:69' = 'VMware'
    '00:1C:14' = 'VMware'; '00:0C:30' = 'VMware'
    '08:00:27' = 'Oracle VirtualBox'; '0A:00:27' = 'Oracle VirtualBox'
    '52:54:00' = 'QEMU/KVM'; '54:52:00' = 'QEMU/KVM'
    '00:15:5D' = 'Microsoft Hyper-V'; '00:0D:3A' = 'Microsoft Azure'
    '00:1D:D8' = 'Microsoft Azure'; '7C:1E:52' = 'Microsoft Azure'
    '60:45:BD' = 'Microsoft Azure'
    # Intel (extensive - they have hundreds of OUIs)
    '00:02:B3' = 'Intel'; '00:03:47' = 'Intel'; '00:04:23' = 'Intel'; '00:07:E9' = 'Intel'
    '00:0C:F1' = 'Intel'; '00:0E:0C' = 'Intel'; '00:0E:35' = 'Intel'; '00:11:11' = 'Intel'
    '00:12:F0' = 'Intel'; '00:13:02' = 'Intel'; '00:13:20' = 'Intel'; '00:13:CE' = 'Intel'
    '00:13:E8' = 'Intel'; '00:15:00' = 'Intel'; '00:15:17' = 'Intel'; '00:16:6F' = 'Intel'
    '00:16:76' = 'Intel'; '00:16:EA' = 'Intel'; '00:16:EB' = 'Intel'; '00:18:DE' = 'Intel'
    '00:19:D1' = 'Intel'; '00:19:D2' = 'Intel'; '00:1B:21' = 'Intel'; '00:1B:77' = 'Intel'
    '00:1C:BF' = 'Intel'; '00:1C:C0' = 'Intel'; '00:1D:E0' = 'Intel'; '00:1D:E1' = 'Intel'
    '00:1E:64' = 'Intel'; '00:1E:65' = 'Intel'; '00:1E:67' = 'Intel'; '00:1F:3B' = 'Intel'
    '00:1F:3C' = 'Intel'; '00:22:FA' = 'Intel'; '00:22:FB' = 'Intel'; '00:24:D6' = 'Intel'
    '00:24:D7' = 'Intel'; '00:27:10' = 'Intel'; '10:02:B5' = 'Intel'; '18:03:86' = 'Intel'
    '24:77:03' = 'Intel'; '34:02:86' = 'Intel'; '34:13:E8' = 'Intel'; '3C:97:0E' = 'Intel'
    '3C:F0:11' = 'Intel'; '40:A3:6B' = 'Intel'; '48:21:0B' = 'Intel'; '48:51:B7' = 'Intel'
    '4C:34:88' = 'Intel'; '4C:EB:42' = 'Intel'; '58:91:CF' = 'Intel'; '5C:87:9C' = 'Intel'
    '5C:C5:D4' = 'Intel'; '60:36:DD' = 'Intel'; '64:D4:DA' = 'Intel'; '68:05:CA' = 'Intel'
    '68:17:29' = 'Intel'; '6C:29:95' = 'Intel'; '70:1A:04' = 'Intel'; '74:E5:F9' = 'Intel'
    '78:FF:57' = 'Intel'; '7C:5C:F8' = 'Intel'; '80:86:F2' = 'Intel'; '80:CE:62' = 'Intel'
    '84:3A:4B' = 'Intel'; '84:A6:C8' = 'Intel'; '88:78:73' = 'Intel'; '8C:EC:4B' = 'Intel'
    '90:61:AE' = 'Intel'; '94:65:9C' = 'Intel'; '98:3B:8F' = 'Intel'; '9C:DA:3E' = 'Intel'
    'A0:36:9F' = 'Intel'; 'A0:C5:89' = 'Intel'; 'A4:4C:C8' = 'Intel'; 'A4:C4:94' = 'Intel'
    'AC:ED:5C' = 'Intel'; 'B4:96:91' = 'Intel'; 'B4:D5:BD' = 'Intel'; 'B8:08:CF' = 'Intel'
    'BC:77:37' = 'Intel'; 'C8:D3:FF' = 'Intel'; 'CC:D9:AC' = 'Intel'; 'D0:94:66' = 'Intel'
    'D4:3B:04' = 'Intel'; 'D4:C9:EF' = 'Intel'; 'D8:FC:93' = 'Intel'; 'DC:1B:A1' = 'Intel'
    'DC:71:96' = 'Intel'; 'E0:D5:5E' = 'Intel'; 'E4:A7:A0' = 'Intel'; 'E8:D8:D1' = 'Intel'
    'F0:1F:AF' = 'Intel'; 'F4:30:B9' = 'Intel'; 'F8:16:54' = 'Intel'; 'F8:63:3F' = 'Intel'
    'FC:44:82' = 'Intel'; 'FC:77:74' = 'Intel'
    # Realtek
    '00:E0:4C' = 'Realtek'; '52:54:AB' = 'Realtek'; '00:40:D0' = 'Realtek'
    '48:E2:44' = 'Realtek'; '4C:ED:FB' = 'Realtek'; '50:2B:73' = 'Realtek'
    '54:B2:03' = 'Realtek'; '60:E3:27' = 'Realtek'; '80:5E:C0' = 'Realtek'
    '80:EA:96' = 'Realtek'; '98:25:4A' = 'Realtek'; 'D8:53:4B' = 'Realtek'
    # Broadcom / Qualcomm / MediaTek
    '00:10:18' = 'Broadcom'; '00:1B:E9' = 'Broadcom'; '00:25:CE' = 'Broadcom'
    '08:00:28' = 'Broadcom'; '20:10:7A' = 'Broadcom'; '78:45:58' = 'Broadcom'
    '00:03:7F' = 'Qualcomm'; '00:A0:C6' = 'Qualcomm'; '04:E6:76' = 'Qualcomm'
    '38:68:93' = 'Qualcomm'; '5C:5C:27' = 'Qualcomm'; '9C:28:40' = 'Qualcomm'
    '00:0C:E7' = 'MediaTek'; '00:0C:E6' = 'MediaTek'; '14:75:90' = 'MediaTek'
    '38:C9:86' = 'MediaTek'; '78:02:F8' = 'MediaTek'; '94:0C:6D' = 'MediaTek'
    'CC:96:E5' = 'MediaTek'; 'F8:A2:D6' = 'MediaTek'; 'E8:FB:1C' = 'MediaTek'
    # Cisco (extensive)
    '00:00:0C' = 'Cisco'; '00:01:42' = 'Cisco'; '00:01:43' = 'Cisco'
    '00:01:63' = 'Cisco'; '00:01:64' = 'Cisco'; '00:01:96' = 'Cisco'
    '00:01:97' = 'Cisco'; '00:02:17' = 'Cisco'; '00:02:4A' = 'Cisco'
    '00:02:4B' = 'Cisco'; '00:02:7D' = 'Cisco'; '00:02:7E' = 'Cisco'
    '00:0A:41' = 'Cisco'; '00:0A:8A' = 'Cisco'; '00:0B:45' = 'Cisco'
    '00:0B:46' = 'Cisco'; '00:0D:BD' = 'Cisco'; '00:0D:ED' = 'Cisco'
    '00:0F:23' = 'Cisco'; '00:0F:24' = 'Cisco'; '00:0F:F7' = 'Cisco'
    '00:0F:F8' = 'Cisco'; '00:10:07' = 'Cisco'; '00:10:0B' = 'Cisco'
    '00:10:0D' = 'Cisco'; '00:10:11' = 'Cisco'; '00:11:20' = 'Cisco'
    '00:11:21' = 'Cisco'; '00:11:5C' = 'Cisco'; '00:12:00' = 'Cisco'
    '00:12:01' = 'Cisco'; '00:12:43' = 'Cisco'; '00:12:44' = 'Cisco'
    '00:12:D9' = 'Cisco'; '00:12:DA' = 'Cisco'; '00:13:1A' = 'Cisco'
    '00:14:6A' = 'Cisco'; '00:14:6B' = 'Cisco'; '00:15:2B' = 'Cisco'
    '00:15:2C' = 'Cisco'; '00:15:62' = 'Cisco'; '00:15:63' = 'Cisco'
    '00:16:46' = 'Cisco'; '00:16:47' = 'Cisco'; '00:16:C7' = 'Cisco'
    '00:16:C8' = 'Cisco'; '00:17:0E' = 'Cisco'; '00:17:0F' = 'Cisco'
    '00:17:59' = 'Cisco'; '00:17:5A' = 'Cisco'; '00:17:94' = 'Cisco'
    '00:17:95' = 'Cisco'; '00:18:18' = 'Cisco'; '00:18:19' = 'Cisco'
    '00:18:73' = 'Cisco'; '00:18:74' = 'Cisco'; '00:19:06' = 'Cisco'
    '00:19:07' = 'Cisco'; '00:19:2F' = 'Cisco'; '00:19:30' = 'Cisco'
    '00:1A:2F' = 'Cisco'; '00:1A:30' = 'Cisco'; '00:1A:6C' = 'Cisco'
    '00:1A:6D' = 'Cisco'; '00:1A:A1' = 'Cisco'; '00:1A:A2' = 'Cisco'
    '00:1B:0C' = 'Cisco'; '00:1B:0D' = 'Cisco'; '00:1B:2A' = 'Cisco'
    '00:1B:54' = 'Cisco'; '00:1B:67' = 'Cisco'; '00:1B:8F' = 'Cisco'
    '00:1B:D4' = 'Cisco'; '00:1C:0E' = 'Cisco'; '00:1C:0F' = 'Cisco'
    '00:1C:57' = 'Cisco'; '00:1C:58' = 'Cisco'; '2C:31:24' = 'Cisco'
    '58:97:1E' = 'Cisco'; 'D0:72:DC' = 'Cisco'; 'F0:78:16' = 'Cisco'
    '00:18:0A' = 'Cisco Meraki'; 'AC:17:C8' = 'Cisco Meraki'
    '34:56:FE' = 'Cisco Meraki'; '68:3A:1E' = 'Cisco Meraki'; 'E8:55:B4' = 'Cisco Meraki'
    # TP-Link (extensive)
    '14:CC:20' = 'TP-Link'; '14:CF:92' = 'TP-Link'; '18:A6:F7' = 'TP-Link'
    '1C:3B:F3' = 'TP-Link'; '24:69:68' = 'TP-Link'; '30:B5:C2' = 'TP-Link'
    '34:E8:94' = 'TP-Link'; '40:ED:00' = 'TP-Link'; '48:22:54' = 'TP-Link'
    '50:3E:AA' = 'TP-Link'; '50:C7:BF' = 'TP-Link'; '54:C8:0F' = 'TP-Link'
    '5C:A6:E6' = 'TP-Link'; '60:32:B1' = 'TP-Link'
    '64:56:01' = 'TP-Link'; '64:70:02' = 'TP-Link'; '6C:5A:B5' = 'TP-Link'
    '78:44:76' = 'TP-Link'; '78:8C:B5' = 'TP-Link'; '7C:8B:CA' = 'TP-Link'
    '80:89:17' = 'TP-Link'; '84:16:F9' = 'TP-Link'; '88:25:93' = 'TP-Link'
    '90:F6:52' = 'TP-Link'; '98:DA:C4' = 'TP-Link'
    'A8:42:A1' = 'TP-Link'; 'AC:84:C6' = 'TP-Link'; 'B0:4E:26' = 'TP-Link'
    'B0:95:75' = 'TP-Link'; 'B0:BE:76' = 'TP-Link'; 'C0:25:E9' = 'TP-Link'
    'C0:E3:FB' = 'TP-Link'; 'C4:E9:84' = 'TP-Link'; 'CC:32:E5' = 'TP-Link'
    'D4:6E:0E' = 'TP-Link'; 'D8:07:B6' = 'TP-Link'; 'D8:47:32' = 'TP-Link'
    'E4:C3:2A' = 'TP-Link'; 'E8:48:B8' = 'TP-Link'; 'EC:08:6B' = 'TP-Link'
    'F0:A7:31' = 'TP-Link'; 'F4:F2:6D' = 'TP-Link'; 'F8:D1:11' = 'TP-Link'
    # Netgear (extensive)
    '00:09:5B' = 'Netgear'; '00:0F:B5' = 'Netgear'; '00:14:6C' = 'Netgear'
    '00:1B:2F' = 'Netgear'; '00:1E:2A' = 'Netgear'; '00:1F:33' = 'Netgear'
    '00:22:3F' = 'Netgear'; '00:24:B2' = 'Netgear'; '00:26:F2' = 'Netgear'
    '04:A1:51' = 'Netgear'; '08:02:8E' = 'Netgear'; '08:36:C9' = 'Netgear'
    '10:0C:6B' = 'Netgear'; '10:DA:43' = 'Netgear'; '20:0D:B0' = 'Netgear'
    '20:4E:7F' = 'Netgear'; '28:80:88' = 'Netgear'; '28:C6:8E' = 'Netgear'
    '2C:B0:5D' = 'Netgear'; '30:46:9A' = 'Netgear'; '38:94:ED' = 'Netgear'
    '44:94:FC' = 'Netgear'; '4C:60:DE' = 'Netgear'; '6C:B0:CE' = 'Netgear'
    '84:1B:5E' = 'Netgear'; '8C:3B:AD' = 'Netgear'; 'A0:04:60' = 'Netgear'
    'A4:2B:8C' = 'Netgear'; 'B0:7F:B9' = 'Netgear'; 'B0:B9:8A' = 'Netgear'
    'C0:3F:0E' = 'Netgear'; 'C4:04:15' = 'Netgear'; 'CC:40:D0' = 'Netgear'
    'DC:EF:09' = 'Netgear'; 'E0:46:9A' = 'Netgear'; 'E0:91:F5' = 'Netgear'
    'E4:F4:C6' = 'Netgear'; 'F8:73:94' = 'Netgear'
    # D-Link
    '00:05:5D' = 'D-Link'; '00:0D:88' = 'D-Link'; '00:0F:3D' = 'D-Link'
    '00:11:95' = 'D-Link'; '00:13:46' = 'D-Link'; '00:15:E9' = 'D-Link'
    '00:17:9A' = 'D-Link'; '00:19:5B' = 'D-Link'; '00:1B:11' = 'D-Link'
    '00:1C:F0' = 'D-Link'; '00:1E:58' = 'D-Link'; '00:21:91' = 'D-Link'
    '00:22:B0' = 'D-Link'; '00:24:01' = 'D-Link'; '00:26:5A' = 'D-Link'
    '14:D6:4D' = 'D-Link'; '1C:7E:E5' = 'D-Link'; '28:10:7B' = 'D-Link'
    '34:08:04' = 'D-Link'; '78:54:2E' = 'D-Link'; '84:C9:B2' = 'D-Link'
    '90:94:E4' = 'D-Link'; 'B8:A3:86' = 'D-Link'; 'BC:F6:85' = 'D-Link'
    'C0:A0:BB' = 'D-Link'; 'C4:A8:1D' = 'D-Link'; 'C8:BE:19' = 'D-Link'
    'CC:B2:55' = 'D-Link'; 'F0:7D:68' = 'D-Link'; 'FC:75:16' = 'D-Link'
    # Linksys
    '00:04:5A' = 'Linksys'; '00:06:25' = 'Linksys'; '00:0C:41' = 'Linksys'
    '00:0F:66' = 'Linksys'; '00:12:17' = 'Linksys'; '00:14:BF' = 'Linksys'
    '00:18:39' = 'Linksys'; '00:18:F8' = 'Linksys'; '00:1A:70' = 'Linksys'
    '00:1C:10' = 'Linksys'; '00:1D:7E' = 'Linksys'; '00:1E:E5' = 'Linksys'
    '00:21:29' = 'Linksys'; '00:22:6B' = 'Linksys'; '00:23:69' = 'Linksys'
    '00:25:9C' = 'Linksys'; '20:AA:4B' = 'Linksys'; '58:6D:8F' = 'Linksys'
    'C0:56:27' = 'Linksys'
    # Ubiquiti
    '04:18:D6' = 'Ubiquiti'; '18:E8:29' = 'Ubiquiti'; '24:5A:4C' = 'Ubiquiti'
    '24:A4:3C' = 'Ubiquiti'; '44:D9:E7' = 'Ubiquiti'; '68:72:51' = 'Ubiquiti'
    '70:A7:41' = 'Ubiquiti'; '74:83:C2' = 'Ubiquiti'; '78:8A:20' = 'Ubiquiti'
    '80:2A:A8' = 'Ubiquiti'; '9C:05:D6' = 'Ubiquiti'; 'AC:8B:A9' = 'Ubiquiti'
    'B4:FB:E4' = 'Ubiquiti'; 'D0:21:F9' = 'Ubiquiti'; 'DC:9F:DB' = 'Ubiquiti'
    'E0:63:DA' = 'Ubiquiti'; 'F0:9F:C2' = 'Ubiquiti'; 'FC:EC:DA' = 'Ubiquiti'
    # MikroTik
    '00:0C:42' = 'MikroTik'; '48:8F:5A' = 'MikroTik'; '4C:5E:0C' = 'MikroTik'
    '64:D1:54' = 'MikroTik'; '6C:3B:6B' = 'MikroTik'; '74:4D:28' = 'MikroTik'
    'B8:69:F4' = 'MikroTik'; 'C4:AD:34' = 'MikroTik'; 'CC:2D:E0' = 'MikroTik'
    'D4:01:C3' = 'MikroTik'; 'D4:CA:6D' = 'MikroTik'; 'E4:8D:8C' = 'MikroTik'
    # Aruba / HPE Networking
    '00:0B:86' = 'Aruba'; '00:1A:1E' = 'Aruba'; '00:24:6C' = 'Aruba'
    '04:BD:88' = 'Aruba'; '18:64:72' = 'Aruba'; '20:4C:03' = 'Aruba'
    '24:DE:C6' = 'Aruba'; '40:E3:D6' = 'Aruba'; '6C:F3:7F' = 'Aruba'
    '84:D4:7E' = 'Aruba'; '94:B4:0F' = 'Aruba'; 'A8:BD:27' = 'Aruba'
    'AC:A3:1E' = 'Aruba'; 'B4:5D:50' = 'Aruba'; 'D8:C7:C8' = 'Aruba'
    # Ruckus
    '00:25:C4' = 'Ruckus'; '58:B6:33' = 'Ruckus'; '74:91:1A' = 'Ruckus'
    'A4:1B:C0' = 'Ruckus'; 'C4:01:7C' = 'Ruckus'; 'EC:8C:A2' = 'Ruckus'
    # Juniper
    '00:05:85' = 'Juniper'; '00:12:1E' = 'Juniper'; '00:1D:B5' = 'Juniper'
    '00:19:E2' = 'Juniper'; '00:21:59' = 'Juniper'; '00:22:83' = 'Juniper'
    '00:23:9C' = 'Juniper'; '00:24:DC' = 'Juniper'; '00:26:88' = 'Juniper'
    '28:8A:1C' = 'Juniper'; '2C:21:31' = 'Juniper'; '2C:6B:F5' = 'Juniper'
    '3C:61:04' = 'Juniper'; '40:A6:77' = 'Juniper'; '44:F4:77' = 'Juniper'
    '4C:96:14' = 'Juniper'; '54:E0:32' = 'Juniper'; '78:19:F7' = 'Juniper'
    '78:FE:3D' = 'Juniper'; '80:71:1F' = 'Juniper'; '84:18:88' = 'Juniper'
    '84:B5:9C' = 'Juniper'; '88:A2:5E' = 'Juniper'; '88:E0:F3' = 'Juniper'
    'AC:4B:C8' = 'Juniper'; 'CC:E1:7F' = 'Juniper'; 'F0:1C:2D' = 'Juniper'
    'F4:CC:55' = 'Juniper'; 'F8:C0:01' = 'Juniper'
    # Fortinet
    '00:09:0F' = 'Fortinet'; '08:5B:0E' = 'Fortinet'; '70:4C:A5' = 'Fortinet'
    '90:6C:AC' = 'Fortinet'; 'E8:1C:BA' = 'Fortinet'
    # SonicWall
    '00:06:B1' = 'SonicWall'; '00:40:10' = 'SonicWall'; 'C0:EA:E4' = 'SonicWall'
    # Palo Alto
    '00:1B:17' = 'Palo Alto'; 'D4:F5:27' = 'Palo Alto'; '00:86:9C' = 'Palo Alto'
    # Dell (extensive)
    '00:06:5B' = 'Dell'; '00:08:74' = 'Dell'; '00:0B:DB' = 'Dell'; '00:0D:56' = 'Dell'
    '00:0F:1F' = 'Dell'; '00:11:43' = 'Dell'; '00:12:3F' = 'Dell'; '00:13:72' = 'Dell'
    '00:14:22' = 'Dell'; '00:15:C5' = 'Dell'; '00:18:8B' = 'Dell'; '00:19:B9' = 'Dell'
    '00:1A:A0' = 'Dell'; '00:1C:23' = 'Dell'; '00:1D:09' = 'Dell'; '00:1E:4F' = 'Dell'
    '00:1E:C9' = 'Dell'; '00:21:70' = 'Dell'; '00:21:9B' = 'Dell'; '00:22:19' = 'Dell'
    '00:23:AE' = 'Dell'; '00:24:E8' = 'Dell'; '00:25:64' = 'Dell'; '00:26:B9' = 'Dell'
    '14:18:77' = 'Dell'; '14:B3:1F' = 'Dell'; '14:FE:B5' = 'Dell'; '18:03:73' = 'Dell'
    '18:66:DA' = 'Dell'; '18:A9:9B' = 'Dell'; '18:DB:F2' = 'Dell'; '1C:40:24' = 'Dell'
    '24:6E:96' = 'Dell'; '24:B6:FD' = 'Dell'; '28:F1:0E' = 'Dell'; '34:17:EB' = 'Dell'
    '34:E6:D7' = 'Dell'; '44:A8:42' = 'Dell'; '48:4D:7E' = 'Dell'; '50:9A:4C' = 'Dell'
    '54:9F:35' = 'Dell'; '5C:26:0A' = 'Dell'; '5C:F9:DD' = 'Dell'; '74:86:7A' = 'Dell'
    '74:E6:E2' = 'Dell'; '78:2B:CB' = 'Dell'; '80:18:44' = 'Dell'; '84:2B:2B' = 'Dell'
    'A4:1F:72' = 'Dell'; 'A4:BA:DB' = 'Dell'; 'B0:83:FE' = 'Dell'; 'B4:E1:0F' = 'Dell'
    'B8:2A:72' = 'Dell'; 'BC:30:5B' = 'Dell'; 'C8:1F:66' = 'Dell'; 'D0:67:E5' = 'Dell'
    'D4:81:D7' = 'Dell'; 'D4:BE:D9' = 'Dell'; 'EC:F4:BB' = 'Dell'
    'F4:8E:38' = 'Dell'; 'F8:BC:12' = 'Dell'; 'F8:CA:B8' = 'Dell'; 'F8:DB:88' = 'Dell'
    # HP / HPE (extensive)
    '00:01:E6' = 'HP'; '00:02:A5' = 'HP'; '00:04:EA' = 'HP'; '00:08:02' = 'HP'
    '00:0A:57' = 'HP'; '00:0B:CD' = 'HP'; '00:0D:9D' = 'HP'; '00:0E:7F' = 'HP'
    '00:0F:20' = 'HP'; '00:0F:61' = 'HP'; '00:10:83' = 'HP'; '00:11:0A' = 'HP'
    '00:11:85' = 'HP'; '00:12:79' = 'HP'; '00:13:21' = 'HP'; '00:14:38' = 'HP'
    '00:14:C2' = 'HP'; '00:15:60' = 'HP'; '00:16:35' = 'HP'; '00:17:08' = 'HP'
    '00:17:A4' = 'HP'; '00:18:FE' = 'HP'; '00:19:BB' = 'HP'; '00:1A:4B' = 'HP'
    '00:1B:78' = 'HP'; '00:1C:C4' = 'HP'; '00:1E:0B' = 'HP'; '00:1F:29' = 'HP'
    '00:21:5A' = 'HP'; '00:22:64' = 'HP'; '00:23:7D' = 'HP'; '00:24:81' = 'HP'
    '00:25:B3' = 'HP'; '00:26:55' = 'HP'; '00:27:0D' = 'HP'; '08:00:09' = 'HP'
    '10:00:5A' = 'HP'; '10:1F:74' = 'HP'; '10:60:4B' = 'HP'; '14:02:EC' = 'HP'
    '14:58:D0' = 'HP'; '18:A9:05' = 'HP'; '1C:C1:DE' = 'HP'; '1C:98:EC' = 'HP'
    '24:BE:05' = 'HP'; '28:80:23' = 'HP'; '28:92:4A' = 'HP'; '2C:23:3A' = 'HP'
    '2C:27:D7' = 'HP'; '2C:41:38' = 'HP'; '2C:44:FD' = 'HP'; '2C:59:E5' = 'HP'
    '30:8D:99' = 'HP'; '30:E1:71' = 'HP'; '34:64:A9' = 'HP'; '38:63:BB' = 'HP'
    '38:EA:A7' = 'HP'; '3C:52:82' = 'HP'; '3C:A8:2A' = 'HP'; '3C:D9:2B' = 'HP'
    '40:B0:34' = 'HP'; '44:31:92' = 'HP'; '44:48:C1' = 'HP'; '48:0F:CF' = 'HP'
    '4C:39:09' = 'HP'; '50:65:F3' = 'HP'; '58:20:B1' = 'HP'; '5C:B9:01' = 'HP'
    '64:51:06' = 'HP'; '68:B5:99' = 'HP'; '6C:3B:E5' = 'HP'; '70:10:6F' = 'HP'
    '74:46:A0' = 'HP'; '78:48:59' = 'HP'; '78:AC:C0' = 'HP'; '80:C1:6E' = 'HP'
    '84:34:97' = 'HP'; '88:51:FB' = 'HP'; '8C:DC:D4' = 'HP'; '94:57:A5' = 'HP'
    '98:E7:F4' = 'HP'; '9C:8E:99' = 'HP'; 'A0:1D:48' = 'HP'; 'A0:2B:B8' = 'HP'
    'A0:48:1C' = 'HP'; 'A0:D3:C1' = 'HP'; 'A4:5D:36' = 'HP'; 'AC:16:2D' = 'HP'
    'B0:5A:DA' = 'HP'; 'B4:39:D6' = 'HP'; 'B4:B5:2F' = 'HP'; 'B8:AF:67' = 'HP'
    'C0:91:34' = 'HP'; 'C4:34:6B' = 'HP'; 'C8:B5:AD' = 'HP'; 'D0:7E:28' = 'HP'
    'D8:9D:67' = 'HP'; 'DC:4A:3E' = 'HP'; 'E4:11:5B' = 'HP'
    'E8:39:35' = 'HP'; 'E8:F7:24' = 'HP'; 'EC:B1:D7' = 'HP'; 'F0:62:81' = 'HP'
    'F0:92:1C' = 'HP'; 'F4:03:43' = 'HP'; 'F4:CE:46' = 'HP'; 'FC:15:B4' = 'HP'
    # Lenovo (extensive)
    '00:06:1B' = 'Lenovo'; '00:09:2D' = 'Lenovo'
    '00:21:CC' = 'Lenovo'; '28:D2:44' = 'Lenovo'
    '38:D5:47' = 'Lenovo'; '48:2A:E3' = 'Lenovo'
    '50:7B:9D' = 'Lenovo'; '54:EE:75' = 'Lenovo'
    '60:D8:19' = 'Lenovo'; '6C:2B:59' = 'Lenovo'; '70:5A:0F' = 'Lenovo'
    '78:E3:B5' = 'Lenovo'; '7C:7A:91' = 'Lenovo'
    '84:7B:EB' = 'Lenovo'; '8C:16:45' = 'Lenovo'
    '90:2E:16' = 'Lenovo'; '98:FA:9B' = 'Lenovo'
    'A8:1E:84' = 'Lenovo'; 'B8:76:3F' = 'Lenovo'
    'C8:5B:76' = 'Lenovo'; 'CC:3D:82' = 'Lenovo'
    'E0:94:67' = 'Lenovo'; 'E4:54:E8' = 'Lenovo'
    'E8:6A:64' = 'Lenovo'; 'F0:03:8C' = 'Lenovo'; 'F8:2F:A8' = 'Lenovo'
    # Apple (extensive)
    '00:03:93' = 'Apple'; '00:05:02' = 'Apple'; '00:0A:27' = 'Apple'
    '00:0A:95' = 'Apple'; '00:0D:93' = 'Apple'; '00:10:FA' = 'Apple'
    '00:11:24' = 'Apple'; '00:14:51' = 'Apple'; '00:16:CB' = 'Apple'
    '00:17:F2' = 'Apple'; '00:19:E3' = 'Apple'; '00:1B:63' = 'Apple'
    '00:1C:B3' = 'Apple'; '00:1D:4F' = 'Apple'; '00:1E:52' = 'Apple'
    '00:1E:C2' = 'Apple'; '00:1F:5B' = 'Apple'; '00:1F:F3' = 'Apple'
    '00:21:E9' = 'Apple'; '00:22:41' = 'Apple'; '00:23:12' = 'Apple'
    '00:23:32' = 'Apple'; '00:23:6C' = 'Apple'; '00:23:DF' = 'Apple'
    '00:24:36' = 'Apple'; '00:25:00' = 'Apple'; '00:25:4B' = 'Apple'
    '00:25:BC' = 'Apple'; '00:26:08' = 'Apple'; '00:26:4A' = 'Apple'
    '00:26:B0' = 'Apple'; '00:26:BB' = 'Apple'; '04:0C:CE' = 'Apple'
    '04:15:52' = 'Apple'; '04:1E:64' = 'Apple'; '04:26:65' = 'Apple'
    '04:48:9A' = 'Apple'; '04:54:53' = 'Apple'; '04:DB:56' = 'Apple'
    '04:E5:36' = 'Apple'; '04:F1:3E' = 'Apple'; '08:66:98' = 'Apple'
    '08:70:45' = 'Apple'; '0C:4D:E9' = 'Apple'; '0C:74:C2' = 'Apple'
    '10:40:F3' = 'Apple'; '10:9A:DD' = 'Apple'; '10:DD:B1' = 'Apple'
    '14:10:9F' = 'Apple'; '14:99:E2' = 'Apple'; '18:20:32' = 'Apple'
    '18:34:51' = 'Apple'; '18:65:90' = 'Apple'; '18:AF:61' = 'Apple'
    '18:E7:F4' = 'Apple'; '1C:1A:C0' = 'Apple'; '1C:36:BB' = 'Apple'
    '20:7D:74' = 'Apple'; '20:78:F0' = 'Apple'; '20:AB:37' = 'Apple'
    '24:A2:E1' = 'Apple'; '24:AB:81' = 'Apple'; '28:37:37' = 'Apple'
    '28:6A:BA' = 'Apple'; '28:CF:DA' = 'Apple'; '28:CF:E9' = 'Apple'
    '2C:B4:3A' = 'Apple'; '2C:F0:A2' = 'Apple'; '2C:F0:EE' = 'Apple'
    '30:63:6B' = 'Apple'; '34:08:BC' = 'Apple'; '34:12:98' = 'Apple'
    '34:36:3B' = 'Apple'; '34:C0:59' = 'Apple'; '38:48:4C' = 'Apple'
    '3C:07:54' = 'Apple'; '3C:15:C2' = 'Apple'
    '3C:E0:72' = 'Apple'; '40:33:1A' = 'Apple'; '40:A6:D9' = 'Apple'
    '44:2A:60' = 'Apple'; '44:D8:84' = 'Apple'; '48:60:BC' = 'Apple'
    '4C:57:CA' = 'Apple'; '4C:74:BF' = 'Apple'; '4C:8D:79' = 'Apple'
    '50:32:75' = 'Apple'; '54:26:96' = 'Apple'; '54:AE:27' = 'Apple'
    '54:EA:A8' = 'Apple'; '58:40:4E' = 'Apple'; '58:55:CA' = 'Apple'
    '5C:59:48' = 'Apple'; '5C:F9:38' = 'Apple'; '60:03:08' = 'Apple'
    '60:C5:47' = 'Apple'; '60:D9:C7' = 'Apple'; '60:F8:1D' = 'Apple'
    '64:76:BA' = 'Apple'; '64:A5:C3' = 'Apple'; '64:E6:82' = 'Apple'
    '68:5B:35' = 'Apple'; '68:96:7B' = 'Apple'; '68:AB:1E' = 'Apple'
    '6C:40:08' = 'Apple'; '6C:70:9F' = 'Apple'; '6C:72:E7' = 'Apple'
    '6C:94:F8' = 'Apple'; '70:11:24' = 'Apple'; '70:56:81' = 'Apple'
    '70:CD:60' = 'Apple'; '70:DE:E2' = 'Apple'; '70:EC:E4' = 'Apple'
    '74:E1:B6' = 'Apple'; '78:31:C1' = 'Apple'; '78:6C:1C' = 'Apple'
    '78:7E:61' = 'Apple'; '78:CA:39' = 'Apple'; '7C:01:0A' = 'Apple'
    '7C:04:D0' = 'Apple'; '7C:6D:62' = 'Apple'; '7C:C3:A1' = 'Apple'
    '7C:D1:C3' = 'Apple'; '80:49:71' = 'Apple'; '80:92:9F' = 'Apple'
    '80:E6:50' = 'Apple'; '84:38:35' = 'Apple'; '84:78:8B' = 'Apple'
    '84:85:06' = 'Apple'; '84:FC:FE' = 'Apple'; '88:63:DF' = 'Apple'
    '88:66:A5' = 'Apple'; '88:C6:63' = 'Apple'; '8C:29:37' = 'Apple'
    '8C:58:77' = 'Apple'; '8C:7C:92' = 'Apple'; '8C:85:90' = 'Apple'
    '90:27:E4' = 'Apple'; '90:72:40' = 'Apple'; '90:8D:6C' = 'Apple'
    '90:B2:1F' = 'Apple'; '90:B9:31' = 'Apple'; '90:FD:61' = 'Apple'
    '94:E9:6A' = 'Apple'; '98:01:A7' = 'Apple'; '98:03:D8' = 'Apple'
    '98:5A:EB' = 'Apple'; '98:B8:E3' = 'Apple'; '98:D6:BB' = 'Apple'
    '98:F0:AB' = 'Apple'; '98:FE:94' = 'Apple'; '9C:04:EB' = 'Apple'
    '9C:20:7B' = 'Apple'; '9C:35:EB' = 'Apple'; 'A0:99:9B' = 'Apple'
    'A0:D7:95' = 'Apple'; 'A4:67:06' = 'Apple'; 'A4:B1:97' = 'Apple'
    'A4:D1:8C' = 'Apple'; 'A8:20:66' = 'Apple'; 'A8:5C:2C' = 'Apple'
    'A8:86:DD' = 'Apple'; 'A8:96:8A' = 'Apple'; 'AC:29:3A' = 'Apple'
    'AC:3C:0B' = 'Apple'; 'AC:87:A3' = 'Apple'; 'AC:BC:32' = 'Apple'
    'B0:34:95' = 'Apple'; 'B0:65:BD' = 'Apple'; 'B0:70:2D' = 'Apple'
    'B4:18:D1' = 'Apple'; 'B4:F0:AB' = 'Apple'; 'B8:09:8A' = 'Apple'
    'B8:17:C2' = 'Apple'; 'B8:41:A4' = 'Apple'; 'B8:C1:11' = 'Apple'
    'B8:E8:56' = 'Apple'; 'B8:F6:B1' = 'Apple'; 'B8:FF:61' = 'Apple'
    'BC:3B:AF' = 'Apple'; 'BC:52:B7' = 'Apple'; 'BC:54:36' = 'Apple'
    'BC:67:78' = 'Apple'; 'BC:A9:20' = 'Apple'; 'BC:EC:5D' = 'Apple'
    'C0:63:94' = 'Apple'; 'C0:84:7A' = 'Apple'; 'C0:9F:42' = 'Apple'
    'C0:CC:F8' = 'Apple'; 'C0:D0:12' = 'Apple'; 'C4:2C:03' = 'Apple'
    'C8:2A:14' = 'Apple'; 'C8:33:4B' = 'Apple'; 'C8:69:CD' = 'Apple'
    'C8:B5:B7' = 'Apple'; 'CC:08:8D' = 'Apple'; 'CC:20:E8' = 'Apple'
    'CC:25:EF' = 'Apple'; 'CC:78:5F' = 'Apple'; 'D0:25:98' = 'Apple'
    'D0:33:11' = 'Apple'; 'D0:4F:7E' = 'Apple'; 'D0:C5:F3' = 'Apple'
    'D4:61:9D' = 'Apple'; 'D4:F4:6F' = 'Apple'; 'D8:1D:72' = 'Apple'
    'D8:30:62' = 'Apple'; 'D8:96:95' = 'Apple'; 'D8:9E:3F' = 'Apple'
    'D8:BB:2C' = 'Apple'; 'D8:CF:9C' = 'Apple'; 'DC:2B:61' = 'Apple'
    'DC:37:14' = 'Apple'; 'DC:56:E7' = 'Apple'; 'DC:86:D8' = 'Apple'
    'DC:A4:CA' = 'Apple'; 'E0:5F:45' = 'Apple'; 'E0:66:78' = 'Apple'
    'E0:AC:CB' = 'Apple'; 'E0:B5:2D' = 'Apple'; 'E0:B9:BA' = 'Apple'
    'E0:C7:67' = 'Apple'; 'E0:F5:C6' = 'Apple'; 'E4:25:E7' = 'Apple'
    'E4:8B:7F' = 'Apple'; 'E4:C6:3D' = 'Apple'; 'E4:CE:8F' = 'Apple'
    'E8:04:0B' = 'Apple'; 'E8:06:88' = 'Apple'; 'E8:80:2E' = 'Apple'
    'EC:35:86' = 'Apple'; 'F0:18:98' = 'Apple'; 'F0:24:75' = 'Apple'
    'F0:99:BF' = 'Apple'; 'F0:B4:79' = 'Apple'; 'F0:C1:F1' = 'Apple'
    'F0:CB:A1' = 'Apple'; 'F0:D1:A9' = 'Apple'; 'F0:DB:E2' = 'Apple'
    'F0:DC:E2' = 'Apple'; 'F4:1B:A1' = 'Apple'; 'F4:37:B7' = 'Apple'
    'F4:F1:5A' = 'Apple'; 'F4:F9:51' = 'Apple'; 'F8:1E:DF' = 'Apple'
    'F8:27:93' = 'Apple'; 'FC:25:3F' = 'Apple'; 'FC:E9:98' = 'Apple'
    # ASUS
    '00:0C:6E' = 'ASUS'; '00:0E:A6' = 'ASUS'; '00:11:2F' = 'ASUS'
    '00:11:D8' = 'ASUS'; '00:13:D4' = 'ASUS'; '00:15:F2' = 'ASUS'
    '00:17:31' = 'ASUS'; '00:18:F3' = 'ASUS'; '00:1A:92' = 'ASUS'
    '00:1D:60' = 'ASUS'; '00:1E:8C' = 'ASUS'; '00:1F:C6' = 'ASUS'
    '00:22:15' = 'ASUS'; '00:23:54' = 'ASUS'; '00:24:8C' = 'ASUS'
    '00:25:22' = 'ASUS'; '00:26:18' = 'ASUS'; '04:92:26' = 'ASUS'
    '08:60:6E' = 'ASUS'; '08:62:66' = 'ASUS'; '0C:9D:92' = 'ASUS'
    '10:7B:44' = 'ASUS'; '10:BF:48' = 'ASUS'; '10:C3:7B' = 'ASUS'
    '14:DA:E9' = 'ASUS'; '14:DD:A9' = 'ASUS'; '1C:87:2C' = 'ASUS'
    '1C:B7:2C' = 'ASUS'; '20:CF:30' = 'ASUS'; '2C:4D:54' = 'ASUS'
    '2C:56:DC' = 'ASUS'; '2C:FD:A1' = 'ASUS'; '30:85:A9' = 'ASUS'
    '34:97:F6' = 'ASUS'; '38:2C:4A' = 'ASUS'
    '3C:7C:3F' = 'ASUS'; '40:B0:76' = 'ASUS'; '48:5B:39' = 'ASUS'
    '50:46:5D' = 'ASUS'; '54:04:A6' = 'ASUS'; '60:45:CB' = 'ASUS'
    '74:D0:2B' = 'ASUS'; '90:E6:BA' = 'ASUS'
    'AC:22:0B' = 'ASUS'; 'B0:6E:BF' = 'ASUS'; 'BC:AE:C5' = 'ASUS'
    'C8:60:00' = 'ASUS'; 'D4:5D:64' = 'ASUS'; 'E0:3F:49' = 'ASUS'
    'F0:79:59' = 'ASUS'; 'F4:6D:04' = 'ASUS'; 'FC:34:97' = 'ASUS'
    # Samsung (extensive)
    '00:07:AB' = 'Samsung'; '00:0D:E5' = 'Samsung'; '00:12:FB' = 'Samsung'
    '00:15:99' = 'Samsung'; '00:16:32' = 'Samsung'; '00:17:C9' = 'Samsung'
    '00:17:D5' = 'Samsung'; '00:18:AF' = 'Samsung'; '00:1A:8A' = 'Samsung'
    '00:1B:98' = 'Samsung'; '00:1C:43' = 'Samsung'; '00:1D:25' = 'Samsung'
    '00:1D:F6' = 'Samsung'; '00:1E:E1' = 'Samsung'; '00:1E:E2' = 'Samsung'
    '00:1F:CC' = 'Samsung'; '00:1F:CD' = 'Samsung'; '00:21:19' = 'Samsung'
    '00:21:D1' = 'Samsung'; '00:21:D2' = 'Samsung'; '00:23:39' = 'Samsung'
    '00:23:3A' = 'Samsung'; '00:23:99' = 'Samsung'; '00:23:D6' = 'Samsung'
    '00:23:D7' = 'Samsung'; '00:24:54' = 'Samsung'; '00:24:90' = 'Samsung'
    '00:24:91' = 'Samsung'; '00:24:E9' = 'Samsung'; '00:25:66' = 'Samsung'
    '00:25:67' = 'Samsung'; '00:26:37' = 'Samsung'; '00:26:5D' = 'Samsung'
    '08:37:3D' = 'Samsung'; '08:D4:2B' = 'Samsung'; '0C:14:20' = 'Samsung'
    '10:D5:42' = 'Samsung'; '14:49:E0' = 'Samsung'; '14:89:FD' = 'Samsung'
    '18:22:7E' = 'Samsung'; '18:67:B0' = 'Samsung'; '18:89:5B' = 'Samsung'
    '1C:5A:6B' = 'Samsung'; '1C:66:AA' = 'Samsung'; '20:13:E0' = 'Samsung'
    '24:4B:03' = 'Samsung'; '28:98:7B' = 'Samsung'; '28:CC:01' = 'Samsung'
    '2C:AE:2B' = 'Samsung'; '30:CD:A7' = 'Samsung'; '30:D6:C9' = 'Samsung'
    '34:14:5F' = 'Samsung'; '34:C3:AC' = 'Samsung'; '38:01:97' = 'Samsung'
    '38:0A:94' = 'Samsung'; '38:16:D1' = 'Samsung'; '3C:62:00' = 'Samsung'
    '40:0E:85' = 'Samsung'; '44:F4:59' = 'Samsung'; '48:44:F7' = 'Samsung'
    '4C:BC:42' = 'Samsung'; '50:01:BB' = 'Samsung'; '50:3D:A1' = 'Samsung'
    '50:B7:C3' = 'Samsung'; '50:F5:20' = 'Samsung'; '54:40:AD' = 'Samsung'
    '54:92:BE' = 'Samsung'; '58:C3:8B' = 'Samsung'; '5C:0A:5B' = 'Samsung'
    '5C:3C:27' = 'Samsung'; '60:A1:0A' = 'Samsung'; '64:77:91' = 'Samsung'
    '6C:F3:73' = 'Samsung'; '78:25:AD' = 'Samsung'; '78:47:1D' = 'Samsung'
    '78:52:1A' = 'Samsung'; '7C:0B:C6' = 'Samsung'; '7C:F8:54' = 'Samsung'
    '80:65:6D' = 'Samsung'; '84:25:DB' = 'Samsung'; '84:38:38' = 'Samsung'
    '84:55:A5' = 'Samsung'; '84:A4:66' = 'Samsung'; '88:32:9B' = 'Samsung'
    '8C:71:F8' = 'Samsung'; '8C:77:12' = 'Samsung'; '90:00:DB' = 'Samsung'
    '94:01:C2' = 'Samsung'; '94:35:0A' = 'Samsung'; '94:51:03' = 'Samsung'
    '98:0C:82' = 'Samsung'; '98:52:B1' = 'Samsung'; '9C:02:98' = 'Samsung'
    'A0:07:98' = 'Samsung'; 'A0:82:1F' = 'Samsung'; 'A4:84:31' = 'Samsung'
    'A8:06:00' = 'Samsung'; 'A8:F2:74' = 'Samsung'; 'AC:5F:3E' = 'Samsung'
    'B0:47:BF' = 'Samsung'; 'B4:3A:28' = 'Samsung'; 'B4:79:A7' = 'Samsung'
    'B8:57:D8' = 'Samsung'; 'BC:14:EF' = 'Samsung'; 'BC:44:86' = 'Samsung'
    'BC:72:B1' = 'Samsung'; 'C0:BD:D1' = 'Samsung'; 'C4:73:1E' = 'Samsung'
    'C8:BA:94' = 'Samsung'; 'CC:07:AB' = 'Samsung'; 'D0:22:BE' = 'Samsung'
    'D0:87:E2' = 'Samsung'; 'D4:88:90' = 'Samsung'; 'DC:71:44' = 'Samsung'
    'E4:58:B8' = 'Samsung'; 'E4:7C:F9' = 'Samsung'; 'E8:3A:12' = 'Samsung'
    'EC:1F:72' = 'Samsung'; 'F0:25:B7' = 'Samsung'; 'F0:5B:7B' = 'Samsung'
    'F4:09:D8' = 'Samsung'; 'F4:42:8F' = 'Samsung'; 'F8:04:2E' = 'Samsung'
    'FC:A1:3E' = 'Samsung'; 'FC:F1:36' = 'Samsung'
    # Microsoft
    '00:50:F2' = 'Microsoft'; '28:18:78' = 'Microsoft'
    '00:12:5A' = 'Microsoft'; '00:17:FA' = 'Microsoft'
    '00:22:48' = 'Microsoft'; '00:25:AE' = 'Microsoft'
    '58:82:A8' = 'Microsoft'; '7C:ED:8D' = 'Microsoft'
    '98:5F:D3' = 'Microsoft'; 'B4:0E:DE' = 'Microsoft'; 'C8:3F:26' = 'Microsoft'
    'DC:53:60' = 'Microsoft'
    # Printers - Brother
    '00:1B:A9' = 'Brother'; '00:80:77' = 'Brother'; '30:05:5C' = 'Brother'
    '34:6F:24' = 'Brother'; '38:4B:76' = 'Brother'
    '40:B8:9A' = 'Brother'; 'AC:12:2C' = 'Brother'
    # Printers - Canon
    '00:00:85' = 'Canon'; '00:1E:8F' = 'Canon'; '00:BB:C1' = 'Canon'
    '18:0C:AC' = 'Canon'; '1C:BD:B9' = 'Canon'; '2C:9E:FC' = 'Canon'
    '3C:A9:F4' = 'Canon'
    '54:CF:6D' = 'Canon'; '60:12:8B' = 'Canon'; '64:1C:AE' = 'Canon'
    '88:87:17' = 'Canon'; 'A0:ED:CD' = 'Canon'; 'C4:AC:59' = 'Canon'
    'CC:9E:A2' = 'Canon'; 'F4:81:39' = 'Canon'
    # Printers - Epson
    '00:00:48' = 'Epson'; '00:1B:C5' = 'Epson'; '00:26:AB' = 'Epson'
    'AC:18:26' = 'Epson'; '44:D2:44' = 'Epson'; '64:EB:8C' = 'Epson'
    '80:77:31' = 'Epson'; 'A4:EE:57' = 'Epson'
    'C8:2C:2B' = 'Epson'; 'E8:AB:F3' = 'Epson'
    # Printers - Xerox / Ricoh / Lexmark / Konica / Kyocera / Sharp
    '00:00:AA' = 'Xerox'; '00:00:74' = 'Xerox'; '64:00:F1' = 'Xerox'
    '9C:93:4E' = 'Xerox'; '08:00:37' = 'Xerox'; 'D4:20:6D' = 'Xerox'
    '00:26:73' = 'Ricoh'; '48:A4:72' = 'Ricoh'
    '60:6B:BD' = 'Ricoh'; '74:E5:43' = 'Ricoh'; 'A8:6B:AD' = 'Ricoh'
    'CC:FA:00' = 'Ricoh'; 'EC:82:63' = 'Ricoh'
    '00:20:00' = 'Lexmark'; '00:04:00' = 'Lexmark'; '00:21:B7' = 'Lexmark'
    '00:50:AA' = 'Konica Minolta'
    '78:9E:F0' = 'Konica Minolta'; '9C:30:5B' = 'Konica Minolta'
    '00:C0:EE' = 'Kyocera'; '00:17:C8' = 'Kyocera'; '50:76:AF' = 'Kyocera'
    '94:DE:80' = 'Kyocera'; 'C8:94:BB' = 'Kyocera'
    '00:00:3B' = 'Sharp'; '00:22:F7' = 'Sharp'; '00:08:15' = 'Sharp'
    '70:F0:87' = 'Sharp'; 'A0:6F:AA' = 'Sharp'
    # Huawei (extensive)
    '00:18:82' = 'Huawei'; '00:1E:10' = 'Huawei'; '00:25:9E' = 'Huawei'
    '00:46:4B' = 'Huawei'; '00:66:4B' = 'Huawei'; '00:E0:FC' = 'Huawei'
    '04:02:1F' = 'Huawei'; '04:B0:E7' = 'Huawei'; '04:BD:70' = 'Huawei'
    '04:C0:6F' = 'Huawei'; '04:F9:38' = 'Huawei'; '08:19:A6' = 'Huawei'
    '08:63:61' = 'Huawei'; '0C:37:DC' = 'Huawei'; '0C:96:BF' = 'Huawei'
    '10:47:80' = 'Huawei'; '10:C6:1F' = 'Huawei'; '14:B9:68' = 'Huawei'
    '20:08:ED' = 'Huawei'; '20:0B:C7' = 'Huawei'; '20:F3:A3' = 'Huawei'
    '24:09:95' = 'Huawei'; '24:44:27' = 'Huawei'; '24:69:A5' = 'Huawei'
    '28:31:52' = 'Huawei'; '28:6E:D4' = 'Huawei'; '2C:9D:1E' = 'Huawei'
    '30:D1:7E' = 'Huawei'; '34:CD:BE' = 'Huawei'; '38:4C:4F' = 'Huawei'
    '3C:47:11' = 'Huawei'; '3C:FA:43' = 'Huawei'; '40:4D:8E' = 'Huawei'
    '44:55:B1' = 'Huawei'; '48:46:FB' = 'Huawei'; '48:AD:08' = 'Huawei'
    '4C:1F:CC' = 'Huawei'; '4C:8B:EF' = 'Huawei'; '4C:B1:6C' = 'Huawei'
    '50:A7:2B' = 'Huawei'; '54:A5:1B' = 'Huawei'; '58:2A:F7' = 'Huawei'
    '5C:7D:5E' = 'Huawei'; '5C:B4:3E' = 'Huawei'; '60:DE:44' = 'Huawei'
    '60:E7:01' = 'Huawei'; '64:16:F0' = 'Huawei'; '68:A0:F6' = 'Huawei'
    '70:72:3C' = 'Huawei'; '70:7B:E8' = 'Huawei'; '78:D7:52' = 'Huawei'
    '80:B6:86' = 'Huawei'; '80:D0:9B' = 'Huawei'; '88:53:D4' = 'Huawei'
    '88:A2:D7' = 'Huawei'; '8C:34:FD' = 'Huawei'; '8C:EA:1B' = 'Huawei'
    '90:17:AC' = 'Huawei'; '94:04:9C' = 'Huawei'; '94:77:2B' = 'Huawei'
    '98:E7:F5' = 'Huawei'; 'A8:CA:7B' = 'Huawei'; 'AC:CF:23' = 'Huawei'
    'B4:15:13' = 'Huawei'; 'B4:A9:FC' = 'Huawei'; 'BC:25:E0' = 'Huawei'
    'C0:70:09' = 'Huawei'; 'C4:07:2F' = 'Huawei'; 'C4:86:E9' = 'Huawei'
    'CC:53:B5' = 'Huawei'; 'D0:7A:B5' = 'Huawei'; 'D4:61:FE' = 'Huawei'
    'D4:6A:A8' = 'Huawei'; 'D8:49:0B' = 'Huawei'; 'DC:D2:FC' = 'Huawei'
    'E0:19:1D' = 'Huawei'; 'E0:24:7F' = 'Huawei'; 'E0:97:96' = 'Huawei'
    'E4:68:A3' = 'Huawei'; 'E8:08:8B' = 'Huawei'; 'E8:CD:2D' = 'Huawei'
    'F4:55:9C' = 'Huawei'; 'F4:C7:14' = 'Huawei'; 'F8:01:13' = 'Huawei'
    'F8:4A:BF' = 'Huawei'; 'FC:48:EF' = 'Huawei'
    # ZTE
    '00:19:C6' = 'ZTE'; '00:1A:2B' = 'ZTE'; '00:22:93' = 'ZTE'
    '00:26:ED' = 'ZTE'; '08:18:1A' = 'ZTE'; '18:68:CB' = 'ZTE'
    '30:D3:86' = 'ZTE'; '34:4B:50' = 'ZTE'; '38:D8:2F' = 'ZTE'
    '54:22:F8' = 'ZTE'; '58:68:5D' = 'ZTE'; '64:13:6C' = 'ZTE'
    '70:9F:2D' = 'ZTE'; '84:74:2A' = 'ZTE'; 'C8:64:C7' = 'ZTE'
    'CC:1A:FA' = 'ZTE'; 'D0:15:4A' = 'ZTE'; 'D4:6B:A6' = 'ZTE'
    # Xiaomi
    '00:9E:C8' = 'Xiaomi'; '04:CF:8C' = 'Xiaomi'; '0C:1D:AF' = 'Xiaomi'
    '10:2A:B3' = 'Xiaomi'; '14:F6:5A' = 'Xiaomi'; '18:59:36' = 'Xiaomi'
    '20:82:C0' = 'Xiaomi'; '28:6C:07' = 'Xiaomi'; '34:CE:00' = 'Xiaomi'
    '38:A4:ED' = 'Xiaomi'; '3C:BD:3E' = 'Xiaomi'; '50:64:2B' = 'Xiaomi'
    '58:44:98' = 'Xiaomi'; '64:B4:73' = 'Xiaomi'; '74:23:44' = 'Xiaomi'
    '74:51:BA' = 'Xiaomi'; '78:11:DC' = 'Xiaomi'
    '7C:1D:D9' = 'Xiaomi'; '84:F3:EB' = 'Xiaomi'; '8C:DE:F9' = 'Xiaomi'
    '98:FA:E3' = 'Xiaomi'; 'A4:77:33' = 'Xiaomi'; 'AC:C1:EE' = 'Xiaomi'
    'B0:E2:35' = 'Xiaomi'; 'C4:0B:CB' = 'Xiaomi'
    'E4:7E:66' = 'Xiaomi'; 'F0:B4:29' = 'Xiaomi'; 'F8:A4:5F' = 'Xiaomi'
    # IoT / NAS / Camera
    'B8:27:EB' = 'Raspberry Pi'; 'DC:A6:32' = 'Raspberry Pi'; 'E4:5F:01' = 'Raspberry Pi'
    '2C:CF:67' = 'Raspberry Pi'; 'D8:3A:DD' = 'Raspberry Pi'
    '00:11:32' = 'Synology'; '00:09:07' = 'Synology'
    '00:08:9B' = 'QNAP'; '24:5E:BE' = 'QNAP'
    'C0:56:E3' = 'Hikvision'; '44:19:B6' = 'Hikvision'; '28:57:BE' = 'Hikvision'
    '4C:BD:8F' = 'Hikvision'; '54:C4:15' = 'Hikvision'
    '64:E8:4F' = 'Hikvision'; '74:DA:88' = 'Hikvision'; '80:A2:35' = 'Hikvision'
    '8C:E7:48' = 'Hikvision'; 'A0:66:10' = 'Hikvision'; 'BC:AD:28' = 'Hikvision'
    'C0:51:7E' = 'Hikvision'; 'E0:AB:FE' = 'Hikvision'
    '3C:EF:8C' = 'Dahua'; 'A0:BD:1D' = 'Dahua'; 'E0:50:8B' = 'Dahua'
    '34:A2:A2' = 'Dahua'; '40:E2:36' = 'Dahua'; '4C:11:BF' = 'Dahua'
    '90:02:A9' = 'Dahua'; 'B0:A7:32' = 'Dahua'; 'C0:39:5A' = 'Dahua'
    # Google / Amazon / Sonos
    '08:9E:08' = 'Google'; '18:D6:C7' = 'Google'; '20:DF:B9' = 'Google'
    '30:FD:38' = 'Google'; '3C:5A:B4' = 'Google'; '54:60:09' = 'Google'
    '60:B7:6E' = 'Google'; '94:EB:2C' = 'Google'
    'D4:F5:47' = 'Google'; 'F4:F5:D8' = 'Google'; 'F4:F5:E8' = 'Google'
    '00:FC:8B' = 'Amazon'; '10:CE:A9' = 'Amazon'; '14:91:82' = 'Amazon'
    '18:74:2E' = 'Amazon'; '34:D2:70' = 'Amazon'; '38:F7:3D' = 'Amazon'
    '40:B4:CD' = 'Amazon'; '44:00:49' = 'Amazon'; '4C:EF:C0' = 'Amazon'
    '50:DC:E7' = 'Amazon'; '68:37:E9' = 'Amazon'; '68:54:FD' = 'Amazon'
    '6C:56:97' = 'Amazon'; '74:75:48' = 'Amazon'; '74:C2:46' = 'Amazon'
    '84:D6:D0' = 'Amazon'; '8C:AE:4C' = 'Amazon'; 'A0:02:DC' = 'Amazon'
    'AC:63:BE' = 'Amazon'; 'B4:7C:9C' = 'Amazon'; 'B8:AD:3E' = 'Amazon'
    'F0:27:2D' = 'Amazon'; 'F0:D2:F1' = 'Amazon'
    'FC:65:DE' = 'Amazon'; 'FC:A1:83' = 'Amazon'
    '00:0E:58' = 'Sonos'; 'B8:E9:37' = 'Sonos'; '54:2A:1B' = 'Sonos'
    '34:7E:5C' = 'Sonos'; '48:A6:B8' = 'Sonos'; '5C:AA:FD' = 'Sonos'
    '78:28:CA' = 'Sonos'; '94:9F:3E' = 'Sonos'
    # IP Phones - Polycom / Yealink / Grandstream / Avaya
    '00:04:F2' = 'Polycom'; '00:E0:DB' = 'Polycom'; '64:16:7F' = 'Polycom'
    '00:15:65' = 'Yealink'
    '7C:2F:80' = 'Yealink'; '28:6D:97' = 'Yealink'; '80:91:33' = 'Yealink'
    '00:0B:82' = 'Grandstream'; 'C0:74:AD' = 'Grandstream'
    '00:04:0D' = 'Avaya'; '00:09:6E' = 'Avaya'; '00:1B:4F' = 'Avaya'
    '24:D9:21' = 'Avaya'; '34:75:C7' = 'Avaya'; '3C:B1:5B' = 'Avaya'
    '64:A7:DD' = 'Avaya'; '70:38:EE' = 'Avaya'; 'B0:AD:AA' = 'Avaya'
    # Zebra / Honeywell (handheld / barcode / label printers)
    '00:A0:F8' = 'Zebra'; '6C:C2:17' = 'Zebra'; '24:66:50' = 'Zebra'
    '60:02:92' = 'Honeywell'; '00:1F:3A' = 'Honeywell'; '00:1C:97' = 'Honeywell'
    # Other computers
    '00:0E:7B' = 'Toshiba'; '00:23:18' = 'Toshiba'
    '74:E5:0B' = 'Toshiba'; 'B8:6B:23' = 'Toshiba'; 'E8:E0:B7' = 'Toshiba'
    '00:04:1F' = 'Sony'; '00:13:A9' = 'Sony'; '00:1A:80' = 'Sony'
    '00:1D:BA' = 'Sony'; '00:24:BE' = 'Sony'; '04:5D:4B' = 'Sony'
    '28:0D:FC' = 'Sony'; '40:B8:37' = 'Sony'; '78:84:3C' = 'Sony'
    'AC:9B:0A' = 'Sony'; 'B4:52:7E' = 'Sony'; 'FC:F1:52' = 'Sony'
    '00:1E:75' = 'LG'; '00:1F:6B' = 'LG'; '00:22:A9' = 'LG'
    '00:24:83' = 'LG'; '00:26:E2' = 'LG'; '00:AA:70' = 'LG'
    '10:68:3F' = 'LG'; '20:3D:BD' = 'LG'; '2C:54:CF' = 'LG'
    '30:8C:FB' = 'LG'; '34:FC:EF' = 'LG'; '40:B0:FA' = 'LG'
    '58:A2:B5' = 'LG'; '64:89:9A' = 'LG'; '78:F8:82' = 'LG'
    '88:07:4B' = 'LG'; '88:C9:D0' = 'LG'; 'A8:23:FE' = 'LG'
    'AC:0D:1B' = 'LG'; 'B4:E6:2A' = 'LG'; 'C0:9C:92' = 'LG'
    'E8:F2:E2' = 'LG'
    '00:01:F4' = 'Acer'; '00:1F:16' = 'Acer'; 'DC:0E:A1' = 'Acer'
    '00:16:17' = 'MSI'; '40:61:86' = 'MSI'; '00:D8:61' = 'MSI'
    '00:1A:4D' = 'Gigabyte'; '00:24:1D' = 'Gigabyte'
    '00:0C:E5' = 'Motorola'; '00:17:44' = 'Motorola'; '5C:5B:35' = 'Motorola'
    '9C:68:65' = 'Motorola'; 'C8:14:79' = 'Motorola'; 'F8:F1:B6' = 'Motorola'
    # Roku / Ring / Nest / Philips Hue / TP-Link Kasa Smart Home
    'AC:3A:7A' = 'Roku'; 'B0:A7:37' = 'Roku'; 'B8:3E:59' = 'Roku'
    'C8:3A:6B' = 'Roku'; 'D0:4D:C6' = 'Roku'; 'D8:31:34' = 'Roku'
    '00:62:6E' = 'Ring'; '34:3E:A4' = 'Ring'; '50:32:37' = 'Ring'
    '14:14:D6' = 'Ring'; '5C:47:5E' = 'Ring'
    '18:B4:30' = 'Nest'; '64:16:66' = 'Nest'
    '00:17:88' = 'Philips Hue'; 'EC:B5:FA' = 'Philips Hue'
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

    $printerVendors = @('Brother', 'Canon', 'Epson', 'Xerox', 'Ricoh', 'Lexmark', 'Konica Minolta', 'Kyocera', 'Sharp', 'Zebra')
    $vmVendors = @('VMware', 'Oracle VirtualBox', 'QEMU/KVM', 'Microsoft Hyper-V', 'Microsoft Azure')
    $apVendors = @('Ubiquiti', 'Aruba', 'Ruckus', 'EnGenius', 'Cambium')
    $firewallVendors = @('Fortinet', 'SonicWall', 'Palo Alto')
    $networkVendors = @('Cisco', 'Cisco Meraki', 'Netgear', 'TP-Link', 'D-Link', 'Linksys', 'MikroTik', 'Juniper', 'Huawei', 'ZTE')
    $phoneVendors = @('Polycom', 'Yealink', 'Grandstream', 'Avaya')
    $computerVendors = @('Dell', 'Lenovo', 'HP', 'ASUS', 'Acer', 'Apple', 'Intel', 'Microsoft', 'Toshiba', 'Sony', 'MSI', 'Gigabyte', 'Realtek', 'Broadcom', 'Qualcomm', 'MediaTek', 'Motorola')
    $mobileVendors = @('Samsung', 'LG', 'Xiaomi')
    $iotVendors = @('Raspberry Pi', 'Google', 'Amazon', 'Sonos', 'Roku', 'Ring', 'Nest', 'Philips Hue')
    $nasVendors = @('Synology', 'QNAP')
    $cameraVendors = @('Hikvision', 'Dahua')
    $scannerVendors = @('Honeywell')

    foreach ($v in $printerVendors) { if ($Manufacturer -eq $v) { return 'Printer' } }
    foreach ($v in $vmVendors) { if ($Manufacturer -eq $v) { return 'Virtual Machine' } }
    foreach ($v in $cameraVendors) { if ($Manufacturer -eq $v) { return 'Camera/NVR' } }
    foreach ($v in $nasVendors) { if ($Manufacturer -eq $v) { return 'NAS' } }
    foreach ($v in $phoneVendors) { if ($Manufacturer -eq $v) { return 'IP Phone' } }
    foreach ($v in $firewallVendors) { if ($Manufacturer -eq $v) { return 'Firewall' } }
    foreach ($v in $scannerVendors) { if ($Manufacturer -eq $v) { return 'Scanner/Terminal' } }

    if ($Hostname) {
        $hn = $Hostname.ToLower()
        if ($hn -match 'print|prn|mfp|plotter') { return 'Printer' }
        if ($hn -match 'router|gw|gateway|^rt[\d-]') { return 'Router/Gateway' }
        if ($hn -match 'switch|^sw[\d-]') { return 'Switch' }
        if ($hn -match '\bap[\d-]|access.?point|wap') { return 'Access Point' }
        if ($hn -match 'phone|voip|sip|polycom|yealink') { return 'IP Phone' }
        if ($hn -match 'cam|camera|nvr|dvr|ipc') { return 'Camera/NVR' }
        if ($hn -match 'server|srv|^dc[\d-]|esxi|proxmox|hyperv') { return 'Server' }
        if ($hn -match 'nas|storage|synology|qnap') { return 'NAS' }
        if ($hn -match 'laptop|notebook|portable') { return 'Laptop' }
        if ($hn -match 'desktop|workstation|^pc[\d-]|^ws[\d-]') { return 'Computer' }
        if ($hn -match 'firewall|^fw[\d-]|fortigate|pfsense|sophos') { return 'Firewall' }
        if ($hn -match 'android|iphone|ipad|mobile|tablet') { return 'Mobile Device' }
        if ($hn -match 'roku|chromecast|firestick|appletv|smart.?tv') { return 'Media Device' }
    }

    foreach ($v in $apVendors) { if ($Manufacturer -eq $v) { return 'Access Point' } }
    foreach ($v in $networkVendors) { if ($Manufacturer -eq $v) { return 'Network Device' } }
    foreach ($v in $iotVendors) { if ($Manufacturer -eq $v) { return 'Smart Home/IoT' } }
    foreach ($v in $mobileVendors) { if ($Manufacturer -eq $v) { return 'Computer/Mobile' } }
    foreach ($v in $computerVendors) { if ($Manufacturer -eq $v) { return 'Computer' } }

    if ($Manufacturer) { return 'Network Device' }
    return ''
}

# IP Scanner with favorites
$btnScan.Add_Click({
    $script:CancelOperation = $false
    $dgvScan.Rows.Clear()
    $btnScan.Enabled = $false
    $btnStopScan.Enabled = $true

    $startIP = $txtStartIP.Text
    $endIP = $txtEndIP.Text
    $startParts = $startIP -split '\.'
    $endParts = $endIP -split '\.'
    $baseIP = $startParts[0..2] -join '.'
    $startNum = [int]$startParts[3]
    $endNum = [int]$endParts[3]
    $total = $endNum - $startNum + 1

    Write-NetLog "NETWORK SCAN: $startIP to $endIP" $true

    # Get favorite IPs list
    $favoriteIPs = @()
    if ($script:Settings.FavoriteIPs) {
        $favoriteIPs = $script:Settings.FavoriteIPs | ForEach-Object { $_.IP }
    }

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

    $completed = 0
    $allResults = @()
    while ($jobs.Count -gt 0 -and -not $script:CancelOperation) {
        $completedJobs = $jobs | Where-Object { $_.Handle.IsCompleted }
        foreach ($job in $completedJobs) {
            $completed++
            $lblScanStatus.Text = "Scanning... ($completed of $total)"
            try {
                $result = $job.PowerShell.EndInvoke($job.Handle)
                $allResults += $result
            } catch { }
            $job.PowerShell.Dispose()
            $jobs = @($jobs | Where-Object { $_ -ne $job })
        }
        $form.Refresh()
        [System.Windows.Forms.Application]::DoEvents()
        Start-Sleep -Milliseconds 50
    }

    if ($script:CancelOperation) {
        foreach ($job in $jobs) { $job.PowerShell.Stop(); $job.PowerShell.Dispose() }
    }

    $runspacePool.Close()
    $runspacePool.Dispose()

    # Resolve MAC addresses, manufacturers, and device types
    $gatewayIP = ''
    try {
        $gwConfig = $script:AllAdapters | Where-Object { $_.DefaultIPGateway } | Select-Object -First 1
        if ($gwConfig) { $gatewayIP = $gwConfig.DefaultIPGateway | Select-Object -First 1 }
    } catch { }

    # Build ARP table from cache
    $arpEntries = @{}
    try {
        $arpOutput = arp -a 2>&1
        foreach ($line in $arpOutput) {
            if ($line -match '^\s*([\d\.]+)\s+([\w-]{17})\s+') {
                $arpEntries[$Matches[1]] = ($Matches[2] -replace '-', ':').ToUpper()
            }
        }
    } catch { }

    # Enrich each result with MAC address from ARP cache
    foreach ($result in $allResults) {
        if ($result.Status -eq 'Online') {
            $mac = $arpEntries[$result.IP]
            if (-not $mac) { $mac = '' }
            $result | Add-Member -NotePropertyName 'MAC' -NotePropertyValue $mac -Force
        } else {
            $result | Add-Member -NotePropertyName 'MAC' -NotePropertyValue '' -Force
        }
    }

    # Sort results: favorites first (online), then other online, then offline
    $sortedResults = $allResults | Sort-Object @{
        Expression = {
            $isFav = $_.IP -in $favoriteIPs
            $isOnline = $_.Status -eq 'Online'
            if ($isFav -and $isOnline) { 0 }
            elseif ($isOnline) { 1 }
            elseif ($isFav) { 2 }
            else { 3 }
        }
    }, @{ Expression = { ($_.IP -split '\.' | ForEach-Object { [int]$_ }) | ForEach-Object -Begin { $n=0 } -Process { $n = $n * 256 + $_ } -End { $n } }; Ascending = $true }

    # Add to grid with colors and log online hosts
    foreach ($result in $sortedResults) {
        $isFav = $result.IP -in $favoriteIPs
        $favMark = if ($isFav) { '*' } else { '' }
        $responseStr = if ($result.Status -eq 'Online') { "$($result.ResponseTime) ms" } else { '-' }
        $rowIndex = $dgvScan.Rows.Add($favMark, $result.IP, $result.MAC, $result.Hostname, $result.Status, $responseStr)

        if ($result.Status -eq 'Online') {
            if ($result.IsWindows) {
                $dgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 220, 255)
                $dgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(20, 60, 140)
            } else {
                $dgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200)
                $dgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkGreen
            }
            $hostInfo = if ($result.Hostname) { " ($($result.Hostname))" } else { "" }
            $macInfo = if ($result.MAC) { " [$($result.MAC)]" } else { '' }
            $winTag = if ($result.IsWindows) { " [Windows]" } else { "" }
            Write-NetLog "  ONLINE: $($result.IP)$hostInfo$macInfo$winTag"
        } else {
            $dgvScan.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 220, 220)
            $dgvScan.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkRed
        }

        if ($isFav) {
            $dgvScan.Rows[$rowIndex].DefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        }
    }

    $onlineCount = ($allResults | Where-Object { $_.Status -eq 'Online' }).Count
    $windowsCount = ($allResults | Where-Object { $_.IsWindows -eq $true }).Count
    $statusMsg = if ($script:CancelOperation) { "Cancelled" } else { "Complete" }
    $winInfo = if ($windowsCount -gt 0) { " ($windowsCount Windows)" } else { "" }
    $lblScanStatus.Text = "Scan $statusMsg. Found $onlineCount online$winInfo."
    Write-NetLog "IP Scan $statusMsg. Found $onlineCount online hosts$winInfo."
    $btnScan.Enabled = $true
    $btnStopScan.Enabled = $false
})

$tabNetwork.Controls.AddRange(@($grpNetInfo, $grpScanner, $grpIPTools, $grpPortScanner, $grpNetLog))

Update-Splash 'Loading Network Transfer...' 35

# ============== TAB: NETWORK TRANSFER ==============
$tabNetTransfer = New-Object System.Windows.Forms.TabPage
$tabNetTransfer.Text = 'Network Transfer'

# --- Target Computers Group ---
$grpTargetComputers = New-Object System.Windows.Forms.GroupBox
$grpTargetComputers.Text = 'Target Computers'
$grpTargetComputers.Location = New-Object System.Drawing.Point(10, 10)
$grpTargetComputers.Size = New-Object System.Drawing.Size(555, 320)

$dgvComputers = New-Object System.Windows.Forms.DataGridView
$dgvComputers.Location = New-Object System.Drawing.Point(10, 20)
$dgvComputers.Size = New-Object System.Drawing.Size(535, 205)
$dgvComputers.AllowUserToAddRows = $false
$dgvComputers.AllowUserToDeleteRows = $false
$dgvComputers.ReadOnly = $true
$dgvComputers.SelectionMode = 'FullRowSelect'
$dgvComputers.RowHeadersVisible = $false
$dgvComputers.BackgroundColor = [System.Drawing.Color]::White
$dgvComputers.AutoSizeColumnsMode = 'Fill'

$null = $dgvComputers.Columns.Add('Computer', 'Computer / IP')
$null = $dgvComputers.Columns.Add('Status', 'Status')
$null = $dgvComputers.Columns.Add('Credentials', 'Auth')
$dgvComputers.Columns['Status'].Width = 100
$dgvComputers.Columns['Credentials'].Width = 70

$colTestBtn = New-Object System.Windows.Forms.DataGridViewButtonColumn
$colTestBtn.Name = 'TestBtn'
$colTestBtn.HeaderText = 'Test'
$colTestBtn.Width = 60
$colTestBtn.Text = 'Test'
$colTestBtn.UseColumnTextForButtonValue = $true
$colTestBtn.AutoSizeMode = 'None'
$null = $dgvComputers.Columns.Add($colTestBtn)

$grpTargetComputers.Controls.Add($dgvComputers)

$btnAddComputer = New-Object System.Windows.Forms.Button
$btnAddComputer.Text = 'Add Computer'
$btnAddComputer.Location = New-Object System.Drawing.Point(10, 235)
$btnAddComputer.Size = New-Object System.Drawing.Size(120, 30)
$grpTargetComputers.Controls.Add($btnAddComputer)

$btnAutoDetect = New-Object System.Windows.Forms.Button
$btnAutoDetect.Text = 'Auto-Detect'
$btnAutoDetect.Location = New-Object System.Drawing.Point(140, 235)
$btnAutoDetect.Size = New-Object System.Drawing.Size(120, 30)
$grpTargetComputers.Controls.Add($btnAutoDetect)

$btnRemoveComputer = New-Object System.Windows.Forms.Button
$btnRemoveComputer.Text = 'Remove'
$btnRemoveComputer.Location = New-Object System.Drawing.Point(270, 235)
$btnRemoveComputer.Size = New-Object System.Drawing.Size(120, 30)
$grpTargetComputers.Controls.Add($btnRemoveComputer)

$btnTestAll = New-Object System.Windows.Forms.Button
$btnTestAll.Text = 'Test All'
$btnTestAll.Location = New-Object System.Drawing.Point(400, 235)
$btnTestAll.Size = New-Object System.Drawing.Size(120, 30)
$grpTargetComputers.Controls.Add($btnTestAll)

$lblComputerCount = New-Object System.Windows.Forms.Label
$lblComputerCount.Text = 'Computers: 0'
$lblComputerCount.Location = New-Object System.Drawing.Point(10, 275)
$lblComputerCount.Size = New-Object System.Drawing.Size(200, 20)
$grpTargetComputers.Controls.Add($lblComputerCount)

# --- File Mappings Group ---
$grpFileMappings = New-Object System.Windows.Forms.GroupBox
$grpFileMappings.Text = 'File Mappings'
$grpFileMappings.Location = New-Object System.Drawing.Point(575, 10)
$grpFileMappings.Size = New-Object System.Drawing.Size(575, 320)

$dgvMappings = New-Object System.Windows.Forms.DataGridView
$dgvMappings.Location = New-Object System.Drawing.Point(10, 20)
$dgvMappings.Size = New-Object System.Drawing.Size(555, 195)
$dgvMappings.AllowUserToAddRows = $false
$dgvMappings.AllowUserToDeleteRows = $false
$dgvMappings.SelectionMode = 'FullRowSelect'
$dgvMappings.RowHeadersVisible = $false
$dgvMappings.BackgroundColor = [System.Drawing.Color]::White
$dgvMappings.AutoSizeColumnsMode = 'Fill'

$null = $dgvMappings.Columns.Add('Type', 'Type')
$null = $dgvMappings.Columns.Add('SourcePath', 'Source')
$null = $dgvMappings.Columns.Add('DestPath', 'Dest')
$null = $dgvMappings.Columns.Add('Size', 'Size')
$dgvMappings.Columns['Type'].Width = 50
$dgvMappings.Columns['Type'].ReadOnly = $true
$dgvMappings.Columns['SourcePath'].ReadOnly = $true
$dgvMappings.Columns['Size'].Width = 65
$dgvMappings.Columns['Size'].ReadOnly = $true

$grpFileMappings.Controls.Add($dgvMappings)

$btnAddFile = New-Object System.Windows.Forms.Button
$btnAddFile.Text = 'Add File'
$btnAddFile.Location = New-Object System.Drawing.Point(10, 225)
$btnAddFile.Size = New-Object System.Drawing.Size(120, 30)
$grpFileMappings.Controls.Add($btnAddFile)

$btnAddFolder = New-Object System.Windows.Forms.Button
$btnAddFolder.Text = 'Add Folder'
$btnAddFolder.Location = New-Object System.Drawing.Point(140, 225)
$btnAddFolder.Size = New-Object System.Drawing.Size(120, 30)
$grpFileMappings.Controls.Add($btnAddFolder)

$btnRemoveMapping = New-Object System.Windows.Forms.Button
$btnRemoveMapping.Text = 'Remove'
$btnRemoveMapping.Location = New-Object System.Drawing.Point(270, 225)
$btnRemoveMapping.Size = New-Object System.Drawing.Size(120, 30)
$grpFileMappings.Controls.Add($btnRemoveMapping)

$btnClearMappings = New-Object System.Windows.Forms.Button
$btnClearMappings.Text = 'Clear All'
$btnClearMappings.Location = New-Object System.Drawing.Point(400, 225)
$btnClearMappings.Size = New-Object System.Drawing.Size(120, 30)
$grpFileMappings.Controls.Add($btnClearMappings)

$lblMappingCount = New-Object System.Windows.Forms.Label
$lblMappingCount.Text = 'Mappings: 0 | Enter shared folder name in Dest (blank = C$\Transferred Files)'
$lblMappingCount.Location = New-Object System.Drawing.Point(10, 265)
$lblMappingCount.Size = New-Object System.Drawing.Size(550, 20)
$grpFileMappings.Controls.Add($lblMappingCount)

# --- Transfer Execution Group ---
$grpTransferExec = New-Object System.Windows.Forms.GroupBox
$grpTransferExec.Text = 'Transfer Execution'
$grpTransferExec.Location = New-Object System.Drawing.Point(10, 340)
$grpTransferExec.Size = New-Object System.Drawing.Size(1140, 360)

$lblTransferStatus = New-Object System.Windows.Forms.Label
$lblTransferStatus.Text = 'Status: Ready'
$lblTransferStatus.Location = New-Object System.Drawing.Point(10, 22)
$lblTransferStatus.Size = New-Object System.Drawing.Size(150, 20)
$grpTransferExec.Controls.Add($lblTransferStatus)

$prgTransfer = New-Object System.Windows.Forms.ProgressBar
$prgTransfer.Location = New-Object System.Drawing.Point(170, 20)
$prgTransfer.Size = New-Object System.Drawing.Size(700, 22)
$grpTransferExec.Controls.Add($prgTransfer)

$lblTransferPct = New-Object System.Windows.Forms.Label
$lblTransferPct.Text = '0%'
$lblTransferPct.Location = New-Object System.Drawing.Point(880, 22)
$lblTransferPct.Size = New-Object System.Drawing.Size(40, 20)
$grpTransferExec.Controls.Add($lblTransferPct)

$lblElapsed = New-Object System.Windows.Forms.Label
$lblElapsed.Text = 'Elapsed: 00:00'
$lblElapsed.Location = New-Object System.Drawing.Point(930, 22)
$lblElapsed.Size = New-Object System.Drawing.Size(120, 20)
$grpTransferExec.Controls.Add($lblElapsed)

$script:TransferStartTime = $null
$tmrTransfer = New-Object System.Windows.Forms.Timer
$tmrTransfer.Interval = 1000
$tmrTransfer.Add_Tick({
    if ($script:TransferStartTime) {
        $elapsed = (Get-Date) - $script:TransferStartTime
        $lblElapsed.Text = 'Elapsed: ' + $elapsed.ToString('mm\:ss')
    }
})

$btnStartTransfer = New-Object System.Windows.Forms.Button
$btnStartTransfer.Text = 'Start Transfer'
$btnStartTransfer.Location = New-Object System.Drawing.Point(10, 50)
$btnStartTransfer.Size = New-Object System.Drawing.Size(120, 30)
$btnStartTransfer.BackColor = [System.Drawing.Color]::LightGreen
$grpTransferExec.Controls.Add($btnStartTransfer)

$btnStopTransfer = New-Object System.Windows.Forms.Button
$btnStopTransfer.Text = 'Stop'
$btnStopTransfer.Location = New-Object System.Drawing.Point(140, 50)
$btnStopTransfer.Size = New-Object System.Drawing.Size(120, 30)
$btnStopTransfer.BackColor = [System.Drawing.Color]::LightCoral
$btnStopTransfer.Enabled = $false
$grpTransferExec.Controls.Add($btnStopTransfer)

$btnClearTransferLog = New-Object System.Windows.Forms.Button
$btnClearTransferLog.Text = 'Clear Log'
$btnClearTransferLog.Location = New-Object System.Drawing.Point(270, 50)
$btnClearTransferLog.Size = New-Object System.Drawing.Size(120, 30)
$grpTransferExec.Controls.Add($btnClearTransferLog)

$txtTransferLog = New-Object System.Windows.Forms.TextBox
$txtTransferLog.Location = New-Object System.Drawing.Point(10, 90)
$txtTransferLog.Size = New-Object System.Drawing.Size(1110, 255)
$txtTransferLog.Multiline = $true
$txtTransferLog.ScrollBars = 'Both'
$txtTransferLog.Font = New-Object System.Drawing.Font('Consolas', 9)
$txtTransferLog.ReadOnly = $true
$txtTransferLog.WordWrap = $false
$grpTransferExec.Controls.Add($txtTransferLog)

# --- Transfer Log Helper ---
function Write-TransferLog {
    param([string]$Text)
    $txtTransferLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] $Text`r`n")
    $txtTransferLog.ScrollToCaret()
}

# --- Test Single Computer Logic ---
$script:TestComputerConnection = {
    param([int]$RowIndex)
    $row = $dgvComputers.Rows[$RowIndex]
    $computer = $row.Cells['Computer'].Value
    if ([string]::IsNullOrWhiteSpace($computer)) { return }

    $row.Cells['Status'].Value = 'Testing...'
    $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::White
    [System.Windows.Forms.Application]::DoEvents()

    $pingResult = Test-Connection -ComputerName $computer -Count 1 -Quiet -ErrorAction SilentlyContinue
    if (-not $pingResult) {
        $row.Cells['Status'].Value = 'Offline'
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 200, 200)
        return
    }

    $netResult = net use "\\$computer\IPC`$" 2>&1
    $netExitCode = $LASTEXITCODE
    if ($netExitCode -eq 0) {
        $row.Cells['Status'].Value = 'Online'
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200)
        $row.Cells['Credentials'].Value = 'No'
        net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
        return
    }

    $cred = Show-TransferCredentialDialog -ComputerName $computer
    if ($null -eq $cred) {
        $row.Cells['Status'].Value = 'Auth Failed'
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 255, 200)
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
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200)
        $row.Cells['Credentials'].Value = 'Yes'
        $script:TransferCredentials[$computer] = $cred
        net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
    } else {
        $row.Cells['Status'].Value = 'Auth Failed'
        $row.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 255, 200)
    }
}

# --- Button Handlers ---

# Add Computer
$btnAddComputer.Add_Click({
    $inputForm = New-Object System.Windows.Forms.Form
    $inputForm.Text = 'Add Computer'
    $inputForm.Size = New-Object System.Drawing.Size(350, 150)
    $inputForm.StartPosition = 'CenterParent'
    $inputForm.FormBorderStyle = 'FixedDialog'
    $inputForm.MaximizeBox = $false
    $inputForm.MinimizeBox = $false

    $lblInput = New-Object System.Windows.Forms.Label
    $lblInput.Text = 'Computer name or IP address:'
    $lblInput.Location = New-Object System.Drawing.Point(20, 15)
    $lblInput.Size = New-Object System.Drawing.Size(290, 20)
    $inputForm.Controls.Add($lblInput)

    $txtInput = New-Object System.Windows.Forms.TextBox
    $txtInput.Location = New-Object System.Drawing.Point(20, 40)
    $txtInput.Size = New-Object System.Drawing.Size(290, 20)
    $inputForm.Controls.Add($txtInput)

    $btnOK = New-Object System.Windows.Forms.Button
    $btnOK.Text = 'Add'
    $btnOK.Location = New-Object System.Drawing.Point(80, 75)
    $btnOK.DialogResult = 'OK'
    $inputForm.Controls.Add($btnOK)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Location = New-Object System.Drawing.Point(180, 75)
    $btnCancel.DialogResult = 'Cancel'
    $inputForm.Controls.Add($btnCancel)

    $inputForm.AcceptButton = $btnOK
    $inputForm.CancelButton = $btnCancel

    if ($inputForm.ShowDialog() -eq 'OK' -and -not [string]::IsNullOrWhiteSpace($txtInput.Text)) {
        $computerName = $txtInput.Text.Trim()
        $exists = $false
        foreach ($row in $dgvComputers.Rows) {
            if ($row.Cells['Computer'].Value -eq $computerName) { $exists = $true; break }
        }
        if ($exists) {
            [System.Windows.Forms.MessageBox]::Show("$computerName already exists.", 'Duplicate', 'OK', 'Warning')
        } else {
            $idx = $dgvComputers.Rows.Add()
            $dgvComputers.Rows[$idx].Cells['Computer'].Value = $computerName
            $dgvComputers.Rows[$idx].Cells['Status'].Value = 'Unknown'
            $dgvComputers.Rows[$idx].Cells['Credentials'].Value = 'No'
            $lblComputerCount.Text = "Computers: $($dgvComputers.Rows.Count)"
        }
    }
})

# Auto-Detect
$btnAutoDetect.Add_Click({
    try {
        $cmdkeyOutput = cmdkey /list 2>&1 | Out-String
        $targets = [regex]::Matches($cmdkeyOutput, 'Target:\s*(?:TERMSRV/|Domain:target=)?([^\s\r\n]+)')
        $added = 0
        foreach ($match in $targets) {
            $target = $match.Groups[1].Value.Trim()
            if ($target -match '^[\d\.]+$' -or $target -match '^[a-zA-Z][\w\-\.]+$') {
                $exists = $false
                foreach ($row in $dgvComputers.Rows) {
                    if ($row.Cells['Computer'].Value -eq $target) { $exists = $true; break }
                }
                if (-not $exists) {
                    $idx = $dgvComputers.Rows.Add()
                    $dgvComputers.Rows[$idx].Cells['Computer'].Value = $target
                    $dgvComputers.Rows[$idx].Cells['Status'].Value = 'Unknown'
                    $dgvComputers.Rows[$idx].Cells['Credentials'].Value = 'No'
                    $added++
                }
            }
        }
        $lblComputerCount.Text = "Computers: $($dgvComputers.Rows.Count)"
        [System.Windows.Forms.MessageBox]::Show("Auto-detect complete. Added $added new computer(s).", 'Auto-Detect', 'OK', 'Information')
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error during auto-detect: $_", 'Error', 'OK', 'Error')
    }
})

# Remove Computer
$btnRemoveComputer.Add_Click({
    if ($dgvComputers.SelectedRows.Count -gt 0) {
        $computer = $dgvComputers.SelectedRows[0].Cells['Computer'].Value
        $dgvComputers.Rows.Remove($dgvComputers.SelectedRows[0])
        if ($script:TransferCredentials.ContainsKey($computer)) {
            $script:TransferCredentials.Remove($computer)
        }
        $lblComputerCount.Text = "Computers: $($dgvComputers.Rows.Count)"
    }
})

# Test Connection per-row click
$dgvComputers.Add_CellContentClick({
    param($sender, $e)
    if ($e.ColumnIndex -eq $dgvComputers.Columns['TestBtn'].Index -and $e.RowIndex -ge 0) {
        & $script:TestComputerConnection $e.RowIndex
    }
})

# Test All
$btnTestAll.Add_Click({
    for ($i = 0; $i -lt $dgvComputers.Rows.Count; $i++) {
        & $script:TestComputerConnection $i
        [System.Windows.Forms.Application]::DoEvents()
    }
})

# Add File
$btnAddFile.Add_Click({
    $ofd = New-Object System.Windows.Forms.OpenFileDialog
    $ofd.Multiselect = $true
    $ofd.Title = 'Select files to transfer'
    if ($ofd.ShowDialog() -eq 'OK') {
        foreach ($file in $ofd.FileNames) {
            $fileInfo = New-Object System.IO.FileInfo($file)
            $sizeStr = if ($fileInfo.Length -ge 1MB) { '{0:N1} MB' -f ($fileInfo.Length / 1MB) }
                       elseif ($fileInfo.Length -ge 1KB) { '{0:N1} KB' -f ($fileInfo.Length / 1KB) }
                       else { "$($fileInfo.Length) B" }
            $idx = $dgvMappings.Rows.Add()
            $dgvMappings.Rows[$idx].Cells['Type'].Value = 'File'
            $dgvMappings.Rows[$idx].Cells['SourcePath'].Value = $file
            $dgvMappings.Rows[$idx].Cells['DestPath'].Value = ''
            $dgvMappings.Rows[$idx].Cells['Size'].Value = $sizeStr
            [void]$script:TransferMappings.Add(@{ Type = 'File'; Source = $file; Dest = ''; SizeBytes = $fileInfo.Length })
        }
        $lblMappingCount.Text = "Mappings: $($dgvMappings.Rows.Count) | Enter shared folder name in Dest (blank = C$\Transferred Files)"
    }
})

# Add Folder
$btnAddFolder.Add_Click({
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
        $idx = $dgvMappings.Rows.Add()
        $dgvMappings.Rows[$idx].Cells['Type'].Value = 'Folder'
        $dgvMappings.Rows[$idx].Cells['SourcePath'].Value = $folder
        $dgvMappings.Rows[$idx].Cells['DestPath'].Value = ''
        $dgvMappings.Rows[$idx].Cells['Size'].Value = $sizeStr
        [void]$script:TransferMappings.Add(@{ Type = 'Folder'; Source = $folder; Dest = ''; SizeBytes = $folderSize })
        $lblMappingCount.Text = "Mappings: $($dgvMappings.Rows.Count) | Enter shared folder name in Dest (blank = C$\Transferred Files)"
    }
})

# Remove Mapping
$btnRemoveMapping.Add_Click({
    if ($dgvMappings.SelectedRows.Count -gt 0) {
        $selIdx = $dgvMappings.SelectedRows[0].Index
        $dgvMappings.Rows.RemoveAt($selIdx)
        if ($selIdx -lt $script:TransferMappings.Count) {
            $script:TransferMappings.RemoveAt($selIdx)
        }
        $lblMappingCount.Text = "Mappings: $($dgvMappings.Rows.Count) | Enter shared folder name in Dest (blank = C$\Transferred Files)"
    }
})

# Clear All Mappings
$btnClearMappings.Add_Click({
    if ($dgvMappings.Rows.Count -eq 0) { return }
    $confirm = [System.Windows.Forms.MessageBox]::Show('Clear all file mappings?', 'Confirm', 'YesNo', 'Question')
    if ($confirm -eq 'Yes') {
        $dgvMappings.Rows.Clear()
        $script:TransferMappings.Clear()
        $lblMappingCount.Text = "Mappings: 0 | Enter shared folder name in Dest (blank = C$\Transferred Files)"
    }
})

# Clear Transfer Log
$btnClearTransferLog.Add_Click({
    $txtTransferLog.Clear()
})

# Stop Transfer
$btnStopTransfer.Add_Click({
    $script:CancelTransfer = $true
    Write-TransferLog "Stop requested by user..."
})

# Start Transfer
$btnStartTransfer.Add_Click({
    # Sync destination paths from grid back to mappings
    for ($i = 0; $i -lt $dgvMappings.Rows.Count; $i++) {
        if ($i -lt $script:TransferMappings.Count) {
            $script:TransferMappings[$i].Dest = $dgvMappings.Rows[$i].Cells['DestPath'].Value
        }
    }

    # Collect online computers
    $onlineComputers = @()
    for ($i = 0; $i -lt $dgvComputers.Rows.Count; $i++) {
        $status = $dgvComputers.Rows[$i].Cells['Status'].Value
        if ($status -eq 'Online') {
            $onlineComputers += $dgvComputers.Rows[$i].Cells['Computer'].Value
        }
    }

    if ($onlineComputers.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('No online computers. Please add computers and test connections first.', 'No Targets', 'OK', 'Warning')
        return
    }

    # Validate mappings
    $validMappings = @()
    foreach ($m in $script:TransferMappings) {
        if (-not [string]::IsNullOrWhiteSpace($m.Dest)) {
            $validMappings += $m
        }
    }

    if ($validMappings.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('No file mappings with valid destinations. Please add files/folders and set destinations.', 'No Mappings', 'OK', 'Warning')
        return
    }

    # Begin transfer
    $script:CancelTransfer = $false
    $btnStartTransfer.Enabled = $false
    $btnStopTransfer.Enabled = $true
    $script:TransferStartTime = Get-Date
    $tmrTransfer.Start()

    $totalOps = $onlineComputers.Count * $validMappings.Count
    $prgTransfer.Maximum = $totalOps
    $prgTransfer.Value = 0
    $completedOps = 0
    $successCount = 0
    $failCount = 0
    $skipCount = 0

    $lblTransferStatus.Text = 'Status: Transferring...'
    Write-TransferLog "=== Transfer started ==="
    Write-TransferLog "Targets: $($onlineComputers.Count) computer(s), Mappings: $($validMappings.Count) item(s)"

    foreach ($computer in $onlineComputers) {
        if ($script:CancelTransfer) { break }

        Write-TransferLog "--- Connecting to $computer ---"

        # Establish connection - try without credentials first, then with stored, then prompt
        $connectOK = $false
        $cred = $script:TransferCredentials[$computer]

        # Try current session (no explicit auth)
        $netResult = net use "\\$computer\IPC`$" 2>&1
        if ($LASTEXITCODE -eq 0) {
            $connectOK = $true
        } elseif ($null -ne $cred -and -not [string]::IsNullOrWhiteSpace($cred.Username)) {
            # Try stored credentials
            $netResult = net use "\\$computer\IPC`$" /user:$($cred.Username) $($cred.Password) 2>&1
            if ($LASTEXITCODE -eq 0) { $connectOK = $true }
        }

        # If still not connected, prompt for credentials
        if (-not $connectOK) {
            Write-TransferLog "Authentication required for $computer"
            $newCred = Show-TransferCredentialDialog -ComputerName $computer
            if ($null -ne $newCred -and -not [string]::IsNullOrWhiteSpace($newCred.Username)) {
                $netResult = net use "\\$computer\IPC`$" /user:$($newCred.Username) $($newCred.Password) 2>&1
                if ($LASTEXITCODE -eq 0) {
                    $connectOK = $true
                    $script:TransferCredentials[$computer] = $newCred
                } else {
                    Write-TransferLog "ERROR: Authentication failed for $computer"
                }
            } else {
                Write-TransferLog "ERROR: No credentials provided for $computer"
            }
        }

        if (-not $connectOK) {
            $skipCount += $validMappings.Count
            $completedOps += $validMappings.Count
            $prgTransfer.Value = [Math]::Min($completedOps, $totalOps)
            $lblTransferPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
            [System.Windows.Forms.Application]::DoEvents()
            continue
        }

        foreach ($mapping in $validMappings) {
            if ($script:CancelTransfer) { break }

            $source = $mapping.Source
            $shareName = $mapping.Dest
            $itemName = Split-Path $source -Leaf

            # Resolve destination: try shared folder, fallback to C$\Transferred Files
            $resolved = Resolve-TransferDest -ComputerName $computer -ShareName $shareName
            if ($null -eq $resolved.Path) {
                Write-TransferLog "FAIL: $itemName -> \\$computer - $($resolved.Error)"
                $failCount++
                $completedOps++
                $prgTransfer.Value = [Math]::Min($completedOps, $totalOps)
                $lblTransferPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
                [System.Windows.Forms.Application]::DoEvents()
                continue
            }

            $uncDest = $resolved.Path
            $destLabel = if ($resolved.UsedFallback) { "C`$\Transferred Files" } else { $shareName.Trim().Trim('\') }
            if ($resolved.UsedFallback) {
                Write-TransferLog "Share '$shareName' not found on $computer, using C`$\Transferred Files"
            }

            try {
                if ($mapping.Type -eq 'File') {
                    Copy-Item -Path $source -Destination (Join-Path $uncDest $itemName) -Force
                    Write-TransferLog "OK: $itemName -> \\$computer\$destLabel"
                    $successCount++
                } else {
                    # Folder transfer
                    $folderDest = Join-Path $uncDest $itemName
                    # Try robocopy first
                    $robocopyResult = robocopy $source $folderDest /E /R:2 /W:5 /NJH /NJS /NDL /NFL /NC /NS 2>&1
                    $robocopyExit = $LASTEXITCODE
                    if ($robocopyExit -lt 8) {
                        Write-TransferLog "OK: $itemName\ -> \\$computer\$destLabel (robocopy)"
                        $successCount++
                    } else {
                        Write-TransferLog "Robocopy exit $robocopyExit, falling back to Copy-Item..."
                        Copy-Item -Path $source -Destination $folderDest -Recurse -Force
                        Write-TransferLog "OK: $itemName\ -> \\$computer\$destLabel (Copy-Item)"
                        $successCount++
                    }
                }
            } catch {
                Write-TransferLog "FAIL: $itemName -> \\$computer\$destLabel - $_"
                $failCount++
            }

            $completedOps++
            $prgTransfer.Value = [Math]::Min($completedOps, $totalOps)
            $lblTransferPct.Text = '{0}%' -f [Math]::Floor(($completedOps / $totalOps) * 100)
            [System.Windows.Forms.Application]::DoEvents()
        }

        # Cleanup connection
        net use "\\$computer\IPC`$" /delete 2>&1 | Out-Null
    }

    $tmrTransfer.Stop()
    $btnStartTransfer.Enabled = $true
    $btnStopTransfer.Enabled = $false

    $statusText = if ($script:CancelTransfer) { 'Cancelled' } else { 'Complete' }
    $lblTransferStatus.Text = "Status: $statusText"
    Write-TransferLog "=== Transfer $statusText ==="
    Write-TransferLog "Success: $successCount | Failed: $failCount | Skipped: $skipCount"
    [System.Windows.Forms.MessageBox]::Show("Transfer $statusText`nSuccess: $successCount`nFailed: $failCount`nSkipped: $skipCount", 'Transfer Results', 'OK', 'Information')
})

$tabNetTransfer.Controls.AddRange(@($grpTargetComputers, $grpFileMappings, $grpTransferExec))

Update-Splash 'Loading Printer Tools...' 42

# ============== TAB 3: PRINTER TOOLS ==============
$tabPrinters = New-Object System.Windows.Forms.TabPage
$tabPrinters.Text = 'Printer Tools'

$grpPrinters = New-Object System.Windows.Forms.GroupBox
$grpPrinters.Text = 'Installed Printers'
$grpPrinters.Location = New-Object System.Drawing.Point(10, 10)
$grpPrinters.Size = New-Object System.Drawing.Size(750, 300)

$dgvPrinters = New-Object System.Windows.Forms.DataGridView
$dgvPrinters.Location = New-Object System.Drawing.Point(10, 20)
$dgvPrinters.Size = New-Object System.Drawing.Size(730, 220)
$dgvPrinters.AllowUserToAddRows = $false
$dgvPrinters.ReadOnly = $true
$dgvPrinters.SelectionMode = 'FullRowSelect'
$dgvPrinters.AutoSizeColumnsMode = 'Fill'
$null = $dgvPrinters.Columns.Add('Name', 'Printer Name')
$null = $dgvPrinters.Columns.Add('Driver', 'Driver')
$null = $dgvPrinters.Columns.Add('Port', 'Port')
$null = $dgvPrinters.Columns.Add('Shared', 'Shared')
$null = $dgvPrinters.Columns.Add('Default', 'Default')
$grpPrinters.Controls.Add($dgvPrinters)

$script:RefreshPrinters = {
    $dgvPrinters.Rows.Clear()
    try {
        $defaultPrinter = (Get-CimInstance Win32_Printer | Where-Object Default).Name
        Get-Printer | ForEach-Object {
            $shared = if($_.Shared){'Yes'}else{'No'}
            $default = if($_.Name -eq $defaultPrinter){'Yes'}else{'No'}
            $null = $dgvPrinters.Rows.Add($_.Name, $_.DriverName, $_.PortName, $shared, $default)
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
    }
}

$btnRefreshPrinters = New-Object System.Windows.Forms.Button
$btnRefreshPrinters.Text = 'Refresh'
$btnRefreshPrinters.Location = New-Object System.Drawing.Point(10, 250)
$btnRefreshPrinters.Size = New-Object System.Drawing.Size(80, 35)
$btnRefreshPrinters.Add_Click({ & $script:RefreshPrinters })
$grpPrinters.Controls.Add($btnRefreshPrinters)

$btnAddPrinter = New-Object System.Windows.Forms.Button
$btnAddPrinter.Text = 'Add Printer'
$btnAddPrinter.Location = New-Object System.Drawing.Point(100, 250)
$btnAddPrinter.Size = New-Object System.Drawing.Size(90, 35)
$btnAddPrinter.Add_Click({ Start-Process 'rundll32.exe' -ArgumentList 'printui.dll,PrintUIEntry /il' })
$grpPrinters.Controls.Add($btnAddPrinter)

$btnRemovePrinter = New-Object System.Windows.Forms.Button
$btnRemovePrinter.Text = 'Remove Printer'
$btnRemovePrinter.Location = New-Object System.Drawing.Point(200, 250)
$btnRemovePrinter.Size = New-Object System.Drawing.Size(100, 35)
$btnRemovePrinter.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    if ([System.Windows.Forms.MessageBox]::Show("Remove printer '$printerName'?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /dl /n `"$printerName`"" -Wait
            Start-Sleep -Milliseconds 500
            & $script:RefreshPrinters
            [System.Windows.Forms.MessageBox]::Show('Printer removed.', 'Success', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }
})
$grpPrinters.Controls.Add($btnRemovePrinter)

# Restart Spooler Button
$btnRestartSpooler = New-Object System.Windows.Forms.Button
$btnRestartSpooler.Text = 'Restart Spooler'
$btnRestartSpooler.Location = New-Object System.Drawing.Point(310, 250)
$btnRestartSpooler.Size = New-Object System.Drawing.Size(110, 35)
$btnRestartSpooler.BackColor = [System.Drawing.Color]::LightBlue
$btnRestartSpooler.Add_Click({
    if ([System.Windows.Forms.MessageBox]::Show("Restart the Print Spooler service?`n`nThis will temporarily stop all print jobs.", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Restart-Service -Name Spooler -Force -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show('Print Spooler service restarted successfully.', 'Success', 'OK', 'Information')
            & $script:RefreshPrinters
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error restarting spooler: $_", 'Error', 'OK', 'Error')
        }
    }
})
$grpPrinters.Controls.Add($btnRestartSpooler)

# Printer Actions GroupBox
$grpPrinterActions = New-Object System.Windows.Forms.GroupBox
$grpPrinterActions.Text = 'Printer Actions (Select a printer)'
$grpPrinterActions.Location = New-Object System.Drawing.Point(770, 10)
$grpPrinterActions.Size = New-Object System.Drawing.Size(370, 300)

$btnPrinterPrefs = New-Object System.Windows.Forms.Button
$btnPrinterPrefs.Text = 'Printer Preferences'
$btnPrinterPrefs.Location = New-Object System.Drawing.Point(15, 30)
$btnPrinterPrefs.Size = New-Object System.Drawing.Size(160, 35)
$btnPrinterPrefs.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /e /n `"$printerName`""
})
$grpPrinterActions.Controls.Add($btnPrinterPrefs)

$btnPrinterProps = New-Object System.Windows.Forms.Button
$btnPrinterProps.Text = 'Printer Properties'
$btnPrinterProps.Location = New-Object System.Drawing.Point(190, 30)
$btnPrinterProps.Size = New-Object System.Drawing.Size(160, 35)
$btnPrinterProps.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /p /n `"$printerName`""
})
$grpPrinterActions.Controls.Add($btnPrinterProps)

$btnRemoveDuplex = New-Object System.Windows.Forms.Button
$btnRemoveDuplex.Text = 'Disable Duplex'
$btnRemoveDuplex.Location = New-Object System.Drawing.Point(15, 80)
$btnRemoveDuplex.Size = New-Object System.Drawing.Size(160, 35)
$btnRemoveDuplex.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    try {
        Set-PrintConfiguration -PrinterName $printerName -DuplexingMode OneSided -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Duplex disabled for '$printerName'.", 'Success', 'OK', 'Information')
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Could not disable duplex automatically.`nOpening printer preferences...`n`nError: $_", 'Note', 'OK', 'Warning')
        Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /e /n `"$printerName`""
    }
})
$grpPrinterActions.Controls.Add($btnRemoveDuplex)

$btnSetDefault = New-Object System.Windows.Forms.Button
$btnSetDefault.Text = 'Set Default'
$btnSetDefault.Location = New-Object System.Drawing.Point(190, 80)
$btnSetDefault.Size = New-Object System.Drawing.Size(160, 35)
$btnSetDefault.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    try {
        $printer = Get-CimInstance Win32_Printer | Where-Object { $_.Name -eq $printerName }
        if ($printer) {
            Invoke-CimMethod -InputObject $printer -MethodName SetDefaultPrinter | Out-Null
            [System.Windows.Forms.MessageBox]::Show("'$printerName' is now the default printer.", 'Success', 'OK', 'Information')
            & $script:RefreshPrinters
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
    }
})
$grpPrinterActions.Controls.Add($btnSetDefault)

$btnTestPrint = New-Object System.Windows.Forms.Button
$btnTestPrint.Text = 'Test Print'
$btnTestPrint.Location = New-Object System.Drawing.Point(15, 130)
$btnTestPrint.Size = New-Object System.Drawing.Size(160, 35)
$btnTestPrint.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    try {
        Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /k /n `"$printerName`""
        [System.Windows.Forms.MessageBox]::Show("Test page sent to '$printerName'.", 'Test Print', 'OK', 'Information')
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
    }
})
$grpPrinterActions.Controls.Add($btnTestPrint)

$btnSharePrinter = New-Object System.Windows.Forms.Button
$btnSharePrinter.Text = 'Share Printer'
$btnSharePrinter.Location = New-Object System.Drawing.Point(190, 130)
$btnSharePrinter.Size = New-Object System.Drawing.Size(160, 35)
$btnSharePrinter.Add_Click({
    if ($dgvPrinters.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a printer.', 'Required', 'OK', 'Warning')
        return
    }
    $printerName = $dgvPrinters.SelectedRows[0].Cells[0].Value
    try {
        $printer = Get-Printer -Name $printerName -ErrorAction Stop
        $currentShared = $printer.Shared
        if ($currentShared) {
            $result = [System.Windows.Forms.MessageBox]::Show(
                "Printer '$printerName' is currently SHARED.`n`nDo you want to STOP sharing?",
                'Share Printer',
                'YesNo',
                'Question'
            )
            if ($result -eq 'Yes') {
                Set-Printer -Name $printerName -Shared $false -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Printer '$printerName' is no longer shared.", 'Success', 'OK', 'Information')
            }
        } else {
            $result = [System.Windows.Forms.MessageBox]::Show(
                "Printer '$printerName' is currently NOT shared.`n`nDo you want to SHARE this printer?",
                'Share Printer',
                'YesNo',
                'Question'
            )
            if ($result -eq 'Yes') {
                Set-Printer -Name $printerName -Shared $true -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Printer '$printerName' is now shared.", 'Success', 'OK', 'Information')
            }
        }
        & $script:RefreshPrinters
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
    }
})
$grpPrinterActions.Controls.Add($btnSharePrinter)

# Printer Drivers GroupBox
$grpDrivers = New-Object System.Windows.Forms.GroupBox
$grpDrivers.Text = 'Printer Drivers'
$grpDrivers.Location = New-Object System.Drawing.Point(10, 320)
$grpDrivers.Size = New-Object System.Drawing.Size(560, 380)

$dgvDrivers = New-Object System.Windows.Forms.DataGridView
$dgvDrivers.Location = New-Object System.Drawing.Point(10, 20)
$dgvDrivers.Size = New-Object System.Drawing.Size(540, 350)
$dgvDrivers.AllowUserToAddRows = $false
$dgvDrivers.ReadOnly = $true
$dgvDrivers.AutoSizeColumnsMode = 'Fill'
$null = $dgvDrivers.Columns.Add('Name', 'Driver Name')
$null = $dgvDrivers.Columns.Add('Version', 'Version')
try { Get-PrinterDriver | ForEach-Object { $null = $dgvDrivers.Rows.Add($_.Name, $_.DriverVersion) } } catch { }
$grpDrivers.Controls.Add($dgvDrivers)

# Printer Ports GroupBox
$grpPorts = New-Object System.Windows.Forms.GroupBox
$grpPorts.Text = 'Printer Ports'
$grpPorts.Location = New-Object System.Drawing.Point(580, 320)
$grpPorts.Size = New-Object System.Drawing.Size(560, 380)

$dgvPorts = New-Object System.Windows.Forms.DataGridView
$dgvPorts.Location = New-Object System.Drawing.Point(10, 20)
$dgvPorts.Size = New-Object System.Drawing.Size(540, 350)
$dgvPorts.AllowUserToAddRows = $false
$dgvPorts.ReadOnly = $true
$dgvPorts.AutoSizeColumnsMode = 'Fill'
$null = $dgvPorts.Columns.Add('Name', 'Port Name')
$null = $dgvPorts.Columns.Add('Description', 'Description')
try { Get-PrinterPort | ForEach-Object { $null = $dgvPorts.Rows.Add($_.Name, $_.Description) } } catch { }
$grpPorts.Controls.Add($dgvPorts)

$tabPrinters.Controls.AddRange(@($grpPrinters, $grpPrinterActions, $grpDrivers, $grpPorts))

Update-Splash 'Loading Services...' 50

# ============== TAB 4: SERVICES ==============
$tabServices = New-Object System.Windows.Forms.TabPage
$tabServices.Text = 'Services'

$grpServices = New-Object System.Windows.Forms.GroupBox
$grpServices.Text = 'Windows Services'
$grpServices.Location = New-Object System.Drawing.Point(10, 10)
$grpServices.Size = New-Object System.Drawing.Size(1130, 640)

$lblSearch = New-Object System.Windows.Forms.Label
$lblSearch.Text = 'Search:'
$lblSearch.Location = New-Object System.Drawing.Point(10, 22)
$lblSearch.Size = New-Object System.Drawing.Size(50, 20)
$grpServices.Controls.Add($lblSearch)

$txtServiceSearch = New-Object System.Windows.Forms.TextBox
$txtServiceSearch.Location = New-Object System.Drawing.Point(65, 20)
$txtServiceSearch.Size = New-Object System.Drawing.Size(250, 20)
$grpServices.Controls.Add($txtServiceSearch)

$dgvServices = New-Object System.Windows.Forms.DataGridView
$dgvServices.Location = New-Object System.Drawing.Point(10, 50)
$dgvServices.Size = New-Object System.Drawing.Size(1110, 520)
$dgvServices.AllowUserToAddRows = $false
$dgvServices.ReadOnly = $true
$dgvServices.SelectionMode = 'FullRowSelect'
$dgvServices.AutoSizeColumnsMode = 'Fill'
$dgvServices.RowHeadersVisible = $false
$null = $dgvServices.Columns.Add('Name', 'Service Name')
$null = $dgvServices.Columns.Add('DisplayName', 'Display Name')
$null = $dgvServices.Columns.Add('Status', 'Status')
$null = $dgvServices.Columns.Add('StartType', 'Start Type')
$dgvServices.Columns['Name'].Width = 180
$dgvServices.Columns['DisplayName'].Width = 400
$dgvServices.Columns['Status'].Width = 100
$dgvServices.Columns['StartType'].Width = 100
$grpServices.Controls.Add($dgvServices)

$script:AllServices = @()

$script:RefreshServices = {
    param([string]$filter = '')
    $dgvServices.Rows.Clear()
    try {
        if ($script:AllServices.Count -eq 0) {
            $script:AllServices = Get-Service | Select-Object Name, DisplayName, Status, StartType | Sort-Object DisplayName
        }
        $filtered = if ([string]::IsNullOrWhiteSpace($filter)) { $script:AllServices }
        else { $script:AllServices | Where-Object { $_.Name -like "*$filter*" -or $_.DisplayName -like "*$filter*" } }

        foreach ($svc in $filtered) {
            $rowIndex = $dgvServices.Rows.Add($svc.Name, $svc.DisplayName, $svc.Status, $svc.StartType)
            switch ($svc.Status) {
                'Running' { $dgvServices.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200) }
                'Stopped' { $dgvServices.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 230, 230) }
            }
        }
    } catch { [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error') }
}

$txtServiceSearch.Add_TextChanged({ & $script:RefreshServices $txtServiceSearch.Text })

$btnRefreshServices = New-Object System.Windows.Forms.Button
$btnRefreshServices.Text = 'Refresh'
$btnRefreshServices.Location = New-Object System.Drawing.Point(10, 580)
$btnRefreshServices.Size = New-Object System.Drawing.Size(100, 40)
$btnRefreshServices.Add_Click({ $script:AllServices = @(); & $script:RefreshServices $txtServiceSearch.Text })
$grpServices.Controls.Add($btnRefreshServices)

$btnStartService = New-Object System.Windows.Forms.Button
$btnStartService.Text = 'Start'
$btnStartService.Location = New-Object System.Drawing.Point(120, 580)
$btnStartService.Size = New-Object System.Drawing.Size(100, 40)
$btnStartService.BackColor = [System.Drawing.Color]::LightGreen
$btnStartService.Add_Click({
    if ($dgvServices.SelectedRows.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show('Please select a service.', 'Required', 'OK', 'Warning'); return }
    $serviceName = $dgvServices.SelectedRows[0].Cells[0].Value
    try {
        Start-Service -Name $serviceName -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Service '$serviceName' started.", 'Success', 'OK', 'Information')
        $script:AllServices = @(); & $script:RefreshServices $txtServiceSearch.Text
    } catch { [System.Windows.Forms.MessageBox]::Show("Error starting service: $_", 'Error', 'OK', 'Error') }
})
$grpServices.Controls.Add($btnStartService)

$btnStopService = New-Object System.Windows.Forms.Button
$btnStopService.Text = 'Stop'
$btnStopService.Location = New-Object System.Drawing.Point(230, 580)
$btnStopService.Size = New-Object System.Drawing.Size(100, 40)
$btnStopService.BackColor = [System.Drawing.Color]::LightCoral
$btnStopService.Add_Click({
    if ($dgvServices.SelectedRows.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show('Please select a service.', 'Required', 'OK', 'Warning'); return }
    $serviceName = $dgvServices.SelectedRows[0].Cells[0].Value
    if ([System.Windows.Forms.MessageBox]::Show("Stop service '$serviceName'?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Stop-Service -Name $serviceName -Force -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Service '$serviceName' stopped.", 'Success', 'OK', 'Information')
            $script:AllServices = @(); & $script:RefreshServices $txtServiceSearch.Text
        } catch { [System.Windows.Forms.MessageBox]::Show("Error stopping service: $_", 'Error', 'OK', 'Error') }
    }
})
$grpServices.Controls.Add($btnStopService)

$btnRestartService = New-Object System.Windows.Forms.Button
$btnRestartService.Text = 'Restart'
$btnRestartService.Location = New-Object System.Drawing.Point(340, 580)
$btnRestartService.Size = New-Object System.Drawing.Size(100, 40)
$btnRestartService.BackColor = [System.Drawing.Color]::LightBlue
$btnRestartService.Add_Click({
    if ($dgvServices.SelectedRows.Count -eq 0) { [System.Windows.Forms.MessageBox]::Show('Please select a service.', 'Required', 'OK', 'Warning'); return }
    $serviceName = $dgvServices.SelectedRows[0].Cells[0].Value
    try {
        Restart-Service -Name $serviceName -Force -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Service '$serviceName' restarted.", 'Success', 'OK', 'Information')
        $script:AllServices = @(); & $script:RefreshServices $txtServiceSearch.Text
    } catch { [System.Windows.Forms.MessageBox]::Show("Error restarting service: $_", 'Error', 'OK', 'Error') }
})
$grpServices.Controls.Add($btnRestartService)

$btnOpenServices = New-Object System.Windows.Forms.Button
$btnOpenServices.Text = 'Open Services.msc'
$btnOpenServices.Location = New-Object System.Drawing.Point(460, 580)
$btnOpenServices.Size = New-Object System.Drawing.Size(130, 40)
$btnOpenServices.Add_Click({ Start-Process 'services.msc' })
$grpServices.Controls.Add($btnOpenServices)

$tabServices.Controls.Add($grpServices)

Update-Splash 'Loading Shared Folders...' 56

# ============== TAB 5: SHARED FOLDERS ==============
$tabSharedFolders = New-Object System.Windows.Forms.TabPage
$tabSharedFolders.Text = 'Shared Folders'

# GroupBox for the list of shares
$grpSharesList = New-Object System.Windows.Forms.GroupBox
$grpSharesList.Text = 'Current Shared Folders'
$grpSharesList.Location = New-Object System.Drawing.Point(10, 10)
$grpSharesList.Size = New-Object System.Drawing.Size(650, 620)

$lblShareCount = New-Object System.Windows.Forms.Label
$lblShareCount.Location = New-Object System.Drawing.Point(10, 25)
$lblShareCount.Size = New-Object System.Drawing.Size(400, 20)
$lblShareCount.Text = 'Total Shares: 0'
$grpSharesList.Controls.Add($lblShareCount)

# DataGridView to display shares
$dgvShares = New-Object System.Windows.Forms.DataGridView
$dgvShares.Location = New-Object System.Drawing.Point(10, 50)
$dgvShares.Size = New-Object System.Drawing.Size(630, 490)
$dgvShares.AllowUserToAddRows = $false
$dgvShares.ReadOnly = $true
$dgvShares.SelectionMode = 'FullRowSelect'
$dgvShares.AutoSizeColumnsMode = 'Fill'
$dgvShares.RowHeadersVisible = $false
$null = $dgvShares.Columns.Add('Name', 'Share Name')
$null = $dgvShares.Columns.Add('Path', 'Folder Path')
$null = $dgvShares.Columns.Add('Description', 'Description')
$dgvShares.Columns['Name'].Width = 150
$dgvShares.Columns['Path'].Width = 300
$grpSharesList.Controls.Add($dgvShares)

$btnRefreshShares = New-Object System.Windows.Forms.Button
$btnRefreshShares.Text = 'Refresh'
$btnRefreshShares.Location = New-Object System.Drawing.Point(10, 555)
$btnRefreshShares.Size = New-Object System.Drawing.Size(100, 35)
$grpSharesList.Controls.Add($btnRefreshShares)

$btnShareFolder = New-Object System.Windows.Forms.Button
$btnShareFolder.Text = 'Share Folder'
$btnShareFolder.Location = New-Object System.Drawing.Point(120, 555)
$btnShareFolder.Size = New-Object System.Drawing.Size(120, 35)
$btnShareFolder.BackColor = [System.Drawing.Color]::LightGreen
$grpSharesList.Controls.Add($btnShareFolder)

$btnUnshare = New-Object System.Windows.Forms.Button
$btnUnshare.Text = 'Unshare Folder'
$btnUnshare.Location = New-Object System.Drawing.Point(250, 555)
$btnUnshare.Size = New-Object System.Drawing.Size(120, 35)
$btnUnshare.BackColor = [System.Drawing.Color]::LightCoral
$grpSharesList.Controls.Add($btnUnshare)

# GroupBox for share permissions
$grpSharePermissions = New-Object System.Windows.Forms.GroupBox
$grpSharePermissions.Text = 'Share Permissions (Select a share)'
$grpSharePermissions.Location = New-Object System.Drawing.Point(670, 10)
$grpSharePermissions.Size = New-Object System.Drawing.Size(470, 620)

$dgvPermissions = New-Object System.Windows.Forms.DataGridView
$dgvPermissions.Location = New-Object System.Drawing.Point(10, 50)
$dgvPermissions.Size = New-Object System.Drawing.Size(450, 490)
$dgvPermissions.AllowUserToAddRows = $false
$dgvPermissions.ReadOnly = $true
$dgvPermissions.SelectionMode = 'FullRowSelect'
$dgvPermissions.AutoSizeColumnsMode = 'Fill'
$dgvPermissions.RowHeadersVisible = $false
$null = $dgvPermissions.Columns.Add('Account', 'User/Group')
$null = $dgvPermissions.Columns.Add('Access', 'Access Rights')
$null = $dgvPermissions.Columns.Add('Type', 'Type')
$dgvPermissions.Columns['Account'].Width = 200
$grpSharePermissions.Controls.Add($dgvPermissions)

$btnEditPerms = New-Object System.Windows.Forms.Button
$btnEditPerms.Text = 'Grant Access'
$btnEditPerms.Location = New-Object System.Drawing.Point(10, 555)
$btnEditPerms.Size = New-Object System.Drawing.Size(120, 35)
$btnEditPerms.BackColor = [System.Drawing.Color]::LightBlue
$grpSharePermissions.Controls.Add($btnEditPerms)

$btnRevokePerms = New-Object System.Windows.Forms.Button
$btnRevokePerms.Text = 'Revoke Access'
$btnRevokePerms.Location = New-Object System.Drawing.Point(140, 555)
$btnRevokePerms.Size = New-Object System.Drawing.Size(120, 35)
$grpSharePermissions.Controls.Add($btnRevokePerms)

# Main logic for this tab
$script:RefreshSharePermissions = {
    $dgvPermissions.Rows.Clear()
    if ($dgvShares.SelectedRows.Count -eq 0) { return }

    $selectedShareName = $dgvShares.SelectedRows[0].Cells['Name'].Value
    try {
        $permissions = Get-SmbShareAccess -Name $selectedShareName -ErrorAction Stop
        foreach ($perm in $permissions) {
            $null = $dgvPermissions.Rows.Add($perm.AccountName, $perm.AccessRight, $perm.AccessControlType)
        }
    } catch {
        # This can happen if the share is removed
    }
}

$script:RefreshShares = {
    $dgvShares.Rows.Clear()
    $dgvPermissions.Rows.Clear()
    try {
        $shares = Get-SmbShare | Where-Object { -not $_.Name.EndsWith('$') } # Exclude admin shares
        foreach ($share in $shares) {
            $null = $dgvShares.Rows.Add($share.Name, $share.Path, $share.Description)
        }
        $lblShareCount.Text = "Total Shares: $($shares.Count)"
    } catch {
        $lblShareCount.Text = "Error loading shares."
        [System.Windows.Forms.MessageBox]::Show("Could not retrieve SMB shares. Please ensure the 'Server' service is running and you have administrative rights.", 'Error', 'OK', 'Error')
    }
}

# Event handlers
$btnRefreshShares.Add_Click({ & $script:RefreshShares })
$dgvShares.Add_SelectionChanged({ & $script:RefreshSharePermissions })

$btnShareFolder.Add_Click({
    $fbd = New-Object System.Windows.Forms.FolderBrowserDialog
    $fbd.Description = 'Select a folder to share'
    $fbd.RootFolder = 'MyComputer'
    if ($fbd.ShowDialog() -eq 'OK') {
        $folderPath = $fbd.SelectedPath
        $folderName = Split-Path -Path $folderPath -Leaf

        # Simple form to get share name
        $inputForm = New-Object System.Windows.Forms.Form
        $inputForm.Text = 'Share Details'
        $inputForm.Size = New-Object System.Drawing.Size(400, 200)
        $inputForm.StartPosition = 'CenterParent'
        $inputForm.FormBorderStyle = 'FixedDialog'

        $lblSName = New-Object System.Windows.Forms.Label; $lblSName.Text = 'Share Name:'; $lblSName.Location = New-Object System.Drawing.Point(20, 20)
        $txtSName = New-Object System.Windows.Forms.TextBox; $txtSName.Location = New-Object System.Drawing.Point(120, 18); $txtSName.Size = New-Object System.Drawing.Size(240, 20); $txtSName.Text = $folderName
        $lblSDesc = New-Object System.Windows.Forms.Label; $lblSDesc.Text = 'Description:'; $lblSDesc.Location = New-Object System.Drawing.Point(20, 55)
        $txtSDesc = New-Object System.Windows.Forms.TextBox; $txtSDesc.Location = New-Object System.Drawing.Point(120, 53); $txtSDesc.Size = New-Object System.Drawing.Size(240, 20)
        $btnOK = New-Object System.Windows.Forms.Button; $btnOK.Text = 'Share'; $btnOK.Location = New-Object System.Drawing.Point(100, 100); $btnOK.DialogResult = 'OK'
        $btnCancel = New-Object System.Windows.Forms.Button; $btnCancel.Text = 'Cancel'; $btnCancel.Location = New-Object System.Drawing.Point(200, 100); $btnCancel.DialogResult = 'Cancel'
        
        $inputForm.Controls.AddRange(@($lblSName, $txtSName, $lblSDesc, $txtSDesc, $btnOK, $btnCancel))
        $inputForm.AcceptButton = $btnOK
        $inputForm.CancelButton = $btnCancel

        if ($inputForm.ShowDialog() -eq 'OK') {
            $shareName = $txtSName.Text.Trim()
            $shareDesc = $txtSDesc.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($shareName)) {
                [System.Windows.Forms.MessageBox]::Show('Share name cannot be empty.', 'Error', 'OK', 'Warning')
                return
            }
            try {
                New-SmbShare -Name $shareName -Path $folderPath -Description $shareDesc -FullAccess 'Administrators' -ChangeAccess 'Users' -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Folder '$folderPath' is now shared as '$shareName'.", 'Success', 'OK', 'Information')
                & $script:RefreshShares
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error creating share: $_", 'Error', 'OK', 'Error')
            }
        }
    }
})

$btnUnshare.Add_Click({
    if ($dgvShares.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a share to remove.', 'Required', 'OK', 'Warning')
        return
    }
    $selectedShareName = $dgvShares.SelectedRows[0].Cells['Name'].Value
    if ([System.Windows.Forms.MessageBox]::Show("Are you sure you want to stop sharing '$selectedShareName'?", 'Confirm Unshare', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Remove-SmbShare -Name $selectedShareName -Confirm:$false -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$selectedShareName' is no longer shared.", 'Success', 'OK', 'Information')
            & $script:RefreshShares
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error removing share: $_", 'Error', 'OK', 'Error')
        }
    }
})

$btnEditPerms.Add_Click({
    if ($dgvShares.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a share first.', 'Required', 'OK', 'Warning')
        return
    }
    $selectedShareName = $dgvShares.SelectedRows[0].Cells['Name'].Value

    # Form to grant access
    $permForm = New-Object System.Windows.Forms.Form
    $permForm.Text = "Grant Access for '$selectedShareName'"
    $permForm.Size = New-Object System.Drawing.Size(400, 250)
    $permForm.StartPosition = 'CenterParent'
    $permForm.FormBorderStyle = 'FixedDialog'

    $lblPUser = New-Object System.Windows.Forms.Label; $lblPUser.Text = 'User/Group Name:'; $lblPUser.Location = New-Object System.Drawing.Point(20, 20); $lblPUser.Size = New-Object System.Drawing.Size(120,20)
    $txtPUser = New-Object System.Windows.Forms.TextBox; $txtPUser.Location = New-Object System.Drawing.Point(150, 18); $txtPUser.Size = New-Object System.Drawing.Size(210, 20); $txtPUser.Text = 'Everyone'
    $lblPAccess = New-Object System.Windows.Forms.Label; $lblPAccess.Text = 'Permission Level:'; $lblPAccess.Location = New-Object System.Drawing.Point(20, 55); $lblPAccess.Size = New-Object System.Drawing.Size(120,20)
    $cmbPAccess = New-Object System.Windows.Forms.ComboBox; $cmbPAccess.Location = New-Object System.Drawing.Point(150, 53); $cmbPAccess.Size = New-Object System.Drawing.Size(150, 25); $cmbPAccess.DropDownStyle = 'DropDownList'
    $null = $cmbPAccess.Items.AddRange(@('Full', 'Change', 'Read')); $cmbPAccess.SelectedIndex = 2
    
    $btnGrant = New-Object System.Windows.Forms.Button; $btnGrant.Text = 'Grant Access'; $btnGrant.Location = New-Object System.Drawing.Point(80, 120); $btnGrant.Size = New-Object System.Drawing.Size(100, 35); $btnGrant.DialogResult = 'OK'
    $btnPCancel = New-Object System.Windows.Forms.Button; $btnPCancel.Text = 'Cancel'; $btnPCancel.Location = New-Object System.Drawing.Point(200, 120); $btnPCancel.Size = New-Object System.Drawing.Size(80, 35); $btnPCancel.DialogResult = 'Cancel'

    $permForm.Controls.AddRange(@($lblPUser, $txtPUser, $lblPAccess, $cmbPAccess, $btnGrant, $btnPCancel))
    $permForm.AcceptButton = $btnGrant
    $permForm.CancelButton = $btnPCancel

    if ($permForm.ShowDialog() -eq 'OK') {
        $userName = $txtPUser.Text.Trim()
        $accessLevel = $cmbPAccess.SelectedItem
        if ([string]::IsNullOrWhiteSpace($userName)) {
            [System.Windows.Forms.MessageBox]::Show('User/Group name cannot be empty.', 'Error', 'OK', 'Warning')
            return
        }
        try {
            Grant-SmbShareAccess -Name $selectedShareName -AccountName $userName -AccessRight $accessLevel -Force -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$accessLevel' access granted to '$userName' for share '$selectedShareName'.", 'Success', 'OK', 'Information')
            & $script:RefreshSharePermissions
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error granting access: $_", 'Error', 'OK', 'Error')
        }
    }
})

$btnRevokePerms.Add_Click({
    if ($dgvPermissions.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a permission entry to revoke.', 'Required', 'OK', 'Warning')
        return
    }
    $selectedShareName = $dgvShares.SelectedRows[0].Cells['Name'].Value
    $selectedAccount = $dgvPermissions.SelectedRows[0].Cells['Account'].Value
    
    if ($selectedAccount -eq 'CREATOR OWNER' -or $selectedAccount -eq 'NT AUTHORITY\SYSTEM') {
        [System.Windows.Forms.MessageBox]::Show("Cannot revoke access for critical system accounts like '$selectedAccount'.", 'Protected Account', 'OK', 'Warning')
        return
    }

    if ([System.Windows.Forms.MessageBox]::Show("Revoke access for '$selectedAccount' from share '$selectedShareName'?", 'Confirm Revoke', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Revoke-SmbShareAccess -Name $selectedShareName -AccountName $selectedAccount -Force -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Access for '$selectedAccount' has been revoked.", 'Success', 'OK', 'Information')
            & $script:RefreshSharePermissions
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error revoking access: $_", 'Error', 'OK', 'Error')
        }
    }
})

# Add controls to the tab
$tabSharedFolders.Controls.AddRange(@($grpSharesList, $grpSharePermissions))

# Load initial data when tab is first selected
$tabSharedFolders.Add_Enter({
    if ($dgvShares.Rows.Count -eq 0) {
        & $script:RefreshShares
    }
})


Update-Splash 'Loading PC Repair...' 62

# ============== TAB 6: PC REPAIR ==============
$tabRepair = New-Object System.Windows.Forms.TabPage
$tabRepair.Text = 'PC Repair'

$grpRepairTools = New-Object System.Windows.Forms.GroupBox
$grpRepairTools.Text = 'System Repair Tools'
$grpRepairTools.Location = New-Object System.Drawing.Point(10, 10)
$grpRepairTools.Size = New-Object System.Drawing.Size(1130, 170)

$btnSFC = New-Object System.Windows.Forms.Button
$btnSFC.Text = 'Run SFC /scannow'
$btnSFC.Location = New-Object System.Drawing.Point(20, 30)
$btnSFC.Size = New-Object System.Drawing.Size(180, 50)
$grpRepairTools.Controls.Add($btnSFC)

$btnDISM = New-Object System.Windows.Forms.Button
$btnDISM.Text = 'Run DISM Repair'
$btnDISM.Location = New-Object System.Drawing.Point(220, 30)
$btnDISM.Size = New-Object System.Drawing.Size(180, 50)
$grpRepairTools.Controls.Add($btnDISM)

$btnChkDsk = New-Object System.Windows.Forms.Button
$btnChkDsk.Text = 'Run ChkDsk'
$btnChkDsk.Location = New-Object System.Drawing.Point(420, 30)
$btnChkDsk.Size = New-Object System.Drawing.Size(180, 50)
$grpRepairTools.Controls.Add($btnChkDsk)

$btnActivateWin = New-Object System.Windows.Forms.Button
$btnActivateWin.Text = 'Activate Windows'
$btnActivateWin.Location = New-Object System.Drawing.Point(620, 30)
$btnActivateWin.Size = New-Object System.Drawing.Size(180, 50)
$btnActivateWin.BackColor = [System.Drawing.Color]::LightBlue
$grpRepairTools.Controls.Add($btnActivateWin)

$btnStopRepair = New-Object System.Windows.Forms.Button
$btnStopRepair.Text = 'Stop'
$btnStopRepair.Location = New-Object System.Drawing.Point(820, 30)
$btnStopRepair.Size = New-Object System.Drawing.Size(100, 50)
$btnStopRepair.BackColor = [System.Drawing.Color]::LightCoral
$btnStopRepair.Enabled = $false
$grpRepairTools.Controls.Add($btnStopRepair)

$btnResetWU = New-Object System.Windows.Forms.Button
$btnResetWU.Text = 'Reset WU'
$btnResetWU.Location = New-Object System.Drawing.Point(20, 85)
$btnResetWU.Size = New-Object System.Drawing.Size(180, 50)
$btnResetWU.BackColor = [System.Drawing.Color]::FromArgb(255, 220, 200)
$grpRepairTools.Controls.Add($btnResetWU)

$btnRebuildIcons = New-Object System.Windows.Forms.Button
$btnRebuildIcons.Text = 'Rebuild Icons'
$btnRebuildIcons.Location = New-Object System.Drawing.Point(220, 85)
$btnRebuildIcons.Size = New-Object System.Drawing.Size(180, 50)
$btnRebuildIcons.BackColor = [System.Drawing.Color]::FromArgb(220, 235, 210)
$grpRepairTools.Controls.Add($btnRebuildIcons)

$btnBatteryHealth = New-Object System.Windows.Forms.Button
$btnBatteryHealth.Text = 'Battery Health'
$btnBatteryHealth.Location = New-Object System.Drawing.Point(420, 85)
$btnBatteryHealth.Size = New-Object System.Drawing.Size(180, 50)
$btnBatteryHealth.BackColor = [System.Drawing.Color]::FromArgb(230, 220, 250)
$grpRepairTools.Controls.Add($btnBatteryHealth)

$btnDriveHealth = New-Object System.Windows.Forms.Button
$btnDriveHealth.Text = 'Drive Health'
$btnDriveHealth.Location = New-Object System.Drawing.Point(620, 85)
$btnDriveHealth.Size = New-Object System.Drawing.Size(180, 50)
$btnDriveHealth.BackColor = [System.Drawing.Color]::FromArgb(200, 230, 255)
$grpRepairTools.Controls.Add($btnDriveHealth)

$lblRepairStatus = New-Object System.Windows.Forms.Label
$lblRepairStatus.Text = ''
$lblRepairStatus.Location = New-Object System.Drawing.Point(20, 140)
$lblRepairStatus.Size = New-Object System.Drawing.Size(600, 25)
$lblRepairStatus.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
$grpRepairTools.Controls.Add($lblRepairStatus)

$grpRepairLog = New-Object System.Windows.Forms.GroupBox
$grpRepairLog.Text = 'Repair Log'
$grpRepairLog.Location = New-Object System.Drawing.Point(10, 190)
$grpRepairLog.Size = New-Object System.Drawing.Size(1130, 510)

$txtRepairLog = New-Object System.Windows.Forms.TextBox
$txtRepairLog.Location = New-Object System.Drawing.Point(10, 20)
$txtRepairLog.Size = New-Object System.Drawing.Size(1110, 440)
$txtRepairLog.Multiline = $true
$txtRepairLog.ScrollBars = 'Both'
$txtRepairLog.Font = New-Object System.Drawing.Font('Consolas', 9)
$txtRepairLog.ReadOnly = $true
$txtRepairLog.WordWrap = $false
$grpRepairLog.Controls.Add($txtRepairLog)

$btnClearRepairLog = New-Object System.Windows.Forms.Button
$btnClearRepairLog.Text = 'Clear Log'
$btnClearRepairLog.Location = New-Object System.Drawing.Point(10, 465)
$btnClearRepairLog.Size = New-Object System.Drawing.Size(100, 35)
$btnClearRepairLog.Add_Click({ $txtRepairLog.Clear() })
$grpRepairLog.Controls.Add($btnClearRepairLog)

$btnStopRepair.Add_Click({
    $script:CancelRepair = $true
    $lblRepairStatus.Text = 'Stop requested...'
})

# Helper: run a repair command with live log streaming (plain text, like CMD)
$script:RunRepairCommand = {
    param([string]$Exe, [string]$CmdArgs, [string]$Label)
    $script:CancelRepair = $false
    $lblRepairStatus.Text = "Running $Label..."
    $lblRepairStatus.ForeColor = [System.Drawing.Color]::FromArgb(50, 100, 180)
    $btnStopRepair.Enabled = $true
    $btnSFC.Enabled = $false
    $btnDISM.Enabled = $false
    $btnChkDsk.Enabled = $false

    $startTime = Get-Date
    $txtRepairLog.AppendText("`r`n")
    $txtRepairLog.AppendText("  +============================================================+`r`n")
    $txtRepairLog.AppendText("  |  $($Label.PadRight(57))|`r`n")
    $txtRepairLog.AppendText("  |  Started: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')                                |`r`n")
    $txtRepairLog.AppendText("  +============================================================+`r`n")
    $txtRepairLog.AppendText("`r`n  > $Exe $CmdArgs`r`n`r`n")
    $txtRepairLog.ScrollToCaret()
    $form.Refresh()

    # Build a PowerShell wrapper that runs the command directly and streams output
    if ($Exe -eq 'chkdsk') {
        $wrapperScript = "echo Y | $Exe $CmdArgs 2>&1; exit `$LASTEXITCODE"
    } else {
        $wrapperScript = "$Exe $CmdArgs 2>&1; exit `$LASTEXITCODE"
    }

    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = 'powershell.exe'
    $psi.Arguments = "-NoProfile -NoLogo -Command `"$wrapperScript`""
    $psi.UseShellExecute = $false
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $psi.CreateNoWindow = $true

    $proc = New-Object System.Diagnostics.Process
    $proc.StartInfo = $psi
    $proc.Start() | Out-Null

    $reader = $proc.StandardOutput
    $errReader = $proc.StandardError
    $outTask = $reader.ReadLineAsync()
    $errTask = $errReader.ReadLineAsync()
    $outDone = $false
    $errDone = $false

    while ((-not $outDone -or -not $errDone) -and -not $script:CancelRepair) {
        [System.Windows.Forms.Application]::DoEvents()

        if (-not $outDone -and $outTask.IsCompleted) {
            $line = $outTask.Result
            if ($line -ne $null) {
                $trimmed = $line.Trim()
                if ($trimmed.Length -gt 0) {
                    $txtRepairLog.AppendText("  $trimmed`r`n")
                    $txtRepairLog.ScrollToCaret()
                }
                $outTask = $reader.ReadLineAsync()
            } else {
                $outDone = $true
            }
        }

        if (-not $errDone -and $errTask.IsCompleted) {
            $line = $errTask.Result
            if ($line -ne $null) {
                $trimmed = $line.Trim()
                if ($trimmed.Length -gt 0) {
                    $txtRepairLog.AppendText("  $trimmed`r`n")
                    $txtRepairLog.ScrollToCaret()
                }
                $errTask = $errReader.ReadLineAsync()
            } else {
                $errDone = $true
            }
        }

        Start-Sleep -Milliseconds 50
        $elapsed = (Get-Date) - $startTime
        $lblRepairStatus.Text = "$Label  [Elapsed: $($elapsed.ToString('mm\:ss'))]"
    }

    if ($script:CancelRepair -and -not $proc.HasExited) {
        try { $proc.Kill(); $proc.WaitForExit(2000) } catch { }
        $txtRepairLog.AppendText("`r`n  [!] CANCELLED by user after $((((Get-Date)-$startTime)).ToString('mm\:ss'))`r`n")
        $lblRepairStatus.Text = "$Label - Cancelled"
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 120, 50)
    } else {
        if (-not $proc.HasExited) { $proc.WaitForExit(5000) }
        $exitCode = $proc.ExitCode
        $elapsed = (Get-Date) - $startTime
        $txtRepairLog.AppendText("`r`n  +--------------------------------------+`r`n")
        if ($exitCode -eq 0) {
            $txtRepairLog.AppendText("  |  Result: SUCCESS  (exit code 0)     |`r`n")
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::DarkGreen
        } else {
            $txtRepairLog.AppendText("  |  Result: Exit code $($exitCode.ToString().PadRight(18))|`r`n")
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 50, 50)
        }
        $txtRepairLog.AppendText("  |  Duration: $($elapsed.ToString('mm\:ss'))                     |`r`n")
        $txtRepairLog.AppendText("  +--------------------------------------+`r`n")
        $lblRepairStatus.Text = "$Label - Done ($($elapsed.ToString('mm\:ss')))"
    }

    $proc.Dispose()
    $txtRepairLog.ScrollToCaret()
    $btnStopRepair.Enabled = $false
    $btnSFC.Enabled = $true
    $btnDISM.Enabled = $true
    $btnChkDsk.Enabled = $true
}

$btnSFC.Add_Click({
    & $script:RunRepairCommand 'sfc' '/scannow' 'SFC /scannow'
})

$btnDISM.Add_Click({
    $dismForm = New-Object System.Windows.Forms.Form
    $dismForm.Text = 'DISM Options'
    $dismForm.Size = New-Object System.Drawing.Size(380, 230)
    $dismForm.StartPosition = 'CenterParent'
    $dismForm.FormBorderStyle = 'FixedDialog'
    $dismForm.MaximizeBox = $false
    $dismForm.MinimizeBox = $false

    $lblDismSelect = New-Object System.Windows.Forms.Label
    $lblDismSelect.Text = 'Select DISM operation:'
    $lblDismSelect.Location = New-Object System.Drawing.Point(20, 15)
    $lblDismSelect.Size = New-Object System.Drawing.Size(320, 20)
    $dismForm.Controls.Add($lblDismSelect)

    $rbCheckHealth = New-Object System.Windows.Forms.RadioButton
    $rbCheckHealth.Text = 'CheckHealth  (quick status check)'
    $rbCheckHealth.Location = New-Object System.Drawing.Point(30, 42)
    $rbCheckHealth.Size = New-Object System.Drawing.Size(310, 22)
    $dismForm.Controls.Add($rbCheckHealth)

    $rbScanHealth = New-Object System.Windows.Forms.RadioButton
    $rbScanHealth.Text = 'ScanHealth  (deep scan, no repair)'
    $rbScanHealth.Location = New-Object System.Drawing.Point(30, 68)
    $rbScanHealth.Size = New-Object System.Drawing.Size(310, 22)
    $dismForm.Controls.Add($rbScanHealth)

    $rbRestoreHealth = New-Object System.Windows.Forms.RadioButton
    $rbRestoreHealth.Text = 'RestoreHealth  (full scan + repair)'
    $rbRestoreHealth.Location = New-Object System.Drawing.Point(30, 94)
    $rbRestoreHealth.Size = New-Object System.Drawing.Size(310, 22)
    $rbRestoreHealth.Checked = $true
    $dismForm.Controls.Add($rbRestoreHealth)

    $btnDismRun = New-Object System.Windows.Forms.Button
    $btnDismRun.Text = 'Run'
    $btnDismRun.Size = New-Object System.Drawing.Size(100, 32)
    $btnDismRun.Location = New-Object System.Drawing.Point(70, 135)
    $btnDismRun.BackColor = [System.Drawing.Color]::LightGreen
    $btnDismRun.DialogResult = 'OK'
    $dismForm.Controls.Add($btnDismRun)
    $dismForm.AcceptButton = $btnDismRun

    $btnDismCancel = New-Object System.Windows.Forms.Button
    $btnDismCancel.Text = 'Cancel'
    $btnDismCancel.Size = New-Object System.Drawing.Size(100, 32)
    $btnDismCancel.Location = New-Object System.Drawing.Point(190, 135)
    $btnDismCancel.DialogResult = 'Cancel'
    $dismForm.Controls.Add($btnDismCancel)

    if ($dismForm.ShowDialog() -ne 'OK') { $dismForm.Dispose(); return }

    $dismArg = '/Online /Cleanup-Image /RestoreHealth'
    $dismLabel = 'DISM RestoreHealth'
    if ($rbCheckHealth.Checked) {
        $dismArg = '/Online /Cleanup-Image /CheckHealth'
        $dismLabel = 'DISM CheckHealth'
    } elseif ($rbScanHealth.Checked) {
        $dismArg = '/Online /Cleanup-Image /ScanHealth'
        $dismLabel = 'DISM ScanHealth'
    }
    $dismForm.Dispose()

    & $script:RunRepairCommand 'dism' $dismArg $dismLabel
})

$btnChkDsk.Add_Click({
    $drives = Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object -ExpandProperty DeviceID

    $driveForm = New-Object System.Windows.Forms.Form
    $driveForm.Text = 'Select Drive'
    $driveForm.Size = New-Object System.Drawing.Size(300, 180)
    $driveForm.StartPosition = 'CenterParent'
    $driveForm.FormBorderStyle = 'FixedDialog'
    $driveForm.MaximizeBox = $false
    $driveForm.MinimizeBox = $false

    $lblD = New-Object System.Windows.Forms.Label
    $lblD.Text = 'Select drive to check:'
    $lblD.Location = New-Object System.Drawing.Point(20, 20)
    $lblD.Size = New-Object System.Drawing.Size(240, 20)
    $driveForm.Controls.Add($lblD)

    $cmbDrives = New-Object System.Windows.Forms.ComboBox
    $cmbDrives.Location = New-Object System.Drawing.Point(20, 45)
    $cmbDrives.Size = New-Object System.Drawing.Size(240, 25)
    $cmbDrives.DropDownStyle = 'DropDownList'
    foreach ($d in $drives) { $null = $cmbDrives.Items.Add($d) }
    $cmbDrives.SelectedIndex = 0
    $driveForm.Controls.Add($cmbDrives)

    $btnRun = New-Object System.Windows.Forms.Button
    $btnRun.Text = 'Run'
    $btnRun.Location = New-Object System.Drawing.Point(50, 90)
    $btnRun.Size = New-Object System.Drawing.Size(80, 30)
    $btnRun.BackColor = [System.Drawing.Color]::LightGreen
    $btnRun.DialogResult = 'OK'
    $driveForm.Controls.Add($btnRun)
    $driveForm.AcceptButton = $btnRun

    $btnCan = New-Object System.Windows.Forms.Button
    $btnCan.Text = 'Cancel'
    $btnCan.Location = New-Object System.Drawing.Point(150, 90)
    $btnCan.Size = New-Object System.Drawing.Size(80, 30)
    $btnCan.DialogResult = 'Cancel'
    $driveForm.Controls.Add($btnCan)

    if ($driveForm.ShowDialog() -ne 'OK') { $driveForm.Dispose(); return }
    $selectedDrive = $cmbDrives.SelectedItem
    $driveForm.Dispose()

    [System.Windows.Forms.MessageBox]::Show("ChkDsk requires exclusive access.`nSystem drive will be scheduled for restart.", 'Note', 'OK', 'Information')
    & $script:RunRepairCommand 'chkdsk' "$selectedDrive /f /r" "ChkDsk $selectedDrive"
})

$btnDriveHealth.Add_Click({
    $healthForm = New-Object System.Windows.Forms.Form
    $healthForm.Text = 'Drive Health Check'
    $healthForm.Size = New-Object System.Drawing.Size(450, 220)
    $healthForm.StartPosition = 'CenterParent'
    $healthForm.FormBorderStyle = 'FixedDialog'
    $healthForm.MaximizeBox = $false
    $healthForm.MinimizeBox = $false

    $lblSelectDrive = New-Object System.Windows.Forms.Label
    $lblSelectDrive.Text = 'Select a drive to check health:'
    $lblSelectDrive.Location = New-Object System.Drawing.Point(20, 20)
    $lblSelectDrive.Size = New-Object System.Drawing.Size(390, 20)
    $healthForm.Controls.Add($lblSelectDrive)

    $cmbHealthDrives = New-Object System.Windows.Forms.ComboBox
    $cmbHealthDrives.Location = New-Object System.Drawing.Point(20, 50)
    $cmbHealthDrives.Size = New-Object System.Drawing.Size(390, 25)
    $cmbHealthDrives.DropDownStyle = 'DropDownList'

    # Populate with physical disks and their volumes
    $script:HealthDiskMap = @{}
    try {
        $physDisks = Get-PhysicalDisk -ErrorAction Stop
        foreach ($pd in $physDisks) {
            $sizeGB = [math]::Round($pd.Size / 1GB, 1)
            $mediaInfo = if ($pd.MediaType) { $pd.MediaType } else { 'Unknown' }
            # Find volumes on this disk
            $volumes = @()
            try {
                $partitions = Get-Partition -DiskNumber $pd.DeviceId -ErrorAction SilentlyContinue
                foreach ($part in $partitions) {
                    if ($part.DriveLetter) { $volumes += "$($part.DriveLetter):" }
                }
            } catch { }
            $volInfo = if ($volumes.Count -gt 0) { " [$($volumes -join ', ')]" } else { '' }
            $entry = "Disk $($pd.DeviceId): $($pd.FriendlyName) ($sizeGB GB - $mediaInfo)$volInfo"
            $null = $cmbHealthDrives.Items.Add($entry)
            $script:HealthDiskMap[$entry] = $pd.DeviceId
        }
    } catch {
        try {
            $wmiDisks = Get-CimInstance Win32_DiskDrive -ErrorAction Stop
            foreach ($wd in $wmiDisks) {
                $sizeGB = [math]::Round($wd.Size / 1GB, 1)
                $entry = "Disk $($wd.Index): $($wd.Model) ($sizeGB GB)"
                $null = $cmbHealthDrives.Items.Add($entry)
                $script:HealthDiskMap[$entry] = $wd.Index
            }
        } catch { }
    }
    if ($cmbHealthDrives.Items.Count -gt 0) { $cmbHealthDrives.SelectedIndex = 0 }
    $healthForm.Controls.Add($cmbHealthDrives)

    $btnCheckHealth = New-Object System.Windows.Forms.Button
    $btnCheckHealth.Text = 'Check Health'
    $btnCheckHealth.Location = New-Object System.Drawing.Point(120, 100)
    $btnCheckHealth.Size = New-Object System.Drawing.Size(100, 35)
    $btnCheckHealth.BackColor = [System.Drawing.Color]::LightGreen
    $btnCheckHealth.DialogResult = 'OK'
    $healthForm.Controls.Add($btnCheckHealth)

    $btnCancelHealth = New-Object System.Windows.Forms.Button
    $btnCancelHealth.Text = 'Cancel'
    $btnCancelHealth.Location = New-Object System.Drawing.Point(230, 100)
    $btnCancelHealth.Size = New-Object System.Drawing.Size(100, 35)
    $btnCancelHealth.DialogResult = 'Cancel'
    $healthForm.Controls.Add($btnCancelHealth)

    if ($healthForm.ShowDialog() -eq 'OK' -and $cmbHealthDrives.SelectedItem) {
        $selectedEntry = $cmbHealthDrives.SelectedItem
        $diskId = $script:HealthDiskMap[$selectedEntry]

        $lblRepairStatus.Text = 'Checking drive health...'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Blue
        $form.Refresh()

        $txtRepairLog.AppendText("`r`n============= DRIVE HEALTH CHECK =============`r`n")
        $txtRepairLog.AppendText("[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')]`r`n")
        $txtRepairLog.AppendText("Drive: $selectedEntry`r`n")
        $txtRepairLog.AppendText("===============================================`r`n`r`n")

        try {
            $disk = Get-PhysicalDisk | Where-Object { $_.DeviceId -eq $diskId }
            if ($disk) {
                # Basic disk info
                $healthColor = switch ($disk.HealthStatus) {
                    'Healthy'  { 'GREEN' }
                    'Warning'  { 'WARNING' }
                    'Unhealthy' { 'CRITICAL' }
                    default    { $disk.HealthStatus }
                }
                $txtRepairLog.AppendText("--- Disk Information ---`r`n")
                $txtRepairLog.AppendText("  Model:               $($disk.FriendlyName)`r`n")
                $txtRepairLog.AppendText("  Serial Number:       $($disk.SerialNumber)`r`n")
                $txtRepairLog.AppendText("  Firmware:            $($disk.FirmwareVersion)`r`n")
                $txtRepairLog.AppendText("  Media Type:          $($disk.MediaType)`r`n")
                $txtRepairLog.AppendText("  Bus Type:            $($disk.BusType)`r`n")
                $txtRepairLog.AppendText("  Size:                $([math]::Round($disk.Size / 1GB, 2)) GB`r`n")
                $txtRepairLog.AppendText("  Health Status:       $($disk.HealthStatus) [$healthColor]`r`n")
                $txtRepairLog.AppendText("  Operational Status:  $($disk.OperationalStatus)`r`n")

                # Partition and volume info
                $txtRepairLog.AppendText("`r`n--- Volumes on this Disk ---`r`n")
                try {
                    $partitions = Get-Partition -DiskNumber $diskId -ErrorAction Stop
                    foreach ($part in $partitions) {
                        if ($part.DriveLetter) {
                            $vol = Get-Volume -DriveLetter $part.DriveLetter -ErrorAction SilentlyContinue
                            if ($vol) {
                                $volSizeGB = [math]::Round($vol.Size / 1GB, 2)
                                $volFreeGB = [math]::Round($vol.SizeRemaining / 1GB, 2)
                                $usedPct = if ($vol.Size -gt 0) { [math]::Round((1 - $vol.SizeRemaining / $vol.Size) * 100, 1) } else { 0 }
                                $txtRepairLog.AppendText("  $($part.DriveLetter): $($vol.FileSystemLabel)  $($vol.FileSystem)  $volFreeGB GB free / $volSizeGB GB ($usedPct% used)`r`n")
                            }
                        }
                    }
                } catch {
                    $txtRepairLog.AppendText("  Could not enumerate volumes.`r`n")
                }

                # SMART / Reliability data
                $txtRepairLog.AppendText("`r`n--- SMART / Reliability Data ---`r`n")
                try {
                    $rel = Get-StorageReliabilityCounter -PhysicalDisk $disk -ErrorAction Stop

                    if ($null -ne $rel.Temperature) {
                        $tempWarn = if ($rel.Temperature -gt 55) { ' [WARNING - HIGH]' } elseif ($rel.Temperature -gt 45) { ' [Warm]' } else { ' [OK]' }
                        $txtRepairLog.AppendText("  Temperature:         $($rel.Temperature) C$tempWarn`r`n")
                    }
                    if ($null -ne $rel.PowerOnHours) {
                        $days = [math]::Round($rel.PowerOnHours / 24, 1)
                        $years = [math]::Round($rel.PowerOnHours / 8760, 1)
                        $txtRepairLog.AppendText("  Power On Hours:      $($rel.PowerOnHours) hrs ($days days / $years years)`r`n")
                    }
                    if ($null -ne $rel.StartStopCycleCount) {
                        $txtRepairLog.AppendText("  Start/Stop Cycles:   $($rel.StartStopCycleCount)`r`n")
                    }
                    if ($null -ne $rel.Wear) {
                        $wearWarn = if ($rel.Wear -gt 80) { ' [CRITICAL]' } elseif ($rel.Wear -gt 50) { ' [WARNING]' } else { ' [OK]' }
                        $txtRepairLog.AppendText("  SSD Wear Level:      $($rel.Wear)%$wearWarn`r`n")
                    }
                    if ($null -ne $rel.ReadErrorsTotal) {
                        $txtRepairLog.AppendText("  Read Errors Total:   $($rel.ReadErrorsTotal)`r`n")
                    }
                    if ($null -ne $rel.ReadErrorsCorrected) {
                        $txtRepairLog.AppendText("  Read Errors Fixed:   $($rel.ReadErrorsCorrected)`r`n")
                    }
                    if ($null -ne $rel.ReadErrorsUncorrected) {
                        $errWarn = if ($rel.ReadErrorsUncorrected -gt 0) { ' [BAD SECTORS DETECTED]' } else { '' }
                        $txtRepairLog.AppendText("  Read Errors Unfixed: $($rel.ReadErrorsUncorrected)$errWarn`r`n")
                    }
                    if ($null -ne $rel.WriteErrorsTotal) {
                        $txtRepairLog.AppendText("  Write Errors Total:  $($rel.WriteErrorsTotal)`r`n")
                    }
                    if ($null -ne $rel.WriteErrorsCorrected) {
                        $txtRepairLog.AppendText("  Write Errors Fixed:  $($rel.WriteErrorsCorrected)`r`n")
                    }
                    if ($null -ne $rel.WriteErrorsUncorrected) {
                        $errWarn = if ($rel.WriteErrorsUncorrected -gt 0) { ' [BAD SECTORS DETECTED]' } else { '' }
                        $txtRepairLog.AppendText("  Write Errors Unfixed:$($rel.WriteErrorsUncorrected)$errWarn`r`n")
                    }
                    if ($null -ne $rel.FlushLatencyMax) {
                        $txtRepairLog.AppendText("  Max Flush Latency:   $($rel.FlushLatencyMax) ms`r`n")
                    }
                    if ($null -ne $rel.ReadLatencyMax) {
                        $txtRepairLog.AppendText("  Max Read Latency:    $($rel.ReadLatencyMax) ms`r`n")
                    }
                    if ($null -ne $rel.WriteLatencyMax) {
                        $txtRepairLog.AppendText("  Max Write Latency:   $($rel.WriteLatencyMax) ms`r`n")
                    }

                    # Overall assessment
                    $txtRepairLog.AppendText("`r`n--- Assessment ---`r`n")
                    $issues = @()
                    if ($disk.HealthStatus -ne 'Healthy') { $issues += "Health status is $($disk.HealthStatus)" }
                    if ($null -ne $rel.Temperature -and $rel.Temperature -gt 55) { $issues += "Temperature is high ($($rel.Temperature) C)" }
                    if ($null -ne $rel.Wear -and $rel.Wear -gt 80) { $issues += "SSD wear level is critical ($($rel.Wear)%)" }
                    if ($null -ne $rel.ReadErrorsUncorrected -and $rel.ReadErrorsUncorrected -gt 0) { $issues += "Uncorrected read errors detected ($($rel.ReadErrorsUncorrected))" }
                    if ($null -ne $rel.WriteErrorsUncorrected -and $rel.WriteErrorsUncorrected -gt 0) { $issues += "Uncorrected write errors detected ($($rel.WriteErrorsUncorrected))" }

                    if ($issues.Count -eq 0) {
                        $txtRepairLog.AppendText("  RESULT: Drive appears healthy. No issues detected.`r`n")
                        $lblRepairStatus.Text = 'Drive health: OK'
                        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
                    } else {
                        foreach ($issue in $issues) {
                            $txtRepairLog.AppendText("  WARNING: $issue`r`n")
                        }
                        $txtRepairLog.AppendText("  RESULT: Issues found. Consider backing up data and replacing the drive.`r`n")
                        $lblRepairStatus.Text = 'Drive health: Issues found!'
                        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
                    }
                } catch {
                    $txtRepairLog.AppendText("  SMART data not available for this drive.`r`n")
                    $txtRepairLog.AppendText("  (Virtual disks and some controllers do not expose SMART data)`r`n")
                    $txtRepairLog.AppendText("  Error: $_`r`n")
                    $lblRepairStatus.Text = 'Drive health: SMART data unavailable'
                    $lblRepairStatus.ForeColor = [System.Drawing.Color]::DarkOrange
                }
            } else {
                $txtRepairLog.AppendText("Could not find physical disk with ID $diskId.`r`n")
                $lblRepairStatus.Text = 'Drive not found'
                $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
            }
        } catch {
            $txtRepairLog.AppendText("Error querying disk: $_`r`n")
            $lblRepairStatus.Text = 'Error checking drive'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
        }

        $txtRepairLog.AppendText("`r`n=============== END OF REPORT ================`r`n")
        $txtRepairLog.ScrollToCaret()
    }
})

$btnResetWU.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show(
        "This will reset Windows Update components:`n`n- Stop Windows Update services`n- Clear update cache`n- Re-register DLLs`n- Restart services`n`nContinue?",
        'Reset Windows Update',
        'YesNo',
        'Warning'
    )
    if ($result -ne 'Yes') { return }

    $txtRepairLog.AppendText("`r`n[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Resetting Windows Update Components...`r`n")
    $txtRepairLog.AppendText("========================================`r`n")
    $lblRepairStatus.Text = 'Resetting Windows Update...'
    $lblRepairStatus.ForeColor = [System.Drawing.Color]::Blue
    [System.Windows.Forms.Application]::DoEvents()

    try {
        $services = @('wuauserv', 'cryptSvc', 'bits', 'msiserver')
        foreach ($svc in $services) {
            $txtRepairLog.AppendText("Stopping $svc... ")
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            $txtRepairLog.AppendText("OK`r`n")
        }
        $txtRepairLog.ScrollToCaret()
        [System.Windows.Forms.Application]::DoEvents()

        $sdPath = "$env:SystemRoot\SoftwareDistribution"
        $crPath = "$env:SystemRoot\System32\catroot2"
        $timestamp = Get-Date -Format 'yyyyMMdd_HHmmss'

        if (Test-Path $sdPath) {
            Rename-Item $sdPath "$sdPath.bak_$timestamp" -Force -ErrorAction SilentlyContinue
            $txtRepairLog.AppendText("Renamed SoftwareDistribution folder`r`n")
        }
        if (Test-Path $crPath) {
            Rename-Item $crPath "$crPath.bak_$timestamp" -Force -ErrorAction SilentlyContinue
            $txtRepairLog.AppendText("Renamed catroot2 folder`r`n")
        }
        $txtRepairLog.ScrollToCaret()
        [System.Windows.Forms.Application]::DoEvents()

        $txtRepairLog.AppendText("Re-registering Windows Update DLLs...`r`n")
        $dlls = @('atl.dll','urlmon.dll','mshtml.dll','shdocvw.dll','browseui.dll','jscript.dll','vbscript.dll','scrrun.dll','msxml.dll','msxml3.dll','msxml6.dll','actxprxy.dll','softpub.dll','wintrust.dll','dssenh.dll','rsaenh.dll','gpkcsp.dll','sccbase.dll','slbcsp.dll','cryptdlg.dll','oleaut32.dll','ole32.dll','shell32.dll','initpki.dll','wuapi.dll','wuaueng.dll','wuaueng1.dll','wucltui.dll','wups.dll','wups2.dll','wuweb.dll','qmgr.dll','qmgrprxy.dll','wucltux.dll','muweb.dll','wuwebv.dll')
        foreach ($dll in $dlls) {
            regsvr32.exe /s $dll 2>$null
        }
        $txtRepairLog.AppendText("DLL registration complete`r`n")
        $txtRepairLog.ScrollToCaret()
        [System.Windows.Forms.Application]::DoEvents()

        $txtRepairLog.AppendText("Resetting Winsock...`r`n")
        netsh winsock reset 2>$null | Out-Null

        foreach ($svc in $services) {
            $txtRepairLog.AppendText("Starting $svc... ")
            Start-Service -Name $svc -ErrorAction SilentlyContinue
            $txtRepairLog.AppendText("OK`r`n")
        }

        $txtRepairLog.AppendText("`r`n--- Windows Update Reset Complete ---`r`n")
        $txtRepairLog.AppendText("A system restart is recommended.`r`n")
        $lblRepairStatus.Text = 'Windows Update reset complete'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
    } catch {
        $txtRepairLog.AppendText("Error: $_`r`n")
        $lblRepairStatus.Text = 'Error resetting Windows Update'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
    }
    $txtRepairLog.ScrollToCaret()
})

$btnRebuildIcons.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show(
        "This will rebuild the Windows icon cache.`n`nExplorer will be restarted during this process.`nSave any open work before continuing.`n`nProceed?",
        'Rebuild Icon Cache',
        'YesNo',
        'Warning'
    )
    if ($result -ne 'Yes') { return }

    $txtRepairLog.AppendText("`r`n[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Rebuilding Icon Cache...`r`n")
    $txtRepairLog.AppendText("========================================`r`n")
    $lblRepairStatus.Text = 'Rebuilding icon cache...'
    $lblRepairStatus.ForeColor = [System.Drawing.Color]::Blue
    [System.Windows.Forms.Application]::DoEvents()

    try {
        $txtRepairLog.AppendText("Stopping Explorer...`r`n")
        [System.Windows.Forms.Application]::DoEvents()
        Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
        Start-Sleep -Seconds 2

        $iconCachePath = "$env:LOCALAPPDATA\IconCache.db"
        $iconCacheDir = "$env:LOCALAPPDATA\Microsoft\Windows\Explorer"
        $deletedCount = 0

        if (Test-Path $iconCachePath) {
            Remove-Item $iconCachePath -Force -ErrorAction SilentlyContinue
            $txtRepairLog.AppendText("Deleted: IconCache.db`r`n")
            $deletedCount++
        }

        if (Test-Path $iconCacheDir) {
            $cacheFiles = Get-ChildItem "$iconCacheDir\iconcache_*" -ErrorAction SilentlyContinue
            foreach ($f in $cacheFiles) {
                Remove-Item $f.FullName -Force -ErrorAction SilentlyContinue
                $txtRepairLog.AppendText("Deleted: $($f.Name)`r`n")
                $deletedCount++
            }
            $thumbFiles = Get-ChildItem "$iconCacheDir\thumbcache_*" -ErrorAction SilentlyContinue
            foreach ($f in $thumbFiles) {
                Remove-Item $f.FullName -Force -ErrorAction SilentlyContinue
                $txtRepairLog.AppendText("Deleted: $($f.Name)`r`n")
                $deletedCount++
            }
        }

        $txtRepairLog.AppendText("`r`nDeleted $deletedCount cache file(s)`r`n")
        $txtRepairLog.AppendText("Restarting Explorer...`r`n")
        [System.Windows.Forms.Application]::DoEvents()

        Start-Process explorer.exe
        Start-Sleep -Seconds 2

        $txtRepairLog.AppendText("`r`n--- Icon Cache Rebuild Complete ---`r`n")
        $txtRepairLog.AppendText("Icons should refresh shortly.`r`n")
        $lblRepairStatus.Text = 'Icon cache rebuilt'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
    } catch {
        $txtRepairLog.AppendText("Error: $_`r`n")
        if (-not (Get-Process -Name explorer -ErrorAction SilentlyContinue)) {
            Start-Process explorer.exe
        }
        $lblRepairStatus.Text = 'Error rebuilding icon cache'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
    }
    $txtRepairLog.ScrollToCaret()
})

$btnBatteryHealth.Add_Click({
    $txtRepairLog.AppendText("`r`n[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Battery Health Report`r`n")
    $txtRepairLog.AppendText("========================================`r`n")
    $lblRepairStatus.Text = 'Checking battery health...'
    $lblRepairStatus.ForeColor = [System.Drawing.Color]::Blue
    [System.Windows.Forms.Application]::DoEvents()

    try {
        $battery = Get-CimInstance Win32_Battery -ErrorAction Stop

        if (-not $battery) {
            $txtRepairLog.AppendText("No battery detected. This may be a desktop computer.`r`n")
            $lblRepairStatus.Text = 'No battery detected'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::DarkOrange
            $txtRepairLog.ScrollToCaret()
            return
        }

        $txtRepairLog.AppendText("BATTERY INFORMATION`r`n")
        $txtRepairLog.AppendText("-------------------`r`n")
        $txtRepairLog.AppendText("Device:          $($battery.Name)`r`n")
        $txtRepairLog.AppendText("Description:     $($battery.Description)`r`n")
        if ($battery.DeviceID) { $txtRepairLog.AppendText("Device ID:       $($battery.DeviceID)`r`n") }

        $statusText = switch ($battery.BatteryStatus) {
            1 { 'Discharging' }
            2 { 'AC Connected' }
            3 { 'Fully Charged' }
            4 { 'Low' }
            5 { 'Critical' }
            6 { 'Charging' }
            7 { 'Charging - High' }
            8 { 'Charging - Low' }
            9 { 'Charging - Critical' }
            10 { 'Undefined' }
            11 { 'Partially Charged' }
            default { "Status $($battery.BatteryStatus)" }
        }
        $txtRepairLog.AppendText("Status:          $statusText`r`n")
        $txtRepairLog.AppendText("Charge:          $($battery.EstimatedChargeRemaining)%`r`n")

        if ($battery.EstimatedRunTime -and $battery.EstimatedRunTime -lt 71582788) {
            $hours = [math]::Floor($battery.EstimatedRunTime / 60)
            $mins = $battery.EstimatedRunTime % 60
            $txtRepairLog.AppendText("Est. Runtime:    ${hours}h ${mins}m`r`n")
        }

        $txtRepairLog.AppendText("`r`nGenerating detailed battery report...`r`n")
        [System.Windows.Forms.Application]::DoEvents()

        $reportPath = "$env:TEMP\battery-report.html"
        $null = powercfg /batteryreport /output $reportPath 2>&1

        if (Test-Path $reportPath) {
            $reportContent = Get-Content $reportPath -Raw

            $designMatch = [regex]::Match($reportContent, 'DESIGN CAPACITY.*?(\d[\d,]+)\s*mWh', [System.Text.RegularExpressions.RegexOptions]::Singleline)
            $fullMatch = [regex]::Match($reportContent, 'FULL CHARGE CAPACITY.*?(\d[\d,]+)\s*mWh', [System.Text.RegularExpressions.RegexOptions]::Singleline)
            $cycleMatch = [regex]::Match($reportContent, 'CYCLE COUNT.*?(\d+)', [System.Text.RegularExpressions.RegexOptions]::Singleline)

            $txtRepairLog.AppendText("`r`nBATTERY HEALTH DETAILS`r`n")
            $txtRepairLog.AppendText("---------------------`r`n")

            if ($designMatch.Success -and $fullMatch.Success) {
                $designCap = [int]($designMatch.Groups[1].Value -replace ',', '')
                $fullCap = [int]($fullMatch.Groups[1].Value -replace ',', '')
                $healthPct = [math]::Round(($fullCap / $designCap) * 100, 1)
                $wearPct = [math]::Round(100 - $healthPct, 1)

                $txtRepairLog.AppendText("Design Capacity:      $designCap mWh ($([math]::Round($designCap/1000, 1)) Wh)`r`n")
                $txtRepairLog.AppendText("Full Charge Capacity: $fullCap mWh ($([math]::Round($fullCap/1000, 1)) Wh)`r`n")
                $txtRepairLog.AppendText("Battery Health:       $healthPct%`r`n")
                $txtRepairLog.AppendText("Battery Wear:         $wearPct%`r`n")

                if ($healthPct -ge 80) {
                    $txtRepairLog.AppendText("Assessment:           GOOD - Battery is healthy`r`n")
                } elseif ($healthPct -ge 50) {
                    $txtRepairLog.AppendText("Assessment:           FAIR - Consider replacement soon`r`n")
                } else {
                    $txtRepairLog.AppendText("Assessment:           POOR - Replacement recommended`r`n")
                }
            }

            if ($cycleMatch.Success) {
                $txtRepairLog.AppendText("Cycle Count:          $($cycleMatch.Groups[1].Value)`r`n")
            }

            $txtRepairLog.AppendText("`r`nFull report saved to: $reportPath`r`n")

            $openResult = [System.Windows.Forms.MessageBox]::Show(
                "Battery report generated. Open in browser?",
                'Battery Report',
                'YesNo',
                'Question'
            )
            if ($openResult -eq 'Yes') {
                Start-Process $reportPath
            }
        } else {
            $txtRepairLog.AppendText("Could not generate battery report.`r`n")
        }

        $txtRepairLog.AppendText("`r`n--- Battery Health Report Complete ---`r`n")
        $lblRepairStatus.Text = 'Battery health check complete'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
    } catch {
        if ($_.Exception.Message -match 'No instances') {
            $txtRepairLog.AppendText("No battery detected. This appears to be a desktop computer.`r`n")
            $lblRepairStatus.Text = 'No battery detected'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::DarkOrange
        } else {
            $txtRepairLog.AppendText("Error: $_`r`n")
            $lblRepairStatus.Text = 'Error checking battery'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
        }
    }
    $txtRepairLog.ScrollToCaret()
})

$btnActivateWin.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show(
        "This will run the Windows activation script from get.activated.win.`n`nDo you want to continue?",
        'Activate Windows',
        'YesNo',
        'Question'
    )
    if ($result -ne 'Yes') { return }

    $txtRepairLog.AppendText("`r`n[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] Starting Windows Activation...`r`n")
    $txtRepairLog.AppendText("Attempting primary method...`r`n")
    $txtRepairLog.ScrollToCaret()
    $lblRepairStatus.Text = 'Activating Windows...'
    $lblRepairStatus.ForeColor = [System.Drawing.Color]::Blue
    [System.Windows.Forms.Application]::DoEvents()

    try {
        # Try primary method
        $output = powershell -Command "irm https://get.activated.win | iex" 2>&1
        if ($LASTEXITCODE -ne 0 -or $output -match 'error|failed|exception') {
            throw "Primary method failed"
        }
        $txtRepairLog.AppendText("$output`r`n")
        $txtRepairLog.AppendText("`r`n--- Activation Complete ---`r`n")
        $lblRepairStatus.Text = 'Activation Complete'
        $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
    } catch {
        $txtRepairLog.AppendText("Primary method failed. Trying fallback with DoH...`r`n")
        $txtRepairLog.ScrollToCaret()
        [System.Windows.Forms.Application]::DoEvents()

        try {
            # Fallback method with DoH
            $output = powershell -Command "iex (curl.exe -s --doh-url https://1.1.1.1/dns-query https://get.activated.win | Out-String)" 2>&1
            $txtRepairLog.AppendText("$output`r`n")
            $txtRepairLog.AppendText("`r`n--- Activation Complete ---`r`n")
            $lblRepairStatus.Text = 'Activation Complete'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::Green
        } catch {
            $txtRepairLog.AppendText("Error: Both methods failed. $_`r`n")
            $lblRepairStatus.Text = 'Activation Failed'
            $lblRepairStatus.ForeColor = [System.Drawing.Color]::Red
        }
    }
    $txtRepairLog.ScrollToCaret()
})

$tabRepair.Controls.AddRange(@($grpRepairTools, $grpRepairLog))

Update-Splash 'Loading User Management...' 70

# ============== TAB 7: USER MANAGEMENT ==============
$tabUserManagement = New-Object System.Windows.Forms.TabPage
$tabUserManagement.Text = 'Users'

$grpUsers = New-Object System.Windows.Forms.GroupBox
$grpUsers.Text = 'Local Users'
$grpUsers.Location = New-Object System.Drawing.Point(10, 10)
$grpUsers.Size = New-Object System.Drawing.Size(750, 620)

$dgvUsers = New-Object System.Windows.Forms.DataGridView
$dgvUsers.Location = New-Object System.Drawing.Point(10, 20)
$dgvUsers.Size = New-Object System.Drawing.Size(730, 510)
$dgvUsers.AllowUserToAddRows = $false
$dgvUsers.ReadOnly = $true
$dgvUsers.SelectionMode = 'FullRowSelect'
$dgvUsers.AutoSizeColumnsMode = 'Fill'
$dgvUsers.RowHeadersVisible = $false
$null = $dgvUsers.Columns.Add('Username', 'Username')
$null = $dgvUsers.Columns.Add('FullName', 'Full Name')
$null = $dgvUsers.Columns.Add('Enabled', 'Enabled')
$null = $dgvUsers.Columns.Add('LastLogon', 'Last Logon')
$null = $dgvUsers.Columns.Add('Description', 'Description')
$dgvUsers.Columns['Username'].Width = 120
$dgvUsers.Columns['FullName'].Width = 150
$dgvUsers.Columns['Enabled'].Width = 70
$dgvUsers.Columns['LastLogon'].Width = 140
$grpUsers.Controls.Add($dgvUsers)

$script:RefreshUsers = {
    $dgvUsers.Rows.Clear()
    try {
        $users = Get-LocalUser | Select-Object Name, FullName, Enabled, LastLogon, Description
        foreach ($user in $users) {
            # Get-LocalUser LastLogon is often null - use net user for accurate data
            $lastLogon = 'Never'
            if ($user.LastLogon) {
                $lastLogon = $user.LastLogon.ToString('yyyy-MM-dd HH:mm')
            } else {
                try {
                    $netUserOutput = net user $user.Name 2>&1 | Out-String
                    if ($netUserOutput -match 'Last logon\s+(.+)') {
                        $logonStr = $matches[1].Trim()
                        if ($logonStr -ne 'Never') {
                            $parsedDate = [DateTime]::MinValue
                            if ([DateTime]::TryParse($logonStr, [ref]$parsedDate)) {
                                $lastLogon = $parsedDate.ToString('yyyy-MM-dd HH:mm')
                            } else {
                                $lastLogon = $logonStr
                            }
                        }
                    }
                } catch { }
            }
            $rowIndex = $dgvUsers.Rows.Add($user.Name, $user.FullName, $user.Enabled, $lastLogon, $user.Description)
            if ($user.Enabled) {
                $dgvUsers.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(200, 255, 200)
            } else {
                $dgvUsers.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 220, 220)
            }
        }
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error loading users: $_", 'Error', 'OK', 'Error')
    }
}

$btnRefreshUsers = New-Object System.Windows.Forms.Button
$btnRefreshUsers.Text = 'Refresh'
$btnRefreshUsers.Location = New-Object System.Drawing.Point(10, 545)
$btnRefreshUsers.Size = New-Object System.Drawing.Size(100, 35)
$btnRefreshUsers.Add_Click({ & $script:RefreshUsers })
$grpUsers.Controls.Add($btnRefreshUsers)

$btnEnableUser = New-Object System.Windows.Forms.Button
$btnEnableUser.Text = 'Enable User'
$btnEnableUser.Location = New-Object System.Drawing.Point(120, 545)
$btnEnableUser.Size = New-Object System.Drawing.Size(100, 35)
$btnEnableUser.BackColor = [System.Drawing.Color]::LightGreen
$btnEnableUser.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value
    try {
        Enable-LocalUser -Name $userName -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("User '$userName' enabled.", 'Success', 'OK', 'Information')
        & $script:RefreshUsers
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
    }
})
$grpUsers.Controls.Add($btnEnableUser)

$btnDisableUser = New-Object System.Windows.Forms.Button
$btnDisableUser.Text = 'Disable User'
$btnDisableUser.Location = New-Object System.Drawing.Point(230, 545)
$btnDisableUser.Size = New-Object System.Drawing.Size(100, 35)
$btnDisableUser.BackColor = [System.Drawing.Color]::LightCoral
$btnDisableUser.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value
    if ([System.Windows.Forms.MessageBox]::Show("Disable user '$userName'?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Disable-LocalUser -Name $userName -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("User '$userName' disabled.", 'Success', 'OK', 'Information')
            & $script:RefreshUsers
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }
})
$grpUsers.Controls.Add($btnDisableUser)

$btnResetPassword = New-Object System.Windows.Forms.Button
$btnResetPassword.Text = 'Reset Password'
$btnResetPassword.Location = New-Object System.Drawing.Point(340, 545)
$btnResetPassword.Size = New-Object System.Drawing.Size(110, 35)
$btnResetPassword.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value

    $pwForm = New-Object System.Windows.Forms.Form
    $pwForm.Text = "Reset Password - $userName"
    $pwForm.Size = New-Object System.Drawing.Size(350, 200)
    $pwForm.StartPosition = 'CenterParent'
    $pwForm.FormBorderStyle = 'FixedDialog'

    $lblPw = New-Object System.Windows.Forms.Label
    $lblPw.Text = 'New Password:'
    $lblPw.Location = New-Object System.Drawing.Point(20, 20)
    $pwForm.Controls.Add($lblPw)

    $txtPw = New-Object System.Windows.Forms.TextBox
    $txtPw.Location = New-Object System.Drawing.Point(20, 45)
    $txtPw.Size = New-Object System.Drawing.Size(290, 20)
    $txtPw.UseSystemPasswordChar = $true
    $pwForm.Controls.Add($txtPw)

    $lblConfirm = New-Object System.Windows.Forms.Label
    $lblConfirm.Text = 'Confirm Password:'
    $lblConfirm.Location = New-Object System.Drawing.Point(20, 75)
    $pwForm.Controls.Add($lblConfirm)

    $txtConfirm = New-Object System.Windows.Forms.TextBox
    $txtConfirm.Location = New-Object System.Drawing.Point(20, 100)
    $txtConfirm.Size = New-Object System.Drawing.Size(290, 20)
    $txtConfirm.UseSystemPasswordChar = $true
    $pwForm.Controls.Add($txtConfirm)

    $btnSetPw = New-Object System.Windows.Forms.Button
    $btnSetPw.Text = 'Set Password'
    $btnSetPw.Location = New-Object System.Drawing.Point(80, 130)
    $btnSetPw.Size = New-Object System.Drawing.Size(100, 30)
    $btnSetPw.Add_Click({
        if ($txtPw.Text -ne $txtConfirm.Text) {
            [System.Windows.Forms.MessageBox]::Show('Passwords do not match.', 'Error', 'OK', 'Warning')
            return
        }
        if ([string]::IsNullOrWhiteSpace($txtPw.Text)) {
            [System.Windows.Forms.MessageBox]::Show('Password cannot be empty.', 'Error', 'OK', 'Warning')
            return
        }
        try {
            $securePass = ConvertTo-SecureString $txtPw.Text -AsPlainText -Force
            Set-LocalUser -Name $userName -Password $securePass -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Password reset for '$userName'.", 'Success', 'OK', 'Information')
            $pwForm.Close()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $pwForm.Controls.Add($btnSetPw)

    $btnCancelPw = New-Object System.Windows.Forms.Button
    $btnCancelPw.Text = 'Cancel'
    $btnCancelPw.Location = New-Object System.Drawing.Point(190, 130)
    $btnCancelPw.Size = New-Object System.Drawing.Size(80, 30)
    $btnCancelPw.DialogResult = 'Cancel'
    $pwForm.Controls.Add($btnCancelPw)

    $pwForm.ShowDialog()
})
$grpUsers.Controls.Add($btnResetPassword)

$btnAddUser = New-Object System.Windows.Forms.Button
$btnAddUser.Text = 'Add User'
$btnAddUser.Location = New-Object System.Drawing.Point(460, 545)
$btnAddUser.Size = New-Object System.Drawing.Size(100, 35)
$btnAddUser.BackColor = [System.Drawing.Color]::LightBlue
$btnAddUser.Add_Click({
    $addUserForm = New-Object System.Windows.Forms.Form
    $addUserForm.Text = 'Add New User'
    $addUserForm.Size = New-Object System.Drawing.Size(400, 300)
    $addUserForm.StartPosition = 'CenterParent'
    $addUserForm.FormBorderStyle = 'FixedDialog'

    $lblUserName = New-Object System.Windows.Forms.Label
    $lblUserName.Text = 'Username:'
    $lblUserName.Location = New-Object System.Drawing.Point(20, 20)
    $addUserForm.Controls.Add($lblUserName)

    $txtUserName = New-Object System.Windows.Forms.TextBox
    $txtUserName.Location = New-Object System.Drawing.Point(120, 18)
    $txtUserName.Size = New-Object System.Drawing.Size(240, 20)
    $addUserForm.Controls.Add($txtUserName)

    $lblFullName = New-Object System.Windows.Forms.Label
    $lblFullName.Text = 'Full Name:'
    $lblFullName.Location = New-Object System.Drawing.Point(20, 55)
    $addUserForm.Controls.Add($lblFullName)

    $txtFullName = New-Object System.Windows.Forms.TextBox
    $txtFullName.Location = New-Object System.Drawing.Point(120, 53)
    $txtFullName.Size = New-Object System.Drawing.Size(240, 20)
    $addUserForm.Controls.Add($txtFullName)

    $lblNewPw = New-Object System.Windows.Forms.Label
    $lblNewPw.Text = 'Password:'
    $lblNewPw.Location = New-Object System.Drawing.Point(20, 90)
    $addUserForm.Controls.Add($lblNewPw)

    $txtNewPw = New-Object System.Windows.Forms.TextBox
    $txtNewPw.Location = New-Object System.Drawing.Point(120, 88)
    $txtNewPw.Size = New-Object System.Drawing.Size(240, 20)
    $txtNewPw.UseSystemPasswordChar = $true
    $addUserForm.Controls.Add($txtNewPw)

    $lblDesc = New-Object System.Windows.Forms.Label
    $lblDesc.Text = 'Description:'
    $lblDesc.Location = New-Object System.Drawing.Point(20, 125)
    $addUserForm.Controls.Add($lblDesc)

    $txtNewDesc = New-Object System.Windows.Forms.TextBox
    $txtNewDesc.Location = New-Object System.Drawing.Point(120, 123)
    $txtNewDesc.Size = New-Object System.Drawing.Size(240, 20)
    $addUserForm.Controls.Add($txtNewDesc)

    $chkAdmin = New-Object System.Windows.Forms.CheckBox
    $chkAdmin.Text = 'Add to Administrators group'
    $chkAdmin.Location = New-Object System.Drawing.Point(120, 155)
    $chkAdmin.Size = New-Object System.Drawing.Size(200, 25)
    $addUserForm.Controls.Add($chkAdmin)

    $btnCreateUser = New-Object System.Windows.Forms.Button
    $btnCreateUser.Text = 'Create User'
    $btnCreateUser.Location = New-Object System.Drawing.Point(100, 200)
    $btnCreateUser.Size = New-Object System.Drawing.Size(100, 35)
    $btnCreateUser.BackColor = [System.Drawing.Color]::LightGreen
    $btnCreateUser.Add_Click({
        if ([string]::IsNullOrWhiteSpace($txtUserName.Text)) {
            [System.Windows.Forms.MessageBox]::Show('Username is required.', 'Error', 'OK', 'Warning')
            return
        }
        try {
            $securePass = ConvertTo-SecureString $txtNewPw.Text -AsPlainText -Force
            $params = @{
                Name = $txtUserName.Text
                Password = $securePass
                FullName = $txtFullName.Text
                Description = $txtNewDesc.Text
                PasswordNeverExpires = $true
            }
            New-LocalUser @params -ErrorAction Stop
            if ($chkAdmin.Checked) {
                Add-LocalGroupMember -Group 'Administrators' -Member $txtUserName.Text -ErrorAction SilentlyContinue
            }
            [System.Windows.Forms.MessageBox]::Show("User '$($txtUserName.Text)' created.", 'Success', 'OK', 'Information')
            $addUserForm.Close()
            & $script:RefreshUsers
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $addUserForm.Controls.Add($btnCreateUser)

    $btnCancelAdd = New-Object System.Windows.Forms.Button
    $btnCancelAdd.Text = 'Cancel'
    $btnCancelAdd.Location = New-Object System.Drawing.Point(210, 200)
    $btnCancelAdd.Size = New-Object System.Drawing.Size(80, 35)
    $btnCancelAdd.DialogResult = 'Cancel'
    $addUserForm.Controls.Add($btnCancelAdd)

    $addUserForm.ShowDialog()
})
$grpUsers.Controls.Add($btnAddUser)

$btnRemoveUser = New-Object System.Windows.Forms.Button
$btnRemoveUser.Text = 'Remove User'
$btnRemoveUser.Location = New-Object System.Drawing.Point(570, 545)
$btnRemoveUser.Size = New-Object System.Drawing.Size(100, 35)
$btnRemoveUser.BackColor = [System.Drawing.Color]::LightCoral
$btnRemoveUser.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value
    if ($userName -eq $env:USERNAME) {
        [System.Windows.Forms.MessageBox]::Show('Cannot remove the currently logged in user.', 'Error', 'OK', 'Error')
        return
    }
    if ([System.Windows.Forms.MessageBox]::Show("Remove user '$userName'?`n`nThis action cannot be undone!", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Remove-LocalUser -Name $userName -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("User '$userName' removed.", 'Success', 'OK', 'Information')
            & $script:RefreshUsers
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }
})
$grpUsers.Controls.Add($btnRemoveUser)

# Group Membership Section
$grpMembership = New-Object System.Windows.Forms.GroupBox
$grpMembership.Text = 'Group Membership (Select a user)'
$grpMembership.Location = New-Object System.Drawing.Point(770, 10)
$grpMembership.Size = New-Object System.Drawing.Size(370, 620)

$lstGroups = New-Object System.Windows.Forms.ListBox
$lstGroups.Location = New-Object System.Drawing.Point(10, 25)
$lstGroups.Size = New-Object System.Drawing.Size(350, 490)
$grpMembership.Controls.Add($lstGroups)

$script:RefreshUserGroups = {
    $lstGroups.Items.Clear()
    if ($dgvUsers.SelectedRows.Count -gt 0) {
        $userName = $dgvUsers.SelectedRows[0].Cells[0].Value
        try {
            $groups = Get-LocalGroup | ForEach-Object {
                $members = Get-LocalGroupMember -Group $_.Name -ErrorAction SilentlyContinue
                if ($members.Name -contains "$env:COMPUTERNAME\$userName") { $_.Name }
            }
            foreach ($g in $groups) { if ($g) { $null = $lstGroups.Items.Add($g) } }
        } catch { }
    }
}

$dgvUsers.Add_SelectionChanged({ & $script:RefreshUserGroups })

$btnAddToGroup = New-Object System.Windows.Forms.Button
$btnAddToGroup.Text = 'Add to Group'
$btnAddToGroup.Location = New-Object System.Drawing.Point(10, 530)
$btnAddToGroup.Size = New-Object System.Drawing.Size(170, 35)
$btnAddToGroup.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value

    $groupForm = New-Object System.Windows.Forms.Form
    $groupForm.Text = 'Add to Group'
    $groupForm.Size = New-Object System.Drawing.Size(300, 150)
    $groupForm.StartPosition = 'CenterParent'
    $groupForm.FormBorderStyle = 'FixedDialog'

    $cmbGroups = New-Object System.Windows.Forms.ComboBox
    $cmbGroups.Location = New-Object System.Drawing.Point(20, 20)
    $cmbGroups.Size = New-Object System.Drawing.Size(240, 25)
    $cmbGroups.DropDownStyle = 'DropDownList'
    Get-LocalGroup | ForEach-Object { $null = $cmbGroups.Items.Add($_.Name) }
    $cmbGroups.SelectedIndex = 0
    $groupForm.Controls.Add($cmbGroups)

    $btnAddG = New-Object System.Windows.Forms.Button
    $btnAddG.Text = 'Add'
    $btnAddG.Location = New-Object System.Drawing.Point(60, 60)
    $btnAddG.Size = New-Object System.Drawing.Size(80, 30)
    $btnAddG.Add_Click({
        try {
            Add-LocalGroupMember -Group $cmbGroups.SelectedItem -Member $userName -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Added '$userName' to '$($cmbGroups.SelectedItem)'.", 'Success', 'OK', 'Information')
            $groupForm.Close()
            & $script:RefreshUserGroups
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $groupForm.Controls.Add($btnAddG)

    $btnCancelG = New-Object System.Windows.Forms.Button
    $btnCancelG.Text = 'Cancel'
    $btnCancelG.Location = New-Object System.Drawing.Point(150, 60)
    $btnCancelG.Size = New-Object System.Drawing.Size(80, 30)
    $btnCancelG.DialogResult = 'Cancel'
    $groupForm.Controls.Add($btnCancelG)

    $groupForm.ShowDialog()
})
$grpMembership.Controls.Add($btnAddToGroup)

$btnRemoveFromGroup = New-Object System.Windows.Forms.Button
$btnRemoveFromGroup.Text = 'Remove from Group'
$btnRemoveFromGroup.Location = New-Object System.Drawing.Point(190, 530)
$btnRemoveFromGroup.Size = New-Object System.Drawing.Size(170, 35)
$btnRemoveFromGroup.Add_Click({
    if ($dgvUsers.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a user.', 'Required', 'OK', 'Warning')
        return
    }
    if ($lstGroups.SelectedItem -eq $null) {
        [System.Windows.Forms.MessageBox]::Show('Please select a group from the list.', 'Required', 'OK', 'Warning')
        return
    }
    $userName = $dgvUsers.SelectedRows[0].Cells[0].Value
    $groupName = $lstGroups.SelectedItem
    if ([System.Windows.Forms.MessageBox]::Show("Remove '$userName' from '$groupName'?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        try {
            Remove-LocalGroupMember -Group $groupName -Member $userName -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Removed '$userName' from '$groupName'.", 'Success', 'OK', 'Information')
            & $script:RefreshUserGroups
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }
})
$grpMembership.Controls.Add($btnRemoveFromGroup)

$btnAutoLogon = New-Object System.Windows.Forms.Button
$btnAutoLogon.Text = 'Auto Logon'
$btnAutoLogon.Location = New-Object System.Drawing.Point(10, 360)
$btnAutoLogon.Size = New-Object System.Drawing.Size(170, 30)
$btnAutoLogon.BackColor = [System.Drawing.Color]::LightBlue
$btnAutoLogon.Add_Click({
    # Create Auto Logon dialog
    $autoLogonForm = New-Object System.Windows.Forms.Form
    $autoLogonForm.Text = 'Configure Auto Logon'
    $autoLogonForm.Size = New-Object System.Drawing.Size(400, 300)
    $autoLogonForm.StartPosition = 'CenterParent'
    $autoLogonForm.FormBorderStyle = 'FixedDialog'
    $autoLogonForm.MaximizeBox = $false
    $autoLogonForm.MinimizeBox = $false

    $regPath = 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon'

    # Get current settings
    $currentUser = (Get-ItemProperty -Path $regPath -Name 'DefaultUserName' -ErrorAction SilentlyContinue).DefaultUserName
    $currentDomain = (Get-ItemProperty -Path $regPath -Name 'DefaultDomainName' -ErrorAction SilentlyContinue).DefaultDomainName
    $autoLogonEnabled = (Get-ItemProperty -Path $regPath -Name 'AutoAdminLogon' -ErrorAction SilentlyContinue).AutoAdminLogon -eq '1'

    # Status label
    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = if ($autoLogonEnabled) { "Auto Logon: ENABLED for $currentDomain\$currentUser" } else { 'Auto Logon: DISABLED' }
    $lblStatus.Location = New-Object System.Drawing.Point(20, 15)
    $lblStatus.Size = New-Object System.Drawing.Size(350, 20)
    $lblStatus.ForeColor = if ($autoLogonEnabled) { [System.Drawing.Color]::Green } else { [System.Drawing.Color]::Red }
    $lblStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)

    # Domain/Computer
    $lblDomain = New-Object System.Windows.Forms.Label
    $lblDomain.Text = 'Domain/Computer:'
    $lblDomain.Location = New-Object System.Drawing.Point(20, 50)
    $lblDomain.Size = New-Object System.Drawing.Size(120, 20)

    $txtDomain = New-Object System.Windows.Forms.TextBox
    $txtDomain.Location = New-Object System.Drawing.Point(145, 48)
    $txtDomain.Size = New-Object System.Drawing.Size(200, 23)
    $txtDomain.Text = if ($currentDomain) { $currentDomain } else { $env:COMPUTERNAME }

    # Username
    $lblUsername = New-Object System.Windows.Forms.Label
    $lblUsername.Text = 'Username:'
    $lblUsername.Location = New-Object System.Drawing.Point(20, 85)
    $lblUsername.Size = New-Object System.Drawing.Size(120, 20)

    $txtUsername = New-Object System.Windows.Forms.TextBox
    $txtUsername.Location = New-Object System.Drawing.Point(145, 83)
    $txtUsername.Size = New-Object System.Drawing.Size(200, 23)
    $txtUsername.Text = $currentUser

    # Pre-fill with selected user if any
    if ($dgvUsers.SelectedRows.Count -gt 0) {
        $txtUsername.Text = $dgvUsers.SelectedRows[0].Cells[0].Value
    }

    # Password
    $lblPassword = New-Object System.Windows.Forms.Label
    $lblPassword.Text = 'Password:'
    $lblPassword.Location = New-Object System.Drawing.Point(20, 120)
    $lblPassword.Size = New-Object System.Drawing.Size(120, 20)

    $txtPassword = New-Object System.Windows.Forms.TextBox
    $txtPassword.Location = New-Object System.Drawing.Point(145, 118)
    $txtPassword.Size = New-Object System.Drawing.Size(200, 23)
    $txtPassword.UseSystemPasswordChar = $true

    # Enable button
    $btnEnable = New-Object System.Windows.Forms.Button
    $btnEnable.Text = 'Enable Auto Logon'
    $btnEnable.Location = New-Object System.Drawing.Point(20, 165)
    $btnEnable.Size = New-Object System.Drawing.Size(160, 35)
    $btnEnable.BackColor = [System.Drawing.Color]::LightGreen
    $btnEnable.Add_Click({
        if ([string]::IsNullOrWhiteSpace($txtUsername.Text)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter a username.', 'Required', 'OK', 'Warning')
            return
        }
        if ([string]::IsNullOrWhiteSpace($txtPassword.Text)) {
            [System.Windows.Forms.MessageBox]::Show('Please enter the password.', 'Required', 'OK', 'Warning')
            return
        }

        try {
            Set-ItemProperty -Path $regPath -Name 'AutoAdminLogon' -Value '1'
            Set-ItemProperty -Path $regPath -Name 'DefaultUserName' -Value $txtUsername.Text
            Set-ItemProperty -Path $regPath -Name 'DefaultDomainName' -Value $txtDomain.Text
            Set-ItemProperty -Path $regPath -Name 'DefaultPassword' -Value $txtPassword.Text

            $lblStatus.Text = "Auto Logon: ENABLED for $($txtDomain.Text)\$($txtUsername.Text)"
            $lblStatus.ForeColor = [System.Drawing.Color]::Green
            [System.Windows.Forms.MessageBox]::Show("Auto Logon enabled for '$($txtUsername.Text)'.`n`nThe system will automatically log in on next restart.", 'Success', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Disable button
    $btnDisable = New-Object System.Windows.Forms.Button
    $btnDisable.Text = 'Disable Auto Logon'
    $btnDisable.Location = New-Object System.Drawing.Point(190, 165)
    $btnDisable.Size = New-Object System.Drawing.Size(160, 35)
    $btnDisable.BackColor = [System.Drawing.Color]::LightCoral
    $btnDisable.Add_Click({
        try {
            Set-ItemProperty -Path $regPath -Name 'AutoAdminLogon' -Value '0'
            Remove-ItemProperty -Path $regPath -Name 'DefaultPassword' -ErrorAction SilentlyContinue

            $lblStatus.Text = 'Auto Logon: DISABLED'
            $lblStatus.ForeColor = [System.Drawing.Color]::Red
            [System.Windows.Forms.MessageBox]::Show('Auto Logon disabled.', 'Success', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    # Close button
    $btnClose = New-Object System.Windows.Forms.Button
    $btnClose.Text = 'Close'
    $btnClose.Location = New-Object System.Drawing.Point(145, 215)
    $btnClose.Size = New-Object System.Drawing.Size(100, 30)
    $btnClose.Add_Click({ $autoLogonForm.Close() })

    $autoLogonForm.Controls.AddRange(@($lblStatus, $lblDomain, $txtDomain, $lblUsername, $txtUsername, $lblPassword, $txtPassword, $btnEnable, $btnDisable, $btnClose))
    $autoLogonForm.ShowDialog()
})
$grpMembership.Controls.Add($btnAutoLogon)

$btnOpenLusrmgr = New-Object System.Windows.Forms.Button
$btnOpenLusrmgr.Text = 'User Manager'
$btnOpenLusrmgr.Location = New-Object System.Drawing.Point(190, 360)
$btnOpenLusrmgr.Size = New-Object System.Drawing.Size(170, 30)
$btnOpenLusrmgr.Add_Click({ Start-Process 'lusrmgr.msc' })
$grpMembership.Controls.Add($btnOpenLusrmgr)

$tabUserManagement.Controls.AddRange(@($grpUsers, $grpMembership))

Update-Splash 'Loading Security...' 76

# ============== TAB 8: SECURITY (Windows Defender) ==============
$tabSecurity = New-Object System.Windows.Forms.TabPage
$tabSecurity.Text = 'Security'

# Windows Defender Status
$grpDefenderStatus = New-Object System.Windows.Forms.GroupBox
$grpDefenderStatus.Text = 'Windows Defender Status'
$grpDefenderStatus.Location = New-Object System.Drawing.Point(10, 10)
$grpDefenderStatus.Size = New-Object System.Drawing.Size(560, 200)

$lblDefenderStatus = New-Object System.Windows.Forms.Label
$lblDefenderStatus.Location = New-Object System.Drawing.Point(15, 25)
$lblDefenderStatus.Size = New-Object System.Drawing.Size(530, 130)
$lblDefenderStatus.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpDefenderStatus.Controls.Add($lblDefenderStatus)

$script:RefreshDefenderStatus = {
    try {
        $status = Get-MpComputerStatus -ErrorAction Stop
        $rtProtection = if ($status.RealTimeProtectionEnabled) { 'ON' } else { 'OFF' }
        $rtColor = if ($status.RealTimeProtectionEnabled) { 'Green' } else { 'Red' }
        $avEnabled = if ($status.AntivirusEnabled) { 'Yes' } else { 'No' }
        $lastScan = if ($status.QuickScanEndTime -and $status.QuickScanEndTime -ne [DateTime]::MinValue) { $status.QuickScanEndTime.ToString('yyyy-MM-dd HH:mm') } else { 'Never' }
        $lastFullScan = if ($status.FullScanEndTime -and $status.FullScanEndTime -ne [DateTime]::MinValue) { $status.FullScanEndTime.ToString('yyyy-MM-dd HH:mm') } else { 'Never' }
        $defVersion = $status.AntivirusSignatureVersion
        $defUpdate = if ($status.AntivirusSignatureLastUpdated) { $status.AntivirusSignatureLastUpdated.ToString('yyyy-MM-dd HH:mm') } else { 'Unknown' }

        $lblDefenderStatus.Text = @"
Real-time Protection: $rtProtection
Antivirus Enabled: $avEnabled
Last Quick Scan: $lastScan
Last Full Scan: $lastFullScan
Definition Version: $defVersion
Definitions Updated: $defUpdate
"@
        if ($status.RealTimeProtectionEnabled) {
            $lblDefenderStatus.ForeColor = [System.Drawing.Color]::DarkGreen
        } else {
            $lblDefenderStatus.ForeColor = [System.Drawing.Color]::DarkRed
        }
    } catch {
        $lblDefenderStatus.Text = "Error loading Defender status:`n$_"
        $lblDefenderStatus.ForeColor = [System.Drawing.Color]::DarkRed
    }
}

$btnRefreshDefender = New-Object System.Windows.Forms.Button
$btnRefreshDefender.Text = 'Refresh Status'
$btnRefreshDefender.Location = New-Object System.Drawing.Point(15, 160)
$btnRefreshDefender.Size = New-Object System.Drawing.Size(120, 30)
$btnRefreshDefender.Add_Click({ & $script:RefreshDefenderStatus })
$grpDefenderStatus.Controls.Add($btnRefreshDefender)

# Defender Actions
$grpDefenderActions = New-Object System.Windows.Forms.GroupBox
$grpDefenderActions.Text = 'Defender Actions'
$grpDefenderActions.Location = New-Object System.Drawing.Point(580, 10)
$grpDefenderActions.Size = New-Object System.Drawing.Size(560, 200)

$btnQuickScan = New-Object System.Windows.Forms.Button
$btnQuickScan.Text = 'Quick Scan'
$btnQuickScan.Location = New-Object System.Drawing.Point(15, 30)
$btnQuickScan.Size = New-Object System.Drawing.Size(160, 40)
$btnQuickScan.BackColor = [System.Drawing.Color]::LightGreen
$grpDefenderActions.Controls.Add($btnQuickScan)

$btnFullScan = New-Object System.Windows.Forms.Button
$btnFullScan.Text = 'Full Scan'
$btnFullScan.Location = New-Object System.Drawing.Point(190, 30)
$btnFullScan.Size = New-Object System.Drawing.Size(160, 40)
$btnFullScan.BackColor = [System.Drawing.Color]::LightYellow
$grpDefenderActions.Controls.Add($btnFullScan)

$btnUpdateDefs = New-Object System.Windows.Forms.Button
$btnUpdateDefs.Text = 'Update Definitions'
$btnUpdateDefs.Location = New-Object System.Drawing.Point(365, 30)
$btnUpdateDefs.Size = New-Object System.Drawing.Size(160, 40)
$btnUpdateDefs.BackColor = [System.Drawing.Color]::LightBlue
$grpDefenderActions.Controls.Add($btnUpdateDefs)

$btnOpenSecurity = New-Object System.Windows.Forms.Button
$btnOpenSecurity.Text = 'Open Windows Security'
$btnOpenSecurity.Location = New-Object System.Drawing.Point(15, 85)
$btnOpenSecurity.Size = New-Object System.Drawing.Size(200, 35)
$btnOpenSecurity.Add_Click({ Start-Process 'windowsdefender:' })
$grpDefenderActions.Controls.Add($btnOpenSecurity)

$btnEnableFirewall = New-Object System.Windows.Forms.Button
$btnEnableFirewall.Text = 'Enable Firewall'
$btnEnableFirewall.Location = New-Object System.Drawing.Point(225, 85)
$btnEnableFirewall.Size = New-Object System.Drawing.Size(150, 35)
$btnEnableFirewall.BackColor = [System.Drawing.Color]::LightGreen
$btnEnableFirewall.Add_Click({
    try {
        Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Windows Firewall has been enabled for all profiles (Domain, Public, Private).", 'Firewall Enabled', 'OK', 'Information')
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Firewall enabled for all profiles.`r`n")
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error enabling firewall: $_", 'Error', 'OK', 'Error')
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error enabling firewall: $_`r`n")
    }
})
$grpDefenderActions.Controls.Add($btnEnableFirewall)

$btnDisableFirewall = New-Object System.Windows.Forms.Button
$btnDisableFirewall.Text = 'Disable Firewall'
$btnDisableFirewall.Location = New-Object System.Drawing.Point(385, 85)
$btnDisableFirewall.Size = New-Object System.Drawing.Size(150, 35)
$btnDisableFirewall.BackColor = [System.Drawing.Color]::FromArgb(255, 180, 180)
$btnDisableFirewall.Add_Click({
    $result = [System.Windows.Forms.MessageBox]::Show("Are you sure you want to disable Windows Firewall?`n`nThis will reduce your system's security.", 'Warning', 'YesNo', 'Warning')
    if ($result -eq 'Yes') {
        try {
            Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled False -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Windows Firewall has been disabled for all profiles.", 'Firewall Disabled', 'OK', 'Warning')
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Firewall disabled for all profiles.`r`n")
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error disabling firewall: $_", 'Error', 'OK', 'Error')
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error disabling firewall: $_`r`n")
        }
    }
})
$grpDefenderActions.Controls.Add($btnDisableFirewall)

$lblScanProgress = New-Object System.Windows.Forms.Label
$lblScanProgress.Text = ''
$lblScanProgress.Location = New-Object System.Drawing.Point(15, 130)
$lblScanProgress.Size = New-Object System.Drawing.Size(530, 60)
$lblScanProgress.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
$grpDefenderActions.Controls.Add($lblScanProgress)

# Threat History
$grpThreats = New-Object System.Windows.Forms.GroupBox
$grpThreats.Text = 'Threat History'
$grpThreats.Location = New-Object System.Drawing.Point(10, 220)
$grpThreats.Size = New-Object System.Drawing.Size(1130, 200)

$dgvThreats = New-Object System.Windows.Forms.DataGridView
$dgvThreats.Location = New-Object System.Drawing.Point(10, 20)
$dgvThreats.Size = New-Object System.Drawing.Size(1110, 140)
$dgvThreats.AllowUserToAddRows = $false
$dgvThreats.ReadOnly = $true
$dgvThreats.AutoSizeColumnsMode = 'Fill'
$dgvThreats.RowHeadersVisible = $false
$null = $dgvThreats.Columns.Add('ThreatID', 'Threat ID')
$null = $dgvThreats.Columns.Add('ThreatName', 'Threat Name')
$null = $dgvThreats.Columns.Add('DetectionTime', 'Detection Time')
$null = $dgvThreats.Columns.Add('Resource', 'Affected Resource')
$grpThreats.Controls.Add($dgvThreats)

$script:RefreshThreats = {
    $dgvThreats.Rows.Clear()
    try {
        $threats = Get-MpThreatDetection -ErrorAction SilentlyContinue | Select-Object -First 50
        foreach ($threat in $threats) {
            $detTime = if ($threat.InitialDetectionTime) { $threat.InitialDetectionTime.ToString('yyyy-MM-dd HH:mm') } else { 'Unknown' }
            $resource = ($threat.Resources | Select-Object -First 1)
            $null = $dgvThreats.Rows.Add($threat.ThreatID, '', $detTime, $resource)
        }
        if ($dgvThreats.Rows.Count -eq 0) {
            $null = $dgvThreats.Rows.Add('', 'No threats detected', '', '')
            $dgvThreats.Rows[0].DefaultCellStyle.ForeColor = [System.Drawing.Color]::Green
        }
    } catch { }
}

$btnRefreshThreats = New-Object System.Windows.Forms.Button
$btnRefreshThreats.Text = 'Refresh Threats'
$btnRefreshThreats.Location = New-Object System.Drawing.Point(10, 165)
$btnRefreshThreats.Size = New-Object System.Drawing.Size(120, 28)
$btnRefreshThreats.Add_Click({ & $script:RefreshThreats })
$grpThreats.Controls.Add($btnRefreshThreats)

# Scan Log
$grpScanLog = New-Object System.Windows.Forms.GroupBox
$grpScanLog.Text = 'Scan Log'
$grpScanLog.Location = New-Object System.Drawing.Point(10, 430)
$grpScanLog.Size = New-Object System.Drawing.Size(1130, 270)

$txtScanLog = New-Object System.Windows.Forms.TextBox
$txtScanLog.Location = New-Object System.Drawing.Point(10, 20)
$txtScanLog.Size = New-Object System.Drawing.Size(1110, 200)
$txtScanLog.Multiline = $true
$txtScanLog.ScrollBars = 'Both'
$txtScanLog.Font = New-Object System.Drawing.Font('Consolas', 9)
$txtScanLog.ReadOnly = $true
$txtScanLog.WordWrap = $false
$grpScanLog.Controls.Add($txtScanLog)

$btnClearScanLog = New-Object System.Windows.Forms.Button
$btnClearScanLog.Text = 'Clear Log'
$btnClearScanLog.Location = New-Object System.Drawing.Point(10, 230)
$btnClearScanLog.Size = New-Object System.Drawing.Size(100, 28)
$btnClearScanLog.Add_Click({ $txtScanLog.Clear() })
$grpScanLog.Controls.Add($btnClearScanLog)

$btnStopScan = New-Object System.Windows.Forms.Button
$btnStopScan.Text = 'Stop Scan'
$btnStopScan.Location = New-Object System.Drawing.Point(120, 230)
$btnStopScan.Size = New-Object System.Drawing.Size(100, 28)
$btnStopScan.BackColor = [System.Drawing.Color]::FromArgb(255, 180, 180)
$btnStopScan.Add_Click({
    $txtScanLog.AppendText("`r`n[$(Get-Date -Format 'HH:mm:ss')] Stopping Windows Defender scan...`r`n")
    try {
        # Check if scan is running
        $status = Get-MpComputerStatus -ErrorAction SilentlyContinue
        $isScanning = $status.QuickScanInProgress -or $status.FullScanInProgress

        if ($isScanning) {
            # Use Stop-MpScan cmdlet
            Stop-MpScan -ErrorAction Stop
            $script:ScanTimer.Stop()
            $script:ScanStartTime = $null
            $lblScanProgress.Text = 'Scan stopped successfully.'
            $lblScanProgress.ForeColor = [System.Drawing.Color]::Orange
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Scan stopped.`r`n")
        } else {
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] No active scan detected.`r`n")
            $lblScanProgress.Text = 'No active scan to stop.'
            $lblScanProgress.ForeColor = [System.Drawing.Color]::Gray
        }
    } catch {
        $lblScanProgress.Text = "Error stopping scan: $_"
        $lblScanProgress.ForeColor = [System.Drawing.Color]::Red
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error: $_`r`n")
    }
})
$grpScanLog.Controls.Add($btnStopScan)

# Scan progress timer
$script:ScanTimer = New-Object System.Windows.Forms.Timer
$script:ScanTimer.Interval = 3000  # Check every 3 seconds
$script:ScanStartTime = $null
$script:LastScanUpdate = ''

$script:ScanTimer.Add_Tick({
    try {
        $status = Get-MpComputerStatus -ErrorAction SilentlyContinue
        if ($status) {
            $isScanning = $status.QuickScanInProgress -or $status.FullScanInProgress
            $scanType = if ($status.QuickScanInProgress) { 'Quick' } elseif ($status.FullScanInProgress) { 'Full' } else { '' }

            if ($isScanning) {
                $elapsed = if ($script:ScanStartTime) {
                    $ts = (Get-Date) - $script:ScanStartTime
                    "$($ts.Minutes)m $($ts.Seconds)s"
                } else { '...' }

                # Try to get scan progress info
                $scanInfo = "[$scanType Scan] Running... (Elapsed: $elapsed)"

                # Check for any detected threats during scan
                $recentThreats = Get-MpThreatDetection -ErrorAction SilentlyContinue |
                    Where-Object { $_.InitialDetectionTime -gt $script:ScanStartTime } |
                    Measure-Object

                if ($recentThreats.Count -gt 0) {
                    $scanInfo += " | Threats found: $($recentThreats.Count)"
                }

                if ($scanInfo -ne $script:LastScanUpdate) {
                    $lblScanProgress.Text = $scanInfo
                    $lblScanProgress.ForeColor = [System.Drawing.Color]::Blue
                    $script:LastScanUpdate = $scanInfo
                }
            } else {
                # Scan completed
                $script:ScanTimer.Stop()
                $lblScanProgress.Text = 'Scan completed.'
                $lblScanProgress.ForeColor = [System.Drawing.Color]::Green
                $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Scan completed.`r`n")

                # Check for threats found
                if ($script:ScanStartTime) {
                    $threatsFound = Get-MpThreatDetection -ErrorAction SilentlyContinue |
                        Where-Object { $_.InitialDetectionTime -gt $script:ScanStartTime }
                    if ($threatsFound) {
                        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Threats detected: $($threatsFound.Count)`r`n")
                        & $script:RefreshThreats
                    } else {
                        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] No threats found.`r`n")
                    }
                }
                $script:ScanStartTime = $null
            }
        }
    } catch {
        # Silently continue if status check fails
    }
})

# Scan handlers
$btnQuickScan.Add_Click({
    $lblScanProgress.Text = 'Starting Quick Scan...'
    $lblScanProgress.ForeColor = [System.Drawing.Color]::Blue
    $txtScanLog.AppendText("`r`n[$(Get-Date -Format 'HH:mm:ss')] Starting Quick Scan...`r`n")
    $form.Refresh()
    try {
        Start-MpScan -ScanType QuickScan -AsJob | Out-Null
        $script:ScanStartTime = Get-Date
        $script:LastScanUpdate = ''
        $script:ScanTimer.Start()
        $lblScanProgress.Text = 'Quick Scan started. Monitoring progress...'
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Quick Scan started. Monitoring progress...`r`n")
    } catch {
        $lblScanProgress.Text = "Error: $_"
        $lblScanProgress.ForeColor = [System.Drawing.Color]::Red
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error: $_`r`n")
    }
})

$btnFullScan.Add_Click({
    if ([System.Windows.Forms.MessageBox]::Show("Start a Full System Scan?`n`nThis can take several hours to complete.", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
        $lblScanProgress.Text = 'Starting Full Scan...'
        $lblScanProgress.ForeColor = [System.Drawing.Color]::Blue
        $txtScanLog.AppendText("`r`n[$(Get-Date -Format 'HH:mm:ss')] Starting Full Scan...`r`n")
        $form.Refresh()
        try {
            Start-MpScan -ScanType FullScan -AsJob | Out-Null
            $script:ScanStartTime = Get-Date
            $script:LastScanUpdate = ''
            $script:ScanTimer.Start()
            $lblScanProgress.Text = 'Full Scan started. Monitoring progress...'
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Full Scan started. Monitoring progress...`r`n")
        } catch {
            $lblScanProgress.Text = "Error: $_"
            $lblScanProgress.ForeColor = [System.Drawing.Color]::Red
            $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error: $_`r`n")
        }
    }
})

$btnUpdateDefs.Add_Click({
    $lblScanProgress.Text = 'Updating virus definitions...'
    $lblScanProgress.ForeColor = [System.Drawing.Color]::Blue
    $txtScanLog.AppendText("`r`n[$(Get-Date -Format 'HH:mm:ss')] Updating virus definitions...`r`n")
    $form.Refresh()
    try {
        Update-MpSignature -ErrorAction Stop
        $lblScanProgress.Text = 'Definitions updated successfully!'
        $lblScanProgress.ForeColor = [System.Drawing.Color]::Green
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Definitions updated successfully.`r`n")
        & $script:RefreshDefenderStatus
    } catch {
        $lblScanProgress.Text = "Error: $_"
        $lblScanProgress.ForeColor = [System.Drawing.Color]::Red
        $txtScanLog.AppendText("[$(Get-Date -Format 'HH:mm:ss')] Error: $_`r`n")
    }
})

$tabSecurity.Controls.AddRange(@($grpDefenderStatus, $grpDefenderActions, $grpThreats, $grpScanLog))

Update-Splash 'Loading Startup Programs...' 82

# ==================== TAB 9: STARTUP PROGRAMS ====================
$tabStartup = New-Object System.Windows.Forms.TabPage
$tabStartup.Text = 'Startup Programs'

# GroupBox for startup items list
$grpStartupItems = New-Object System.Windows.Forms.GroupBox
$grpStartupItems.Text = 'Startup Items'
$grpStartupItems.Location = New-Object System.Drawing.Point(10, 10)
$grpStartupItems.Size = New-Object System.Drawing.Size(1140, 450)

# DataGridView for startup items
$dgvStartup = New-Object System.Windows.Forms.DataGridView
$dgvStartup.Location = New-Object System.Drawing.Point(10, 20)
$dgvStartup.Size = New-Object System.Drawing.Size(1120, 380)
$dgvStartup.AllowUserToAddRows = $false
$dgvStartup.AllowUserToDeleteRows = $false
$dgvStartup.ReadOnly = $true
$dgvStartup.SelectionMode = 'FullRowSelect'
$dgvStartup.MultiSelect = $false
$dgvStartup.AutoSizeColumnsMode = 'Fill'

$null = $dgvStartup.Columns.Add('Name', 'Name')
$null = $dgvStartup.Columns.Add('Command', 'Command')
$null = $dgvStartup.Columns.Add('Location', 'Location')
$null = $dgvStartup.Columns.Add('Status', 'Status')
$dgvStartup.Columns['Name'].Width = 150
$dgvStartup.Columns['Command'].Width = 500
$dgvStartup.Columns['Location'].Width = 250
$dgvStartup.Columns['Status'].Width = 80

# Function to load startup items
$script:LoadStartupItems = {
    $dgvStartup.Rows.Clear()

    # Registry locations
    $regLocations = @(
        @{Path='HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'; Location='HKCU\Run'},
        @{Path='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run'; Location='HKLM\Run'},
        @{Path='HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'; Location='HKCU\RunOnce'},
        @{Path='HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce'; Location='HKLM\RunOnce'}
    )

    # Build disabled items set using Get-Item to read binary values reliably
    $disabledItems = @{}
    $approvedPaths = @(
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run',
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run',
        'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run32',
        'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run32'
    )
    foreach ($ap in $approvedPaths) {
        try {
            if (Test-Path $ap) {
                $key = Get-Item -Path $ap -ErrorAction SilentlyContinue
                foreach ($valName in $key.GetValueNames()) {
                    if ([string]::IsNullOrEmpty($valName)) { continue }
                    $val = $key.GetValue($valName)
                    if ($val -is [byte[]] -and $val.Length -ge 1 -and $val[0] -ne 2) {
                        $disabledItems[$valName] = $true
                    }
                }
            }
        } catch { }
    }

    foreach ($loc in $regLocations) {
        try {
            if (-not (Test-Path $loc.Path)) { continue }
            $key = Get-Item -Path $loc.Path -ErrorAction SilentlyContinue
            foreach ($valName in $key.GetValueNames()) {
                if ([string]::IsNullOrEmpty($valName)) { continue }
                $command = $key.GetValue($valName)
                if ($command -isnot [string]) { continue }
                $status = if ($disabledItems.ContainsKey($valName)) { 'Disabled' } else { 'Enabled' }
                $rowIndex = $dgvStartup.Rows.Add($valName, $command, $loc.Location, $status)
                if ($status -eq 'Disabled') {
                    $dgvStartup.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::Gray
                } else {
                    $dgvStartup.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkGreen
                }
            }
        } catch { }
    }

    # Shell:startup folder items
    $startupFolder = [Environment]::GetFolderPath('Startup')
    $commonStartupFolder = [Environment]::GetFolderPath('CommonStartup')

    if (Test-Path $startupFolder) {
        Get-ChildItem -Path $startupFolder -File -ErrorAction SilentlyContinue | ForEach-Object {
            $rowIndex = $dgvStartup.Rows.Add($_.BaseName, $_.FullName, 'User Startup Folder', 'Enabled')
            $dgvStartup.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkGreen
        }
    }

    if (Test-Path $commonStartupFolder) {
        Get-ChildItem -Path $commonStartupFolder -File -ErrorAction SilentlyContinue | ForEach-Object {
            $rowIndex = $dgvStartup.Rows.Add($_.BaseName, $_.FullName, 'Common Startup Folder', 'Enabled')
            $dgvStartup.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::DarkGreen
        }
    }
}

# Buttons panel
$lblStartupCount = New-Object System.Windows.Forms.Label
$lblStartupCount.Location = New-Object System.Drawing.Point(10, 410)
$lblStartupCount.Size = New-Object System.Drawing.Size(300, 20)
$lblStartupCount.Text = 'Select an item to manage'

$grpStartupItems.Controls.AddRange(@($dgvStartup, $lblStartupCount))

# GroupBox for startup actions
$grpStartupActions = New-Object System.Windows.Forms.GroupBox
$grpStartupActions.Text = 'Startup Actions'
$grpStartupActions.Location = New-Object System.Drawing.Point(10, 470)
$grpStartupActions.Size = New-Object System.Drawing.Size(700, 220)

# Disable button
$btnDisableStartup = New-Object System.Windows.Forms.Button
$btnDisableStartup.Text = 'Disable Selected'
$btnDisableStartup.Location = New-Object System.Drawing.Point(10, 25)
$btnDisableStartup.Size = New-Object System.Drawing.Size(150, 40)
$btnDisableStartup.BackColor = [System.Drawing.Color]::LightYellow
$btnDisableStartup.Add_Click({
    if ($dgvStartup.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a startup item.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvStartup.SelectedRows[0]
    $name = $row.Cells['Name'].Value
    $location = $row.Cells['Location'].Value
    $status = $row.Cells['Status'].Value

    if ($status -eq 'Disabled') {
        [System.Windows.Forms.MessageBox]::Show('This item is already disabled.', 'Already Disabled', 'OK', 'Information')
        return
    }

    if ($location -like '*Folder*') {
        [System.Windows.Forms.MessageBox]::Show('To disable startup folder items, delete them using Remove button.', 'Folder Item', 'OK', 'Information')
        return
    }

    try {
        $approvedPath = if ($location -like 'HKCU*') { 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' } else { 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' }
        if (-not (Test-Path $approvedPath)) {
            New-Item -Path $approvedPath -Force | Out-Null
        }
        $disabledValue = [byte[]]@(3,0,0,0,0,0,0,0,0,0,0,0)
        $regKey = Get-Item -Path $approvedPath
        $regKey.OpenSubKey('',$true).SetValue($name, $disabledValue, [Microsoft.Win32.RegistryValueKind]::Binary)
        [System.Windows.Forms.MessageBox]::Show("'$name' has been disabled.", 'Disabled', 'OK', 'Information')
        & $script:LoadStartupItems
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error disabling item: $_", 'Error', 'OK', 'Error')
    }
})

# Enable button
$btnEnableStartup = New-Object System.Windows.Forms.Button
$btnEnableStartup.Text = 'Enable Selected'
$btnEnableStartup.Location = New-Object System.Drawing.Point(170, 25)
$btnEnableStartup.Size = New-Object System.Drawing.Size(150, 40)
$btnEnableStartup.BackColor = [System.Drawing.Color]::LightGreen
$btnEnableStartup.Add_Click({
    if ($dgvStartup.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a startup item.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvStartup.SelectedRows[0]
    $name = $row.Cells['Name'].Value
    $location = $row.Cells['Location'].Value
    $status = $row.Cells['Status'].Value

    if ($status -eq 'Enabled') {
        [System.Windows.Forms.MessageBox]::Show('This item is already enabled.', 'Already Enabled', 'OK', 'Information')
        return
    }

    try {
        $approvedPath = if ($location -like 'HKCU*') { 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' } else { 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' }
        if (-not (Test-Path $approvedPath)) {
            New-Item -Path $approvedPath -Force | Out-Null
        }
        $enabledValue = [byte[]]@(2,0,0,0,0,0,0,0,0,0,0,0)
        $regKey = Get-Item -Path $approvedPath
        $regKey.OpenSubKey('',$true).SetValue($name, $enabledValue, [Microsoft.Win32.RegistryValueKind]::Binary)
        [System.Windows.Forms.MessageBox]::Show("'$name' has been enabled.", 'Enabled', 'OK', 'Information')
        & $script:LoadStartupItems
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error enabling item: $_", 'Error', 'OK', 'Error')
    }
})

# Remove button
$btnRemoveStartup = New-Object System.Windows.Forms.Button
$btnRemoveStartup.Text = 'Remove Selected'
$btnRemoveStartup.Location = New-Object System.Drawing.Point(330, 25)
$btnRemoveStartup.Size = New-Object System.Drawing.Size(150, 40)
$btnRemoveStartup.BackColor = [System.Drawing.Color]::LightCoral
$btnRemoveStartup.Add_Click({
    if ($dgvStartup.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a startup item.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvStartup.SelectedRows[0]
    $name = $row.Cells['Name'].Value
    $command = $row.Cells['Command'].Value
    $location = $row.Cells['Location'].Value

    $result = [System.Windows.Forms.MessageBox]::Show("Are you sure you want to remove '$name' from startup?`n`nCommand: $command", 'Confirm Removal', 'YesNo', 'Warning')
    if ($result -ne 'Yes') { return }

    try {
        if ($location -like '*Folder*') {
            # It's a file in startup folder
            if (Test-Path $command) {
                Remove-Item -Path $command -Force
                [System.Windows.Forms.MessageBox]::Show("'$name' removed from startup folder.", 'Removed', 'OK', 'Information')
            }
        } else {
            # It's a registry entry
            $regPath = switch ($location) {
                'HKCU\Run' { 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' }
                'HKLM\Run' { 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' }
                'HKCU\RunOnce' { 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce' }
                'HKLM\RunOnce' { 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\RunOnce' }
            }
            Remove-ItemProperty -Path $regPath -Name $name -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$name' removed from registry.", 'Removed', 'OK', 'Information')
        }
        & $script:LoadStartupItems
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error removing item: $_", 'Error', 'OK', 'Error')
    }
})

# Refresh button
$btnRefreshStartup = New-Object System.Windows.Forms.Button
$btnRefreshStartup.Text = 'Refresh List'
$btnRefreshStartup.Location = New-Object System.Drawing.Point(490, 25)
$btnRefreshStartup.Size = New-Object System.Drawing.Size(150, 40)
$btnRefreshStartup.Add_Click({ & $script:LoadStartupItems })

# Open Startup Folder buttons
$btnOpenUserStartup = New-Object System.Windows.Forms.Button
$btnOpenUserStartup.Text = 'Open User Startup Folder'
$btnOpenUserStartup.Location = New-Object System.Drawing.Point(10, 75)
$btnOpenUserStartup.Size = New-Object System.Drawing.Size(200, 35)
$btnOpenUserStartup.Add_Click({ Start-Process explorer.exe -ArgumentList ([Environment]::GetFolderPath('Startup')) })

$btnOpenCommonStartup = New-Object System.Windows.Forms.Button
$btnOpenCommonStartup.Text = 'Open Common Startup Folder'
$btnOpenCommonStartup.Location = New-Object System.Drawing.Point(220, 75)
$btnOpenCommonStartup.Size = New-Object System.Drawing.Size(200, 35)
$btnOpenCommonStartup.Add_Click({ Start-Process explorer.exe -ArgumentList ([Environment]::GetFolderPath('CommonStartup')) })

# Add new startup item section
$lblAddNew = New-Object System.Windows.Forms.Label
$lblAddNew.Text = 'Add New Startup Item:'
$lblAddNew.Location = New-Object System.Drawing.Point(10, 125)
$lblAddNew.Size = New-Object System.Drawing.Size(150, 20)
$lblAddNew.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)

$lblNewName = New-Object System.Windows.Forms.Label
$lblNewName.Text = 'Name:'
$lblNewName.Location = New-Object System.Drawing.Point(10, 150)
$lblNewName.Size = New-Object System.Drawing.Size(50, 20)

$txtNewName = New-Object System.Windows.Forms.TextBox
$txtNewName.Location = New-Object System.Drawing.Point(65, 148)
$txtNewName.Size = New-Object System.Drawing.Size(200, 23)

$lblNewCommand = New-Object System.Windows.Forms.Label
$lblNewCommand.Text = 'Command/Path:'
$lblNewCommand.Location = New-Object System.Drawing.Point(10, 180)
$lblNewCommand.Size = New-Object System.Drawing.Size(100, 20)

$txtNewCommand = New-Object System.Windows.Forms.TextBox
$txtNewCommand.Location = New-Object System.Drawing.Point(115, 178)
$txtNewCommand.Size = New-Object System.Drawing.Size(400, 23)

$btnBrowseCommand = New-Object System.Windows.Forms.Button
$btnBrowseCommand.Text = 'Browse...'
$btnBrowseCommand.Location = New-Object System.Drawing.Point(520, 177)
$btnBrowseCommand.Size = New-Object System.Drawing.Size(80, 25)
$btnBrowseCommand.Add_Click({
    $openDialog = New-Object System.Windows.Forms.OpenFileDialog
    $openDialog.Filter = 'Executables (*.exe)|*.exe|All Files (*.*)|*.*'
    $openDialog.Title = 'Select Program'
    if ($openDialog.ShowDialog() -eq 'OK') {
        $txtNewCommand.Text = "`"$($openDialog.FileName)`""
    }
})

$btnAddStartup = New-Object System.Windows.Forms.Button
$btnAddStartup.Text = 'Add to Startup'
$btnAddStartup.Location = New-Object System.Drawing.Point(605, 177)
$btnAddStartup.Size = New-Object System.Drawing.Size(85, 25)
$btnAddStartup.BackColor = [System.Drawing.Color]::LightBlue
$btnAddStartup.Add_Click({
    $name = $txtNewName.Text.Trim()
    $command = $txtNewCommand.Text.Trim()

    if ([string]::IsNullOrEmpty($name)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a name for the startup item.', 'Name Required', 'OK', 'Warning')
        return
    }
    if ([string]::IsNullOrEmpty($command)) {
        [System.Windows.Forms.MessageBox]::Show('Please enter a command or path.', 'Command Required', 'OK', 'Warning')
        return
    }

    try {
        Set-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' -Name $name -Value $command
        [System.Windows.Forms.MessageBox]::Show("'$name' added to startup.", 'Added', 'OK', 'Information')
        $txtNewName.Text = ''
        $txtNewCommand.Text = ''
        & $script:LoadStartupItems
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error adding startup item: $_", 'Error', 'OK', 'Error')
    }
})

$grpStartupActions.Controls.AddRange(@($btnDisableStartup, $btnEnableStartup, $btnRemoveStartup, $btnRefreshStartup, $btnOpenUserStartup, $btnOpenCommonStartup, $lblAddNew, $lblNewName, $txtNewName, $lblNewCommand, $txtNewCommand, $btnBrowseCommand, $btnAddStartup))

# Task Manager link
$grpTaskMgrLink = New-Object System.Windows.Forms.GroupBox
$grpTaskMgrLink.Text = 'Additional Tools'
$grpTaskMgrLink.Location = New-Object System.Drawing.Point(720, 470)
$grpTaskMgrLink.Size = New-Object System.Drawing.Size(430, 100)

$btnOpenTaskMgr = New-Object System.Windows.Forms.Button
$btnOpenTaskMgr.Text = 'Open Task Manager'
$btnOpenTaskMgr.Location = New-Object System.Drawing.Point(10, 30)
$btnOpenTaskMgr.Size = New-Object System.Drawing.Size(180, 40)
$btnOpenTaskMgr.Add_Click({ Start-Process taskmgr.exe })

$btnOpenMsconfig = New-Object System.Windows.Forms.Button
$btnOpenMsconfig.Text = 'Open MSConfig'
$btnOpenMsconfig.Location = New-Object System.Drawing.Point(200, 30)
$btnOpenMsconfig.Size = New-Object System.Drawing.Size(180, 40)
$btnOpenMsconfig.Add_Click({ Start-Process msconfig.exe })

$grpTaskMgrLink.Controls.AddRange(@($btnOpenTaskMgr, $btnOpenMsconfig))

$tabStartup.Controls.AddRange(@($grpStartupItems, $grpStartupActions, $grpTaskMgrLink))

Update-Splash 'Loading Process Manager...' 88

# ==================== TAB 10: RUNNING APPS (PROCESS MANAGER) ====================
$tabRunningApps = New-Object System.Windows.Forms.TabPage
$tabRunningApps.Text = 'Running Apps'

# GroupBox for process list
$grpProcessList = New-Object System.Windows.Forms.GroupBox
$grpProcessList.Text = 'Running Processes'
$grpProcessList.Location = New-Object System.Drawing.Point(10, 10)
$grpProcessList.Size = New-Object System.Drawing.Size(1140, 520)

# Search box
$lblSearchProc = New-Object System.Windows.Forms.Label
$lblSearchProc.Text = 'Search:'
$lblSearchProc.Location = New-Object System.Drawing.Point(10, 22)
$lblSearchProc.Size = New-Object System.Drawing.Size(50, 20)

$txtSearchProc = New-Object System.Windows.Forms.TextBox
$txtSearchProc.Location = New-Object System.Drawing.Point(65, 20)
$txtSearchProc.Size = New-Object System.Drawing.Size(200, 23)

$lblProcCount = New-Object System.Windows.Forms.Label
$lblProcCount.Location = New-Object System.Drawing.Point(280, 22)
$lblProcCount.Size = New-Object System.Drawing.Size(200, 20)
$lblProcCount.Text = 'Processes: 0'

# DataGridView for processes
$dgvProcesses = New-Object System.Windows.Forms.DataGridView
$dgvProcesses.Location = New-Object System.Drawing.Point(10, 50)
$dgvProcesses.Size = New-Object System.Drawing.Size(1120, 420)
$dgvProcesses.AllowUserToAddRows = $false
$dgvProcesses.AllowUserToDeleteRows = $false
$dgvProcesses.ReadOnly = $true
$dgvProcesses.SelectionMode = 'FullRowSelect'
$dgvProcesses.MultiSelect = $false
$dgvProcesses.AutoSizeColumnsMode = 'Fill'

$null = $dgvProcesses.Columns.Add('Type', 'Type')
$null = $dgvProcesses.Columns.Add('Name', 'Process Name')
$null = $dgvProcesses.Columns.Add('PID', 'PID')
$null = $dgvProcesses.Columns.Add('CPU', 'CPU %')
$null = $dgvProcesses.Columns.Add('Memory', 'Memory (MB)')
$null = $dgvProcesses.Columns.Add('Status', 'Status')
$null = $dgvProcesses.Columns.Add('Path', 'Path')
$dgvProcesses.Columns['Type'].Width = 70
$dgvProcesses.Columns['Name'].Width = 160
$dgvProcesses.Columns['PID'].Width = 60
$dgvProcesses.Columns['CPU'].Width = 60
$dgvProcesses.Columns['Memory'].Width = 90
$dgvProcesses.Columns['Status'].Width = 80
$dgvProcesses.Columns['Path'].Width = 450

$lblProcTip = New-Object System.Windows.Forms.Label
$lblProcTip.Text = 'Double-click a process to view details. CPU % is a snapshot at load time.'
$lblProcTip.Location = New-Object System.Drawing.Point(10, 478)
$lblProcTip.Size = New-Object System.Drawing.Size(500, 20)
$lblProcTip.ForeColor = [System.Drawing.Color]::Gray

$grpProcessList.Controls.AddRange(@($lblSearchProc, $txtSearchProc, $lblProcCount, $dgvProcesses, $lblProcTip))

# Function to load processes
$script:AllProcesses = @()
$script:LoadProcesses = {
    $dgvProcesses.Rows.Clear()
    $script:AllProcesses = @()

    try {
        $processes = Get-Process -ErrorAction SilentlyContinue
        $searchText = $txtSearchProc.Text.Trim().ToLower()

        # Separate apps (with windows) from background processes
        $apps = @()
        $background = @()

        foreach ($proc in $processes) {
            $name = $proc.ProcessName
            if ($searchText -and $name.ToLower() -notlike "*$searchText*") { continue }

            $procId = $proc.Id
            $cpu = try { [math]::Round($proc.CPU, 1) } catch { 0 }
            $memMB = [math]::Round($proc.WorkingSet64 / 1MB, 1)
            $status = if ($proc.Responding) { 'Running' } else { 'Not Responding' }
            $procPath = try { $proc.Path } catch { 'N/A' }
            if (-not $procPath) { $procPath = 'N/A' }

            # Check if process has a visible window (is an "App")
            $isApp = $false
            try {
                if ($proc.MainWindowHandle -ne [IntPtr]::Zero -and -not [string]::IsNullOrWhiteSpace($proc.MainWindowTitle)) {
                    $isApp = $true
                }
            } catch { }

            $procData = [PSCustomObject]@{
                Type = if ($isApp) { 'App' } else { 'Background' }
                Name = $name
                PID = $procId
                CPU = $cpu
                Memory = $memMB
                Status = $status
                Path = $procPath
            }

            if ($isApp) {
                $apps += $procData
            } else {
                $background += $procData
            }
        }

        # Sort apps by memory, then background by memory
        $apps = $apps | Sort-Object -Property Memory -Descending
        $background = $background | Sort-Object -Property Memory -Descending

        # Add apps first, then background processes
        $appCount = 0
        foreach ($procData in $apps) {
            $script:AllProcesses += $procData
            $rowIndex = $dgvProcesses.Rows.Add($procData.Type, $procData.Name, $procData.PID, $procData.CPU, $procData.Memory, $procData.Status, $procData.Path)
            # Apps get a blue-ish background
            $dgvProcesses.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(220, 235, 255)
            if ($procData.Status -eq 'Not Responding') {
                $dgvProcesses.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 200, 200)
            }
            $appCount++
        }

        foreach ($procData in $background) {
            $script:AllProcesses += $procData
            $rowIndex = $dgvProcesses.Rows.Add($procData.Type, $procData.Name, $procData.PID, $procData.CPU, $procData.Memory, $procData.Status, $procData.Path)
            if ($procData.Status -eq 'Not Responding') {
                $dgvProcesses.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 220, 220)
            } elseif ($procData.Memory -gt 500) {
                $dgvProcesses.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 255, 200)
            }
        }

        $lblProcCount.Text = "Apps: $appCount | Background: $($background.Count) | Total: $($dgvProcesses.Rows.Count)"
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error loading processes: $_", 'Error', 'OK', 'Error')
    }
}

# Search filter on text change
$txtSearchProc.Add_TextChanged({ & $script:LoadProcesses })

# GroupBox for process actions
$grpProcActions = New-Object System.Windows.Forms.GroupBox
$grpProcActions.Text = 'Process Actions'
$grpProcActions.Location = New-Object System.Drawing.Point(10, 540)
$grpProcActions.Size = New-Object System.Drawing.Size(1140, 150)

$btnEndTask = New-Object System.Windows.Forms.Button
$btnEndTask.Text = 'End Task'
$btnEndTask.Location = New-Object System.Drawing.Point(10, 25)
$btnEndTask.Size = New-Object System.Drawing.Size(150, 45)
$btnEndTask.BackColor = [System.Drawing.Color]::LightCoral
$btnEndTask.Add_Click({
    if ($dgvProcesses.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a process.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvProcesses.SelectedRows[0]
    $procName = $row.Cells['Name'].Value
    $procPID = $row.Cells['PID'].Value

    $result = [System.Windows.Forms.MessageBox]::Show(
        "Are you sure you want to end '$procName' (PID: $procPID)?",
        'End Task',
        'YesNo',
        'Warning'
    )
    if ($result -ne 'Yes') { return }

    try {
        Stop-Process -Id $procPID -Force -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Process '$procName' ended successfully.", 'Success', 'OK', 'Information')
        & $script:LoadProcesses
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error ending process: $_", 'Error', 'OK', 'Error')
    }
})

$btnEndTaskTree = New-Object System.Windows.Forms.Button
$btnEndTaskTree.Text = 'End Task Tree'
$btnEndTaskTree.Location = New-Object System.Drawing.Point(170, 25)
$btnEndTaskTree.Size = New-Object System.Drawing.Size(150, 45)
$btnEndTaskTree.BackColor = [System.Drawing.Color]::LightCoral
$btnEndTaskTree.Add_Click({
    if ($dgvProcesses.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a process.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvProcesses.SelectedRows[0]
    $procName = $row.Cells['Name'].Value
    $procPID = $row.Cells['PID'].Value

    $result = [System.Windows.Forms.MessageBox]::Show(
        "Are you sure you want to end '$procName' (PID: $procPID) and all its child processes?",
        'End Task Tree',
        'YesNo',
        'Warning'
    )
    if ($result -ne 'Yes') { return }

    try {
        # Get child processes
        $children = Get-CimInstance Win32_Process | Where-Object { $_.ParentProcessId -eq $procPID }
        foreach ($child in $children) {
            try { Stop-Process -Id $child.ProcessId -Force -ErrorAction SilentlyContinue } catch { }
        }
        Stop-Process -Id $procPID -Force -ErrorAction Stop
        [System.Windows.Forms.MessageBox]::Show("Process tree for '$procName' ended successfully.", 'Success', 'OK', 'Information')
        & $script:LoadProcesses
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error ending process tree: $_", 'Error', 'OK', 'Error')
    }
})

$btnOpenFileLocation = New-Object System.Windows.Forms.Button
$btnOpenFileLocation.Text = 'Open File Location'
$btnOpenFileLocation.Location = New-Object System.Drawing.Point(330, 25)
$btnOpenFileLocation.Size = New-Object System.Drawing.Size(150, 45)
$btnOpenFileLocation.Add_Click({
    if ($dgvProcesses.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a process.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvProcesses.SelectedRows[0]
    $path = $row.Cells['Path'].Value

    if ($path -eq 'N/A' -or [string]::IsNullOrEmpty($path)) {
        [System.Windows.Forms.MessageBox]::Show('File location not available for this process.', 'Not Available', 'OK', 'Information')
        return
    }

    if (Test-Path $path) {
        Start-Process explorer.exe -ArgumentList "/select,`"$path`""
    } else {
        [System.Windows.Forms.MessageBox]::Show("Path not found: $path", 'Not Found', 'OK', 'Warning')
    }
})

$btnRefreshProc = New-Object System.Windows.Forms.Button
$btnRefreshProc.Text = 'Refresh List'
$btnRefreshProc.Location = New-Object System.Drawing.Point(490, 25)
$btnRefreshProc.Size = New-Object System.Drawing.Size(150, 45)
$btnRefreshProc.Add_Click({ & $script:LoadProcesses })

$btnOpenTaskMgrProc = New-Object System.Windows.Forms.Button
$btnOpenTaskMgrProc.Text = 'Open Task Manager'
$btnOpenTaskMgrProc.Location = New-Object System.Drawing.Point(650, 25)
$btnOpenTaskMgrProc.Size = New-Object System.Drawing.Size(150, 45)
$btnOpenTaskMgrProc.Add_Click({ Start-Process taskmgr.exe })

# Process details on double-click
$dgvProcesses.Add_CellDoubleClick({
    if ($dgvProcesses.SelectedRows.Count -eq 0) { return }
    $row = $dgvProcesses.SelectedRows[0]
    $procName = $row.Cells['Name'].Value
    $procPID = $row.Cells['PID'].Value
    $procPath = $row.Cells['Path'].Value
    $procMem = $row.Cells['Memory'].Value
    $procStatus = $row.Cells['Status'].Value

    $details = @"
Process Name: $procName
PID: $procPID
Memory: $procMem MB
Status: $procStatus
Path: $procPath
"@

    try {
        $proc = Get-Process -Id $procPID -ErrorAction SilentlyContinue
        if ($proc) {
            $details += "`n`nStart Time: $($proc.StartTime)"
            $details += "`nThread Count: $($proc.Threads.Count)"
            $details += "`nHandle Count: $($proc.HandleCount)"
            $details += "`nPriority: $($proc.PriorityClass)"
        }
    } catch { }

    [System.Windows.Forms.MessageBox]::Show($details, "Process Details - $procName", 'OK', 'Information')
})

# Priority change section
$lblPriority = New-Object System.Windows.Forms.Label
$lblPriority.Text = 'Set Priority:'
$lblPriority.Location = New-Object System.Drawing.Point(10, 85)
$lblPriority.Size = New-Object System.Drawing.Size(80, 20)

$cmbPriority = New-Object System.Windows.Forms.ComboBox
$cmbPriority.Location = New-Object System.Drawing.Point(95, 83)
$cmbPriority.Size = New-Object System.Drawing.Size(150, 25)
$cmbPriority.DropDownStyle = 'DropDownList'
$null = $cmbPriority.Items.AddRange(@('Realtime', 'High', 'AboveNormal', 'Normal', 'BelowNormal', 'Idle'))
$cmbPriority.SelectedIndex = 3

$btnSetPriority = New-Object System.Windows.Forms.Button
$btnSetPriority.Text = 'Apply'
$btnSetPriority.Location = New-Object System.Drawing.Point(255, 81)
$btnSetPriority.Size = New-Object System.Drawing.Size(70, 27)
$btnSetPriority.Add_Click({
    if ($dgvProcesses.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a process.', 'No Selection', 'OK', 'Warning')
        return
    }
    $row = $dgvProcesses.SelectedRows[0]
    $procPID = $row.Cells['PID'].Value
    $procName = $row.Cells['Name'].Value
    $priority = $cmbPriority.SelectedItem

    try {
        $proc = Get-Process -Id $procPID -ErrorAction Stop
        $proc.PriorityClass = $priority
        [System.Windows.Forms.MessageBox]::Show("Priority for '$procName' set to $priority.", 'Success', 'OK', 'Information')
    } catch {
        [System.Windows.Forms.MessageBox]::Show("Error setting priority: $_", 'Error', 'OK', 'Error')
    }
})

$lblPriorityTip = New-Object System.Windows.Forms.Label
$lblPriorityTip.Text = 'Warning: Setting priority to Realtime may cause system instability.'
$lblPriorityTip.Location = New-Object System.Drawing.Point(335, 85)
$lblPriorityTip.Size = New-Object System.Drawing.Size(400, 20)
$lblPriorityTip.ForeColor = [System.Drawing.Color]::DarkRed

$grpProcActions.Controls.AddRange(@($btnEndTask, $btnEndTaskTree, $btnOpenFileLocation, $btnRefreshProc, $btnOpenTaskMgrProc, $lblPriority, $cmbPriority, $btnSetPriority, $lblPriorityTip))

$tabRunningApps.Controls.AddRange(@($grpProcessList, $grpProcActions))

Update-Splash 'Loading Event Viewer...' 92

# ============== TAB 11: EVENT VIEWER ==============
$tabEventViewer = New-Object System.Windows.Forms.TabPage
$tabEventViewer.Text = 'Event Viewer'

# Date Selection GroupBox
$grpEventDate = New-Object System.Windows.Forms.GroupBox
$grpEventDate.Text = 'Date Selection'
$grpEventDate.Location = New-Object System.Drawing.Point(10, 10)
$grpEventDate.Size = New-Object System.Drawing.Size(400, 60)

$lblEventDate = New-Object System.Windows.Forms.Label
$lblEventDate.Text = 'Select Date:'
$lblEventDate.Location = New-Object System.Drawing.Point(15, 25)
$lblEventDate.Size = New-Object System.Drawing.Size(80, 20)
$grpEventDate.Controls.Add($lblEventDate)

$dtpEventDate = New-Object System.Windows.Forms.DateTimePicker
$dtpEventDate.Location = New-Object System.Drawing.Point(100, 22)
$dtpEventDate.Size = New-Object System.Drawing.Size(180, 25)
$dtpEventDate.Format = 'Short'
$dtpEventDate.Value = Get-Date
$grpEventDate.Controls.Add($dtpEventDate)

$btnLoadEvents = New-Object System.Windows.Forms.Button
$btnLoadEvents.Text = 'Load Events'
$btnLoadEvents.Location = New-Object System.Drawing.Point(295, 20)
$btnLoadEvents.Size = New-Object System.Drawing.Size(90, 28)
$grpEventDate.Controls.Add($btnLoadEvents)

# Event Count Label
$lblEventCount = New-Object System.Windows.Forms.Label
$lblEventCount.Text = 'Events: 0'
$lblEventCount.Location = New-Object System.Drawing.Point(420, 35)
$lblEventCount.Size = New-Object System.Drawing.Size(300, 20)
$lblEventCount.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)

# Event List GroupBox
$grpEventList = New-Object System.Windows.Forms.GroupBox
$grpEventList.Text = 'System Events (Windows Logs)'
$grpEventList.Location = New-Object System.Drawing.Point(10, 75)
$grpEventList.Size = New-Object System.Drawing.Size(1140, 350)

$dgvEvents = New-Object System.Windows.Forms.DataGridView
$dgvEvents.Location = New-Object System.Drawing.Point(10, 20)
$dgvEvents.Size = New-Object System.Drawing.Size(1120, 320)
$dgvEvents.AllowUserToAddRows = $false
$dgvEvents.ReadOnly = $true
$dgvEvents.SelectionMode = 'FullRowSelect'
$dgvEvents.MultiSelect = $false
$dgvEvents.AutoSizeColumnsMode = 'Fill'
$dgvEvents.RowHeadersVisible = $false

$null = $dgvEvents.Columns.Add('Level', 'Level')
$null = $dgvEvents.Columns.Add('DateTime', 'Date/Time')
$null = $dgvEvents.Columns.Add('Source', 'Source')
$null = $dgvEvents.Columns.Add('EventID', 'Event ID')
$dgvEvents.Columns['Level'].Width = 100
$dgvEvents.Columns['DateTime'].Width = 150
$dgvEvents.Columns['Source'].Width = 200
$dgvEvents.Columns['EventID'].Width = 80

$grpEventList.Controls.Add($dgvEvents)

# Description GroupBox
$grpEventDesc = New-Object System.Windows.Forms.GroupBox
$grpEventDesc.Text = 'Event Description'
$grpEventDesc.Location = New-Object System.Drawing.Point(10, 430)
$grpEventDesc.Size = New-Object System.Drawing.Size(1140, 265)

$txtEventDesc = New-Object System.Windows.Forms.TextBox
$txtEventDesc.Location = New-Object System.Drawing.Point(10, 20)
$txtEventDesc.Size = New-Object System.Drawing.Size(1120, 235)
$txtEventDesc.Multiline = $true
$txtEventDesc.ScrollBars = 'Vertical'
$txtEventDesc.ReadOnly = $true
$txtEventDesc.Font = New-Object System.Drawing.Font('Consolas', 9)
$grpEventDesc.Controls.Add($txtEventDesc)

# Store events for description lookup
$script:EventData = @{}

# Function to load events
$script:LoadEvents = {
    $dgvEvents.Rows.Clear()
    $script:EventData = @{}
    $txtEventDesc.Text = ''
    $selectedDate = $dtpEventDate.Value.Date

    $lblEventCount.Text = 'Loading events...'
    [System.Windows.Forms.Application]::DoEvents()

    try {
        # Get System log events for the selected date using FilterHashtable for faster query
        $startDate = $selectedDate
        $endDate = $selectedDate.AddDays(1)

        $events = Get-WinEvent -FilterHashtable @{
            LogName = 'System'
            StartTime = $startDate
            EndTime = $endDate
        } -ErrorAction SilentlyContinue

        if (-not $events -or $events.Count -eq 0) {
            $lblEventCount.Text = "No events found for $($selectedDate.ToString('yyyy-MM-dd'))"
            return
        }

        # Sort: Critical first (Level 1), then Error (Level 2), then others
        $sortedEvents = $events | Sort-Object @{Expression={$_.Level}; Ascending=$true}, @{Expression={$_.TimeCreated}; Descending=$true}

        $criticalCount = 0
        $errorCount = 0
        $warningCount = 0
        $infoCount = 0

        foreach ($event in $sortedEvents) {
            $levelText = switch ($event.Level) {
                1 { $criticalCount++; "!! CRITICAL" }
                2 { $errorCount++; "Error" }
                3 { $warningCount++; "Warning" }
                4 { $infoCount++; "Information" }
                5 { "Verbose" }
                default { "Unknown" }
            }

            $dateTime = $event.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss')
            $source = $event.ProviderName
            $eventId = $event.Id

            $rowIndex = $dgvEvents.Rows.Add($levelText, $dateTime, $source, $eventId)

            # Store event data for description lookup
            $script:EventData[$rowIndex] = $event

            # Color coding based on level
            switch ($event.Level) {
                1 {
                    # Critical - Dark red background, white text
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::DarkRed
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.ForeColor = [System.Drawing.Color]::White
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
                }
                2 {
                    # Error - Light red/salmon background
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 200, 200)
                }
                3 {
                    # Warning - Light yellow background
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(255, 255, 200)
                }
                4 {
                    # Information - Normal (white)
                    $dgvEvents.Rows[$rowIndex].DefaultCellStyle.BackColor = [System.Drawing.Color]::White
                }
            }
        }

        $lblEventCount.Text = "Critical: $criticalCount | Errors: $errorCount | Warnings: $warningCount | Info: $infoCount | Total: $($dgvEvents.Rows.Count)"

    } catch {
        $lblEventCount.Text = "Error loading events: $_"
        [System.Windows.Forms.MessageBox]::Show("Error loading events:`n`n$_", 'Error', 'OK', 'Error')
    }
}

# Event selection handler - show description
$dgvEvents.Add_SelectionChanged({
    if ($dgvEvents.SelectedRows.Count -gt 0) {
        $rowIndex = $dgvEvents.SelectedRows[0].Index
        if ($script:EventData.ContainsKey($rowIndex)) {
            $event = $script:EventData[$rowIndex]
            $descText = @"
Event ID: $($event.Id)
Level: $($event.LevelDisplayName)
Source: $($event.ProviderName)
Time: $($event.TimeCreated.ToString('yyyy-MM-dd HH:mm:ss'))
Computer: $($event.MachineName)

--- Message ---
$($event.Message)
"@
            $txtEventDesc.Text = $descText
        }
    }
})

# Load button click
$btnLoadEvents.Add_Click($script:LoadEvents)

# Date change also triggers load
$dtpEventDate.Add_ValueChanged($script:LoadEvents)

$tabEventViewer.Controls.AddRange(@($grpEventDate, $lblEventCount, $grpEventList, $grpEventDesc))

Update-Splash 'Loading Credential Manager...' 96

# ============== TAB: CREDENTIAL MANAGER ==============
$tabCredentials = New-Object System.Windows.Forms.TabPage
$tabCredentials.Text = 'Credential Manager'

# --- Credentials List Group ---
$grpCredList = New-Object System.Windows.Forms.GroupBox
$grpCredList.Text = 'Windows Credentials'
$grpCredList.Location = New-Object System.Drawing.Point(10, 10)
$grpCredList.Size = New-Object System.Drawing.Size(1140, 520)

$dgvCredentials = New-Object System.Windows.Forms.DataGridView
$dgvCredentials.Location = New-Object System.Drawing.Point(10, 20)
$dgvCredentials.Size = New-Object System.Drawing.Size(1120, 400)
$dgvCredentials.AllowUserToAddRows = $false
$dgvCredentials.AllowUserToDeleteRows = $false
$dgvCredentials.ReadOnly = $true
$dgvCredentials.SelectionMode = 'FullRowSelect'
$dgvCredentials.RowHeadersVisible = $false
$dgvCredentials.AutoSizeColumnsMode = 'Fill'
$dgvCredentials.MultiSelect = $false

$null = $dgvCredentials.Columns.Add('Type', 'Type')
$null = $dgvCredentials.Columns.Add('Target', 'Target')
$null = $dgvCredentials.Columns.Add('Username', 'Username')
$null = $dgvCredentials.Columns.Add('Persistence', 'Persistence')
$dgvCredentials.Columns['Type'].Width = 130
$dgvCredentials.Columns['Username'].Width = 200
$dgvCredentials.Columns['Persistence'].Width = 120
$grpCredList.Controls.Add($dgvCredentials)

$btnRefreshCreds = New-Object System.Windows.Forms.Button
$btnRefreshCreds.Text = 'Refresh'
$btnRefreshCreds.Location = New-Object System.Drawing.Point(10, 430)
$btnRefreshCreds.Size = New-Object System.Drawing.Size(120, 35)
$grpCredList.Controls.Add($btnRefreshCreds)

$btnAddCred = New-Object System.Windows.Forms.Button
$btnAddCred.Text = 'Add Credential'
$btnAddCred.Location = New-Object System.Drawing.Point(140, 430)
$btnAddCred.Size = New-Object System.Drawing.Size(130, 35)
$btnAddCred.BackColor = [System.Drawing.Color]::FromArgb(200, 230, 200)
$grpCredList.Controls.Add($btnAddCred)

$btnRemoveCred = New-Object System.Windows.Forms.Button
$btnRemoveCred.Text = 'Remove Selected'
$btnRemoveCred.Location = New-Object System.Drawing.Point(280, 430)
$btnRemoveCred.Size = New-Object System.Drawing.Size(140, 35)
$btnRemoveCred.BackColor = [System.Drawing.Color]::LightCoral
$grpCredList.Controls.Add($btnRemoveCred)

$lblCredCount = New-Object System.Windows.Forms.Label
$lblCredCount.Text = 'Credentials: 0'
$lblCredCount.Location = New-Object System.Drawing.Point(10, 475)
$lblCredCount.Size = New-Object System.Drawing.Size(400, 20)
$grpCredList.Controls.Add($lblCredCount)

$lblCredStatus = New-Object System.Windows.Forms.Label
$lblCredStatus.Text = ''
$lblCredStatus.Location = New-Object System.Drawing.Point(430, 440)
$lblCredStatus.Size = New-Object System.Drawing.Size(500, 20)
$lblCredStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
$grpCredList.Controls.Add($lblCredStatus)

# --- Credential Details Group ---
$grpCredDetail = New-Object System.Windows.Forms.GroupBox
$grpCredDetail.Text = 'Credential Details'
$grpCredDetail.Location = New-Object System.Drawing.Point(10, 540)
$grpCredDetail.Size = New-Object System.Drawing.Size(1140, 155)

$lblDetailType = New-Object System.Windows.Forms.Label
$lblDetailType.Text = 'Type:'
$lblDetailType.Location = New-Object System.Drawing.Point(10, 25)
$lblDetailType.Size = New-Object System.Drawing.Size(60, 20)
$grpCredDetail.Controls.Add($lblDetailType)

$txtDetailType = New-Object System.Windows.Forms.TextBox
$txtDetailType.Location = New-Object System.Drawing.Point(75, 22)
$txtDetailType.Size = New-Object System.Drawing.Size(200, 20)
$txtDetailType.ReadOnly = $true
$txtDetailType.BackColor = [System.Drawing.Color]::White
$grpCredDetail.Controls.Add($txtDetailType)

$lblDetailTarget = New-Object System.Windows.Forms.Label
$lblDetailTarget.Text = 'Target:'
$lblDetailTarget.Location = New-Object System.Drawing.Point(290, 25)
$lblDetailTarget.Size = New-Object System.Drawing.Size(50, 20)
$grpCredDetail.Controls.Add($lblDetailTarget)

$txtDetailTarget = New-Object System.Windows.Forms.TextBox
$txtDetailTarget.Location = New-Object System.Drawing.Point(345, 22)
$txtDetailTarget.Size = New-Object System.Drawing.Size(350, 20)
$txtDetailTarget.ReadOnly = $true
$txtDetailTarget.BackColor = [System.Drawing.Color]::White
$grpCredDetail.Controls.Add($txtDetailTarget)

$lblDetailUser = New-Object System.Windows.Forms.Label
$lblDetailUser.Text = 'User:'
$lblDetailUser.Location = New-Object System.Drawing.Point(10, 55)
$lblDetailUser.Size = New-Object System.Drawing.Size(60, 20)
$grpCredDetail.Controls.Add($lblDetailUser)

$txtDetailUser = New-Object System.Windows.Forms.TextBox
$txtDetailUser.Location = New-Object System.Drawing.Point(75, 52)
$txtDetailUser.Size = New-Object System.Drawing.Size(200, 20)
$txtDetailUser.ReadOnly = $true
$txtDetailUser.BackColor = [System.Drawing.Color]::White
$grpCredDetail.Controls.Add($txtDetailUser)

$lblDetailPersist = New-Object System.Windows.Forms.Label
$lblDetailPersist.Text = 'Persist:'
$lblDetailPersist.Location = New-Object System.Drawing.Point(290, 55)
$lblDetailPersist.Size = New-Object System.Drawing.Size(50, 20)
$grpCredDetail.Controls.Add($lblDetailPersist)

$txtDetailPersist = New-Object System.Windows.Forms.TextBox
$txtDetailPersist.Location = New-Object System.Drawing.Point(345, 52)
$txtDetailPersist.Size = New-Object System.Drawing.Size(200, 20)
$txtDetailPersist.ReadOnly = $true
$txtDetailPersist.BackColor = [System.Drawing.Color]::White
$grpCredDetail.Controls.Add($txtDetailPersist)

$lblDetailExtra = New-Object System.Windows.Forms.Label
$lblDetailExtra.Text = ''
$lblDetailExtra.Location = New-Object System.Drawing.Point(10, 85)
$lblDetailExtra.Size = New-Object System.Drawing.Size(1110, 60)
$grpCredDetail.Controls.Add($lblDetailExtra)

# --- Load Credentials Function ---
$script:LoadCredentials = {
    $dgvCredentials.Rows.Clear()
    $lblCredStatus.Text = 'Loading...'
    [System.Windows.Forms.Application]::DoEvents()

    $cmdkeyOutput = cmdkey /list 2>&1 | Out-String
    $blocks = $cmdkeyOutput -split '(?=\s*Target:)' | Where-Object { $_ -match 'Target:' }

    foreach ($block in $blocks) {
        $target = ''
        $type = ''
        $user = ''
        $persist = ''

        if ($block -match 'Target:\s*(?:TERMSRV/)?(.+)') {
            $target = $matches[1].Trim()
        }
        if ($block -match 'Type:\s*(.+)') {
            $type = $matches[1].Trim()
        }
        if ($block -match 'User:\s*(.+)') {
            $user = $matches[1].Trim()
        }
        if ($block -match 'Persistence:\s*(.+)') {
            $persist = $matches[1].Trim()
        }
        # Also handle "Local machine persistence" and "Enterprise persistence" labels
        if ($block -match 'Local machine') {
            if ($persist -eq '') { $persist = 'Local Machine' }
        }
        if ($block -match 'Enterprise') {
            if ($persist -eq '') { $persist = 'Enterprise' }
        }

        if ($target -ne '') {
            $idx = $dgvCredentials.Rows.Add()
            $dgvCredentials.Rows[$idx].Cells['Type'].Value = $type
            $dgvCredentials.Rows[$idx].Cells['Target'].Value = $target
            $dgvCredentials.Rows[$idx].Cells['Username'].Value = $user
            $dgvCredentials.Rows[$idx].Cells['Persistence'].Value = $persist

            # Color code by type
            if ($type -match 'Domain') {
                $dgvCredentials.Rows[$idx].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(220, 235, 255)
            } elseif ($type -match 'Generic') {
                $dgvCredentials.Rows[$idx].DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(235, 255, 220)
            }
        }
    }

    $lblCredCount.Text = "Credentials: $($dgvCredentials.Rows.Count)"
    $lblCredStatus.Text = ''
}

# --- Selection Changed - Show Details ---
$dgvCredentials.Add_SelectionChanged({
    if ($dgvCredentials.SelectedRows.Count -gt 0) {
        $row = $dgvCredentials.SelectedRows[0]
        $txtDetailType.Text = $row.Cells['Type'].Value
        $txtDetailTarget.Text = $row.Cells['Target'].Value
        $txtDetailUser.Text = $row.Cells['Username'].Value
        $txtDetailPersist.Text = $row.Cells['Persistence'].Value
        $target = $row.Cells['Target'].Value
        if ($target -match 'TERMSRV/') {
            $lblDetailExtra.Text = 'Remote Desktop credential (TERMSRV)'
        } elseif ($target -match '^\d+\.\d+\.\d+\.\d+') {
            $lblDetailExtra.Text = 'IP-based credential'
        } else {
            $lblDetailExtra.Text = ''
        }
    }
})

# --- Refresh ---
$btnRefreshCreds.Add_Click({
    & $script:LoadCredentials
})

# --- Add Credential ---
$btnAddCred.Add_Click({
    $addForm = New-Object System.Windows.Forms.Form
    $addForm.Text = 'Add Windows Credential'
    $addForm.Size = New-Object System.Drawing.Size(420, 310)
    $addForm.StartPosition = 'CenterParent'
    $addForm.FormBorderStyle = 'FixedDialog'
    $addForm.MaximizeBox = $false
    $addForm.MinimizeBox = $false

    $lblTarget = New-Object System.Windows.Forms.Label
    $lblTarget.Text = 'Target (server name, IP, or URL):'
    $lblTarget.Location = New-Object System.Drawing.Point(20, 15)
    $lblTarget.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($lblTarget)

    $txtTarget = New-Object System.Windows.Forms.TextBox
    $txtTarget.Location = New-Object System.Drawing.Point(20, 38)
    $txtTarget.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($txtTarget)

    $lblType = New-Object System.Windows.Forms.Label
    $lblType.Text = 'Credential type:'
    $lblType.Location = New-Object System.Drawing.Point(20, 68)
    $lblType.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($lblType)

    $cmbType = New-Object System.Windows.Forms.ComboBox
    $cmbType.Location = New-Object System.Drawing.Point(20, 91)
    $cmbType.Size = New-Object System.Drawing.Size(360, 20)
    $cmbType.DropDownStyle = 'DropDownList'
    $null = $cmbType.Items.Add('Windows (Domain/Network)')
    $null = $cmbType.Items.Add('Generic')
    $cmbType.SelectedIndex = 0
    $addForm.Controls.Add($cmbType)

    $lblUser = New-Object System.Windows.Forms.Label
    $lblUser.Text = 'Username (DOMAIN\User or user@domain):'
    $lblUser.Location = New-Object System.Drawing.Point(20, 121)
    $lblUser.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($lblUser)

    $txtUser = New-Object System.Windows.Forms.TextBox
    $txtUser.Location = New-Object System.Drawing.Point(20, 144)
    $txtUser.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($txtUser)

    $lblPass = New-Object System.Windows.Forms.Label
    $lblPass.Text = 'Password:'
    $lblPass.Location = New-Object System.Drawing.Point(20, 174)
    $lblPass.Size = New-Object System.Drawing.Size(360, 20)
    $addForm.Controls.Add($lblPass)

    $txtPass = New-Object System.Windows.Forms.TextBox
    $txtPass.Location = New-Object System.Drawing.Point(20, 197)
    $txtPass.Size = New-Object System.Drawing.Size(360, 20)
    $txtPass.UseSystemPasswordChar = $true
    $addForm.Controls.Add($txtPass)

    $btnSave = New-Object System.Windows.Forms.Button
    $btnSave.Text = 'Save'
    $btnSave.Location = New-Object System.Drawing.Point(100, 235)
    $btnSave.Size = New-Object System.Drawing.Size(90, 30)
    $btnSave.DialogResult = 'OK'
    $addForm.Controls.Add($btnSave)

    $btnCancel = New-Object System.Windows.Forms.Button
    $btnCancel.Text = 'Cancel'
    $btnCancel.Location = New-Object System.Drawing.Point(210, 235)
    $btnCancel.Size = New-Object System.Drawing.Size(90, 30)
    $btnCancel.DialogResult = 'Cancel'
    $addForm.Controls.Add($btnCancel)

    $addForm.AcceptButton = $btnSave
    $addForm.CancelButton = $btnCancel

    if ($addForm.ShowDialog() -eq 'OK') {
        $tgt = $txtTarget.Text.Trim()
        $usr = $txtUser.Text.Trim()
        $pwd = $txtPass.Text

        if ([string]::IsNullOrWhiteSpace($tgt) -or [string]::IsNullOrWhiteSpace($usr)) {
            [System.Windows.Forms.MessageBox]::Show('Target and Username are required.', 'Validation', 'OK', 'Warning')
            return
        }

        $typeFlag = if ($cmbType.SelectedIndex -eq 1) { '/generic' } else { '' }

        $result = if ($typeFlag -ne '') {
            cmdkey /generic:$tgt /user:$usr /pass:$pwd 2>&1 | Out-String
        } else {
            cmdkey /add:$tgt /user:$usr /pass:$pwd 2>&1 | Out-String
        }

        if ($result -match 'successfully') {
            $lblCredStatus.Text = "Credential added for $tgt"
            & $script:LoadCredentials
        } else {
            [System.Windows.Forms.MessageBox]::Show("Failed to add credential:`n$result", 'Error', 'OK', 'Error')
        }
    }
})

# --- Remove Credential ---
$btnRemoveCred.Add_Click({
    if ($dgvCredentials.SelectedRows.Count -eq 0) {
        [System.Windows.Forms.MessageBox]::Show('Please select a credential to remove.', 'No Selection', 'OK', 'Warning')
        return
    }

    $target = $dgvCredentials.SelectedRows[0].Cells['Target'].Value
    $confirm = [System.Windows.Forms.MessageBox]::Show("Remove credential for:`n$target`n`nThis cannot be undone.", 'Confirm Removal', 'YesNo', 'Warning')
    if ($confirm -eq 'Yes') {
        $result = cmdkey /delete:$target 2>&1 | Out-String
        if ($result -match 'successfully') {
            $lblCredStatus.Text = "Credential removed for $target"
            & $script:LoadCredentials
        } else {
            # Try with TERMSRV/ prefix if plain target failed
            $result2 = cmdkey /delete:TERMSRV/$target 2>&1 | Out-String
            if ($result2 -match 'successfully') {
                $lblCredStatus.Text = "Credential removed for $target"
                & $script:LoadCredentials
            } else {
                [System.Windows.Forms.MessageBox]::Show("Failed to remove credential:`n$result", 'Error', 'OK', 'Error')
            }
        }
    }
})

$tabCredentials.Controls.AddRange(@($grpCredList, $grpCredDetail))

# Load startup items, processes, and events when tabs are selected
$tabControl.Add_SelectedIndexChanged({
    if ($tabControl.SelectedTab -eq $tabPrinters) {
        if ($dgvPrinters.Rows.Count -eq 0) { & $script:RefreshPrinters }
    } elseif ($tabControl.SelectedTab -eq $tabServices) {
        if ($dgvServices.Rows.Count -eq 0) { & $script:RefreshServices }
    } elseif ($tabControl.SelectedTab -eq $tabSharedFolders) {
        & $script:RefreshShares
    } elseif ($tabControl.SelectedTab -eq $tabUserManagement) {
        if ($dgvUsers.Rows.Count -eq 0) { & $script:RefreshUsers }
    } elseif ($tabControl.SelectedTab -eq $tabSecurity) {
        if ([string]::IsNullOrWhiteSpace($lblDefenderStatus.Text)) {
            & $script:RefreshDefenderStatus
            & $script:RefreshThreats
        }
    } elseif ($tabControl.SelectedTab -eq $tabStartup) {
        & $script:LoadStartupItems
    } elseif ($tabControl.SelectedTab -eq $tabRunningApps) {
        & $script:LoadProcesses
    } elseif ($tabControl.SelectedTab -eq $tabEventViewer) {
        if ($dgvEvents.Rows.Count -eq 0) { & $script:LoadEvents }
    } elseif ($tabControl.SelectedTab -eq $tabCredentials) {
        if ($dgvCredentials.Rows.Count -eq 0) { & $script:LoadCredentials }
    }
})

# Add all tabs
$tabControl.TabPages.AddRange(@($tabSystemInfo, $tabNetwork, $tabNetTransfer, $tabPrinters, $tabServices, $tabSharedFolders, $tabRepair, $tabUserManagement, $tabSecurity, $tabStartup, $tabRunningApps, $tabEventViewer, $tabCredentials))
$form.Controls.Add($tabControl)

# Enable double-buffering on all DataGridViews for smooth scrolling
$form.Add_Load({
    $allControls = New-Object System.Collections.Generic.List[System.Windows.Forms.Control]
    $queue = New-Object System.Collections.Generic.Queue[System.Windows.Forms.Control]
    $queue.Enqueue($form)
    while ($queue.Count -gt 0) {
        $current = $queue.Dequeue()
        foreach ($child in $current.Controls) {
            if ($child -is [System.Windows.Forms.DataGridView]) {
                [DoubleBufferHelper]::EnableDoubleBuffering($child)
            }
            $queue.Enqueue($child)
        }
    }
})

# Resume layout and show form
$form.ResumeLayout($true)
$form.PerformLayout()

Update-Splash 'Ready!' 100
Start-Sleep -Milliseconds 300
$splash.Close()
$splash.Dispose()

# Password check
$requirePassword = $false
try { $requirePassword = -not [string]::IsNullOrWhiteSpace($script:Settings.AppPasswordHash) } catch {}
if ($requirePassword) {
    $loginOK = $false
    $attempts = 3
    while ($attempts -gt 0 -and -not $loginOK) {
        $loginForm = New-Object System.Windows.Forms.Form
        $loginForm.Text = 'WinToolkit - Password Required'
        $loginForm.Size = New-Object System.Drawing.Size(350, 170)
        $loginForm.StartPosition = 'CenterScreen'
        $loginForm.FormBorderStyle = 'FixedDialog'
        $loginForm.MaximizeBox = $false
        $loginForm.MinimizeBox = $false

        $lblLogin = New-Object System.Windows.Forms.Label
        $lblLogin.Text = "Enter password ($attempts attempts remaining):"
        $lblLogin.Location = New-Object System.Drawing.Point(20, 15)
        $lblLogin.Size = New-Object System.Drawing.Size(290, 20)
        $loginForm.Controls.Add($lblLogin)

        $txtLogin = New-Object System.Windows.Forms.TextBox
        $txtLogin.Location = New-Object System.Drawing.Point(20, 40)
        $txtLogin.Size = New-Object System.Drawing.Size(290, 20)
        $txtLogin.UseSystemPasswordChar = $true
        $loginForm.Controls.Add($txtLogin)

        $btnLoginOK = New-Object System.Windows.Forms.Button
        $btnLoginOK.Text = 'OK'
        $btnLoginOK.Size = New-Object System.Drawing.Size(80, 30)
        $btnLoginOK.Location = New-Object System.Drawing.Point(80, 80)
        $btnLoginOK.DialogResult = 'OK'
        $loginForm.Controls.Add($btnLoginOK)
        $loginForm.AcceptButton = $btnLoginOK

        $btnLoginCancel = New-Object System.Windows.Forms.Button
        $btnLoginCancel.Text = 'Cancel'
        $btnLoginCancel.Size = New-Object System.Drawing.Size(80, 30)
        $btnLoginCancel.Location = New-Object System.Drawing.Point(175, 80)
        $btnLoginCancel.DialogResult = 'Cancel'
        $loginForm.Controls.Add($btnLoginCancel)

        if ($loginForm.ShowDialog() -ne 'OK') {
            $loginForm.Dispose()
            $form.Dispose()
            exit
        }
        $inputHash = [BitConverter]::ToString(
            [System.Security.Cryptography.SHA256]::Create().ComputeHash(
                [System.Text.Encoding]::UTF8.GetBytes($txtLogin.Text)
            )
        ) -replace '-', ''
        if ($inputHash -eq $script:Settings.AppPasswordHash) {
            $loginOK = $true
        } else {
            $attempts--
            if ($attempts -le 0) {
                [System.Windows.Forms.MessageBox]::Show('Too many failed attempts. Application will close.', 'Access Denied', 'OK', 'Error')
            } else {
                [System.Windows.Forms.MessageBox]::Show('Incorrect password.', 'Error', 'OK', 'Warning')
            }
        }
        $loginForm.Dispose()
    }
    if (-not $loginOK) {
        $form.Dispose()
        exit
    }
}

[void]$form.ShowDialog()

# Cleanup
$form.Dispose()
