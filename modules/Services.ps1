#=======================================================
#  WinToolkit v2.0 - Services Module
#=======================================================

function New-ServicesPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:SVOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:SVOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Services'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(60, 180, 200)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Toolbar ====================
    $pnlToolbar = New-Object System.Windows.Forms.Panel
    $pnlToolbar.Location = New-Object System.Drawing.Point(0, 50)
    $pnlToolbar.Size = New-Object System.Drawing.Size(1184, 40)
    $pnlToolbar.BackColor = [System.Drawing.Color]::FromArgb(35, 38, 48)

    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Search:'; $lblSearch.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblSearch.Location = New-Object System.Drawing.Point(10, 10); $lblSearch.AutoSize = $true
    $pnlToolbar.Controls.Add($lblSearch)

    $script:SVTxtSearch = New-Object System.Windows.Forms.TextBox
    $script:SVTxtSearch.Location = New-Object System.Drawing.Point(60, 8); $script:SVTxtSearch.Size = New-Object System.Drawing.Size(200, 22)
    $script:SVTxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SVTxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlToolbar.Controls.Add($script:SVTxtSearch)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $btnRefresh.Location = New-Object System.Drawing.Point(270, 7); $btnRefresh.Size = New-Object System.Drawing.Size(75, 26)
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnStart = New-Object System.Windows.Forms.Button
    $btnStart.Text = 'Start'; $btnStart.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnStart.ForeColor = [System.Drawing.Color]::White
    $btnStart.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnStart.FlatStyle = 'Flat'; $btnStart.FlatAppearance.BorderSize = 0
    $btnStart.Location = New-Object System.Drawing.Point(355, 7); $btnStart.Size = New-Object System.Drawing.Size(60, 26)
    $pnlToolbar.Controls.Add($btnStart)

    $btnStop = New-Object System.Windows.Forms.Button
    $btnStop.Text = 'Stop'; $btnStop.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnStop.ForeColor = [System.Drawing.Color]::White
    $btnStop.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnStop.FlatStyle = 'Flat'; $btnStop.FlatAppearance.BorderSize = 0
    $btnStop.Location = New-Object System.Drawing.Point(420, 7); $btnStop.Size = New-Object System.Drawing.Size(60, 26)
    $pnlToolbar.Controls.Add($btnStop)

    $btnRestart = New-Object System.Windows.Forms.Button
    $btnRestart.Text = 'Restart'; $btnRestart.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRestart.ForeColor = [System.Drawing.Color]::White
    $btnRestart.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRestart.FlatStyle = 'Flat'; $btnRestart.FlatAppearance.BorderSize = 0
    $btnRestart.Location = New-Object System.Drawing.Point(485, 7); $btnRestart.Size = New-Object System.Drawing.Size(65, 26)
    $pnlToolbar.Controls.Add($btnRestart)

    $btnOpenSvc = New-Object System.Windows.Forms.Button
    $btnOpenSvc.Text = 'services.msc'; $btnOpenSvc.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnOpenSvc.ForeColor = [System.Drawing.Color]::White
    $btnOpenSvc.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenSvc.FlatStyle = 'Flat'; $btnOpenSvc.FlatAppearance.BorderSize = 0
    $btnOpenSvc.Location = New-Object System.Drawing.Point(560, 7); $btnOpenSvc.Size = New-Object System.Drawing.Size(95, 26)
    $pnlToolbar.Controls.Add($btnOpenSvc)

    $script:SVLblCount = New-Object System.Windows.Forms.Label
    $script:SVLblCount.Text = ''; $script:SVLblCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:SVLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:SVLblCount.Location = New-Object System.Drawing.Point(670, 10); $script:SVLblCount.AutoSize = $true
    $pnlToolbar.Controls.Add($script:SVLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== DataGridView ====================
    $script:SVDgv = New-Object System.Windows.Forms.DataGridView
    $script:SVDgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:SVDgv.Size = New-Object System.Drawing.Size(1184, 671)
    $script:SVDgv.ReadOnly = $true; $script:SVDgv.AllowUserToAddRows = $false
    $script:SVDgv.AllowUserToDeleteRows = $false; $script:SVDgv.SelectionMode = 'FullRowSelect'
    $script:SVDgv.MultiSelect = $false
    $script:SVDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:SVDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:SVDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:SVDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:SVDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:SVDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:SVDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:SVDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:SVDgv.EnableHeadersVisualStyles = $false; $script:SVDgv.RowHeadersVisible = $false
    $script:SVDgv.AutoSizeColumnsMode = 'Fill'; $script:SVDgv.BorderStyle = 'None'
    @('Name','DisplayName','Status','StartType') | ForEach-Object { $script:SVDgv.Columns.Add($_, $_) | Out-Null }
    $script:SVDgv.Columns['Name'].Width = 180; $script:SVDgv.Columns['Status'].Width = 80
    $script:SVDgv.Columns['StartType'].Width = 80
    $panel.Controls.Add($script:SVDgv)

    # ==================== Refresh Logic ====================
    $script:SVRefresh = {
        param([string]$Filter)
        $script:SVDgv.Rows.Clear()
        $runCount = 0; $stopCount = 0
        try {
            Get-Service -ErrorAction Stop | Sort-Object DisplayName | ForEach-Object {
                if ($Filter -and $_.Name -notlike "*$Filter*" -and $_.DisplayName -notlike "*$Filter*") { return }
                $ri = $script:SVDgv.Rows.Add($_.Name, $_.DisplayName, $_.Status, $_.StartType)
                if ($_.Status -eq 'Running') {
                    $script:SVDgv.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
                    $runCount++
                } elseif ($_.Status -eq 'Stopped') {
                    $script:SVDgv.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
                    $stopCount++
                }
            }
            $script:SVLblCount.Text = "$runCount Running / $stopCount Stopped"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:SVRefresh $script:SVTxtSearch.Text.Trim() })
    $script:SVTxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:SVRefresh $script:SVTxtSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })

    $btnStart.Add_Click({
        if ($script:SVDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a service.', 'Required', 'OK', 'Warning'); return
        }
        $svcName = $script:SVDgv.SelectedRows[0].Cells['Name'].Value
        try {
            Start-Service -Name $svcName -ErrorAction Stop
            Start-Sleep -Milliseconds 500
            [System.Windows.Forms.MessageBox]::Show("'$svcName' started.", 'Done', 'OK', 'Information')
            & $script:SVRefresh $script:SVTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnStop.Add_Click({
        if ($script:SVDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a service.', 'Required', 'OK', 'Warning'); return
        }
        $svcName = $script:SVDgv.SelectedRows[0].Cells['Name'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Stop service '$svcName'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Stop-Service -Name $svcName -Force -ErrorAction Stop
            Start-Sleep -Milliseconds 500
            [System.Windows.Forms.MessageBox]::Show("'$svcName' stopped.", 'Done', 'OK', 'Information')
            & $script:SVRefresh $script:SVTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnRestart.Add_Click({
        if ($script:SVDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a service.', 'Required', 'OK', 'Warning'); return
        }
        $svcName = $script:SVDgv.SelectedRows[0].Cells['Name'].Value
        if ([System.Windows.Forms.MessageBox]::Show("Restart service '$svcName'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Restart-Service -Name $svcName -Force -ErrorAction Stop
            Start-Sleep -Milliseconds 500
            [System.Windows.Forms.MessageBox]::Show("'$svcName' restarted.", 'Done', 'OK', 'Information')
            & $script:SVRefresh $script:SVTxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnOpenSvc.Add_Click({ Start-Process 'services.msc' })

    # Initial load
    & $script:SVRefresh ''

    return $panel
}
