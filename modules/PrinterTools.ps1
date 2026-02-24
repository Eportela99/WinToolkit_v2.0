#=======================================================
#  WinToolkit v2.0 - Printer Tools Module
#=======================================================

function New-PrinterToolsPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:PTOnBack = $OnBack

    # ==================== Main Panel ====================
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
    $btnBack.Add_Click({ & $script:PTOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Printer Tools'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(200, 140, 60)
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

    # ==================== Style Helpers ====================
    $accentGold = [System.Drawing.Color]::FromArgb(200, 140, 60)

    $script:PTStyleDgv = {
        param([System.Windows.Forms.DataGridView]$dgv)
        $dgv.ReadOnly = $true; $dgv.AllowUserToAddRows = $false; $dgv.AllowUserToDeleteRows = $false
        $dgv.SelectionMode = 'FullRowSelect'; $dgv.MultiSelect = $false
        $dgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $dgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $dgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $dgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
        $dgv.DefaultCellStyle.SelectionForeColor = [System.Drawing.Color]::White
        $dgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
        $dgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
        $dgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
        $dgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $dgv.EnableHeadersVisualStyles = $false; $dgv.RowHeadersVisible = $false
        $dgv.AutoSizeColumnsMode = 'Fill'; $dgv.BorderStyle = 'None'
        $dgv.GridColor = [System.Drawing.Color]::FromArgb(50, 50, 65)
    }

    # ==================== ROW 1: Installed Printers + Actions ====================
    $row1Y = 10

    # --- Installed Printers Group ---
    $grpPrinters = New-Object System.Windows.Forms.GroupBox
    $grpPrinters.Text = ' Installed Printers '
    $grpPrinters.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpPrinters.ForeColor = $accentGold
    $grpPrinters.Location = New-Object System.Drawing.Point(15, $row1Y)
    $grpPrinters.Size = New-Object System.Drawing.Size(720, 310)
    $pnlContent.Controls.Add($grpPrinters)

    $script:PTDgvPrinters = New-Object System.Windows.Forms.DataGridView
    $script:PTDgvPrinters.Location = New-Object System.Drawing.Point(10, 25)
    $script:PTDgvPrinters.Size = New-Object System.Drawing.Size(700, 220)
    & $script:PTStyleDgv $script:PTDgvPrinters
    @('Name','Driver','Port','Shared','Default','Status') | ForEach-Object { $script:PTDgvPrinters.Columns.Add($_, $_) | Out-Null }
    $script:PTDgvPrinters.Columns['Name'].Width = 180
    $script:PTDgvPrinters.Columns['Shared'].Width = 55; $script:PTDgvPrinters.Columns['Default'].Width = 55
    $script:PTDgvPrinters.Columns['Status'].Width = 70
    $grpPrinters.Controls.Add($script:PTDgvPrinters)

    # Refresh printers function
    $script:PTRefreshPrinters = {
        $script:PTDgvPrinters.Rows.Clear()
        try {
            $defaultPrinter = (Get-CimInstance Win32_Printer -ErrorAction SilentlyContinue | Where-Object Default).Name
            Get-Printer -ErrorAction Stop | ForEach-Object {
                $shared  = if ($_.Shared) { 'Yes' } else { 'No' }
                $default = if ($_.Name -eq $defaultPrinter) { 'Yes' } else { 'No' }
                $status  = $_.PrinterStatus
                $ri = $script:PTDgvPrinters.Rows.Add($_.Name, $_.DriverName, $_.PortName, $shared, $default, $status)
                if ($default -eq 'Yes') {
                    $script:PTDgvPrinters.Rows[$ri].Cells['Default'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                }
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error loading printers: $_", 'Error', 'OK', 'Error')
        }
    }

    # Printer buttons row
    $bFont = New-Object System.Drawing.Font('Segoe UI', 8)
    $bY = 252; $bH = 30; $bW = 95; $bGap = 5; $bX = 10

    $btnRefreshP = New-Object System.Windows.Forms.Button
    $btnRefreshP.Text = 'Refresh'; $btnRefreshP.Font = $bFont
    $btnRefreshP.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRefreshP.ForeColor = [System.Drawing.Color]::White
    $btnRefreshP.FlatStyle = 'Flat'; $btnRefreshP.FlatAppearance.BorderSize = 0
    $btnRefreshP.Location = New-Object System.Drawing.Point($bX, $bY); $btnRefreshP.Size = New-Object System.Drawing.Size($bW, $bH)
    $btnRefreshP.Add_Click({ & $script:PTRefreshPrinters })
    $grpPrinters.Controls.Add($btnRefreshP)

    $btnAddP = New-Object System.Windows.Forms.Button
    $btnAddP.Text = 'Add Printer'; $btnAddP.Font = $bFont
    $btnAddP.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnAddP.ForeColor = [System.Drawing.Color]::White
    $btnAddP.FlatStyle = 'Flat'; $btnAddP.FlatAppearance.BorderSize = 0
    $btnAddP.Location = New-Object System.Drawing.Point(($bX + $bW + $bGap), $bY); $btnAddP.Size = New-Object System.Drawing.Size($bW, $bH)
    $btnAddP.Add_Click({ Start-Process 'rundll32.exe' -ArgumentList 'printui.dll,PrintUIEntry /il' })
    $grpPrinters.Controls.Add($btnAddP)

    $btnRemoveP = New-Object System.Windows.Forms.Button
    $btnRemoveP.Text = 'Remove'; $btnRemoveP.Font = $bFont
    $btnRemoveP.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRemoveP.ForeColor = [System.Drawing.Color]::White
    $btnRemoveP.FlatStyle = 'Flat'; $btnRemoveP.FlatAppearance.BorderSize = 0
    $btnRemoveP.Location = New-Object System.Drawing.Point(($bX + 2*($bW + $bGap)), $bY); $btnRemoveP.Size = New-Object System.Drawing.Size($bW, $bH)
    $btnRemoveP.Add_Click({
        if ($script:PTDgvPrinters.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvPrinters.SelectedRows[0].Cells['Name'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Remove printer '$pName'?", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
            try {
                Remove-Printer -Name $pName -ErrorAction Stop
                Start-Sleep -Milliseconds 500
                & $script:PTRefreshPrinters
                [System.Windows.Forms.MessageBox]::Show("Printer '$pName' removed.", 'Done', 'OK', 'Information')
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        }
    })
    $grpPrinters.Controls.Add($btnRemoveP)

    $btnSpooler = New-Object System.Windows.Forms.Button
    $btnSpooler.Text = 'Restart Spooler'; $btnSpooler.Font = $bFont
    $btnSpooler.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnSpooler.ForeColor = [System.Drawing.Color]::White
    $btnSpooler.FlatStyle = 'Flat'; $btnSpooler.FlatAppearance.BorderSize = 0
    $btnSpooler.Location = New-Object System.Drawing.Point(($bX + 3*($bW + $bGap)), $bY); $btnSpooler.Size = New-Object System.Drawing.Size(105, $bH)
    $btnSpooler.Add_Click({
        if ([System.Windows.Forms.MessageBox]::Show("Restart Print Spooler service?`nThis will temporarily stop all print jobs.", 'Confirm', 'YesNo', 'Warning') -eq 'Yes') {
            try {
                Restart-Service -Name Spooler -Force -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show('Print Spooler restarted.', 'Done', 'OK', 'Information')
                & $script:PTRefreshPrinters
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        }
    })
    $grpPrinters.Controls.Add($btnSpooler)

    $btnExportCSV = New-Object System.Windows.Forms.Button
    $btnExportCSV.Text = 'Export CSV'; $btnExportCSV.Font = $bFont
    $btnExportCSV.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnExportCSV.ForeColor = [System.Drawing.Color]::White
    $btnExportCSV.FlatStyle = 'Flat'; $btnExportCSV.FlatAppearance.BorderSize = 0
    $btnExportCSV.Location = New-Object System.Drawing.Point(($bX + 3*($bW + $bGap) + 110), $bY); $btnExportCSV.Size = New-Object System.Drawing.Size($bW, $bH)
    $btnExportCSV.Add_Click({
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'CSV Files (*.csv)|*.csv'; $sfd.FileName = "Printers_$(Get-Date -Format 'yyyyMMdd_HHmmss').csv"
        if ($sfd.ShowDialog() -ne 'OK') { return }
        try {
            Get-Printer | Select-Object Name, DriverName, PortName, Shared, PrinterStatus | Export-Csv -Path $sfd.FileName -NoTypeInformation -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Exported to $($sfd.FileName)", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpPrinters.Controls.Add($btnExportCSV)

    $btnPingPrinter = New-Object System.Windows.Forms.Button
    $btnPingPrinter.Text = 'Ping Printer'; $btnPingPrinter.Font = $bFont
    $btnPingPrinter.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnPingPrinter.ForeColor = [System.Drawing.Color]::White
    $btnPingPrinter.FlatStyle = 'Flat'; $btnPingPrinter.FlatAppearance.BorderSize = 0
    $btnPingPrinter.Location = New-Object System.Drawing.Point(($bX + 3*($bW + $bGap) + 210), $bY); $btnPingPrinter.Size = New-Object System.Drawing.Size($bW, $bH)
    $btnPingPrinter.Add_Click({
        if ($script:PTDgvPrinters.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a printer first.', 'Required', 'OK', 'Warning'); return
        }
        $port = $script:PTDgvPrinters.SelectedRows[0].Cells['Port'].Value
        if ($port -match '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$') {
            $pingIP = $port
        } else {
            try {
                $pp = Get-PrinterPort -Name $port -ErrorAction SilentlyContinue
                if ($pp -and $pp.PrinterHostAddress) { $pingIP = $pp.PrinterHostAddress }
                else { [System.Windows.Forms.MessageBox]::Show("Port '$port' is not an IP port.", 'Info', 'OK', 'Information'); return }
            } catch { [System.Windows.Forms.MessageBox]::Show("Cannot resolve port '$port'.", 'Info', 'OK', 'Information'); return }
        }
        $result = Test-Connection -ComputerName $pingIP -Count 2 -Quiet -ErrorAction SilentlyContinue
        if ($result) {
            [System.Windows.Forms.MessageBox]::Show("Printer at $pingIP is ONLINE.", 'Ping Result', 'OK', 'Information')
        } else {
            [System.Windows.Forms.MessageBox]::Show("Printer at $pingIP is OFFLINE or unreachable.", 'Ping Result', 'OK', 'Warning')
        }
    })
    $grpPrinters.Controls.Add($btnPingPrinter)

    # --- Printer Actions Group ---
    $grpActions = New-Object System.Windows.Forms.GroupBox
    $grpActions.Text = ' Printer Actions '
    $grpActions.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpActions.ForeColor = $accentGold
    $grpActions.Location = New-Object System.Drawing.Point(745, $row1Y)
    $grpActions.Size = New-Object System.Drawing.Size(420, 310)
    $pnlContent.Controls.Add($grpActions)

    # Action buttons helper
    $script:PTRequireSelection = {
        if ($script:PTDgvPrinters.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a printer first.', 'Required', 'OK', 'Warning'); return $null
        }
        return $script:PTDgvPrinters.SelectedRows[0].Cells['Name'].Value
    }

    $aFont = New-Object System.Drawing.Font('Segoe UI', 9)
    $aW = 185; $aH = 34; $aGap = 10
    $ax1 = 15; $ax2 = $ax1 + $aW + $aGap

    # Row 1
    $btnPrefs = New-Object System.Windows.Forms.Button
    $btnPrefs.Text = 'Printer Preferences'; $btnPrefs.Font = $aFont
    $btnPrefs.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnPrefs.ForeColor = [System.Drawing.Color]::White
    $btnPrefs.FlatStyle = 'Flat'; $btnPrefs.FlatAppearance.BorderSize = 0
    $btnPrefs.Location = New-Object System.Drawing.Point($ax1, 30); $btnPrefs.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnPrefs.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /e /n `"$pn`""
    })
    $grpActions.Controls.Add($btnPrefs)

    $btnProps = New-Object System.Windows.Forms.Button
    $btnProps.Text = 'Printer Properties'; $btnProps.Font = $aFont
    $btnProps.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnProps.ForeColor = [System.Drawing.Color]::White
    $btnProps.FlatStyle = 'Flat'; $btnProps.FlatAppearance.BorderSize = 0
    $btnProps.Location = New-Object System.Drawing.Point($ax2, 30); $btnProps.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnProps.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /p /n `"$pn`""
    })
    $grpActions.Controls.Add($btnProps)

    # Row 2
    $btnDuplex = New-Object System.Windows.Forms.Button
    $btnDuplex.Text = 'Disable Duplex'; $btnDuplex.Font = $aFont
    $btnDuplex.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnDuplex.ForeColor = [System.Drawing.Color]::White
    $btnDuplex.FlatStyle = 'Flat'; $btnDuplex.FlatAppearance.BorderSize = 0
    $btnDuplex.Location = New-Object System.Drawing.Point($ax1, 72); $btnDuplex.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnDuplex.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        try {
            Set-PrintConfiguration -PrinterName $pn -DuplexingMode OneSided -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Duplex disabled for '$pn'.", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Could not disable duplex automatically.`nOpening preferences...`n`n$_", 'Note', 'OK', 'Warning')
            Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /e /n `"$pn`""
        }
    })
    $grpActions.Controls.Add($btnDuplex)

    $btnDefault = New-Object System.Windows.Forms.Button
    $btnDefault.Text = 'Set as Default'; $btnDefault.Font = $aFont
    $btnDefault.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnDefault.ForeColor = [System.Drawing.Color]::White
    $btnDefault.FlatStyle = 'Flat'; $btnDefault.FlatAppearance.BorderSize = 0
    $btnDefault.Location = New-Object System.Drawing.Point($ax2, 72); $btnDefault.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnDefault.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        try {
            $prObj = Get-CimInstance Win32_Printer | Where-Object { $_.Name -eq $pn }
            if ($prObj) {
                Invoke-CimMethod -InputObject $prObj -MethodName SetDefaultPrinter | Out-Null
                [System.Windows.Forms.MessageBox]::Show("'$pn' is now the default printer.", 'Done', 'OK', 'Information')
                & $script:PTRefreshPrinters
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpActions.Controls.Add($btnDefault)

    # Row 3
    $btnTestPrint = New-Object System.Windows.Forms.Button
    $btnTestPrint.Text = 'Test Print'; $btnTestPrint.Font = $aFont
    $btnTestPrint.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnTestPrint.ForeColor = [System.Drawing.Color]::White
    $btnTestPrint.FlatStyle = 'Flat'; $btnTestPrint.FlatAppearance.BorderSize = 0
    $btnTestPrint.Location = New-Object System.Drawing.Point($ax1, 114); $btnTestPrint.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnTestPrint.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        try {
            Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /k /n `"$pn`""
            [System.Windows.Forms.MessageBox]::Show("Test page sent to '$pn'.", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpActions.Controls.Add($btnTestPrint)

    $btnShare = New-Object System.Windows.Forms.Button
    $btnShare.Text = 'Share / Unshare'; $btnShare.Font = $aFont
    $btnShare.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnShare.ForeColor = [System.Drawing.Color]::White
    $btnShare.FlatStyle = 'Flat'; $btnShare.FlatAppearance.BorderSize = 0
    $btnShare.Location = New-Object System.Drawing.Point($ax2, 114); $btnShare.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnShare.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        try {
            $pr = Get-Printer -Name $pn -ErrorAction Stop
            if ($pr.Shared) {
                if ([System.Windows.Forms.MessageBox]::Show("'$pn' is SHARED. Stop sharing?", 'Share', 'YesNo', 'Question') -eq 'Yes') {
                    Set-Printer -Name $pn -Shared $false -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("Sharing disabled.", 'Done', 'OK', 'Information')
                }
            } else {
                if ([System.Windows.Forms.MessageBox]::Show("'$pn' is NOT shared. Share it?", 'Share', 'YesNo', 'Question') -eq 'Yes') {
                    Set-Printer -Name $pn -Shared $true -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("Printer is now shared.", 'Done', 'OK', 'Information')
                }
            }
            & $script:PTRefreshPrinters
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpActions.Controls.Add($btnShare)

    # Row 4
    $btnAddNetP = New-Object System.Windows.Forms.Button
    $btnAddNetP.Text = 'Add Network Printer'; $btnAddNetP.Font = $aFont
    $btnAddNetP.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnAddNetP.ForeColor = [System.Drawing.Color]::White
    $btnAddNetP.FlatStyle = 'Flat'; $btnAddNetP.FlatAppearance.BorderSize = 0
    $btnAddNetP.Location = New-Object System.Drawing.Point($ax1, 156); $btnAddNetP.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnAddNetP.Add_Click({
        $addForm = New-Object System.Windows.Forms.Form
        $addForm.Text = 'Add Network Printer by IP'; $addForm.Size = New-Object System.Drawing.Size(420, 250)
        $addForm.StartPosition = 'CenterParent'; $addForm.FormBorderStyle = 'FixedDialog'
        $addForm.MaximizeBox = $false; $addForm.MinimizeBox = $false

        $lblIP = New-Object System.Windows.Forms.Label
        $lblIP.Text = 'Printer IP Address:'; $lblIP.Location = New-Object System.Drawing.Point(20, 20); $lblIP.AutoSize = $true
        $addForm.Controls.Add($lblIP)
        $txtIP = New-Object System.Windows.Forms.TextBox
        $txtIP.Location = New-Object System.Drawing.Point(20, 42); $txtIP.Size = New-Object System.Drawing.Size(360, 22)
        $txtIP.Font = New-Object System.Drawing.Font('Consolas', 10)
        $addForm.Controls.Add($txtIP)

        $lblDriver = New-Object System.Windows.Forms.Label
        $lblDriver.Text = 'Driver Name (select installed driver):'; $lblDriver.Location = New-Object System.Drawing.Point(20, 74); $lblDriver.AutoSize = $true
        $addForm.Controls.Add($lblDriver)
        $cmbDriver = New-Object System.Windows.Forms.ComboBox
        $cmbDriver.Location = New-Object System.Drawing.Point(20, 96); $cmbDriver.Size = New-Object System.Drawing.Size(360, 22)
        $cmbDriver.DropDownStyle = 'DropDownList'
        try { Get-PrinterDriver -ErrorAction SilentlyContinue | ForEach-Object { $cmbDriver.Items.Add($_.Name) | Out-Null } } catch {}
        if ($cmbDriver.Items.Count -gt 0) { $cmbDriver.SelectedIndex = 0 }
        $addForm.Controls.Add($cmbDriver)

        $lblName = New-Object System.Windows.Forms.Label
        $lblName.Text = 'Printer Name (optional, defaults to IP):'; $lblName.Location = New-Object System.Drawing.Point(20, 128); $lblName.AutoSize = $true
        $addForm.Controls.Add($lblName)
        $txtName = New-Object System.Windows.Forms.TextBox
        $txtName.Location = New-Object System.Drawing.Point(20, 150); $txtName.Size = New-Object System.Drawing.Size(360, 22)
        $addForm.Controls.Add($txtName)

        $btnInstall = New-Object System.Windows.Forms.Button
        $btnInstall.Text = 'Install'; $btnInstall.Size = New-Object System.Drawing.Size(100, 32); $btnInstall.Location = New-Object System.Drawing.Point(120, 185)
        $script:PTAddFormRef = $addForm
        $script:PTAddIPRef = $txtIP
        $script:PTAddDriverRef = $cmbDriver
        $script:PTAddNameRef = $txtName
        $btnInstall.Add_Click({
            $pIP = $script:PTAddIPRef.Text.Trim()
            $pDriver = $script:PTAddDriverRef.SelectedItem
            $pName = $script:PTAddNameRef.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($pIP)) {
                [System.Windows.Forms.MessageBox]::Show('Enter a printer IP address.', 'Required', 'OK', 'Warning'); return
            }
            if (-not $pDriver) {
                [System.Windows.Forms.MessageBox]::Show('Select a printer driver.', 'Required', 'OK', 'Warning'); return
            }
            if ([string]::IsNullOrWhiteSpace($pName)) { $pName = $pIP }
            $portName = "IP_$pIP"
            try {
                # Create TCP/IP port if it doesn't exist
                $existingPort = Get-PrinterPort -Name $portName -ErrorAction SilentlyContinue
                if (-not $existingPort) {
                    Add-PrinterPort -Name $portName -PrinterHostAddress $pIP -ErrorAction Stop
                }
                Add-Printer -Name $pName -DriverName $pDriver -PortName $portName -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Printer '$pName' installed successfully.", 'Done', 'OK', 'Information')
                $script:PTAddFormRef.Close()
                & $script:PTRefreshPrinters
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error installing printer:`n$_", 'Error', 'OK', 'Error')
            }
        })
        $addForm.Controls.Add($btnInstall)
        $btnAddCancel = New-Object System.Windows.Forms.Button
        $btnAddCancel.Text = 'Cancel'; $btnAddCancel.Size = New-Object System.Drawing.Size(100, 32); $btnAddCancel.Location = New-Object System.Drawing.Point(230, 185)
        $btnAddCancel.DialogResult = 'Cancel'
        $addForm.Controls.Add($btnAddCancel)
        $addForm.ShowDialog() | Out-Null; $addForm.Dispose()
    })
    $grpActions.Controls.Add($btnAddNetP)

    $btnChangePort = New-Object System.Windows.Forms.Button
    $btnChangePort.Text = 'Change Printer Port'; $btnChangePort.Font = $aFont
    $btnChangePort.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnChangePort.ForeColor = [System.Drawing.Color]::White
    $btnChangePort.FlatStyle = 'Flat'; $btnChangePort.FlatAppearance.BorderSize = 0
    $btnChangePort.Location = New-Object System.Drawing.Point($ax2, 156); $btnChangePort.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnChangePort.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        $cpForm = New-Object System.Windows.Forms.Form
        $cpForm.Text = "Change Port - $pn"; $cpForm.Size = New-Object System.Drawing.Size(400, 200)
        $cpForm.StartPosition = 'CenterParent'; $cpForm.FormBorderStyle = 'FixedDialog'
        $cpForm.MaximizeBox = $false; $cpForm.MinimizeBox = $false
        $lblCurPort = New-Object System.Windows.Forms.Label
        try { $curPort = (Get-Printer -Name $pn -ErrorAction Stop).PortName } catch { $curPort = '?' }
        $lblCurPort.Text = "Current port: $curPort"; $lblCurPort.Location = New-Object System.Drawing.Point(20, 15); $lblCurPort.AutoSize = $true
        $cpForm.Controls.Add($lblCurPort)
        $lblNewIP = New-Object System.Windows.Forms.Label
        $lblNewIP.Text = 'New IP Address:'; $lblNewIP.Location = New-Object System.Drawing.Point(20, 45); $lblNewIP.AutoSize = $true
        $cpForm.Controls.Add($lblNewIP)
        $txtNewIP = New-Object System.Windows.Forms.TextBox
        $txtNewIP.Location = New-Object System.Drawing.Point(20, 67); $txtNewIP.Size = New-Object System.Drawing.Size(340, 22)
        $txtNewIP.Font = New-Object System.Drawing.Font('Consolas', 10)
        $cpForm.Controls.Add($txtNewIP)
        $script:PTCPFormRef = $cpForm
        $script:PTCPNewIPRef = $txtNewIP
        $script:PTCPPrinterName = $pn
        $btnApplyPort = New-Object System.Windows.Forms.Button
        $btnApplyPort.Text = 'Apply'; $btnApplyPort.Size = New-Object System.Drawing.Size(100, 32); $btnApplyPort.Location = New-Object System.Drawing.Point(90, 110)
        $btnApplyPort.Add_Click({
            $newIP = $script:PTCPNewIPRef.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($newIP)) {
                [System.Windows.Forms.MessageBox]::Show('Enter a new IP address.', 'Required', 'OK', 'Warning'); return
            }
            $newPortName = "IP_$newIP"
            try {
                $existPort = Get-PrinterPort -Name $newPortName -ErrorAction SilentlyContinue
                if (-not $existPort) {
                    Add-PrinterPort -Name $newPortName -PrinterHostAddress $newIP -ErrorAction Stop
                }
                Set-Printer -Name $script:PTCPPrinterName -PortName $newPortName -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Port changed to $newIP.", 'Done', 'OK', 'Information')
                $script:PTCPFormRef.Close()
                & $script:PTRefreshPrinters
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        })
        $cpForm.Controls.Add($btnApplyPort)
        $btnCPCancel = New-Object System.Windows.Forms.Button
        $btnCPCancel.Text = 'Cancel'; $btnCPCancel.Size = New-Object System.Drawing.Size(100, 32); $btnCPCancel.Location = New-Object System.Drawing.Point(200, 110)
        $btnCPCancel.DialogResult = 'Cancel'
        $cpForm.Controls.Add($btnCPCancel)
        $cpForm.ShowDialog() | Out-Null; $cpForm.Dispose()
    })
    $grpActions.Controls.Add($btnChangePort)

    # Row 5 - Rename Printer
    $btnRename = New-Object System.Windows.Forms.Button
    $btnRename.Text = 'Rename Printer'; $btnRename.Font = $aFont
    $btnRename.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRename.ForeColor = [System.Drawing.Color]::White
    $btnRename.FlatStyle = 'Flat'; $btnRename.FlatAppearance.BorderSize = 0
    $btnRename.Location = New-Object System.Drawing.Point($ax1, 198); $btnRename.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnRename.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        $rnForm = New-Object System.Windows.Forms.Form
        $rnForm.Text = "Rename Printer"; $rnForm.Size = New-Object System.Drawing.Size(380, 150)
        $rnForm.StartPosition = 'CenterParent'; $rnForm.FormBorderStyle = 'FixedDialog'
        $rnForm.MaximizeBox = $false; $rnForm.MinimizeBox = $false
        $lblCur = New-Object System.Windows.Forms.Label
        $lblCur.Text = "Current: $pn"; $lblCur.Location = New-Object System.Drawing.Point(20, 15); $lblCur.AutoSize = $true
        $rnForm.Controls.Add($lblCur)
        $txtNewName = New-Object System.Windows.Forms.TextBox
        $txtNewName.Text = $pn; $txtNewName.Location = New-Object System.Drawing.Point(20, 40); $txtNewName.Size = New-Object System.Drawing.Size(320, 22)
        $rnForm.Controls.Add($txtNewName)
        $script:PTRNFormRef = $rnForm; $script:PTRNNameRef = $txtNewName; $script:PTRNOldName = $pn
        $btnRnOK = New-Object System.Windows.Forms.Button
        $btnRnOK.Text = 'Rename'; $btnRnOK.Size = New-Object System.Drawing.Size(100, 30); $btnRnOK.Location = New-Object System.Drawing.Point(80, 75)
        $btnRnOK.Add_Click({
            $nn = $script:PTRNNameRef.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($nn) -or $nn -eq $script:PTRNOldName) { return }
            try {
                Rename-Printer -Name $script:PTRNOldName -NewName $nn -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Renamed to '$nn'.", 'Done', 'OK', 'Information')
                $script:PTRNFormRef.Close(); & $script:PTRefreshPrinters
            } catch { [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error') }
        })
        $rnForm.Controls.Add($btnRnOK)
        $btnRnCancel = New-Object System.Windows.Forms.Button
        $btnRnCancel.Text = 'Cancel'; $btnRnCancel.Size = New-Object System.Drawing.Size(100, 30); $btnRnCancel.Location = New-Object System.Drawing.Point(190, 75); $btnRnCancel.DialogResult = 'Cancel'
        $rnForm.Controls.Add($btnRnCancel)
        $rnForm.ShowDialog() | Out-Null; $rnForm.Dispose()
    })
    $grpActions.Controls.Add($btnRename)

    # Open Print Management Console
    $btnPrintMgmt = New-Object System.Windows.Forms.Button
    $btnPrintMgmt.Text = 'Print Management'; $btnPrintMgmt.Font = $aFont
    $btnPrintMgmt.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnPrintMgmt.ForeColor = [System.Drawing.Color]::White
    $btnPrintMgmt.FlatStyle = 'Flat'; $btnPrintMgmt.FlatAppearance.BorderSize = 0
    $btnPrintMgmt.Location = New-Object System.Drawing.Point($ax2, 198); $btnPrintMgmt.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnPrintMgmt.Add_Click({
        try { Start-Process 'printmanagement.msc' } catch {
            [System.Windows.Forms.MessageBox]::Show("Print Management console not available.`n$_", 'Error', 'OK', 'Error')
        }
    })
    $grpActions.Controls.Add($btnPrintMgmt)

    # Row 6 - Color Mode
    $btnColorMode = New-Object System.Windows.Forms.Button
    $btnColorMode.Text = 'Force Grayscale'; $btnColorMode.Font = $aFont
    $btnColorMode.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnColorMode.ForeColor = [System.Drawing.Color]::White
    $btnColorMode.FlatStyle = 'Flat'; $btnColorMode.FlatAppearance.BorderSize = 0
    $btnColorMode.Location = New-Object System.Drawing.Point($ax1, 240); $btnColorMode.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnColorMode.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        try {
            Set-PrintConfiguration -PrinterName $pn -Color $false -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("'$pn' set to grayscale (B&W).", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Could not set grayscale.`nOpening preferences...`n`n$_", 'Note', 'OK', 'Warning')
            Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /e /n `"$pn`""
        }
    })
    $grpActions.Controls.Add($btnColorMode)

    $btnOpenQueue = New-Object System.Windows.Forms.Button
    $btnOpenQueue.Text = 'Open Print Queue'; $btnOpenQueue.Font = $aFont
    $btnOpenQueue.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnOpenQueue.ForeColor = [System.Drawing.Color]::White
    $btnOpenQueue.FlatStyle = 'Flat'; $btnOpenQueue.FlatAppearance.BorderSize = 0
    $btnOpenQueue.Location = New-Object System.Drawing.Point($ax2, 240); $btnOpenQueue.Size = New-Object System.Drawing.Size($aW, $aH)
    $btnOpenQueue.Add_Click({
        $pn = & $script:PTRequireSelection; if (-not $pn) { return }
        Start-Process 'rundll32.exe' -ArgumentList "printui.dll,PrintUIEntry /o /n `"$pn`""
    })
    $grpActions.Controls.Add($btnOpenQueue)

    # ==================== ROW 2: Print Queue + Drivers + Ports ====================
    $row2Y = $row1Y + 320

    # --- Print Queue Group ---
    $grpQueue = New-Object System.Windows.Forms.GroupBox
    $grpQueue.Text = ' Print Queue '
    $grpQueue.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpQueue.ForeColor = $accentGold
    $grpQueue.Location = New-Object System.Drawing.Point(15, $row2Y)
    $grpQueue.Size = New-Object System.Drawing.Size(720, 280)
    $pnlContent.Controls.Add($grpQueue)

    $script:PTDgvQueue = New-Object System.Windows.Forms.DataGridView
    $script:PTDgvQueue.Location = New-Object System.Drawing.Point(10, 25)
    $script:PTDgvQueue.Size = New-Object System.Drawing.Size(700, 195)
    & $script:PTStyleDgv $script:PTDgvQueue
    @('Printer','Document','Status','Owner','Pages','Size (KB)','Submitted') | ForEach-Object { $script:PTDgvQueue.Columns.Add($_, $_) | Out-Null }
    $script:PTDgvQueue.Columns['Document'].Width = 180
    $grpQueue.Controls.Add($script:PTDgvQueue)

    $script:PTRefreshQueue = {
        $script:PTDgvQueue.Rows.Clear()
        try {
            $jobs = Get-CimInstance Win32_PrintJob -ErrorAction SilentlyContinue
            foreach ($j in $jobs) {
                $printerName = ($j.Name -split ',')[0]
                $sizeKB = if ($j.Size) { [math]::Round($j.Size / 1024, 1) } else { 0 }
                $ri = $script:PTDgvQueue.Rows.Add($printerName, $j.Document, $j.JobStatus, $j.Owner, $j.TotalPages, $sizeKB, $j.TimeSubmitted)
                if ($j.JobStatus -match 'Error|Offline') {
                    $script:PTDgvQueue.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(220, 60, 60)
                } elseif ($j.JobStatus -match 'Print|Spool') {
                    $script:PTDgvQueue.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                }
            }
            if (-not $jobs -or $jobs.Count -eq 0) {
                $script:PTDgvQueue.Rows.Add('', 'No print jobs in queue', '', '', '', '', '') | Out-Null
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }

    $qbY = 228; $qbW = 110; $qbGap = 8

    $btnRefreshQ = New-Object System.Windows.Forms.Button
    $btnRefreshQ.Text = 'Refresh'; $btnRefreshQ.Font = $bFont
    $btnRefreshQ.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRefreshQ.ForeColor = [System.Drawing.Color]::White
    $btnRefreshQ.FlatStyle = 'Flat'; $btnRefreshQ.FlatAppearance.BorderSize = 0
    $btnRefreshQ.Location = New-Object System.Drawing.Point(10, $qbY); $btnRefreshQ.Size = New-Object System.Drawing.Size(80, $bH)
    $btnRefreshQ.Add_Click({ & $script:PTRefreshQueue })
    $grpQueue.Controls.Add($btnRefreshQ)

    $btnCancelJob = New-Object System.Windows.Forms.Button
    $btnCancelJob.Text = 'Cancel Job'; $btnCancelJob.Font = $bFont
    $btnCancelJob.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnCancelJob.ForeColor = [System.Drawing.Color]::White
    $btnCancelJob.FlatStyle = 'Flat'; $btnCancelJob.FlatAppearance.BorderSize = 0
    $btnCancelJob.Location = New-Object System.Drawing.Point((10 + 80 + $qbGap), $qbY); $btnCancelJob.Size = New-Object System.Drawing.Size($qbW, $bH)
    $btnCancelJob.Add_Click({
        if ($script:PTDgvQueue.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a print job first.', 'Required', 'OK', 'Warning'); return
        }
        $doc = $script:PTDgvQueue.SelectedRows[0].Cells['Document'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Cancel job '$doc'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $selPrinter = $script:PTDgvQueue.SelectedRows[0].Cells['Printer'].Value
            $selDoc = $script:PTDgvQueue.SelectedRows[0].Cells['Document'].Value
            $job = Get-CimInstance Win32_PrintJob -ErrorAction Stop | Where-Object { ($_.Name -split ',')[0] -eq $selPrinter -and $_.Document -eq $selDoc } | Select-Object -First 1
            if ($job) {
                Remove-CimInstance -InputObject $job -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show('Job cancelled.', 'Done', 'OK', 'Information')
            }
            & $script:PTRefreshQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpQueue.Controls.Add($btnCancelJob)

    $btnClearAll = New-Object System.Windows.Forms.Button
    $btnClearAll.Text = 'Clear All Jobs'; $btnClearAll.Font = $bFont
    $btnClearAll.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnClearAll.ForeColor = [System.Drawing.Color]::White
    $btnClearAll.FlatStyle = 'Flat'; $btnClearAll.FlatAppearance.BorderSize = 0
    $btnClearAll.Location = New-Object System.Drawing.Point((10 + 80 + $qbGap + $qbW + $qbGap), $qbY); $btnClearAll.Size = New-Object System.Drawing.Size($qbW, $bH)
    $btnClearAll.Add_Click({
        if ([System.Windows.Forms.MessageBox]::Show("Clear ALL print jobs?`nThis will stop the spooler, delete all pending jobs, and restart it.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Stop-Service -Name Spooler -Force -ErrorAction Stop
            Start-Sleep -Milliseconds 500
            Remove-Item "$env:SystemRoot\System32\spool\PRINTERS\*" -Force -ErrorAction SilentlyContinue
            Start-Service -Name Spooler -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show('All print jobs cleared.', 'Done', 'OK', 'Information')
            & $script:PTRefreshQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            Start-Service -Name Spooler -ErrorAction SilentlyContinue
        }
    })
    $grpQueue.Controls.Add($btnClearAll)

    $btnPauseJob = New-Object System.Windows.Forms.Button
    $btnPauseJob.Text = 'Pause Job'; $btnPauseJob.Font = $bFont
    $btnPauseJob.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnPauseJob.ForeColor = [System.Drawing.Color]::White
    $btnPauseJob.FlatStyle = 'Flat'; $btnPauseJob.FlatAppearance.BorderSize = 0
    $btnPauseJob.Location = New-Object System.Drawing.Point((10 + 80 + 2*($qbGap + $qbW)), $qbY); $btnPauseJob.Size = New-Object System.Drawing.Size(90, $bH)
    $btnPauseJob.Add_Click({
        if ($script:PTDgvQueue.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a print job first.', 'Required', 'OK', 'Warning'); return
        }
        try {
            $selPrinter = $script:PTDgvQueue.SelectedRows[0].Cells['Printer'].Value
            $selDoc = $script:PTDgvQueue.SelectedRows[0].Cells['Document'].Value
            $job = Get-CimInstance Win32_PrintJob -ErrorAction Stop | Where-Object { ($_.Name -split ',')[0] -eq $selPrinter -and $_.Document -eq $selDoc } | Select-Object -First 1
            if ($job) {
                Invoke-CimMethod -InputObject $job -MethodName Pause -ErrorAction Stop | Out-Null
                [System.Windows.Forms.MessageBox]::Show('Job paused.', 'Done', 'OK', 'Information')
            }
            & $script:PTRefreshQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpQueue.Controls.Add($btnPauseJob)

    $btnResumeJob = New-Object System.Windows.Forms.Button
    $btnResumeJob.Text = 'Resume Job'; $btnResumeJob.Font = $bFont
    $btnResumeJob.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnResumeJob.ForeColor = [System.Drawing.Color]::White
    $btnResumeJob.FlatStyle = 'Flat'; $btnResumeJob.FlatAppearance.BorderSize = 0
    $btnResumeJob.Location = New-Object System.Drawing.Point((10 + 80 + 2*($qbGap + $qbW) + 98), $qbY); $btnResumeJob.Size = New-Object System.Drawing.Size(95, $bH)
    $btnResumeJob.Add_Click({
        if ($script:PTDgvQueue.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a print job first.', 'Required', 'OK', 'Warning'); return
        }
        try {
            $selPrinter = $script:PTDgvQueue.SelectedRows[0].Cells['Printer'].Value
            $selDoc = $script:PTDgvQueue.SelectedRows[0].Cells['Document'].Value
            $job = Get-CimInstance Win32_PrintJob -ErrorAction Stop | Where-Object { ($_.Name -split ',')[0] -eq $selPrinter -and $_.Document -eq $selDoc } | Select-Object -First 1
            if ($job) {
                Invoke-CimMethod -InputObject $job -MethodName Resume -ErrorAction Stop | Out-Null
                [System.Windows.Forms.MessageBox]::Show('Job resumed.', 'Done', 'OK', 'Information')
            }
            & $script:PTRefreshQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpQueue.Controls.Add($btnResumeJob)

    # --- Drivers & Ports side by side ---
    $grpDrivers = New-Object System.Windows.Forms.GroupBox
    $grpDrivers.Text = ' Printer Drivers '
    $grpDrivers.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpDrivers.ForeColor = $accentGold
    $grpDrivers.Location = New-Object System.Drawing.Point(745, $row2Y)
    $grpDrivers.Size = New-Object System.Drawing.Size(420, 135)
    $pnlContent.Controls.Add($grpDrivers)

    $dgvDrivers = New-Object System.Windows.Forms.DataGridView
    $dgvDrivers.Location = New-Object System.Drawing.Point(10, 25)
    $dgvDrivers.Size = New-Object System.Drawing.Size(400, 100)
    & $script:PTStyleDgv $dgvDrivers
    @('Driver Name','Version') | ForEach-Object { $dgvDrivers.Columns.Add($_, $_) | Out-Null }
    try { Get-PrinterDriver -ErrorAction SilentlyContinue | ForEach-Object { $dgvDrivers.Rows.Add($_.Name, $_.DriverVersion) | Out-Null } } catch { }
    $grpDrivers.Controls.Add($dgvDrivers)

    $grpPorts = New-Object System.Windows.Forms.GroupBox
    $grpPorts.Text = ' Printer Ports '
    $grpPorts.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpPorts.ForeColor = $accentGold
    $grpPorts.Location = New-Object System.Drawing.Point(745, ($row2Y + 140))
    $grpPorts.Size = New-Object System.Drawing.Size(420, 140)
    $pnlContent.Controls.Add($grpPorts)

    $dgvPorts = New-Object System.Windows.Forms.DataGridView
    $dgvPorts.Location = New-Object System.Drawing.Point(10, 25)
    $dgvPorts.Size = New-Object System.Drawing.Size(400, 105)
    & $script:PTStyleDgv $dgvPorts
    @('Port Name','Description','Host Address') | ForEach-Object { $dgvPorts.Columns.Add($_, $_) | Out-Null }
    try {
        Get-PrinterPort -ErrorAction SilentlyContinue | ForEach-Object {
            $dgvPorts.Rows.Add($_.Name, $_.Description, $_.PrinterHostAddress) | Out-Null
        }
    } catch { }
    $grpPorts.Controls.Add($dgvPorts)

    # ==================== ROW 3: Remote Printer Management ====================
    $row3Y = $row2Y + 290

    # Separator label
    $lblRemoteSep = New-Object System.Windows.Forms.Label
    $lblRemoteSep.Text = 'Remote Printer Management'
    $lblRemoteSep.Font = New-Object System.Drawing.Font('Segoe UI', 13, [System.Drawing.FontStyle]::Bold)
    $lblRemoteSep.ForeColor = [System.Drawing.Color]::FromArgb(200, 140, 60)
    $lblRemoteSep.TextAlign = 'MiddleCenter'
    $lblRemoteSep.Size = New-Object System.Drawing.Size(1150, 35)
    $lblRemoteSep.Location = New-Object System.Drawing.Point(15, $row3Y)
    $pnlContent.Controls.Add($lblRemoteSep)

    $lblRemoteHint = New-Object System.Windows.Forms.Label
    $lblRemoteHint.Text = 'Connect to a remote PC to view, add, remove, and manage its printers and print queue via WinRM.'
    $lblRemoteHint.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblRemoteHint.ForeColor = [System.Drawing.Color]::FromArgb(120, 120, 140)
    $lblRemoteHint.TextAlign = 'MiddleCenter'
    $lblRemoteHint.Size = New-Object System.Drawing.Size(1150, 20)
    $lblRemoteHint.Location = New-Object System.Drawing.Point(15, ($row3Y + 35))
    $pnlContent.Controls.Add($lblRemoteHint)

    # --- Connection bar ---
    $pnlRemoteConn = New-Object System.Windows.Forms.Panel
    $pnlRemoteConn.Location = New-Object System.Drawing.Point(15, ($row3Y + 62))
    $pnlRemoteConn.Size = New-Object System.Drawing.Size(1150, 40)
    $pnlRemoteConn.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)
    $pnlContent.Controls.Add($pnlRemoteConn)

    $lblRHost = New-Object System.Windows.Forms.Label
    $lblRHost.Text = 'Host / IP:'; $lblRHost.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblRHost.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblRHost.Location = New-Object System.Drawing.Point(10, 10); $lblRHost.AutoSize = $true
    $pnlRemoteConn.Controls.Add($lblRHost)

    $script:PTTxtRemoteHost = New-Object System.Windows.Forms.TextBox
    $script:PTTxtRemoteHost.Location = New-Object System.Drawing.Point(80, 8); $script:PTTxtRemoteHost.Size = New-Object System.Drawing.Size(200, 22)
    $script:PTTxtRemoteHost.Font = New-Object System.Drawing.Font('Consolas', 10)
    $script:PTTxtRemoteHost.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:PTTxtRemoteHost.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlRemoteConn.Controls.Add($script:PTTxtRemoteHost)

    $lblRUser = New-Object System.Windows.Forms.Label
    $lblRUser.Text = 'User:'; $lblRUser.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblRUser.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblRUser.Location = New-Object System.Drawing.Point(295, 10); $lblRUser.AutoSize = $true
    $pnlRemoteConn.Controls.Add($lblRUser)

    $script:PTTxtRemoteUser = New-Object System.Windows.Forms.TextBox
    $script:PTTxtRemoteUser.Location = New-Object System.Drawing.Point(335, 8); $script:PTTxtRemoteUser.Size = New-Object System.Drawing.Size(180, 22)
    $script:PTTxtRemoteUser.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:PTTxtRemoteUser.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:PTTxtRemoteUser.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlRemoteConn.Controls.Add($script:PTTxtRemoteUser)

    $lblRPass = New-Object System.Windows.Forms.Label
    $lblRPass.Text = 'Password:'; $lblRPass.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblRPass.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblRPass.Location = New-Object System.Drawing.Point(530, 10); $lblRPass.AutoSize = $true
    $pnlRemoteConn.Controls.Add($lblRPass)

    $script:PTTxtRemotePass = New-Object System.Windows.Forms.TextBox
    $script:PTTxtRemotePass.Location = New-Object System.Drawing.Point(600, 8); $script:PTTxtRemotePass.Size = New-Object System.Drawing.Size(180, 22)
    $script:PTTxtRemotePass.Font = New-Object System.Drawing.Font('Consolas', 9); $script:PTTxtRemotePass.UseSystemPasswordChar = $true
    $script:PTTxtRemotePass.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:PTTxtRemotePass.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlRemoteConn.Controls.Add($script:PTTxtRemotePass)

    $script:PTBtnConnect = New-Object System.Windows.Forms.Button
    $script:PTBtnConnect.Text = 'Connect'; $script:PTBtnConnect.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:PTBtnConnect.Size = New-Object System.Drawing.Size(100, 28); $script:PTBtnConnect.Location = New-Object System.Drawing.Point(800, 6)
    $script:PTBtnConnect.Cursor = 'Hand'
    $pnlRemoteConn.Controls.Add($script:PTBtnConnect)

    $script:PTBtnDisconnect = New-Object System.Windows.Forms.Button
    $script:PTBtnDisconnect.Text = 'Disconnect'; $script:PTBtnDisconnect.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:PTBtnDisconnect.Size = New-Object System.Drawing.Size(90, 28); $script:PTBtnDisconnect.Location = New-Object System.Drawing.Point(910, 6)
    $script:PTBtnDisconnect.Enabled = $false
    $pnlRemoteConn.Controls.Add($script:PTBtnDisconnect)

    $script:PTLblRemoteStatus = New-Object System.Windows.Forms.Label
    $script:PTLblRemoteStatus.Text = 'Not connected'; $script:PTLblRemoteStatus.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:PTLblRemoteStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
    $script:PTLblRemoteStatus.Location = New-Object System.Drawing.Point(1010, 10); $script:PTLblRemoteStatus.AutoSize = $true
    $pnlRemoteConn.Controls.Add($script:PTLblRemoteStatus)

    # --- Remote CIM session state ---
    $script:PTRemoteSession = $null

    # --- Remote Printers DataGridView ---
    $grpRemotePrinters = New-Object System.Windows.Forms.GroupBox
    $grpRemotePrinters.Text = ' Remote Printers '
    $grpRemotePrinters.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpRemotePrinters.ForeColor = $accentGold
    $grpRemotePrinters.Location = New-Object System.Drawing.Point(15, ($row3Y + 108))
    $grpRemotePrinters.Size = New-Object System.Drawing.Size(720, 310)
    $pnlContent.Controls.Add($grpRemotePrinters)

    $script:PTDgvRemote = New-Object System.Windows.Forms.DataGridView
    $script:PTDgvRemote.Location = New-Object System.Drawing.Point(10, 25)
    $script:PTDgvRemote.Size = New-Object System.Drawing.Size(700, 220)
    & $script:PTStyleDgv $script:PTDgvRemote
    @('Name','Driver','Port','Shared','Default','Status') | ForEach-Object { $script:PTDgvRemote.Columns.Add($_, $_) | Out-Null }
    $script:PTDgvRemote.Columns['Name'].Width = 180
    $script:PTDgvRemote.Columns['Shared'].Width = 55; $script:PTDgvRemote.Columns['Default'].Width = 55
    $script:PTDgvRemote.Columns['Status'].Width = 70
    $grpRemotePrinters.Controls.Add($script:PTDgvRemote)

    # Refresh remote printers
    $script:PTRefreshRemotePrinters = {
        $script:PTDgvRemote.Rows.Clear()
        if (-not $script:PTRemoteSession) { return }
        try {
            $printers = Get-CimInstance Win32_Printer -CimSession $script:PTRemoteSession -ErrorAction Stop
            foreach ($p in $printers) {
                $shared  = if ($p.Shared) { 'Yes' } else { 'No' }
                $default = if ($p.Default) { 'Yes' } else { 'No' }
                $status  = $p.PrinterStatus
                # Map numeric status to text
                $statusText = switch ($status) {
                    1 { 'Other' }; 2 { 'Unknown' }; 3 { 'Idle' }; 4 { 'Printing' }
                    5 { 'Warming Up' }; 6 { 'Stopped' }; 7 { 'Offline' }; default { $status }
                }
                $ri = $script:PTDgvRemote.Rows.Add($p.Name, $p.DriverName, $p.PortName, $shared, $default, $statusText)
                if ($default -eq 'Yes') {
                    $script:PTDgvRemote.Rows[$ri].Cells['Default'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                }
                if ($statusText -eq 'Offline' -or $statusText -eq 'Stopped') {
                    $script:PTDgvRemote.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 60, 60)
                } elseif ($statusText -eq 'Idle' -or $statusText -eq 'Printing') {
                    $script:PTDgvRemote.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                }
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error listing remote printers: $_", 'Error', 'OK', 'Error')
        }
    }

    # Remote printer buttons
    $rbY = 252; $rbW = 105; $rbGap = 5

    $btnRRefresh = New-Object System.Windows.Forms.Button
    $btnRRefresh.Text = 'Refresh'; $btnRRefresh.Font = $bFont
    $btnRRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRRefresh.FlatStyle = 'Flat'; $btnRRefresh.FlatAppearance.BorderSize = 0
    $btnRRefresh.Location = New-Object System.Drawing.Point(10, $rbY); $btnRRefresh.Size = New-Object System.Drawing.Size(75, $bH)
    $btnRRefresh.Add_Click({ & $script:PTRefreshRemotePrinters })
    $grpRemotePrinters.Controls.Add($btnRRefresh)

    $btnRRemove = New-Object System.Windows.Forms.Button
    $btnRRemove.Text = 'Remove'; $btnRRemove.Font = $bFont
    $btnRRemove.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRRemove.ForeColor = [System.Drawing.Color]::White
    $btnRRemove.FlatStyle = 'Flat'; $btnRRemove.FlatAppearance.BorderSize = 0
    $btnRRemove.Location = New-Object System.Drawing.Point(90, $rbY); $btnRRemove.Size = New-Object System.Drawing.Size(80, $bH)
    $btnRRemove.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Remove printer '$pName' from remote PC?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($prObj) {
                Remove-CimInstance -InputObject $prObj -CimSession $script:PTRemoteSession -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show("Printer '$pName' removed from remote PC.", 'Done', 'OK', 'Information')
                & $script:PTRefreshRemotePrinters
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRRemove)

    $btnRDefault = New-Object System.Windows.Forms.Button
    $btnRDefault.Text = 'Set Default'; $btnRDefault.Font = $bFont
    $btnRDefault.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRDefault.ForeColor = [System.Drawing.Color]::White
    $btnRDefault.FlatStyle = 'Flat'; $btnRDefault.FlatAppearance.BorderSize = 0
    $btnRDefault.Location = New-Object System.Drawing.Point(175, $rbY); $btnRDefault.Size = New-Object System.Drawing.Size(85, $bH)
    $btnRDefault.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($prObj) {
                Invoke-CimMethod -InputObject $prObj -MethodName SetDefaultPrinter -CimSession $script:PTRemoteSession | Out-Null
                [System.Windows.Forms.MessageBox]::Show("'$pName' set as default on remote PC.", 'Done', 'OK', 'Information')
                & $script:PTRefreshRemotePrinters
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRDefault)

    $btnRTestPrint = New-Object System.Windows.Forms.Button
    $btnRTestPrint.Text = 'Test Print'; $btnRTestPrint.Font = $bFont
    $btnRTestPrint.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRTestPrint.ForeColor = [System.Drawing.Color]::White
    $btnRTestPrint.FlatStyle = 'Flat'; $btnRTestPrint.FlatAppearance.BorderSize = 0
    $btnRTestPrint.Location = New-Object System.Drawing.Point(265, $rbY); $btnRTestPrint.Size = New-Object System.Drawing.Size(80, $bH)
    $btnRTestPrint.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($prObj) {
                Invoke-CimMethod -InputObject $prObj -MethodName PrintTestPage -CimSession $script:PTRemoteSession | Out-Null
                [System.Windows.Forms.MessageBox]::Show("Test page sent to '$pName' on remote PC.", 'Done', 'OK', 'Information')
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRTestPrint)

    $btnRSpooler = New-Object System.Windows.Forms.Button
    $btnRSpooler.Text = 'Restart Spooler'; $btnRSpooler.Font = $bFont
    $btnRSpooler.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRSpooler.ForeColor = [System.Drawing.Color]::White
    $btnRSpooler.FlatStyle = 'Flat'; $btnRSpooler.FlatAppearance.BorderSize = 0
    $btnRSpooler.Location = New-Object System.Drawing.Point(350, $rbY); $btnRSpooler.Size = New-Object System.Drawing.Size(105, $bH)
    $btnRSpooler.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ([System.Windows.Forms.MessageBox]::Show("Restart Print Spooler on remote PC?`nThis will temporarily stop all print jobs.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $svc = Get-CimInstance Win32_Service -Filter "Name='Spooler'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            Invoke-CimMethod -InputObject $svc -MethodName StopService -CimSession $script:PTRemoteSession | Out-Null
            Start-Sleep -Seconds 2
            $svc = Get-CimInstance Win32_Service -Filter "Name='Spooler'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            Invoke-CimMethod -InputObject $svc -MethodName StartService -CimSession $script:PTRemoteSession | Out-Null
            [System.Windows.Forms.MessageBox]::Show('Remote Print Spooler restarted.', 'Done', 'OK', 'Information')
            Start-Sleep -Milliseconds 500
            & $script:PTRefreshRemotePrinters
            & $script:PTRefreshRemoteQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRSpooler)

    $btnRPause = New-Object System.Windows.Forms.Button
    $btnRPause.Text = 'Pause Printer'; $btnRPause.Font = $bFont
    $btnRPause.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRPause.ForeColor = [System.Drawing.Color]::White
    $btnRPause.FlatStyle = 'Flat'; $btnRPause.FlatAppearance.BorderSize = 0
    $btnRPause.Location = New-Object System.Drawing.Point(460, $rbY); $btnRPause.Size = New-Object System.Drawing.Size(95, $bH)
    $btnRPause.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($prObj) {
                Invoke-CimMethod -InputObject $prObj -MethodName Pause -CimSession $script:PTRemoteSession | Out-Null
                [System.Windows.Forms.MessageBox]::Show("'$pName' paused on remote PC.", 'Done', 'OK', 'Information')
                & $script:PTRefreshRemotePrinters
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRPause)

    $btnRResume = New-Object System.Windows.Forms.Button
    $btnRResume.Text = 'Resume Printer'; $btnRResume.Font = $bFont
    $btnRResume.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68); $btnRResume.ForeColor = [System.Drawing.Color]::White
    $btnRResume.FlatStyle = 'Flat'; $btnRResume.FlatAppearance.BorderSize = 0
    $btnRResume.Location = New-Object System.Drawing.Point(560, $rbY); $btnRResume.Size = New-Object System.Drawing.Size(100, $bH)
    $btnRResume.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($prObj) {
                Invoke-CimMethod -InputObject $prObj -MethodName Resume -CimSession $script:PTRemoteSession | Out-Null
                [System.Windows.Forms.MessageBox]::Show("'$pName' resumed on remote PC.", 'Done', 'OK', 'Information')
                & $script:PTRefreshRemotePrinters
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemotePrinters.Controls.Add($btnRResume)

    # --- Remote Actions Group ---
    $grpRemoteActions = New-Object System.Windows.Forms.GroupBox
    $grpRemoteActions.Text = ' Remote Actions '
    $grpRemoteActions.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpRemoteActions.ForeColor = $accentGold
    $grpRemoteActions.Location = New-Object System.Drawing.Point(745, ($row3Y + 108))
    $grpRemoteActions.Size = New-Object System.Drawing.Size(420, 310)
    $pnlContent.Controls.Add($grpRemoteActions)

    $rAFont = New-Object System.Drawing.Font('Segoe UI', 9)
    $raW = 185; $raH = 34; $raGap = 10
    $ra1 = 15; $ra2 = $ra1 + $raW + $raGap

    # Add Network Printer to Remote PC
    $btnRAddPrinter = New-Object System.Windows.Forms.Button
    $btnRAddPrinter.Text = 'Add Network Printer'; $btnRAddPrinter.Font = $rAFont
    $btnRAddPrinter.Location = New-Object System.Drawing.Point($ra1, 30); $btnRAddPrinter.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRAddPrinter.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        $raForm = New-Object System.Windows.Forms.Form
        $raForm.Text = 'Add Network Printer to Remote PC'; $raForm.Size = New-Object System.Drawing.Size(420, 220)
        $raForm.StartPosition = 'CenterParent'; $raForm.FormBorderStyle = 'FixedDialog'
        $raForm.MaximizeBox = $false; $raForm.MinimizeBox = $false

        $lblPIP = New-Object System.Windows.Forms.Label
        $lblPIP.Text = 'Printer IP Address:'; $lblPIP.Location = New-Object System.Drawing.Point(20, 18); $lblPIP.AutoSize = $true
        $raForm.Controls.Add($lblPIP)
        $txtPIP = New-Object System.Windows.Forms.TextBox
        $txtPIP.Location = New-Object System.Drawing.Point(20, 38); $txtPIP.Size = New-Object System.Drawing.Size(360, 22)
        $txtPIP.Font = New-Object System.Drawing.Font('Consolas', 10)
        $raForm.Controls.Add($txtPIP)

        $lblPName = New-Object System.Windows.Forms.Label
        $lblPName.Text = 'Printer Name (optional, defaults to IP):'; $lblPName.Location = New-Object System.Drawing.Point(20, 70); $lblPName.AutoSize = $true
        $raForm.Controls.Add($lblPName)
        $txtPName = New-Object System.Windows.Forms.TextBox
        $txtPName.Location = New-Object System.Drawing.Point(20, 90); $txtPName.Size = New-Object System.Drawing.Size(360, 22)
        $raForm.Controls.Add($txtPName)

        $script:PTRAFormRef = $raForm; $script:PTRAIPRef = $txtPIP; $script:PTRANameRef = $txtPName
        $btnRAInstall = New-Object System.Windows.Forms.Button
        $btnRAInstall.Text = 'Install'; $btnRAInstall.Size = New-Object System.Drawing.Size(100, 32); $btnRAInstall.Location = New-Object System.Drawing.Point(120, 135)
        $btnRAInstall.Add_Click({
            $pIP = $script:PTRAIPRef.Text.Trim()
            $pName = $script:PTRANameRef.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($pIP)) {
                [System.Windows.Forms.MessageBox]::Show('Enter a printer IP address.', 'Required', 'OK', 'Warning'); return
            }
            if ([string]::IsNullOrWhiteSpace($pName)) { $pName = $pIP }
            $portName = "IP_$pIP"
            try {
                # Create port on remote via WMI
                $portClass = Get-CimClass -ClassName Win32_TCPIPPrinterPort -CimSession $script:PTRemoteSession -ErrorAction Stop
                $existPort = Get-CimInstance Win32_TCPIPPrinterPort -Filter "Name='$portName'" -CimSession $script:PTRemoteSession -ErrorAction SilentlyContinue
                if (-not $existPort) {
                    New-CimInstance -CimClass $portClass -Property @{
                        Name = $portName; HostAddress = $pIP; PortNumber = 9100; Protocol = [uint32]1; SNMPEnabled = $false
                    } -CimSession $script:PTRemoteSession -ErrorAction Stop | Out-Null
                }
                # Get first available driver on remote
                $remoteDrv = Get-CimInstance Win32_PrinterDriver -CimSession $script:PTRemoteSession -ErrorAction SilentlyContinue | Select-Object -First 1
                $drvName = if ($remoteDrv) { ($remoteDrv.Name -split ',')[0] } else { 'Generic / Text Only' }
                # Create printer
                $printerClass = Get-CimClass -ClassName Win32_Printer -CimSession $script:PTRemoteSession -ErrorAction Stop
                New-CimInstance -CimClass $printerClass -Property @{
                    Name = $pName; DriverName = $drvName; PortName = $portName; DeviceID = $pName
                } -CimSession $script:PTRemoteSession -ErrorAction Stop | Out-Null
                [System.Windows.Forms.MessageBox]::Show("Printer '$pName' installed on remote PC using driver '$drvName'.", 'Done', 'OK', 'Information')
                $script:PTRAFormRef.Close()
                & $script:PTRefreshRemotePrinters
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_`n`nNote: The remote PC must have a compatible printer driver installed.", 'Error', 'OK', 'Error')
            }
        })
        $raForm.Controls.Add($btnRAInstall)
        $btnRACancel = New-Object System.Windows.Forms.Button
        $btnRACancel.Text = 'Cancel'; $btnRACancel.Size = New-Object System.Drawing.Size(100, 32); $btnRACancel.Location = New-Object System.Drawing.Point(230, 135)
        $btnRACancel.DialogResult = 'Cancel'
        $raForm.Controls.Add($btnRACancel)
        $raForm.ShowDialog() | Out-Null; $raForm.Dispose()
    })
    $grpRemoteActions.Controls.Add($btnRAddPrinter)

    # Share / Unshare remote printer
    $btnRShare = New-Object System.Windows.Forms.Button
    $btnRShare.Text = 'Share / Unshare'; $btnRShare.Font = $rAFont
    $btnRShare.Location = New-Object System.Drawing.Point($ra2, 30); $btnRShare.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRShare.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        $isShared = $script:PTDgvRemote.SelectedRows[0].Cells['Shared'].Value -eq 'Yes'
        try {
            $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($pName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            if ($isShared) {
                if ([System.Windows.Forms.MessageBox]::Show("Stop sharing '$pName' on remote PC?", 'Share', 'YesNo', 'Question') -eq 'Yes') {
                    Set-CimInstance -InputObject $prObj -Property @{Shared=$false} -CimSession $script:PTRemoteSession -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("Sharing disabled.", 'Done', 'OK', 'Information')
                }
            } else {
                if ([System.Windows.Forms.MessageBox]::Show("Share '$pName' on remote PC?", 'Share', 'YesNo', 'Question') -eq 'Yes') {
                    $shareName = $pName -replace ' ',''
                    Set-CimInstance -InputObject $prObj -Property @{Shared=$true; ShareName=$shareName} -CimSession $script:PTRemoteSession -ErrorAction Stop
                    [System.Windows.Forms.MessageBox]::Show("Printer shared as '$shareName'.", 'Done', 'OK', 'Information')
                }
            }
            & $script:PTRefreshRemotePrinters
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemoteActions.Controls.Add($btnRShare)

    # Rename remote printer
    $btnRRename = New-Object System.Windows.Forms.Button
    $btnRRename.Text = 'Rename Printer'; $btnRRename.Font = $rAFont
    $btnRRename.Location = New-Object System.Drawing.Point($ra1, 72); $btnRRename.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRRename.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $oldName = $script:PTDgvRemote.SelectedRows[0].Cells['Name'].Value
        $rrForm = New-Object System.Windows.Forms.Form
        $rrForm.Text = 'Rename Remote Printer'; $rrForm.Size = New-Object System.Drawing.Size(380, 150)
        $rrForm.StartPosition = 'CenterParent'; $rrForm.FormBorderStyle = 'FixedDialog'
        $rrForm.MaximizeBox = $false; $rrForm.MinimizeBox = $false
        $lblOld = New-Object System.Windows.Forms.Label
        $lblOld.Text = "Current: $oldName"; $lblOld.Location = New-Object System.Drawing.Point(20, 15); $lblOld.AutoSize = $true
        $rrForm.Controls.Add($lblOld)
        $txtNN = New-Object System.Windows.Forms.TextBox
        $txtNN.Text = $oldName; $txtNN.Location = New-Object System.Drawing.Point(20, 40); $txtNN.Size = New-Object System.Drawing.Size(320, 22)
        $rrForm.Controls.Add($txtNN)
        $script:PTRRFormRef = $rrForm; $script:PTRRNameRef = $txtNN; $script:PTRROldName = $oldName
        $btnRROK = New-Object System.Windows.Forms.Button
        $btnRROK.Text = 'Rename'; $btnRROK.Size = New-Object System.Drawing.Size(100, 30); $btnRROK.Location = New-Object System.Drawing.Point(80, 75)
        $btnRROK.Add_Click({
            $nn = $script:PTRRNameRef.Text.Trim()
            if ([string]::IsNullOrWhiteSpace($nn) -or $nn -eq $script:PTRROldName) { return }
            try {
                $prObj = Get-CimInstance Win32_Printer -Filter "Name='$($script:PTRROldName -replace "'","''")'" -CimSession $script:PTRemoteSession -ErrorAction Stop
                Invoke-CimMethod -InputObject $prObj -MethodName RenamePrinter -Arguments @{NewPrinterName=$nn} -CimSession $script:PTRemoteSession -ErrorAction Stop | Out-Null
                [System.Windows.Forms.MessageBox]::Show("Renamed to '$nn' on remote PC.", 'Done', 'OK', 'Information')
                $script:PTRRFormRef.Close(); & $script:PTRefreshRemotePrinters
            } catch {
                [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
            }
        })
        $rrForm.Controls.Add($btnRROK)
        $btnRRCancel = New-Object System.Windows.Forms.Button
        $btnRRCancel.Text = 'Cancel'; $btnRRCancel.Size = New-Object System.Drawing.Size(100, 30); $btnRRCancel.Location = New-Object System.Drawing.Point(190, 75); $btnRRCancel.DialogResult = 'Cancel'
        $rrForm.Controls.Add($btnRRCancel)
        $rrForm.ShowDialog() | Out-Null; $rrForm.Dispose()
    })
    $grpRemoteActions.Controls.Add($btnRRename)

    # Ping remote printer port
    $btnRPing = New-Object System.Windows.Forms.Button
    $btnRPing.Text = 'Ping Printer'; $btnRPing.Font = $rAFont
    $btnRPing.Location = New-Object System.Drawing.Point($ra2, 72); $btnRPing.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRPing.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        if ($script:PTDgvRemote.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a remote printer first.', 'Required', 'OK', 'Warning'); return
        }
        $port = $script:PTDgvRemote.SelectedRows[0].Cells['Port'].Value
        # Try to resolve the port to an IP
        $pingIP = $null
        if ($port -match '^\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}$') {
            $pingIP = $port
        } else {
            try {
                $pp = Get-CimInstance Win32_TCPIPPrinterPort -Filter "Name='$port'" -CimSession $script:PTRemoteSession -ErrorAction SilentlyContinue
                if ($pp -and $pp.HostAddress) { $pingIP = $pp.HostAddress }
            } catch { }
        }
        if (-not $pingIP) {
            # Try extracting IP from port name like IP_192.168.1.100
            if ($port -match 'IP_(\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3})') { $pingIP = $Matches[1] }
        }
        if (-not $pingIP) {
            [System.Windows.Forms.MessageBox]::Show("Cannot determine IP from port '$port'.", 'Info', 'OK', 'Information'); return
        }
        $result = Test-Connection -ComputerName $pingIP -Count 2 -Quiet -ErrorAction SilentlyContinue
        if ($result) {
            [System.Windows.Forms.MessageBox]::Show("Printer at $pingIP is ONLINE.", 'Ping Result', 'OK', 'Information')
        } else {
            [System.Windows.Forms.MessageBox]::Show("Printer at $pingIP is OFFLINE or unreachable.", 'Ping Result', 'OK', 'Warning')
        }
    })
    $grpRemoteActions.Controls.Add($btnRPing)

    # Remote Drivers info
    $btnRDrivers = New-Object System.Windows.Forms.Button
    $btnRDrivers.Text = 'View Drivers'; $btnRDrivers.Font = $rAFont
    $btnRDrivers.Location = New-Object System.Drawing.Point($ra1, 114); $btnRDrivers.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRDrivers.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        $drvForm = New-Object System.Windows.Forms.Form
        $drvForm.Text = 'Remote Printer Drivers'; $drvForm.Size = New-Object System.Drawing.Size(600, 400)
        $drvForm.StartPosition = 'CenterParent'; $drvForm.MinimizeBox = $false
        $drvDgv = New-Object System.Windows.Forms.DataGridView
        $drvDgv.Dock = 'Fill'
        & $script:PTStyleDgv $drvDgv
        @('Driver Name','Version','Environment') | ForEach-Object { $drvDgv.Columns.Add($_, $_) | Out-Null }
        try {
            $drivers = Get-CimInstance Win32_PrinterDriver -CimSession $script:PTRemoteSession -ErrorAction Stop
            foreach ($d in $drivers) {
                $name = ($d.Name -split ',')[0]
                $drvDgv.Rows.Add($name, $d.DriverPath, $d.SupportedPlatform) | Out-Null
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
        $drvForm.Controls.Add($drvDgv)
        $drvForm.ShowDialog() | Out-Null; $drvForm.Dispose()
    })
    $grpRemoteActions.Controls.Add($btnRDrivers)

    # Remote Ports info
    $btnRPorts = New-Object System.Windows.Forms.Button
    $btnRPorts.Text = 'View Ports'; $btnRPorts.Font = $rAFont
    $btnRPorts.Location = New-Object System.Drawing.Point($ra2, 114); $btnRPorts.Size = New-Object System.Drawing.Size($raW, $raH)
    $btnRPorts.Add_Click({
        if (-not $script:PTRemoteSession) { [System.Windows.Forms.MessageBox]::Show('Not connected.', 'Info', 'OK', 'Warning'); return }
        $portForm = New-Object System.Windows.Forms.Form
        $portForm.Text = 'Remote Printer Ports'; $portForm.Size = New-Object System.Drawing.Size(600, 400)
        $portForm.StartPosition = 'CenterParent'; $portForm.MinimizeBox = $false
        $portDgv = New-Object System.Windows.Forms.DataGridView
        $portDgv.Dock = 'Fill'
        & $script:PTStyleDgv $portDgv
        @('Port Name','Host Address','Port Number','Protocol') | ForEach-Object { $portDgv.Columns.Add($_, $_) | Out-Null }
        try {
            $ports = Get-CimInstance Win32_TCPIPPrinterPort -CimSession $script:PTRemoteSession -ErrorAction Stop
            foreach ($pp in $ports) {
                $proto = if ($pp.Protocol -eq 1) { 'RAW' } elseif ($pp.Protocol -eq 2) { 'LPR' } else { $pp.Protocol }
                $portDgv.Rows.Add($pp.Name, $pp.HostAddress, $pp.PortNumber, $proto) | Out-Null
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
        $portForm.Controls.Add($portDgv)
        $portForm.ShowDialog() | Out-Null; $portForm.Dispose()
    })
    $grpRemoteActions.Controls.Add($btnRPorts)

    # --- Remote Print Queue ---
    $grpRemoteQueue = New-Object System.Windows.Forms.GroupBox
    $grpRemoteQueue.Text = ' Remote Print Queue '
    $grpRemoteQueue.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpRemoteQueue.ForeColor = $accentGold
    $grpRemoteQueue.Location = New-Object System.Drawing.Point(15, ($row3Y + 425))
    $grpRemoteQueue.Size = New-Object System.Drawing.Size(1150, 230)
    $pnlContent.Controls.Add($grpRemoteQueue)

    $script:PTDgvRemoteQueue = New-Object System.Windows.Forms.DataGridView
    $script:PTDgvRemoteQueue.Location = New-Object System.Drawing.Point(10, 25)
    $script:PTDgvRemoteQueue.Size = New-Object System.Drawing.Size(1130, 145)
    & $script:PTStyleDgv $script:PTDgvRemoteQueue
    @('Printer','Document','Status','Owner','Pages','Size (KB)','Submitted') | ForEach-Object { $script:PTDgvRemoteQueue.Columns.Add($_, $_) | Out-Null }
    $script:PTDgvRemoteQueue.Columns['Document'].Width = 200
    $grpRemoteQueue.Controls.Add($script:PTDgvRemoteQueue)

    $script:PTRefreshRemoteQueue = {
        $script:PTDgvRemoteQueue.Rows.Clear()
        if (-not $script:PTRemoteSession) { return }
        try {
            $jobs = Get-CimInstance Win32_PrintJob -CimSession $script:PTRemoteSession -ErrorAction SilentlyContinue
            foreach ($j in $jobs) {
                $printerName = ($j.Name -split ',')[0]
                $sizeKB = if ($j.Size) { [math]::Round($j.Size / 1024, 1) } else { 0 }
                $ri = $script:PTDgvRemoteQueue.Rows.Add($printerName, $j.Document, $j.JobStatus, $j.Owner, $j.TotalPages, $sizeKB, $j.TimeSubmitted)
                if ($j.JobStatus -match 'Error|Offline') {
                    $script:PTDgvRemoteQueue.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(220, 60, 60)
                } elseif ($j.JobStatus -match 'Print|Spool') {
                    $script:PTDgvRemoteQueue.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                }
            }
            if (-not $jobs -or @($jobs).Count -eq 0) {
                $script:PTDgvRemoteQueue.Rows.Add('', 'No print jobs in remote queue', '', '', '', '', '') | Out-Null
            }
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }

    $rqbY = 178
    $btnRQRefresh = New-Object System.Windows.Forms.Button
    $btnRQRefresh.Text = 'Refresh'; $btnRQRefresh.Font = $bFont
    $btnRQRefresh.Location = New-Object System.Drawing.Point(10, $rqbY); $btnRQRefresh.Size = New-Object System.Drawing.Size(80, $bH)
    $btnRQRefresh.Add_Click({ & $script:PTRefreshRemoteQueue })
    $grpRemoteQueue.Controls.Add($btnRQRefresh)

    $btnRQCancel = New-Object System.Windows.Forms.Button
    $btnRQCancel.Text = 'Cancel Job'; $btnRQCancel.Font = $bFont
    $btnRQCancel.Location = New-Object System.Drawing.Point(95, $rqbY); $btnRQCancel.Size = New-Object System.Drawing.Size(95, $bH)
    $btnRQCancel.Add_Click({
        if (-not $script:PTRemoteSession) { return }
        if ($script:PTDgvRemoteQueue.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a print job first.', 'Required', 'OK', 'Warning'); return
        }
        $doc = $script:PTDgvRemoteQueue.SelectedRows[0].Cells['Document'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Cancel remote job '$doc'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $selPrinter = $script:PTDgvRemoteQueue.SelectedRows[0].Cells['Printer'].Value
            $job = Get-CimInstance Win32_PrintJob -CimSession $script:PTRemoteSession -ErrorAction Stop | Where-Object { ($_.Name -split ',')[0] -eq $selPrinter -and $_.Document -eq $doc } | Select-Object -First 1
            if ($job) {
                Remove-CimInstance -InputObject $job -CimSession $script:PTRemoteSession -ErrorAction Stop
                [System.Windows.Forms.MessageBox]::Show('Remote job cancelled.', 'Done', 'OK', 'Information')
            }
            & $script:PTRefreshRemoteQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemoteQueue.Controls.Add($btnRQCancel)

    $btnRQClearAll = New-Object System.Windows.Forms.Button
    $btnRQClearAll.Text = 'Clear All Jobs'; $btnRQClearAll.Font = $bFont
    $btnRQClearAll.Location = New-Object System.Drawing.Point(195, $rqbY); $btnRQClearAll.Size = New-Object System.Drawing.Size(105, $bH)
    $btnRQClearAll.Add_Click({
        if (-not $script:PTRemoteSession) { return }
        if ([System.Windows.Forms.MessageBox]::Show("Clear ALL print jobs on remote PC?`nThis will restart the remote spooler.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            $svc = Get-CimInstance Win32_Service -Filter "Name='Spooler'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            Invoke-CimMethod -InputObject $svc -MethodName StopService -CimSession $script:PTRemoteSession | Out-Null
            Start-Sleep -Seconds 2
            $svc = Get-CimInstance Win32_Service -Filter "Name='Spooler'" -CimSession $script:PTRemoteSession -ErrorAction Stop
            Invoke-CimMethod -InputObject $svc -MethodName StartService -CimSession $script:PTRemoteSession | Out-Null
            [System.Windows.Forms.MessageBox]::Show('All remote print jobs cleared.', 'Done', 'OK', 'Information')
            Start-Sleep -Milliseconds 500
            & $script:PTRefreshRemoteQueue
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })
    $grpRemoteQueue.Controls.Add($btnRQClearAll)

    # ==================== Connect / Disconnect Logic ====================
    $script:PTBtnConnect.Add_Click({
        $host2 = $script:PTTxtRemoteHost.Text.Trim()
        $user = $script:PTTxtRemoteUser.Text.Trim()
        $pass = $script:PTTxtRemotePass.Text
        if ([string]::IsNullOrWhiteSpace($host2) -or [string]::IsNullOrWhiteSpace($user)) {
            [System.Windows.Forms.MessageBox]::Show('Enter a host/IP and username.', 'Required', 'OK', 'Warning'); return
        }
        $secPass = ConvertTo-SecureString $pass -AsPlainText -Force
        $cred = New-Object System.Management.Automation.PSCredential($user, $secPass)
        $script:PTLblRemoteStatus.Text = 'Connecting...'; $script:PTLblRemoteStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 180, 60)
        [System.Windows.Forms.Application]::DoEvents()
        try {
            # Try WsMan first, fallback to DCOM
            try {
                $so = New-CimSessionOption -Protocol Wsman
                $script:PTRemoteSession = New-CimSession -ComputerName $host2 -Credential $cred -SessionOption $so -ErrorAction Stop
            } catch {
                $so = New-CimSessionOption -Protocol Dcom
                $script:PTRemoteSession = New-CimSession -ComputerName $host2 -Credential $cred -SessionOption $so -ErrorAction Stop
            }
            $script:PTLblRemoteStatus.Text = "Connected ($($script:PTRemoteSession.Protocol))"
            $script:PTLblRemoteStatus.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
            $script:PTBtnConnect.Enabled = $false; $script:PTBtnDisconnect.Enabled = $true
            & $script:PTRefreshRemotePrinters
            & $script:PTRefreshRemoteQueue
        } catch {
            $script:PTLblRemoteStatus.Text = 'Failed'; $script:PTLblRemoteStatus.ForeColor = [System.Drawing.Color]::FromArgb(220, 60, 60)
            $script:PTRemoteSession = $null
            [System.Windows.Forms.MessageBox]::Show("Could not connect to $host2.`nCheck WinRM/firewall/credentials.`n`n$_", 'Connection Failed', 'OK', 'Error')
        }
    })

    $script:PTBtnDisconnect.Add_Click({
        if ($script:PTRemoteSession) {
            Remove-CimSession $script:PTRemoteSession -ErrorAction SilentlyContinue
            $script:PTRemoteSession = $null
        }
        $script:PTDgvRemote.Rows.Clear()
        $script:PTDgvRemoteQueue.Rows.Clear()
        $script:PTLblRemoteStatus.Text = 'Disconnected'; $script:PTLblRemoteStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
        $script:PTBtnConnect.Enabled = $true; $script:PTBtnDisconnect.Enabled = $false
    })

    # ==================== Bottom spacer ====================
    $lblSpacer = New-Object System.Windows.Forms.Label
    $lblSpacer.Location = New-Object System.Drawing.Point(0, ($row3Y + 670))
    $lblSpacer.Size = New-Object System.Drawing.Size(1, 20)
    $pnlContent.Controls.Add($lblSpacer)

    # ==================== Initial Load ====================
    & $script:PTRefreshPrinters
    & $script:PTRefreshQueue

    return $panel
}
