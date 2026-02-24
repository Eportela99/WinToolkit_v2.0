#=======================================================
#  WinToolkit v2.0 - Home Screen Module
#=======================================================

function New-HomeScreen {
    <#
    .SYNOPSIS
        Creates the home screen panel with navigation buttons to each module view.
        Returns the panel control.
    #>
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [hashtable]$NavigationCallbacks   # e.g. @{ Details = { ... }; NetworkTools = { ... } }
    )

    # Store callbacks in script scope so closures can access them
    $script:NavCallbacks = $NavigationCallbacks

    $panel = New-Object System.Windows.Forms.Panel
    $panel.Location = New-Object System.Drawing.Point(0, 0)
    $panel.Size = New-Object System.Drawing.Size(1184, 761)
    $panel.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    # --- Header area ---
    $pnlBanner = New-Object System.Windows.Forms.Panel
    $pnlBanner.Size = New-Object System.Drawing.Size(1184, 100)
    $pnlBanner.Location = New-Object System.Drawing.Point(0, 0)
    $pnlBanner.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)

    $lblWelcome = New-Object System.Windows.Forms.Label
    $lblWelcome.Text = 'WinToolkit v2.0'
    $lblWelcome.Font = New-Object System.Drawing.Font('Segoe UI', 22, [System.Drawing.FontStyle]::Bold)
    $lblWelcome.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
    $lblWelcome.TextAlign = 'MiddleCenter'
    $lblWelcome.Size = New-Object System.Drawing.Size(1184, 48)
    $lblWelcome.Location = New-Object System.Drawing.Point(0, 10)
    $pnlBanner.Controls.Add($lblWelcome)

    $lblSubtitle = New-Object System.Windows.Forms.Label
    $lblSubtitle.Text = "System Administration Toolkit  |  $($env:COMPUTERNAME)  |  $($env:USERNAME)"
    $lblSubtitle.Font = New-Object System.Drawing.Font('Segoe UI', 10)
    $lblSubtitle.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $lblSubtitle.TextAlign = 'MiddleCenter'
    $lblSubtitle.Size = New-Object System.Drawing.Size(1184, 25)
    $lblSubtitle.Location = New-Object System.Drawing.Point(0, 58)
    $pnlBanner.Controls.Add($lblSubtitle)

    $panel.Controls.Add($pnlBanner)

    # --- Section label ---
    $lblSelect = New-Object System.Windows.Forms.Label
    $lblSelect.Text = 'Select a Module'
    $lblSelect.Font = New-Object System.Drawing.Font('Segoe UI', 14)
    $lblSelect.ForeColor = [System.Drawing.Color]::FromArgb(160, 165, 180)
    $lblSelect.TextAlign = 'MiddleCenter'
    $lblSelect.Size = New-Object System.Drawing.Size(1184, 35)
    $lblSelect.Location = New-Object System.Drawing.Point(0, 125)
    $panel.Controls.Add($lblSelect)

    # ========== Button cards layout (4 columns, dynamic rows) ==========
    # Card: 240w x 75h, gap 24px, 4 per row = 4x4 grid (16 modules)
    # Total width: 240*4 + 24*3 = 1032 -> margin = (1184-1032)/2 = 76
    $cardW = 240; $cardH = 75; $cardGap = 24; $rowGap = 36
    $row1Y = 160
    $colsPerRow = 4

    # Module definitions: Text, Key, Color (R,G,B), HoverColor (R,G,B), Description
    $modules = @(
        @{T='Details';           K='Details';           C=@(80,160,255);  H=@(60,130,220);  D='Hardware & software inventory, CPU, GPU, RAM, drives.'}
        @{T='Network Tools';     K='NetworkTools';      C=@(40,180,120);  H=@(30,150,100);  D='IP/port scanner, ping, tracert, DNS, WOL, RDP.'}
        @{T='Printer Tools';     K='PrinterTools';      C=@(200,140,60);  H=@(170,115,45);  D='Printers, drivers, ports, queue, spooler mgmt.'}
        @{T='Running Apps';      K='RunningApps';       C=@(220,80,80);   H=@(180,60,60);   D='Process manager, end task, priority, file location.'}
        @{T='Startup';           K='Startup';           C=@(180,120,220); H=@(150,95,190);  D='Startup programs, enable/disable, registry entries.'}
        @{T='Services';          K='Services';          C=@(60,180,200);  H=@(45,150,170);  D='Windows services, start/stop/restart, filter.'}
        @{T='Event Viewer';      K='EventViewer';       C=@(220,160,60);  H=@(190,135,45);  D='System/App/Security logs, filter by date & level.'}
        @{T='Credentials';       K='Credentials';       C=@(100,180,100); H=@(75,150,75);   D='Credential Manager, add/remove, domain & generic.'}
        @{T='Users';             K='Users';             C=@(200,100,160); H=@(170,75,135);  D='Local users, groups, passwords, auto logon.'}
        @{T='Shared Folders';    K='SharedFolders';     C=@(100,140,180); H=@(75,115,155);  D='SMB shares, permissions, sessions.'}
        @{T='Task Scheduler';    K='TaskScheduler';     C=@(60,180,170);  H=@(45,150,140);  D='Scheduled tasks, create/enable/disable, export.'}
        @{T='PC Repair';         K='PCRepair';          C=@(220,100,50);  H=@(190,80,40);   D='DISM, SFC, chkdsk, battery, network reset.'}
        @{T='Installed Software';K='InstalledSoftware'; C=@(180,90,160);  H=@(150,70,135);  D='Uninstall programs with deep registry cleanup.'}
        @{T='Windows Update';    K='WindowsUpdate';     C=@(70,140,210);  H=@(55,115,180);  D='Update history, uninstall updates, pause/resume.'}
        @{T='Network Transfer';  K='NetworkTransfer';   C=@(50,160,130);  H=@(40,130,105);  D='Transfer files/folders to remote computers.'}
        @{T='Shortcuts';         K='Shortcuts';         C=@(120,180,80);  H=@(95,150,60);   D='Quick access to Windows tools and utilities.'}
        @{T='Health Snapshot';  K='HealthSnapshot';    C=@(60,190,120);  H=@(45,160,95);   D='System health, disk, CPU, RAM, events, updates.'}
        @{T='Security Baseline';K='SecurityBaseline';  C=@(200,70,70);   H=@(170,55,55);   D='Harden system, firewall, defender, audit, UAC.'}
        @{T='Fleet Manager';    K='FleetManager';      C=@(140,100,220); H=@(115,80,190);  D='Remote execution, multi-PC management, reports.'}
        @{T='Compliance';       K='Compliance';        C=@(60,140,200);  H=@(45,115,170);  D='Fleet compliance summary, security posture.'}
    )

    for ($i = 0; $i -lt $modules.Count; $i++) {
        $m = $modules[$i]
        $col = [int]($i % $colsPerRow)
        $row = [int][math]::Floor($i / $colsPerRow)
        # Center each row: calculate items in this row for centering
        $itemsInThisRow = [math]::Min($colsPerRow, $modules.Count - $row * $colsPerRow)
        $rowStartX = [math]::Floor((1184 - ($cardW * $itemsInThisRow + $cardGap * ($itemsInThisRow - 1))) / 2)
        $x = $rowStartX + $col * ($cardW + $cardGap)
        $y = $row1Y + $row * ($cardH + $rowGap)

        $btn = New-Object System.Windows.Forms.Button
        $btn.Text = $m.T
        $btn.Font = New-Object System.Drawing.Font('Segoe UI', 12, [System.Drawing.FontStyle]::Bold)
        $btn.ForeColor = [System.Drawing.Color]::White
        $btn.BackColor = [System.Drawing.Color]::FromArgb($m.C[0], $m.C[1], $m.C[2])
        $btn.FlatStyle = 'Flat'; $btn.FlatAppearance.BorderSize = 0
        $btn.Size = New-Object System.Drawing.Size($cardW, $cardH)
        $btn.Location = New-Object System.Drawing.Point($x, $y)
        $btn.Cursor = 'Hand'; $btn.TextAlign = 'MiddleCenter'
        $btn.Tag = $m.K

        $btn.Add_Click({
            $key = $this.Tag
            if ($script:NavCallbacks.ContainsKey($key)) { & $script:NavCallbacks[$key] }
        })

        # Store hover colors in AccessibleDescription to avoid closure issues
        $btn.AccessibleDescription = "$($m.H[0]),$($m.H[1]),$($m.H[2])|$($m.C[0]),$($m.C[1]),$($m.C[2])"
        $btn.Add_MouseEnter({
            $parts = $this.AccessibleDescription -split '\|'
            $rgb = $parts[0] -split ','
            $this.BackColor = [System.Drawing.Color]::FromArgb([int]$rgb[0], [int]$rgb[1], [int]$rgb[2])
        })
        $btn.Add_MouseLeave({
            $parts = $this.AccessibleDescription -split '\|'
            $rgb = $parts[1] -split ','
            $this.BackColor = [System.Drawing.Color]::FromArgb([int]$rgb[0], [int]$rgb[1], [int]$rgb[2])
        })
        $panel.Controls.Add($btn)

        # Description label
        $lbl = New-Object System.Windows.Forms.Label
        $lbl.Text = $m.D
        $lbl.Font = New-Object System.Drawing.Font('Segoe UI', 8)
        $lbl.ForeColor = [System.Drawing.Color]::FromArgb(130, 135, 155)
        $lbl.TextAlign = 'TopCenter'
        $lbl.Size = New-Object System.Drawing.Size($cardW, 32)
        $lbl.Location = New-Object System.Drawing.Point($x, ($y + $cardH + 5))
        $panel.Controls.Add($lbl)
    }

    # --- Password Protection Buttons (bottom-left) ---
    $btnSetPass = New-Object System.Windows.Forms.Button
    $btnSetPass.Text = 'Set Password'
    $btnSetPass.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnSetPass.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $btnSetPass.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnSetPass.FlatStyle = 'Flat'; $btnSetPass.FlatAppearance.BorderSize = 1
    $btnSetPass.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(60, 65, 80)
    $btnSetPass.Size = New-Object System.Drawing.Size(100, 24)
    $btnSetPass.Location = New-Object System.Drawing.Point(10, 733)
    $btnSetPass.Cursor = 'Hand'
    $btnSetPass.Add_Click({
        $passForm = New-Object System.Windows.Forms.Form
        $passForm.Text = 'Set App Password'
        $passForm.Size = New-Object System.Drawing.Size(380, 220)
        $passForm.StartPosition = 'CenterParent'
        $passForm.FormBorderStyle = 'FixedDialog'
        $passForm.MaximizeBox = $false; $passForm.MinimizeBox = $false
        $passForm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)

        $lblNewPass = New-Object System.Windows.Forms.Label
        $lblNewPass.Text = 'New Password:'
        $lblNewPass.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblNewPass.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblNewPass.Location = New-Object System.Drawing.Point(20, 15); $lblNewPass.Size = New-Object System.Drawing.Size(320, 20)
        $passForm.Controls.Add($lblNewPass)

        $txtNewPass = New-Object System.Windows.Forms.TextBox
        $txtNewPass.Location = New-Object System.Drawing.Point(20, 38); $txtNewPass.Size = New-Object System.Drawing.Size(320, 22)
        $txtNewPass.UseSystemPasswordChar = $true
        $txtNewPass.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $txtNewPass.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $passForm.Controls.Add($txtNewPass)

        $lblConfirm = New-Object System.Windows.Forms.Label
        $lblConfirm.Text = 'Confirm Password:'
        $lblConfirm.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $lblConfirm.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $lblConfirm.Location = New-Object System.Drawing.Point(20, 68); $lblConfirm.Size = New-Object System.Drawing.Size(320, 20)
        $passForm.Controls.Add($lblConfirm)

        $txtConfirm = New-Object System.Windows.Forms.TextBox
        $txtConfirm.Location = New-Object System.Drawing.Point(20, 91); $txtConfirm.Size = New-Object System.Drawing.Size(320, 22)
        $txtConfirm.UseSystemPasswordChar = $true
        $txtConfirm.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $txtConfirm.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $passForm.Controls.Add($txtConfirm)

        $btnSavePass = New-Object System.Windows.Forms.Button
        $btnSavePass.Text = 'Save'
        $btnSavePass.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnSavePass.ForeColor = [System.Drawing.Color]::White
        $btnSavePass.BackColor = [System.Drawing.Color]::FromArgb(50, 150, 80)
        $btnSavePass.FlatStyle = 'Flat'; $btnSavePass.FlatAppearance.BorderSize = 0
        $btnSavePass.Size = New-Object System.Drawing.Size(100, 30)
        $btnSavePass.Location = New-Object System.Drawing.Point(80, 135)
        $passForm.Controls.Add($btnSavePass)
        $passForm.AcceptButton = $btnSavePass

        $btnCancelPass = New-Object System.Windows.Forms.Button
        $btnCancelPass.Text = 'Cancel'
        $btnCancelPass.Font = New-Object System.Drawing.Font('Segoe UI', 9)
        $btnCancelPass.ForeColor = [System.Drawing.Color]::White
        $btnCancelPass.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 100)
        $btnCancelPass.FlatStyle = 'Flat'; $btnCancelPass.FlatAppearance.BorderSize = 0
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
            [System.Windows.Forms.MessageBox]::Show('Password set. It will be required next time you open the app.', 'Password Set', 'OK', 'Information')
            $passForm.Close()
        })

        $passForm.ShowDialog() | Out-Null
        $passForm.Dispose()
    })
    $panel.Controls.Add($btnSetPass)

    $btnRemovePass = New-Object System.Windows.Forms.Button
    $btnRemovePass.Text = 'Remove Password'
    $btnRemovePass.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $btnRemovePass.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $btnRemovePass.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRemovePass.FlatStyle = 'Flat'; $btnRemovePass.FlatAppearance.BorderSize = 1
    $btnRemovePass.FlatAppearance.BorderColor = [System.Drawing.Color]::FromArgb(60, 65, 80)
    $btnRemovePass.Size = New-Object System.Drawing.Size(115, 24)
    $btnRemovePass.Location = New-Object System.Drawing.Point(115, 733)
    $btnRemovePass.Cursor = 'Hand'
    $btnRemovePass.Add_Click({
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
    $panel.Controls.Add($btnRemovePass)

    # --- Footer ---
    $lblFooter = New-Object System.Windows.Forms.Label
    $lblFooter.Text = 'Created By Enrique_P.F  |  Version 2.0  |  Modular Architecture'
    $lblFooter.Font = New-Object System.Drawing.Font('Segoe UI', 8, [System.Drawing.FontStyle]::Italic)
    $lblFooter.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $lblFooter.TextAlign = 'MiddleCenter'
    $lblFooter.Size = New-Object System.Drawing.Size(1184, 20)
    $lblFooter.Location = New-Object System.Drawing.Point(0, 735)
    $panel.Controls.Add($lblFooter)

    return $panel
}
