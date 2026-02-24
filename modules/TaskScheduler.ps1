#=======================================================
#  WinToolkit v2.0 - Task Scheduler Module
#=======================================================

function New-TaskSchedulerPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:TSOnBack = $OnBack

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
    $btnBack.Add_Click({ & $script:TSOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Task Scheduler'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(60, 180, 170)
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

    $bFont = New-Object System.Drawing.Font('Segoe UI', 9)

    $lblSearch = New-Object System.Windows.Forms.Label
    $lblSearch.Text = 'Search:'; $lblSearch.Font = $bFont
    $lblSearch.Location = New-Object System.Drawing.Point(10, 10); $lblSearch.AutoSize = $true
    $lblSearch.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $pnlToolbar.Controls.Add($lblSearch)

    $script:TSTxtSearch = New-Object System.Windows.Forms.TextBox
    $script:TSTxtSearch.Location = New-Object System.Drawing.Point(60, 8); $script:TSTxtSearch.Size = New-Object System.Drawing.Size(140, 22)
    $script:TSTxtSearch.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSTxtSearch.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $pnlToolbar.Controls.Add($script:TSTxtSearch)

    $lblStatus = New-Object System.Windows.Forms.Label
    $lblStatus.Text = 'Status:'; $lblStatus.Font = $bFont
    $lblStatus.Location = New-Object System.Drawing.Point(210, 10); $lblStatus.AutoSize = $true
    $lblStatus.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $pnlToolbar.Controls.Add($lblStatus)

    $script:TSCmbStatus = New-Object System.Windows.Forms.ComboBox
    $script:TSCmbStatus.Location = New-Object System.Drawing.Point(255, 8); $script:TSCmbStatus.Size = New-Object System.Drawing.Size(100, 22)
    $script:TSCmbStatus.DropDownStyle = 'DropDownList'
    $script:TSCmbStatus.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSCmbStatus.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    @('All','Ready','Running','Disabled') | ForEach-Object { $script:TSCmbStatus.Items.Add($_) | Out-Null }
    $script:TSCmbStatus.SelectedIndex = 0
    $pnlToolbar.Controls.Add($script:TSCmbStatus)

    $lblFolder = New-Object System.Windows.Forms.Label
    $lblFolder.Text = 'Folder:'; $lblFolder.Font = $bFont
    $lblFolder.Location = New-Object System.Drawing.Point(365, 10); $lblFolder.AutoSize = $true
    $lblFolder.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $pnlToolbar.Controls.Add($lblFolder)

    $script:TSCmbFolder = New-Object System.Windows.Forms.ComboBox
    $script:TSCmbFolder.Location = New-Object System.Drawing.Point(405, 8); $script:TSCmbFolder.Size = New-Object System.Drawing.Size(150, 22)
    $script:TSCmbFolder.DropDownStyle = 'DropDownList'
    $script:TSCmbFolder.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSCmbFolder.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:TSCmbFolder.Items.Add('All Folders') | Out-Null
    $script:TSCmbFolder.SelectedIndex = 0
    $pnlToolbar.Controls.Add($script:TSCmbFolder)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh'; $btnRefresh.Font = $bFont
    $btnRefresh.Location = New-Object System.Drawing.Point(565, 7); $btnRefresh.Size = New-Object System.Drawing.Size(65, 26)
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnRefresh)

    $btnRunNow = New-Object System.Windows.Forms.Button
    $btnRunNow.Text = 'Run Now'; $btnRunNow.Font = $bFont
    $btnRunNow.Location = New-Object System.Drawing.Point(635, 7); $btnRunNow.Size = New-Object System.Drawing.Size(68, 26)
    $btnRunNow.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnRunNow.ForeColor = [System.Drawing.Color]::White
    $btnRunNow.FlatStyle = 'Flat'; $btnRunNow.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnRunNow)

    $btnEnable = New-Object System.Windows.Forms.Button
    $btnEnable.Text = 'Enable'; $btnEnable.Font = $bFont
    $btnEnable.Location = New-Object System.Drawing.Point(708, 7); $btnEnable.Size = New-Object System.Drawing.Size(55, 26)
    $btnEnable.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnEnable.ForeColor = [System.Drawing.Color]::White
    $btnEnable.FlatStyle = 'Flat'; $btnEnable.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnEnable)

    $btnDisable = New-Object System.Windows.Forms.Button
    $btnDisable.Text = 'Disable'; $btnDisable.Font = $bFont
    $btnDisable.Location = New-Object System.Drawing.Point(768, 7); $btnDisable.Size = New-Object System.Drawing.Size(55, 26)
    $btnDisable.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnDisable.ForeColor = [System.Drawing.Color]::White
    $btnDisable.FlatStyle = 'Flat'; $btnDisable.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnDisable)

    $btnDelete = New-Object System.Windows.Forms.Button
    $btnDelete.Text = 'Delete'; $btnDelete.Font = $bFont
    $btnDelete.Location = New-Object System.Drawing.Point(828, 7); $btnDelete.Size = New-Object System.Drawing.Size(50, 26)
    $btnDelete.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnDelete.ForeColor = [System.Drawing.Color]::White
    $btnDelete.FlatStyle = 'Flat'; $btnDelete.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnDelete)

    $btnExportXML = New-Object System.Windows.Forms.Button
    $btnExportXML.Text = 'Export XML'; $btnExportXML.Font = $bFont
    $btnExportXML.Location = New-Object System.Drawing.Point(883, 7); $btnExportXML.Size = New-Object System.Drawing.Size(78, 26)
    $btnExportXML.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnExportXML.ForeColor = [System.Drawing.Color]::White
    $btnExportXML.FlatStyle = 'Flat'; $btnExportXML.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnExportXML)

    $btnOpenMMC = New-Object System.Windows.Forms.Button
    $btnOpenMMC.Text = 'taskschd.msc'; $btnOpenMMC.Font = $bFont
    $btnOpenMMC.Location = New-Object System.Drawing.Point(966, 7); $btnOpenMMC.Size = New-Object System.Drawing.Size(95, 26)
    $btnOpenMMC.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnOpenMMC.ForeColor = [System.Drawing.Color]::White
    $btnOpenMMC.FlatStyle = 'Flat'; $btnOpenMMC.FlatAppearance.BorderSize = 0
    $pnlToolbar.Controls.Add($btnOpenMMC)

    $script:TSLblCount = New-Object System.Windows.Forms.Label
    $script:TSLblCount.Text = ''; $script:TSLblCount.Font = $bFont
    $script:TSLblCount.Location = New-Object System.Drawing.Point(1070, 10); $script:TSLblCount.AutoSize = $true
    $script:TSLblCount.ForeColor = [System.Drawing.Color]::FromArgb(140, 145, 165)
    $pnlToolbar.Controls.Add($script:TSLblCount)

    $panel.Controls.Add($pnlToolbar)

    # ==================== Tasks DataGridView ====================
    $script:TSDgv = New-Object System.Windows.Forms.DataGridView
    $script:TSDgv.Location = New-Object System.Drawing.Point(0, 90)
    $script:TSDgv.Size = New-Object System.Drawing.Size(710, 671)
    $script:TSDgv.ReadOnly = $true; $script:TSDgv.AllowUserToAddRows = $false
    $script:TSDgv.AllowUserToDeleteRows = $false; $script:TSDgv.SelectionMode = 'FullRowSelect'
    $script:TSDgv.MultiSelect = $false
    $script:TSDgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:TSDgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSDgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:TSDgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
    $script:TSDgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
    $script:TSDgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
    $script:TSDgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
    $script:TSDgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $script:TSDgv.EnableHeadersVisualStyles = $false; $script:TSDgv.RowHeadersVisible = $false
    $script:TSDgv.AutoSizeColumnsMode = 'Fill'; $script:TSDgv.BorderStyle = 'None'
    @('TaskName','State','NextRun','LastResult','TaskPath') | ForEach-Object { $script:TSDgv.Columns.Add($_, $_) | Out-Null }
    $script:TSDgv.Columns['TaskName'].Width = 200
    $script:TSDgv.Columns['State'].Width = 70
    $script:TSDgv.Columns['NextRun'].Width = 140
    $script:TSDgv.Columns['LastResult'].Width = 85
    $panel.Controls.Add($script:TSDgv)

    # ==================== Task Details ====================
    $grpDetails = New-Object System.Windows.Forms.GroupBox
    $grpDetails.Text = ' Task Details (Select a task) '
    $grpDetails.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpDetails.ForeColor = [System.Drawing.Color]::FromArgb(60, 180, 170)
    $grpDetails.Location = New-Object System.Drawing.Point(710, 90)
    $grpDetails.Size = New-Object System.Drawing.Size(474, 390)
    $panel.Controls.Add($grpDetails)

    $script:TSTxtDetails = New-Object System.Windows.Forms.TextBox
    $script:TSTxtDetails.Location = New-Object System.Drawing.Point(10, 25)
    $script:TSTxtDetails.Size = New-Object System.Drawing.Size(454, 355)
    $script:TSTxtDetails.Multiline = $true; $script:TSTxtDetails.ReadOnly = $true
    $script:TSTxtDetails.ScrollBars = 'Vertical'; $script:TSTxtDetails.WordWrap = $true
    $script:TSTxtDetails.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $script:TSTxtDetails.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:TSTxtDetails.Font = New-Object System.Drawing.Font('Consolas', 9.5)
    $grpDetails.Controls.Add($script:TSTxtDetails)

    # ==================== Quick Create ====================
    $grpQuick = New-Object System.Windows.Forms.GroupBox
    $grpQuick.Text = ' Quick Create Task '
    $grpQuick.Font = New-Object System.Drawing.Font('Segoe UI', 10, [System.Drawing.FontStyle]::Bold)
    $grpQuick.ForeColor = [System.Drawing.Color]::FromArgb(60, 180, 170)
    $grpQuick.Location = New-Object System.Drawing.Point(710, 485)
    $grpQuick.Size = New-Object System.Drawing.Size(474, 276)
    $panel.Controls.Add($grpQuick)

    $qFont = New-Object System.Drawing.Font('Segoe UI', 8.5)

    $lblTaskName = New-Object System.Windows.Forms.Label
    $lblTaskName.Text = 'Task Name:'; $lblTaskName.Font = $qFont
    $lblTaskName.Location = New-Object System.Drawing.Point(10, 28); $lblTaskName.AutoSize = $true
    $lblTaskName.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $grpQuick.Controls.Add($lblTaskName)

    $script:TSTxtTaskName = New-Object System.Windows.Forms.TextBox
    $script:TSTxtTaskName.Location = New-Object System.Drawing.Point(95, 26); $script:TSTxtTaskName.Size = New-Object System.Drawing.Size(370, 22)
    $script:TSTxtTaskName.Font = $qFont
    $script:TSTxtTaskName.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSTxtTaskName.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $grpQuick.Controls.Add($script:TSTxtTaskName)

    $lblTemplate = New-Object System.Windows.Forms.Label
    $lblTemplate.Text = 'Template:'; $lblTemplate.Font = $qFont
    $lblTemplate.Location = New-Object System.Drawing.Point(10, 58); $lblTemplate.AutoSize = $true
    $lblTemplate.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $grpQuick.Controls.Add($lblTemplate)

    $script:TSCmbTemplate = New-Object System.Windows.Forms.ComboBox
    $script:TSCmbTemplate.Location = New-Object System.Drawing.Point(95, 56); $script:TSCmbTemplate.Size = New-Object System.Drawing.Size(370, 22)
    $script:TSCmbTemplate.DropDownStyle = 'DropDownList'; $script:TSCmbTemplate.Font = $qFont
    $script:TSCmbTemplate.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSCmbTemplate.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    @(
        'Run PowerShell Script',
        'Run Program / Command',
        'Disk Cleanup (cleanmgr)',
        'Clear Temp Files',
        'Restart a Service',
        'Flush DNS Cache',
        'System Restart',
        'Empty Recycle Bin'
    ) | ForEach-Object { $script:TSCmbTemplate.Items.Add($_) | Out-Null }
    $script:TSCmbTemplate.SelectedIndex = 0
    $grpQuick.Controls.Add($script:TSCmbTemplate)

    $lblParam = New-Object System.Windows.Forms.Label
    $lblParam.Text = 'Parameter:'; $lblParam.Font = $qFont
    $lblParam.Location = New-Object System.Drawing.Point(10, 88); $lblParam.AutoSize = $true
    $lblParam.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $grpQuick.Controls.Add($lblParam)

    $script:TSTxtParam = New-Object System.Windows.Forms.TextBox
    $script:TSTxtParam.Location = New-Object System.Drawing.Point(95, 86); $script:TSTxtParam.Size = New-Object System.Drawing.Size(370, 22)
    $script:TSTxtParam.Font = $qFont
    $script:TSTxtParam.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSTxtParam.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    $script:TSTxtParam.Text = 'C:\Scripts\MyScript.ps1'
    $grpQuick.Controls.Add($script:TSTxtParam)

    $lblTrigger = New-Object System.Windows.Forms.Label
    $lblTrigger.Text = 'Trigger:'; $lblTrigger.Font = $qFont
    $lblTrigger.Location = New-Object System.Drawing.Point(10, 118); $lblTrigger.AutoSize = $true
    $lblTrigger.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $grpQuick.Controls.Add($lblTrigger)

    $script:TSCmbTrigger = New-Object System.Windows.Forms.ComboBox
    $script:TSCmbTrigger.Location = New-Object System.Drawing.Point(95, 116); $script:TSCmbTrigger.Size = New-Object System.Drawing.Size(150, 22)
    $script:TSCmbTrigger.DropDownStyle = 'DropDownList'; $script:TSCmbTrigger.Font = $qFont
    $script:TSCmbTrigger.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
    $script:TSCmbTrigger.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
    @('Once','Daily','Weekly','AtStartup','AtLogon') | ForEach-Object { $script:TSCmbTrigger.Items.Add($_) | Out-Null }
    $script:TSCmbTrigger.SelectedIndex = 0
    $grpQuick.Controls.Add($script:TSCmbTrigger)

    $lblTime = New-Object System.Windows.Forms.Label
    $lblTime.Text = 'Time:'; $lblTime.Font = $qFont
    $lblTime.Location = New-Object System.Drawing.Point(255, 118); $lblTime.AutoSize = $true
    $lblTime.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $grpQuick.Controls.Add($lblTime)

    $script:TSTimePicker = New-Object System.Windows.Forms.DateTimePicker
    $script:TSTimePicker.Location = New-Object System.Drawing.Point(290, 116); $script:TSTimePicker.Size = New-Object System.Drawing.Size(175, 22)
    $script:TSTimePicker.Format = 'Custom'
    $script:TSTimePicker.CustomFormat = 'yyyy-MM-dd HH:mm'
    $script:TSTimePicker.Value = (Get-Date).AddHours(1)
    $grpQuick.Controls.Add($script:TSTimePicker)

    $chkRunAsAdmin = New-Object System.Windows.Forms.CheckBox
    $chkRunAsAdmin.Text = 'Run with highest privileges'; $chkRunAsAdmin.Font = $qFont
    $chkRunAsAdmin.Location = New-Object System.Drawing.Point(95, 148); $chkRunAsAdmin.AutoSize = $true
    $chkRunAsAdmin.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $chkRunAsAdmin.Checked = $true
    $grpQuick.Controls.Add($chkRunAsAdmin)

    $chkHidden = New-Object System.Windows.Forms.CheckBox
    $chkHidden.Text = 'Hidden (no window)'; $chkHidden.Font = $qFont
    $chkHidden.Location = New-Object System.Drawing.Point(280, 148); $chkHidden.AutoSize = $true
    $chkHidden.ForeColor = [System.Drawing.Color]::FromArgb(180, 185, 200)
    $chkHidden.Checked = $true
    $grpQuick.Controls.Add($chkHidden)

    $script:TSChkRunAsAdmin = $chkRunAsAdmin
    $script:TSChkHidden = $chkHidden

    $btnCreateTask = New-Object System.Windows.Forms.Button
    $btnCreateTask.Text = 'Create Task'; $btnCreateTask.Font = $qFont
    $btnCreateTask.Location = New-Object System.Drawing.Point(95, 180); $btnCreateTask.Size = New-Object System.Drawing.Size(100, 30)
    $btnCreateTask.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnCreateTask.ForeColor = [System.Drawing.Color]::White
    $btnCreateTask.FlatStyle = 'Flat'; $btnCreateTask.FlatAppearance.BorderSize = 0
    $grpQuick.Controls.Add($btnCreateTask)

    $btnBrowseScript = New-Object System.Windows.Forms.Button
    $btnBrowseScript.Text = 'Browse...'; $btnBrowseScript.Font = $qFont
    $btnBrowseScript.Location = New-Object System.Drawing.Point(200, 180); $btnBrowseScript.Size = New-Object System.Drawing.Size(75, 30)
    $btnBrowseScript.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnBrowseScript.ForeColor = [System.Drawing.Color]::White
    $btnBrowseScript.FlatStyle = 'Flat'; $btnBrowseScript.FlatAppearance.BorderSize = 0
    $grpQuick.Controls.Add($btnBrowseScript)

    $btnImportXML = New-Object System.Windows.Forms.Button
    $btnImportXML.Text = 'Import XML'; $btnImportXML.Font = $qFont
    $btnImportXML.Location = New-Object System.Drawing.Point(280, 180); $btnImportXML.Size = New-Object System.Drawing.Size(85, 30)
    $btnImportXML.BackColor = [System.Drawing.Color]::FromArgb(50, 55, 68)
    $btnImportXML.ForeColor = [System.Drawing.Color]::White
    $btnImportXML.FlatStyle = 'Flat'; $btnImportXML.FlatAppearance.BorderSize = 0
    $grpQuick.Controls.Add($btnImportXML)

    $script:TSLblQuickStatus = New-Object System.Windows.Forms.Label
    $script:TSLblQuickStatus.Text = ''; $script:TSLblQuickStatus.Font = $qFont
    $script:TSLblQuickStatus.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:TSLblQuickStatus.Location = New-Object System.Drawing.Point(95, 220); $script:TSLblQuickStatus.AutoSize = $true
    $grpQuick.Controls.Add($script:TSLblQuickStatus)

    # Update parameter hint when template changes
    $script:TSCmbTemplate.Add_SelectedIndexChanged({
        switch ($script:TSCmbTemplate.SelectedItem) {
            'Run PowerShell Script'    { $script:TSTxtParam.Text = 'C:\Scripts\MyScript.ps1' }
            'Run Program / Command'    { $script:TSTxtParam.Text = 'C:\Path\To\Program.exe' }
            'Disk Cleanup (cleanmgr)'  { $script:TSTxtParam.Text = '' }
            'Clear Temp Files'         { $script:TSTxtParam.Text = '' }
            'Restart a Service'        { $script:TSTxtParam.Text = 'Spooler' }
            'Flush DNS Cache'          { $script:TSTxtParam.Text = '' }
            'System Restart'           { $script:TSTxtParam.Text = '' }
            'Empty Recycle Bin'        { $script:TSTxtParam.Text = '' }
        }
    })

    # Store tasks data for details
    $script:TSTasks = @()

    # ==================== Refresh Logic ====================
    $script:TSRefresh = {
        $script:TSDgv.Rows.Clear()
        $script:TSTxtDetails.Text = ''
        $script:TSTasks = @()
        $filter = $script:TSTxtSearch.Text.Trim()
        $statusFilter = $script:TSCmbStatus.SelectedItem
        $folderFilter = $script:TSCmbFolder.SelectedItem

        $readyCount = 0; $runningCount = 0; $disabledCount = 0

        try {
            $tasks = Get-ScheduledTask -ErrorAction Stop
            # Populate folder list (only on first load or if empty)
            if ($script:TSCmbFolder.Items.Count -le 1) {
                $folders = $tasks | Select-Object -ExpandProperty TaskPath -Unique | Sort-Object
                foreach ($f in $folders) {
                    if ($f -and -not $script:TSCmbFolder.Items.Contains($f)) {
                        $script:TSCmbFolder.Items.Add($f) | Out-Null
                    }
                }
            }

            foreach ($task in $tasks) {
                # Filter by name
                if ($filter -and $task.TaskName -notlike "*$filter*") { continue }
                # Filter by status
                $stateStr = [string]$task.State
                if ($statusFilter -ne 'All' -and $stateStr -ne $statusFilter) { continue }
                # Filter by folder
                if ($folderFilter -ne 'All Folders' -and $task.TaskPath -ne $folderFilter) { continue }

                # Get task info for next run time and last result
                $nextRun = 'N/A'; $lastResult = 'N/A'
                try {
                    $info = $task | Get-ScheduledTaskInfo -ErrorAction SilentlyContinue
                    if ($info) {
                        if ($info.NextRunTime -and $info.NextRunTime -gt [DateTime]::MinValue) {
                            $nextRun = $info.NextRunTime.ToString('yyyy-MM-dd HH:mm')
                        }
                        $lastResult = '0x{0:X}' -f $info.LastTaskResult
                        if ($info.LastTaskResult -eq 0) { $lastResult = 'Success (0x0)' }
                        elseif ($info.LastTaskResult -eq 267011) { $lastResult = 'Never Run' }
                        elseif ($info.LastTaskResult -eq 267009) { $lastResult = 'Running' }
                    }
                } catch { }

                $ri = $script:TSDgv.Rows.Add($task.TaskName, $stateStr, $nextRun, $lastResult, $task.TaskPath)
                switch ($stateStr) {
                    'Ready'    { $script:TSDgv.Rows[$ri].Cells['State'].Style.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100); $readyCount++ }
                    'Running'  { $script:TSDgv.Rows[$ri].Cells['State'].Style.ForeColor = [System.Drawing.Color]::FromArgb(80, 160, 255); $runningCount++ }
                    'Disabled' { $script:TSDgv.Rows[$ri].Cells['State'].Style.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80); $disabledCount++ }
                    default    { $readyCount++ }
                }

                $script:TSTasks += $task
            }

            $total = $script:TSDgv.Rows.Count
            $script:TSLblCount.Text = "$total tasks"
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error loading tasks: $_", 'Error', 'OK', 'Error')
        }
    }

    # ==================== Event Handlers ====================
    $btnRefresh.Add_Click({ & $script:TSRefresh })
    $script:TSTxtSearch.Add_KeyDown({
        if ($_.KeyCode -eq 'Enter') { & $script:TSRefresh; $_.SuppressKeyPress = $true }
    })
    $script:TSCmbStatus.Add_SelectedIndexChanged({ & $script:TSRefresh })
    $script:TSCmbFolder.Add_SelectedIndexChanged({ & $script:TSRefresh })
    $btnOpenMMC.Add_Click({ Start-Process 'taskschd.msc' })

    # Selection changed - show task details
    $script:TSDgv.Add_SelectionChanged({
        if ($script:TSDgv.SelectedRows.Count -eq 0) { $script:TSTxtDetails.Text = ''; return }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        try {
            $details = "Task Name:   $($task.TaskName)`r`n"
            $details += "Task Path:   $($task.TaskPath)`r`n"
            $details += "State:       $($task.State)`r`n"
            $details += "Author:      $($task.Author)`r`n"
            $details += "Description: $($task.Description)`r`n"
            $details += "URI:         $($task.URI)`r`n"

            # Run level
            if ($task.Principal) {
                $details += "Run As:      $($task.Principal.UserId)`r`n"
                $details += "Run Level:   $($task.Principal.RunLevel)`r`n"
            }

            # Triggers
            $details += "`r`n--- Triggers ---`r`n"
            if ($task.Triggers) {
                $trigIdx = 1
                foreach ($trig in $task.Triggers) {
                    $trigType = $trig.CimClass.CimClassName -replace 'MSFT_Task', '' -replace 'Trigger', ''
                    $details += "  [$trigIdx] Type: $trigType"
                    if ($trig.StartBoundary) { $details += " | Start: $($trig.StartBoundary)" }
                    if ($trig.Enabled -eq $false) { $details += " | DISABLED" }
                    if ($trig.Repetition -and $trig.Repetition.Interval) {
                        $details += " | Repeat: $($trig.Repetition.Interval)"
                    }
                    $details += "`r`n"
                    $trigIdx++
                }
            } else { $details += "  (none)`r`n" }

            # Actions
            $details += "`r`n--- Actions ---`r`n"
            if ($task.Actions) {
                $actIdx = 1
                foreach ($act in $task.Actions) {
                    $details += "  [$actIdx] Execute: $($act.Execute)"
                    if ($act.Arguments) { $details += " $($act.Arguments)" }
                    if ($act.WorkingDirectory) { $details += " | Dir: $($act.WorkingDirectory)" }
                    $details += "`r`n"
                    $actIdx++
                }
            } else { $details += "  (none)`r`n" }

            # Task info (last/next run)
            try {
                $info = $task | Get-ScheduledTaskInfo -ErrorAction SilentlyContinue
                if ($info) {
                    $details += "`r`n--- Run History ---`r`n"
                    $details += "  Last Run:    $($info.LastRunTime)`r`n"
                    $details += "  Last Result: 0x$([Convert]::ToString($info.LastTaskResult, 16).ToUpper())"
                    if ($info.LastTaskResult -eq 0) { $details += ' (Success)' }
                    $details += "`r`n"
                    $details += "  Next Run:    $($info.NextRunTime)`r`n"
                    $details += "  Missed Runs: $($info.NumberOfMissedRuns)`r`n"
                }
            } catch { }

            # Settings
            if ($task.Settings) {
                $details += "`r`n--- Settings ---`r`n"
                $details += "  Allow On Demand:      $($task.Settings.AllowDemandStart)`r`n"
                $details += "  Stop If Going On Battery: $($task.Settings.StopIfGoingOnBatteries)`r`n"
                $details += "  Wake To Run:          $($task.Settings.WakeToRun)`r`n"
                $details += "  Hidden:               $($task.Settings.Hidden)`r`n"
            }

            $script:TSTxtDetails.Text = $details
        } catch {
            $script:TSTxtDetails.Text = "Error loading task details: $_"
        }
    })

    # ==================== Run Now ====================
    $btnRunNow.Add_Click({
        if ($script:TSDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a task.', 'Required', 'OK', 'Warning'); return
        }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        $taskPath = $task.TaskPath + $task.TaskName
        try {
            Start-ScheduledTask -TaskPath $task.TaskPath -TaskName $task.TaskName -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Task '$($task.TaskName)' started.", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error running task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Enable ====================
    $btnEnable.Add_Click({
        if ($script:TSDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a task.', 'Required', 'OK', 'Warning'); return
        }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        try {
            Enable-ScheduledTask -TaskPath $task.TaskPath -TaskName $task.TaskName -ErrorAction Stop | Out-Null
            [System.Windows.Forms.MessageBox]::Show("Task '$($task.TaskName)' enabled.", 'Done', 'OK', 'Information')
            & $script:TSRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error enabling task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Disable ====================
    $btnDisable.Add_Click({
        if ($script:TSDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a task.', 'Required', 'OK', 'Warning'); return
        }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        if ([System.Windows.Forms.MessageBox]::Show("Disable task '$($task.TaskName)'?", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Disable-ScheduledTask -TaskPath $task.TaskPath -TaskName $task.TaskName -ErrorAction Stop | Out-Null
            [System.Windows.Forms.MessageBox]::Show("Task '$($task.TaskName)' disabled.", 'Done', 'OK', 'Information')
            & $script:TSRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error disabling task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Delete ====================
    $btnDelete.Add_Click({
        if ($script:TSDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a task.', 'Required', 'OK', 'Warning'); return
        }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        if ([System.Windows.Forms.MessageBox]::Show("Delete task '$($task.TaskName)'?`n`nPath: $($task.TaskPath)`nThis cannot be undone.", 'Confirm', 'YesNo', 'Warning') -ne 'Yes') { return }
        try {
            Unregister-ScheduledTask -TaskPath $task.TaskPath -TaskName $task.TaskName -Confirm:$false -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Task '$($task.TaskName)' deleted.", 'Done', 'OK', 'Information')
            & $script:TSRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error deleting task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Export XML ====================
    $btnExportXML.Add_Click({
        if ($script:TSDgv.SelectedRows.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('Select a task.', 'Required', 'OK', 'Warning'); return
        }
        $idx = $script:TSDgv.SelectedRows[0].Index
        if ($idx -ge $script:TSTasks.Count) { return }
        $task = $script:TSTasks[$idx]
        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'XML Files (*.xml)|*.xml|All Files (*.*)|*.*'
        $sfd.FileName = "$($task.TaskName).xml"
        $sfd.Title = 'Export Task as XML'
        if ($sfd.ShowDialog() -ne 'OK') { return }
        try {
            $xml = Export-ScheduledTask -TaskPath $task.TaskPath -TaskName $task.TaskName -ErrorAction Stop
            $xml | Out-File -FilePath $sfd.FileName -Encoding UTF8 -ErrorAction Stop
            [System.Windows.Forms.MessageBox]::Show("Task exported to:`n$($sfd.FileName)", 'Done', 'OK', 'Information')
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error exporting task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Browse Script ====================
    $btnBrowseScript.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Filter = 'PowerShell Scripts (*.ps1)|*.ps1|Batch Files (*.bat;*.cmd)|*.bat;*.cmd|Executables (*.exe)|*.exe|All Files (*.*)|*.*'
        $ofd.Title = 'Select Script or Program'
        if ($ofd.ShowDialog() -eq 'OK') {
            $script:TSTxtParam.Text = $ofd.FileName
        }
    })

    # ==================== Import XML ====================
    $btnImportXML.Add_Click({
        $ofd = New-Object System.Windows.Forms.OpenFileDialog
        $ofd.Filter = 'XML Files (*.xml)|*.xml|All Files (*.*)|*.*'
        $ofd.Title = 'Import Task from XML'
        if ($ofd.ShowDialog() -ne 'OK') { return }
        try {
            $xmlContent = Get-Content -Path $ofd.FileName -Raw -ErrorAction Stop
            $importName = [System.IO.Path]::GetFileNameWithoutExtension($ofd.FileName)

            $dlg = New-Object System.Windows.Forms.Form
            $dlg.Text = 'Import Task'; $dlg.Size = New-Object System.Drawing.Size(380, 130)
            $dlg.StartPosition = 'CenterParent'; $dlg.FormBorderStyle = 'FixedDialog'
            $dlg.MaximizeBox = $false; $dlg.MinimizeBox = $false

            $lbl = New-Object System.Windows.Forms.Label
            $lbl.Text = 'Task Name:'; $lbl.Font = $bFont
            $lbl.Location = New-Object System.Drawing.Point(15, 18); $lbl.AutoSize = $true
            $dlg.Controls.Add($lbl)

            $txtName = New-Object System.Windows.Forms.TextBox
            $txtName.Text = $importName; $txtName.Font = $bFont
            $txtName.Location = New-Object System.Drawing.Point(95, 16); $txtName.Size = New-Object System.Drawing.Size(250, 22)
            $dlg.Controls.Add($txtName)

            $btnOK = New-Object System.Windows.Forms.Button
            $btnOK.Text = 'Import'; $btnOK.Location = New-Object System.Drawing.Point(180, 50); $btnOK.Size = New-Object System.Drawing.Size(80, 28)
            $btnOK.DialogResult = 'OK'
            $dlg.Controls.Add($btnOK)

            $btnCancel = New-Object System.Windows.Forms.Button
            $btnCancel.Text = 'Cancel'; $btnCancel.Location = New-Object System.Drawing.Point(265, 50); $btnCancel.Size = New-Object System.Drawing.Size(80, 28)
            $btnCancel.DialogResult = 'Cancel'
            $dlg.Controls.Add($btnCancel)

            $dlg.AcceptButton = $btnOK; $dlg.CancelButton = $btnCancel

            if ($dlg.ShowDialog() -eq 'OK') {
                $newName = $txtName.Text.Trim()
                if ($newName) {
                    Register-ScheduledTask -TaskName $newName -Xml $xmlContent -Force -ErrorAction Stop | Out-Null
                    [System.Windows.Forms.MessageBox]::Show("Task '$newName' imported.", 'Done', 'OK', 'Information')
                    & $script:TSRefresh
                }
            }
            $dlg.Dispose()
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error importing task: $_", 'Error', 'OK', 'Error')
        }
    })

    # ==================== Create Task ====================
    $btnCreateTask.Add_Click({
        $taskName = $script:TSTxtTaskName.Text.Trim()
        if ([string]::IsNullOrWhiteSpace($taskName)) {
            [System.Windows.Forms.MessageBox]::Show('Enter a task name.', 'Required', 'OK', 'Warning'); return
        }

        $template = $script:TSCmbTemplate.SelectedItem
        $param = $script:TSTxtParam.Text.Trim()
        $triggerType = $script:TSCmbTrigger.SelectedItem
        $triggerTime = $script:TSTimePicker.Value
        $runAsAdmin = $script:TSChkRunAsAdmin.Checked
        $hidden = $script:TSChkHidden.Checked

        # Build action based on template
        $action = $null
        switch ($template) {
            'Run PowerShell Script' {
                if (-not $param) { [System.Windows.Forms.MessageBox]::Show('Enter the script path.', 'Required', 'OK', 'Warning'); return }
                $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-ExecutionPolicy Bypass -NoProfile -File `"$param`""
            }
            'Run Program / Command' {
                if (-not $param) { [System.Windows.Forms.MessageBox]::Show('Enter the program path.', 'Required', 'OK', 'Warning'); return }
                $action = New-ScheduledTaskAction -Execute $param
            }
            'Disk Cleanup (cleanmgr)' {
                $action = New-ScheduledTaskAction -Execute 'cleanmgr.exe' -Argument '/sagerun:1'
            }
            'Clear Temp Files' {
                $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -Command `"Remove-Item -Path `$env:TEMP\* -Recurse -Force -ErrorAction SilentlyContinue`""
            }
            'Restart a Service' {
                if (-not $param) { [System.Windows.Forms.MessageBox]::Show('Enter the service name (e.g. Spooler).', 'Required', 'OK', 'Warning'); return }
                $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -Command `"Restart-Service -Name '$param' -Force`""
            }
            'Flush DNS Cache' {
                $action = New-ScheduledTaskAction -Execute 'ipconfig.exe' -Argument '/flushdns'
            }
            'System Restart' {
                $action = New-ScheduledTaskAction -Execute 'shutdown.exe' -Argument '/r /t 60 /c "Scheduled restart by WinToolkit"'
            }
            'Empty Recycle Bin' {
                $action = New-ScheduledTaskAction -Execute 'powershell.exe' -Argument "-NoProfile -Command `"Clear-RecycleBin -Force -ErrorAction SilentlyContinue`""
            }
        }

        if (-not $action) {
            [System.Windows.Forms.MessageBox]::Show('Could not create action for selected template.', 'Error', 'OK', 'Error'); return
        }

        # Build trigger
        $trigger = switch ($triggerType) {
            'Once'      { New-ScheduledTaskTrigger -Once -At $triggerTime }
            'Daily'     { New-ScheduledTaskTrigger -Daily -At $triggerTime }
            'Weekly'    { New-ScheduledTaskTrigger -Weekly -At $triggerTime -DaysOfWeek Monday }
            'AtStartup' { New-ScheduledTaskTrigger -AtStartup }
            'AtLogon'   { New-ScheduledTaskTrigger -AtLogon }
        }

        # Build settings
        $settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
        if ($hidden) { $settings.Hidden = $true }

        # Build principal
        $principal = $null
        if ($runAsAdmin) {
            $principal = New-ScheduledTaskPrincipal -UserId 'SYSTEM' -RunLevel Highest -LogonType ServiceAccount
        }

        try {
            if ($principal) {
                Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Principal $principal -Force -ErrorAction Stop | Out-Null
            } else {
                Register-ScheduledTask -TaskName $taskName -Action $action -Trigger $trigger -Settings $settings -Force -ErrorAction Stop | Out-Null
            }
            [System.Windows.Forms.MessageBox]::Show("Task '$taskName' created.", 'Done', 'OK', 'Information')
            $script:TSLblQuickStatus.Text = "Created: $taskName"
            $script:TSLblQuickStatus.ForeColor = [System.Drawing.Color]::FromArgb(40, 200, 100)
            & $script:TSRefresh
        } catch {
            [System.Windows.Forms.MessageBox]::Show("Error creating task: $_", 'Error', 'OK', 'Error')
            $script:TSLblQuickStatus.Text = "Failed to create task"
            $script:TSLblQuickStatus.ForeColor = [System.Drawing.Color]::FromArgb(200, 80, 80)
        }
    })

    # ==================== Initial Load ====================
    & $script:TSRefresh

    return $panel
}
