#=======================================================
#  WinToolkit v2.0 - Event Viewer Module
#=======================================================

function New-EventViewerPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:EVOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:EVOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Event Viewer'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(220, 160, 60)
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

    $lblLog = New-Object System.Windows.Forms.Label
    $lblLog.Text = 'Log:'; $lblLog.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblLog.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblLog.Location = New-Object System.Drawing.Point(10, 10); $lblLog.AutoSize = $true
    $pnlToolbar.Controls.Add($lblLog)

    $script:EVCmbLog = New-Object System.Windows.Forms.ComboBox
    $script:EVCmbLog.Location = New-Object System.Drawing.Point(40, 8); $script:EVCmbLog.Size = New-Object System.Drawing.Size(120, 22)
    $script:EVCmbLog.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:EVCmbLog.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:EVCmbLog.DropDownStyle = 'DropDownList'
    @('System','Application','Security','Setup') | ForEach-Object { $script:EVCmbLog.Items.Add($_) | Out-Null }
    $script:EVCmbLog.SelectedIndex = 0
    $pnlToolbar.Controls.Add($script:EVCmbLog)

    $lblDate = New-Object System.Windows.Forms.Label
    $lblDate.Text = 'Date:'; $lblDate.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblDate.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblDate.Location = New-Object System.Drawing.Point(170, 10); $lblDate.AutoSize = $true
    $pnlToolbar.Controls.Add($lblDate)

    $script:EVDatePicker = New-Object System.Windows.Forms.DateTimePicker
    $script:EVDatePicker.Location = New-Object System.Drawing.Point(205, 8); $script:EVDatePicker.Size = New-Object System.Drawing.Size(170, 22)
    $script:EVDatePicker.Format = 'Short'
    $pnlToolbar.Controls.Add($script:EVDatePicker)

    $lblLevel = New-Object System.Windows.Forms.Label
    $lblLevel.Text = 'Level:'; $lblLevel.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $lblLevel.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $lblLevel.Location = New-Object System.Drawing.Point(385, 10); $lblLevel.AutoSize = $true
    $pnlToolbar.Controls.Add($lblLevel)

    $script:EVCmbLevel = New-Object System.Windows.Forms.ComboBox
    $script:EVCmbLevel.Location = New-Object System.Drawing.Point(425, 8); $script:EVCmbLevel.Size = New-Object System.Drawing.Size(110, 22)
    $script:EVCmbLevel.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:EVCmbLevel.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:EVCmbLevel.DropDownStyle = 'DropDownList'
    @('All','Critical','Error','Warning','Information') | ForEach-Object { $script:EVCmbLevel.Items.Add($_) | Out-Null }
    $script:EVCmbLevel.SelectedIndex = 0
    $pnlToolbar.Controls.Add($script:EVCmbLevel)

    $btnLoad = New-Object System.Windows.Forms.Button
    $btnLoad.Text = 'Load Events'; $btnLoad.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnLoad.ForeColor = [System.Drawing.Color]::White
    $btnLoad.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnLoad.FlatStyle = 'Flat'; $btnLoad.FlatAppearance.BorderSize = 0
    $btnLoad.Location = New-Object System.Drawing.Point(545, 7); $btnLoad.Size = New-Object System.Drawing.Size(90, 26)
    $pnlToolbar.Controls.Add($btnLoad)

    $btnOpenEV = New-Object System.Windows.Forms.Button
    $btnOpenEV.Text = 'eventvwr.msc'; $btnOpenEV.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnOpenEV.ForeColor = [System.Drawing.Color]::White
    $btnOpenEV.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenEV.FlatStyle = 'Flat'; $btnOpenEV.FlatAppearance.BorderSize = 0
    $btnOpenEV.Location = New-Object System.Drawing.Point(645, 7); $btnOpenEV.Size = New-Object System.Drawing.Size(95, 26)
    $pnlToolbar.Controls.Add($btnOpenEV)

    $script:EVLblCount = New-Object System.Windows.Forms.Label
    $script:EVLblCount.Text = ''; $script:EVLblCount.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $script:EVLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $script:EVLblCount.Location = New-Object System.Drawing.Point(755, 10); $script:EVLblCount.AutoSize = $true
    $pnlToolbar.Controls.Add($script:EVLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== Events DataGridView ====================
    $script:EVDgv = New-Object System.Windows.Forms.DataGridView
    $script:EVDgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:EVDgv.Size = New-Object System.Drawing.Size(1184, 430)
    $script:EVDgv.ReadOnly = $true; $script:EVDgv.AllowUserToAddRows = $false
    $script:EVDgv.AllowUserToDeleteRows = $false; $script:EVDgv.SelectionMode = 'FullRowSelect'
    $script:EVDgv.MultiSelect = $false
    $script:EVDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:EVDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:EVDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:EVDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:EVDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:EVDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:EVDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:EVDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:EVDgv.EnableHeadersVisualStyles = $false; $script:EVDgv.RowHeadersVisible = $false
    $script:EVDgv.AutoSizeColumnsMode = 'Fill'; $script:EVDgv.BorderStyle = 'None'
    @('Level','DateTime','Source','EventID') | ForEach-Object { $script:EVDgv.Columns.Add($_, $_) | Out-Null }
    $script:EVDgv.Columns['Level'].Width = 80; $script:EVDgv.Columns['DateTime'].Width = 150
    $script:EVDgv.Columns['EventID'].Width = 70
    $panel.Controls.Add($script:EVDgv)

    # ==================== Event Description ====================
    $grpDesc = New-Object System.Windows.Forms.GroupBox
    $grpDesc.Text = ' Event Details '
    $grpDesc.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpDesc.ForeColor = [System.Drawing.Color]::FromArgb(220, 160, 60)
    $grpDesc.Location = New-Object System.Drawing.Point(0, 520)
    $grpDesc.Size = New-Object System.Drawing.Size(1184, 241)
    $panel.Controls.Add($grpDesc)

    $script:EVTxtDesc = New-Object System.Windows.Forms.TextBox
    $script:EVTxtDesc.Location = New-Object System.Drawing.Point(10, 22)
    $script:EVTxtDesc.Size = New-Object System.Drawing.Size(1164, 210)
    $script:EVTxtDesc.Multiline = $true; $script:EVTxtDesc.ReadOnly = $true
    $script:EVTxtDesc.ScrollBars = 'Vertical'; $script:EVTxtDesc.WordWrap = $true
    $script:EVTxtDesc.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:EVTxtDesc.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:EVTxtDesc.Font = New-Object System.Drawing.Font('Consolas', 9.5)
    $grpDesc.Controls.Add($script:EVTxtDesc)

    # Store events for detail display
    $script:EVEvents = @()

    # ==================== Load Logic ====================
    $script:EVLoadEvents = {
        $script:EVDgv.Rows.Clear()
        $script:EVTxtDesc.Text = ''
        $script:EVEvents = @()
        $logName = $script:EVCmbLog.SelectedItem
        $selDate = $script:EVDatePicker.Value.Date
        $startTime = $selDate
        $endTime = $selDate.AddDays(1)
        $levelFilter = $script:EVCmbLevel.SelectedItem

        $filter = @{ LogName = $logName; StartTime = $startTime; EndTime = $endTime }
        if ($levelFilter -ne 'All') {
            $levelMap = @{ 'Critical' = 1; 'Error' = 2; 'Warning' = 3; 'Information' = 4 }
            $filter['Level'] = $levelMap[$levelFilter]
        }

        try {
            $events = Get-WinEvent -FilterHashtable $filter -MaxEvents 500 -ErrorAction Stop
            $script:EVEvents = $events
            $critCount = 0; $errCount = 0; $warnCount = 0; $infoCount = 0
            foreach ($e in $events) {
                $level = $e.LevelDisplayName
                if (-not $level) {
                    $level = switch ($e.Level) { 1 {'Critical'}; 2 {'Error'}; 3 {'Warning'}; 4 {'Information'}; default {'Info'} }
                }
                $ri = $script:EVDgv.Rows.Add($level, $e.TimeCreated, $e.ProviderName, $e.Id)
                switch ($e.Level) {
                    1 { $script:EVDgv.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(255, 60, 60); $critCount++ }
                    2 { $script:EVDgv.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(220, 80, 80); $errCount++ }
                    3 { $script:EVDgv.Rows[$ri].DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50); $warnCount++ }
                    default { $infoCount++ }
                }
            }
            $script:EVLblCount.Text = "$($events.Count) events | Crit: $critCount  Err: $errCount  Warn: $warnCount  Info: $infoCount"
        } catch {
            if ($_.Exception.Message -match 'No events were found') {
                $script:EVLblCount.Text = '0 events found'
            } else {
                [System.Windows.Forms.MessageBox]::Show("Error loading events: $_", 'Error', 'OK', 'Error')
            }
        }
    }

    # ==================== Event Handlers ====================
    $btnLoad.Add_Click({ & $script:EVLoadEvents })
    $btnOpenEV.Add_Click({ Start-Process 'eventvwr.msc' })

    $script:EVDgv.Add_SelectionChanged({
        if ($script:EVDgv.SelectedRows.Count -eq 0 -or $script:EVEvents.Count -eq 0) { return }
        $idx = $script:EVDgv.SelectedRows[0].Index
        if ($idx -lt $script:EVEvents.Count) {
            $e = $script:EVEvents[$idx]
            $level = $e.LevelDisplayName
            if (-not $level) { $level = switch ($e.Level) { 1 {'Critical'}; 2 {'Error'}; 3 {'Warning'}; 4 {'Information'}; default {'Info'} } }
            $details = "Level:     $level`r`n"
            $details += "Date:      $($e.TimeCreated)`r`n"
            $details += "Source:    $($e.ProviderName)`r`n"
            $details += "Event ID:  $($e.Id)`r`n"
            $details += "Computer:  $($e.MachineName)`r`n"
            $details += "---`r`n"
            $details += $e.Message
            $script:EVTxtDesc.Text = $details
        }
    })

    # Initial load
    & $script:EVLoadEvents

    return $panel
}
