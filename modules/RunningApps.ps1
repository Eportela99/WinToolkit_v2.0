#=======================================================
#  WinToolkit v2.0 - Running Apps Module
#=======================================================

function New-RunningAppsPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:RAOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:RAOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Running Apps'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(220, 80, 80)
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

    $script:RATxtSearch = New-Object System.Windows.Forms.TextBox
    $script:RATxtSearch.Location = New-Object System.Drawing.Point(60, 8); $script:RATxtSearch.Size = New-Object System.Drawing.Size(200, 22)
    $script:RATxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:RATxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlToolbar.Controls.Add($script:RATxtSearch)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $btnRefresh.Location = New-Object System.Drawing.Point(270, 7); $btnRefresh.Size = New-Object System.Drawing.Size(75, 26)
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnEndTask = New-Object System.Windows.Forms.Button
    $btnEndTask.Text = 'End Task'; $btnEndTask.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnEndTask.ForeColor = [System.Drawing.Color]::White
    $btnEndTask.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnEndTask.FlatStyle = 'Flat'; $btnEndTask.FlatAppearance.BorderSize = 0
    $btnEndTask.Location = New-Object System.Drawing.Point(355, 7); $btnEndTask.Size = New-Object System.Drawing.Size(80, 26)
    $pnlToolbar.Controls.Add($btnEndTask)

    $btnEndTree = New-Object System.Windows.Forms.Button
    $btnEndTree.Text = 'End Task Tree'; $btnEndTree.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnEndTree.ForeColor = [System.Drawing.Color]::White
    $btnEndTree.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnEndTree.FlatStyle = 'Flat'; $btnEndTree.FlatAppearance.BorderSize = 0
    $btnEndTree.Location = New-Object System.Drawing.Point(445, 7); $btnEndTree.Size = New-Object System.Drawing.Size(100, 26)
    $pnlToolbar.Controls.Add($btnEndTree)

    $btnOpenLoc = New-Object System.Windows.Forms.Button
    $btnOpenLoc.Text = 'Open Location'; $btnOpenLoc.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnOpenLoc.ForeColor = [System.Drawing.Color]::White
    $btnOpenLoc.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenLoc.FlatStyle = 'Flat'; $btnOpenLoc.FlatAppearance.BorderSize = 0
    $btnOpenLoc.Location = New-Object System.Drawing.Point(555, 7); $btnOpenLoc.Size = New-Object System.Drawing.Size(100, 26)
    $pnlToolbar.Controls.Add($btnOpenLoc)

    $lblPriority = New-Object System.Windows.Forms.Label
    $lblPriority.Text = 'Priority:'; $lblPriority.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblPriority.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblPriority.Location = New-Object System.Drawing.Point(670, 10); $lblPriority.AutoSize = $true
    $pnlToolbar.Controls.Add($lblPriority)

    $script:RACmbPriority = New-Object System.Windows.Forms.ComboBox
    $script:RACmbPriority.Location = New-Object System.Drawing.Point(720, 8); $script:RACmbPriority.Size = New-Object System.Drawing.Size(120, 22)
    $script:RACmbPriority.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:RACmbPriority.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:RACmbPriority.DropDownStyle = 'DropDownList'
    @('Realtime','High','AboveNormal','Normal','BelowNormal','Idle') | ForEach-Object { $script:RACmbPriority.Items.Add($_) | Out-Null }
    $script:RACmbPriority.SelectedIndex = 3
    $pnlToolbar.Controls.Add($script:RACmbPriority)

    $btnSetPriority = New-Object System.Windows.Forms.Button
    $btnSetPriority.Text = 'Set'; $btnSetPriority.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnSetPriority.ForeColor = [System.Drawing.Color]::White
    $btnSetPriority.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnSetPriority.FlatStyle = 'Flat'; $btnSetPriority.FlatAppearance.BorderSize = 0
    $btnSetPriority.Location = New-Object System.Drawing.Point(845, 7); $btnSetPriority.Size = New-Object System.Drawing.Size(45, 26)
    $pnlToolbar.Controls.Add($btnSetPriority)

    $btnTaskMgr = New-Object System.Windows.Forms.Button
    $btnTaskMgr.Text = 'Task Manager'; $btnTaskMgr.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnTaskMgr.ForeColor = [System.Drawing.Color]::White
    $btnTaskMgr.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnTaskMgr.FlatStyle = 'Flat'; $btnTaskMgr.FlatAppearance.BorderSize = 0
    $btnTaskMgr.Location = New-Object System.Drawing.Point(900, 7); $btnTaskMgr.Size = New-Object System.Drawing.Size(100, 26)
    $pnlToolbar.Controls.Add($btnTaskMgr)

    $script:RALblCount = New-Object System.Windows.Forms.Label
    $script:RALblCount.Text = ''; $script:RALblCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:RALblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:RALblCount.Location = New-Object System.Drawing.Point(1010, 10); $script:RALblCount.AutoSize = $true
    $pnlToolbar.Controls.Add($script:RALblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== DataGridView ====================
    $script:RADgv = New-Object System.Windows.Forms.DataGridView
    $script:RADgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:RADgv.Size = New-Object System.Drawing.Size(1184, 671)
    $script:RADgv.ReadOnly = $true; $script:RADgv.AllowUserToAddRows = $false
    $script:RADgv.AllowUserToDeleteRows = $false; $script:RADgv.SelectionMode = 'FullRowSelect'
    $script:RADgv.MultiSelect = $false
    $script:RADgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:RADgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:RADgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:RADgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:RADgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:RADgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:RADgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:RADgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:RADgv.EnableHeadersVisualStyles = $false; $script:RADgv.RowHeadersVisible = $false
    $script:RADgv.AutoSizeColumnsMode = 'Fill'; $script:RADgv.BorderStyle = 'None'
    @('Type','Name','PID','CPU (s)','Memory (MB)','Status','Path') | ForEach-Object { $script:RADgv.Columns.Add($_, $_) | Out-Null }
    $script:RADgv.Columns['Type'].Width = 45; $script:RADgv.Columns['PID'].Width = 55
    $script:RADgv.Columns['CPU (s)'].Width = 65; $script:RADgv.Columns['Memory (MB)'].Width = 85
    $script:RADgv.Columns['Status'].Width = 75
    $panel.Controls.Add($script:RADgv)

    # ==================== Refresh Logic ====================
    $script:RARefresh = {
        param([string]$Filter)
        $script:RADgv.Rows.Clear()
        $appCount = 0; $bgCount = 0
        try {
            $procs = Get-Process -ErrorAction SilentlyContinue | Sort-Object -Property WorkingSet64 -Descending
            foreach ($p in $procs) {
                if ($Filter -and $p.ProcessName -notlike "*$Filter*" -and "$($p.Id)" -ne $Filter) { continue }
                $type = if ($p.MainWindowHandle -ne [IntPtr]::Zero) { 'App' } else { 'Bg' }
                if ($type -eq 'App') { $appCount++ } else { $bgCount++ }
                $cpuS = if ($p.CPU) { [math]::Round($p.CPU, 1) } else { 0 }
                $memMB = [math]::Round($p.WorkingSet64 / 1MB, 1)
                $status = if ($p.Responding) { 'Running' } else { 'Not Responding' }
                $path = $p.Path
                $ri = $script:RADgv.Rows.Add($type, $p.ProcessName, $p.Id, $cpuS, $memMB, $status, $path)
                if ($type -eq 'App') {
                    $script:RADgv.Rows[$ri].Cells['Type'].Style.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255)
                }
                if ($status -eq 'Not Responding') {
                    $script:RADgv.Rows[$ri].Cells['Status'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 60, 60)
                }
                if ($memMB -gt 500) {
                    $script:RADgv.Rows[$ri].Cells['Memory (MB)'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50)
                }
            }
            $script:RALblCount.Text = "$appCount Apps / $bgCount Background"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:RARefresh $script:RATxtSearch.Text.Trim() })
    $script:RATxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:RARefresh $script:RATxtSearch.Text.Trim(); $_.SuppressKeyPress = $true }
    })

    $btnEndTask.Add_Click({
        if ($script:RADgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a process.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:RADgv.SelectedRows[0].Cells['Name'].Value
        $pid2 = $script:RADgv.SelectedRows[0].Cells['PID'].Value
        if ([System.Windows.Forms.MessageBox]::Show("End task '$pName' (PID $pid2)?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Stop-Process -Id $pid2 -Force -ErrorAction Stop
            Start-Sleep -Milliseconds 300
            & $script:RARefresh $script:RATxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnEndTree.Add_Click({
        if ($script:RADgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a process.', 'Required', 'OK', 'Warning'); return
        }
        $pName = $script:RADgv.SelectedRows[0].Cells['Name'].Value
        $pid2 = $script:RADgv.SelectedRows[0].Cells['PID'].Value
        if ([System.Windows.Forms.MessageBox]::Show("End task tree for '$pName' (PID $pid2)?`nThis will kill all child processes too.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Get-CimInstance Win32_Process -Filter "ParentProcessId = $pid2" -ErrorAction SilentlyContinue | ForEach-Object {
                Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue
            }
            Stop-Process -Id $pid2 -Force -ErrorAction Stop
            Start-Sleep -Milliseconds 300
            & $script:RARefresh $script:RATxtSearch.Text.Trim()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnOpenLoc.Add_Click({
        if ($script:RADgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a process.', 'Required', 'OK', 'Warning'); return
        }
        $path = $script:RADgv.SelectedRows[0].Cells['Path'].Value
        if ($path -and (Test-Path $path)) {
            Start-Process 'explorer.exe' -ArgumentList "/select,`"$path`""
        } else {
            [System.Windows.Forms.MessageBox]::Show('Path not available for this process.', 'Info', 'OK', 'Information')
        }
    })

    $btnSetPriority.Add_Click({
        if ($script:RADgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a process.', 'Required', 'OK', 'Warning'); return
        }
        $pid2 = $script:RADgv.SelectedRows[0].Cells['PID'].Value
        $pName = $script:RADgv.SelectedRows[0].Cells['Name'].Value
        $priority = $script:RACmbPriority.SelectedItem
        try {
            $proc = Get-Process -Id $pid2 -ErrorAction Stop
            $proc.PriorityClass = $priority
            [System.Windows.Forms.MessageBox]::Show("Priority of '$pName' set to $priority.", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error: $_", 'Error', 'OK', 'Error')
        }
    })

    $btnTaskMgr.Add_Click({ Start-Process 'taskmgr.exe' })

    # Initial load
    & $script:RARefresh ''

    return $panel
}
