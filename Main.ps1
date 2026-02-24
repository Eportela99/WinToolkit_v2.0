#=======================================================
#====== Created By Enrique_P.F | WinToolkit_v2.0 ======
#========== Requires: Run as Administrator =============
#========== Requires: PowerShell 5.1+ ==================
#=======================================================

# ---------- Detect if running as compiled EXE ----------
$script:IsCompiledExe = $false
$script:ExePath = ''
try {
    $proc = [System.Diagnostics.Process]::GetCurrentProcess()
    $script:ExePath = $proc.MainModule.FileName
    if ($script:ExePath -match '\.exe$' -and $script:ExePath -notmatch 'powershell|pwsh') {
        $script:IsCompiledExe = $true
    }
} catch { }

# ---------- Self-elevate if not running as Administrator ----------
$private:isElevated = $false
try {
    $private:isElevated = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
} catch { }

if (-not $private:isElevated) {
    try {
        if ($script:IsCompiledExe) {
            Start-Process -FilePath $script:ExePath -Verb RunAs
        } else {
            $private:scriptPath = $MyInvocation.MyCommand.Path
            if (-not $private:scriptPath) { $private:scriptPath = $PSCommandPath }
            Start-Process powershell.exe -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$private:scriptPath`"" -Verb RunAs
        }
    } catch {
        Add-Type -AssemblyName System.Windows.Forms -ErrorAction SilentlyContinue
        [System.Windows.Forms.MessageBox]::Show(
            "This tool requires Administrator privileges.`nPlease right-click and select 'Run as Administrator'.",
            'WinToolkit v2.0', 'OK', 'Warning')
    }
    exit
}

# Suppress non-critical errors for cleaner UI experience
Set-StrictMode -Off
$ErrorActionPreference = 'SilentlyContinue'

# ---------- Load .NET assemblies ----------
Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()
[System.Windows.Forms.Application]::SetCompatibleTextRenderingDefault($false)

# Double-buffering for flicker-free rendering + DPI awareness
try {
    [void][DoubleBufferHelper]
} catch {
    Add-Type @'
using System;
using System.Windows.Forms;
using System.Reflection;
using System.Runtime.InteropServices;
public class DoubleBufferHelper {
    public static void EnableDoubleBuffering(Control control) {
        typeof(Control).InvokeMember("DoubleBuffered",
            BindingFlags.SetProperty | BindingFlags.Instance | BindingFlags.NonPublic,
            null, control, new object[] { true });
    }
}
public class DPIAware {
    [DllImport("user32.dll")]
    public static extern bool SetProcessDPIAware();
}
'@
}

# ---------- Enable DPI awareness for 4K / high-DPI displays ----------
try { [DPIAware]::SetProcessDPIAware() } catch { }

# ---------- Resolve module paths ----------
$script:ScriptRoot = $null
if ($script:IsCompiledExe) {
    $script:ScriptRoot = Split-Path -Parent $script:ExePath
}
if (-not $script:ScriptRoot) { $script:ScriptRoot = $PSScriptRoot }
if (-not $script:ScriptRoot) { $script:ScriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path }
if (-not $script:ScriptRoot) { $script:ScriptRoot = [System.IO.Path]::GetDirectoryName([System.Reflection.Assembly]::GetExecutingAssembly().Location) }
if (-not $script:ScriptRoot) { $script:ScriptRoot = (Get-Location).Path }
$modulesPath = Join-Path $script:ScriptRoot 'modules'

# Verify modules folder exists
if (-not (Test-Path $modulesPath)) {
    [System.Windows.Forms.MessageBox]::Show(
        "Modules folder not found at:`n$modulesPath`n`nThe 'modules' folder must be in the same directory as the application.",
        'WinToolkit v2.0 - Error', 'OK', 'Error')
    exit 1
}

# ---------- Settings (persistent config for shortcuts, password, etc.) ----------
$script:SettingsPath = [System.IO.Path]::Combine($env:APPDATA, 'WinToolkit_v2')
$script:SettingsFile = [System.IO.Path]::Combine($script:SettingsPath, 'settings.json')
if (-not (Test-Path $script:SettingsPath)) {
    New-Item -ItemType Directory -Path $script:SettingsPath -Force | Out-Null
}

function Load-Settings {
    if (Test-Path $script:SettingsFile) {
        try {
            $content = Get-Content $script:SettingsFile -Raw -ErrorAction Stop
            return $content | ConvertFrom-Json
        } catch {
            return @{ CustomShortcuts = @(); AppPasswordHash = '' }
        }
    }
    return @{ CustomShortcuts = @(); AppPasswordHash = '' }
}

function Save-Settings {
    param($settings)
    $settings | ConvertTo-Json -Depth 10 | Set-Content $script:SettingsFile -Force -ErrorAction SilentlyContinue
}

$script:Settings = Load-Settings

# ---------- Load modules ----------
. (Join-Path $modulesPath 'Logging.ps1')
. (Join-Path $modulesPath 'SplashScreen.ps1')
. (Join-Path $modulesPath 'HomeScreen.ps1')
. (Join-Path $modulesPath 'DetailsView.ps1')
. (Join-Path $modulesPath 'NetworkTools.ps1')
. (Join-Path $modulesPath 'PrinterTools.ps1')
. (Join-Path $modulesPath 'RunningApps.ps1')
. (Join-Path $modulesPath 'StartupPrograms.ps1')
. (Join-Path $modulesPath 'Services.ps1')
. (Join-Path $modulesPath 'EventViewer.ps1')
. (Join-Path $modulesPath 'CredentialManager.ps1')
. (Join-Path $modulesPath 'UserManagement.ps1')
. (Join-Path $modulesPath 'SharedFolders.ps1')
. (Join-Path $modulesPath 'TaskScheduler.ps1')
. (Join-Path $modulesPath 'PCRepair.ps1')
. (Join-Path $modulesPath 'InstalledSoftware.ps1')
. (Join-Path $modulesPath 'WindowsUpdate.ps1')
. (Join-Path $modulesPath 'NetworkTransfer.ps1')
. (Join-Path $modulesPath 'WindowsShortcuts.ps1')
. (Join-Path $modulesPath 'HealthSnapshot.ps1')
. (Join-Path $modulesPath 'SecurityBaseline.ps1')
. (Join-Path $modulesPath 'FleetManager.ps1')
. (Join-Path $modulesPath 'ComplianceDashboard.ps1')

# ---------- Show Splash ----------
$splashCtrl = Show-SplashScreen
Update-Splash -SplashControls $splashCtrl -Status 'Initializing logging...' -Percent 5
Initialize-WTLogging
Update-Splash -SplashControls $splashCtrl -Status 'Loading modules...' -Percent 10

# ---------- Create Main Form ----------
Update-Splash -SplashControls $splashCtrl -Status 'Building main window...' -Percent 20

$form = New-Object System.Windows.Forms.Form
$form.Text = 'Created By Enrique_P.F | WinToolkit_v2.0'
$form.Size = New-Object System.Drawing.Size(1200, 800)
$form.StartPosition = 'CenterScreen'
$form.FormBorderStyle = 'FixedSingle'
$form.MaximizeBox = $false
$form.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
$form.AutoScaleMode = [System.Windows.Forms.AutoScaleMode]::Dpi
$form.AutoScaleDimensions = New-Object System.Drawing.SizeF(96, 96)
$form.SuspendLayout()
[DoubleBufferHelper]::EnableDoubleBuffering($form)

# ---------- Build Details View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Querying system hardware...' -Percent 35

$script:DetailsPanel = New-DetailsPanel -ParentForm $form -OnBack {
    $script:DetailsPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Network Tools View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading network tools...' -Percent 55

$script:NetworkPanel = New-NetworkToolsPanel -ParentForm $form -OnBack {
    $script:NetworkPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Printer Tools View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading printer tools...' -Percent 65

$script:PrinterPanel = New-PrinterToolsPanel -ParentForm $form -OnBack {
    $script:PrinterPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Running Apps View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading running apps...' -Percent 68

$script:RunningAppsPanel = New-RunningAppsPanel -ParentForm $form -OnBack {
    $script:RunningAppsPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Startup Programs View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading startup programs...' -Percent 72

$script:StartupPanel = New-StartupPanel -ParentForm $form -OnBack {
    $script:StartupPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Services View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading services...' -Percent 76

$script:ServicesPanel = New-ServicesPanel -ParentForm $form -OnBack {
    $script:ServicesPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Event Viewer View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading event viewer...' -Percent 80

$script:EventViewerPanel = New-EventViewerPanel -ParentForm $form -OnBack {
    $script:EventViewerPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Credential Manager View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading credential manager...' -Percent 84

$script:CredentialPanel = New-CredentialManagerPanel -ParentForm $form -OnBack {
    $script:CredentialPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build User Management View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading user management...' -Percent 87

$script:UsersPanel = New-UserManagementPanel -ParentForm $form -OnBack {
    $script:UsersPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Shared Folders View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading shared folders...' -Percent 82

$script:SharedFoldersPanel = New-SharedFoldersPanel -ParentForm $form -OnBack {
    $script:SharedFoldersPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Task Scheduler View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading task scheduler...' -Percent 84

$script:TaskSchedulerPanel = New-TaskSchedulerPanel -ParentForm $form -OnBack {
    $script:TaskSchedulerPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build PC Repair View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading PC repair tools...' -Percent 86

$script:PCRepairPanel = New-PCRepairPanel -ParentForm $form -OnBack {
    $script:PCRepairPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Installed Software View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading installed software...' -Percent 88

$script:InstalledSoftwarePanel = New-InstalledSoftwarePanel -ParentForm $form -OnBack {
    $script:InstalledSoftwarePanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Windows Update View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading windows update...' -Percent 89

$script:WindowsUpdatePanel = New-WindowsUpdatePanel -ParentForm $form -OnBack {
    $script:WindowsUpdatePanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Network Transfer View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading network transfer...' -Percent 90

$script:NetworkTransferPanel = New-NetworkTransferPanel -ParentForm $form -OnBack {
    $script:NetworkTransferPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Windows Shortcuts View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading shortcuts...' -Percent 91

$script:ShortcutsPanel = New-WindowsShortcutsPanel -ParentForm $form -OnBack {
    $script:ShortcutsPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Health Snapshot View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading health snapshot...' -Percent 93

$script:HealthSnapshotPanel = New-HealthSnapshotPanel -ParentForm $form -OnBack {
    $script:HealthSnapshotPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Security Baseline View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading security baseline...' -Percent 94

$script:SecurityBaselinePanel = New-SecurityBaselinePanel -ParentForm $form -OnBack {
    $script:SecurityBaselinePanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Fleet Manager View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading fleet manager...' -Percent 96

$script:FleetManagerPanel = New-FleetManagerPanel -ParentForm $form -OnBack {
    $script:FleetManagerPanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Compliance Dashboard View ----------
Update-Splash -SplashControls $splashCtrl -Status 'Loading compliance dashboard...' -Percent 97

$script:CompliancePanel = New-ComplianceDashboardPanel -ParentForm $form -OnBack {
    $script:CompliancePanel.Visible = $false
    $script:HomePanel.Visible = $true
    $script:HomePanel.BringToFront()
}

# ---------- Build Home Screen ----------
Update-Splash -SplashControls $splashCtrl -Status 'Building home screen...' -Percent 98

$script:HomePanel = New-HomeScreen -ParentForm $form -NavigationCallbacks @{
    Details = {
        $script:HomePanel.Visible = $false
        $script:DetailsPanel.Visible = $true
        $script:DetailsPanel.BringToFront()
    }
    NetworkTools = {
        $script:HomePanel.Visible = $false
        $script:NetworkPanel.Visible = $true
        $script:NetworkPanel.BringToFront()
    }
    PrinterTools = {
        $script:HomePanel.Visible = $false
        $script:PrinterPanel.Visible = $true
        $script:PrinterPanel.BringToFront()
    }
    RunningApps = {
        $script:HomePanel.Visible = $false
        $script:RunningAppsPanel.Visible = $true
        $script:RunningAppsPanel.BringToFront()
    }
    Startup = {
        $script:HomePanel.Visible = $false
        $script:StartupPanel.Visible = $true
        $script:StartupPanel.BringToFront()
    }
    Services = {
        $script:HomePanel.Visible = $false
        $script:ServicesPanel.Visible = $true
        $script:ServicesPanel.BringToFront()
    }
    EventViewer = {
        $script:HomePanel.Visible = $false
        $script:EventViewerPanel.Visible = $true
        $script:EventViewerPanel.BringToFront()
    }
    Credentials = {
        $script:HomePanel.Visible = $false
        $script:CredentialPanel.Visible = $true
        $script:CredentialPanel.BringToFront()
    }
    Users = {
        $script:HomePanel.Visible = $false
        $script:UsersPanel.Visible = $true
        $script:UsersPanel.BringToFront()
    }
    SharedFolders = {
        $script:HomePanel.Visible = $false
        $script:SharedFoldersPanel.Visible = $true
        $script:SharedFoldersPanel.BringToFront()
    }
    TaskScheduler = {
        $script:HomePanel.Visible = $false
        $script:TaskSchedulerPanel.Visible = $true
        $script:TaskSchedulerPanel.BringToFront()
    }
    PCRepair = {
        $script:HomePanel.Visible = $false
        $script:PCRepairPanel.Visible = $true
        $script:PCRepairPanel.BringToFront()
    }
    InstalledSoftware = {
        $script:HomePanel.Visible = $false
        $script:InstalledSoftwarePanel.Visible = $true
        $script:InstalledSoftwarePanel.BringToFront()
    }
    WindowsUpdate = {
        $script:HomePanel.Visible = $false
        $script:WindowsUpdatePanel.Visible = $true
        $script:WindowsUpdatePanel.BringToFront()
    }
    NetworkTransfer = {
        $script:HomePanel.Visible = $false
        $script:NetworkTransferPanel.Visible = $true
        $script:NetworkTransferPanel.BringToFront()
    }
    Shortcuts = {
        $script:HomePanel.Visible = $false
        $script:ShortcutsPanel.Visible = $true
        $script:ShortcutsPanel.BringToFront()
    }
    HealthSnapshot = {
        $script:HomePanel.Visible = $false
        $script:HealthSnapshotPanel.Visible = $true
        $script:HealthSnapshotPanel.BringToFront()
    }
    SecurityBaseline = {
        $script:HomePanel.Visible = $false
        $script:SecurityBaselinePanel.Visible = $true
        $script:SecurityBaselinePanel.BringToFront()
    }
    FleetManager = {
        $script:HomePanel.Visible = $false
        $script:FleetManagerPanel.Visible = $true
        $script:FleetManagerPanel.BringToFront()
    }
    Compliance = {
        $script:HomePanel.Visible = $false
        $script:CompliancePanel.Visible = $true
        $script:CompliancePanel.BringToFront()
    }
}

# ---------- Add panels to form ----------
$form.Controls.Add($script:DetailsPanel)
$form.Controls.Add($script:NetworkPanel)
$form.Controls.Add($script:PrinterPanel)
$form.Controls.Add($script:RunningAppsPanel)
$form.Controls.Add($script:StartupPanel)
$form.Controls.Add($script:ServicesPanel)
$form.Controls.Add($script:EventViewerPanel)
$form.Controls.Add($script:CredentialPanel)
$form.Controls.Add($script:UsersPanel)
$form.Controls.Add($script:SharedFoldersPanel)
$form.Controls.Add($script:TaskSchedulerPanel)
$form.Controls.Add($script:PCRepairPanel)
$form.Controls.Add($script:InstalledSoftwarePanel)
$form.Controls.Add($script:WindowsUpdatePanel)
$form.Controls.Add($script:NetworkTransferPanel)
$form.Controls.Add($script:ShortcutsPanel)
$form.Controls.Add($script:HealthSnapshotPanel)
$form.Controls.Add($script:SecurityBaselinePanel)
$form.Controls.Add($script:FleetManagerPanel)
$form.Controls.Add($script:CompliancePanel)
$form.Controls.Add($script:HomePanel)

# Home screen visible by default
$script:HomePanel.Visible = $true
$script:DetailsPanel.Visible = $false
$script:NetworkPanel.Visible = $false
$script:PrinterPanel.Visible = $false
$script:RunningAppsPanel.Visible = $false
$script:StartupPanel.Visible = $false
$script:ServicesPanel.Visible = $false
$script:EventViewerPanel.Visible = $false
$script:CredentialPanel.Visible = $false
$script:UsersPanel.Visible = $false
$script:SharedFoldersPanel.Visible = $false
$script:TaskSchedulerPanel.Visible = $false
$script:PCRepairPanel.Visible = $false
$script:InstalledSoftwarePanel.Visible = $false
$script:WindowsUpdatePanel.Visible = $false
$script:NetworkTransferPanel.Visible = $false
$script:ShortcutsPanel.Visible = $false
$script:HealthSnapshotPanel.Visible = $false
$script:SecurityBaselinePanel.Visible = $false
$script:FleetManagerPanel.Visible = $false
$script:CompliancePanel.Visible = $false
$script:HomePanel.BringToFront()

# Enable double-buffering on all DataGridViews for smooth scrolling
$form.Add_Load({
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

$form.ResumeLayout($true)
$form.PerformLayout()

# ---------- Handle small screens (VMs, low resolution) ----------
$screen = [System.Windows.Forms.Screen]::PrimaryScreen.WorkingArea
if ($form.Width -gt $screen.Width -or $form.Height -gt $screen.Height) {
    $form.FormBorderStyle = 'Sizable'
    $form.AutoScroll = $true
    $form.Size = New-Object System.Drawing.Size(
        [math]::Min($form.Width, $screen.Width),
        [math]::Min($form.Height, $screen.Height)
    )
}

# ---------- Close splash and show form ----------
Update-Splash -SplashControls $splashCtrl -Status 'Ready!' -Percent 100
Start-Sleep -Milliseconds 300
Close-SplashScreen -SplashControls $splashCtrl

# ---------- Password check ----------
$requirePassword = $false
try { $requirePassword = -not [string]::IsNullOrWhiteSpace($script:Settings.AppPasswordHash) } catch {}
if ($requirePassword) {
    $loginOK = $false
    $attempts = 3
    while ($attempts -gt 0 -and -not $loginOK) {
        $loginForm = New-Object System.Windows.Forms.Form
        $loginForm.Text = 'WinToolkit - Password Required'
        $loginForm.Size = New-Object System.Drawing.Size(370, 180)
        $loginForm.StartPosition = 'CenterScreen'
        $loginForm.FormBorderStyle = 'FixedDialog'
        $loginForm.MaximizeBox = $false; $loginForm.MinimizeBox = $false
        $loginForm.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $loginForm.TopMost = $true

        $lblLogin = New-Object System.Windows.Forms.Label
        $lblLogin.Text = "Enter password ($attempts attempts remaining):"
        $lblLogin.Font = New-Object System.Drawing.Font('Segoe UI', 10)
        $lblLogin.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblLogin.Location = New-Object System.Drawing.Point(20, 15)
        $lblLogin.Size = New-Object System.Drawing.Size(310, 24)
        $loginForm.Controls.Add($lblLogin)

        $txtLogin = New-Object System.Windows.Forms.TextBox
        $txtLogin.Location = New-Object System.Drawing.Point(20, 45)
        $txtLogin.Size = New-Object System.Drawing.Size(310, 22)
        $txtLogin.UseSystemPasswordChar = $true
        $txtLogin.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $txtLogin.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $loginForm.Controls.Add($txtLogin)

        $btnLoginOK = New-Object System.Windows.Forms.Button
        $btnLoginOK.Text = 'OK'
        $btnLoginOK.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnLoginOK.ForeColor = [System.Drawing.Color]::White
        $btnLoginOK.BackColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
        $btnLoginOK.FlatStyle = 'Flat'; $btnLoginOK.FlatAppearance.BorderSize = 0
        $btnLoginOK.Size = New-Object System.Drawing.Size(90, 32)
        $btnLoginOK.Location = New-Object System.Drawing.Point(80, 90)
        $btnLoginOK.DialogResult = 'OK'
        $loginForm.Controls.Add($btnLoginOK)
        $loginForm.AcceptButton = $btnLoginOK

        $btnLoginCancel = New-Object System.Windows.Forms.Button
        $btnLoginCancel.Text = 'Cancel'
        $btnLoginCancel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnLoginCancel.ForeColor = [System.Drawing.Color]::White
        $btnLoginCancel.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
        $btnLoginCancel.FlatStyle = 'Flat'; $btnLoginCancel.FlatAppearance.BorderSize = 0
        $btnLoginCancel.Size = New-Object System.Drawing.Size(90, 32)
        $btnLoginCancel.Location = New-Object System.Drawing.Point(185, 90)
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
$form.Dispose()
