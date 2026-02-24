#=======================================================
#  WinToolkit v2.0 - Compliance Dashboard Module
#=======================================================

# ---------- Compliance Evaluation ----------

$script:CDEvaluate = {
    param([PSCustomObject]$FleetResult)

    $compliance = [PSCustomObject]@{
        ComputerName = $FleetResult.ComputerName
        BaselineOK   = $true
        WinBuildOK   = $true
        FirewallOK   = $true
        DefenderOK   = $true
        DiskSpaceOK  = $true
        UpdatesOK    = $true
        OverallStatus = 'Unknown'
    }

    if (-not $FleetResult.Data) {
        $compliance.OverallStatus = 'Unknown'
        $compliance.BaselineOK = $false
        $compliance.WinBuildOK = $false
        $compliance.FirewallOK = $false
        $compliance.DefenderOK = $false
        $compliance.DiskSpaceOK = $false
        $compliance.UpdatesOK = $false
        return $compliance
    }

    $data = $FleetResult.Data

    switch ($FleetResult.Action) {
        'Health Snapshot' {
            # Disk space check
            if ($data.Disks) {
                foreach ($d in $data.Disks) {
                    if ($d.Warning -or $d.PctFree -lt 15) { $compliance.DiskSpaceOK = $false; break }
                }
            }
            # Defender check
            if ($data.DefenderStatus -ne 'Enabled') { $compliance.DefenderOK = $false }
            if (-not $data.DefenderRTP) { $compliance.DefenderOK = $false }
            # Updates check (last update within 30 days)
            if ($data.UpdateStatus -match '(\d+) days ago') {
                $days = [int]$Matches[1]
                if ($days -gt 30) { $compliance.UpdatesOK = $false }
            } elseif ($data.UpdateStatus -eq 'Unknown') {
                $compliance.UpdatesOK = $false
            }
            # OS build check
            if ($data.OSVersion -match 'Build (\d+)') {
                $build = [int]$Matches[1]
                if ($build -lt 17763) { $compliance.WinBuildOK = $false }  # Below Windows 10 1809
            }
        }
        'Security Baseline Scan' {
            if ($data -is [array]) {
                $failedChecks = $data | Where-Object { -not $_.Compliant }
                if ($failedChecks) {
                    $compliance.BaselineOK = $false
                    foreach ($fc in $failedChecks) {
                        if ($fc.Check -match 'Firewall') { $compliance.FirewallOK = $false }
                        if ($fc.Check -match 'Defender') { $compliance.DefenderOK = $false }
                    }
                }
            }
        }
    }

    # Calculate overall
    $fields = @($compliance.BaselineOK, $compliance.WinBuildOK, $compliance.FirewallOK,
                $compliance.DefenderOK, $compliance.DiskSpaceOK, $compliance.UpdatesOK)
    $passCount = ($fields | Where-Object { $_ -eq $true }).Count
    $compliance.OverallStatus = if ($passCount -eq 6) { 'Compliant' }
                                elseif ($passCount -ge 4) { 'Partial' }
                                else { 'Non-Compliant' }

    return $compliance
}

# ---------- Panel Builder ----------

function New-ComplianceDashboardPanel {
    param(
        [System.Windows.Forms.Form]$ParentForm,
        [scriptblock]$OnBack
    )

    $script:CDOnBack = $OnBack
    $script:CDComplianceData = @()

    # DGV styling helper
    $script:CDStyleDgv = {
        param($dgv)
        $dgv.ReadOnly = $true; $dgv.AllowUserToAddRows = $false
        $dgv.AllowUserToDeleteRows = $false; $dgv.SelectionMode = 'FullRowSelect'
        $dgv.MultiSelect = $false
        $dgv.BackgroundColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
        $dgv.DefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(30, 30, 42)
        $dgv.DefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(210, 215, 225)
        $dgv.DefaultCellStyle.SelectionBackColor = [System.Drawing.Color]::FromArgb(60, 100, 180)
        $dgv.DefaultCellStyle.Font = New-Object System.Drawing.Font('Consolas', 9)
        $dgv.ColumnHeadersDefaultCellStyle.BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55)
        $dgv.ColumnHeadersDefaultCellStyle.ForeColor = [System.Drawing.Color]::FromArgb(180, 190, 210)
        $dgv.ColumnHeadersDefaultCellStyle.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
        $dgv.EnableHeadersVisualStyles = $false; $dgv.RowHeadersVisible = $false
        $dgv.AutoSizeColumnsMode = 'Fill'; $dgv.BorderStyle = 'None'
    }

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
    $btnBack.Add_Click({ & $script:CDOnBack })
    $btnBack.Add_MouseEnter({ $this.BackColor = [System.Drawing.Color]::FromArgb(80, 80, 105) })
    $btnBack.Add_MouseLeave({ $this.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80) })
    $pnlHeader.Controls.Add($btnBack)

    $lblTitle = New-Object System.Windows.Forms.Label
    $lblTitle.Text = 'Compliance Dashboard'
    $lblTitle.Font = New-Object System.Drawing.Font('Segoe UI', 16, [System.Drawing.FontStyle]::Bold)
    $lblTitle.ForeColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
    $lblTitle.TextAlign = 'MiddleCenter'
    $lblTitle.Size = New-Object System.Drawing.Size(1184, 50)
    $lblTitle.Location = New-Object System.Drawing.Point(0, 0)
    $pnlHeader.Controls.Add($lblTitle)
    $panel.Controls.Add($pnlHeader)

    # ==================== Summary Cards Row ====================
    $pnlSummary = New-Object System.Windows.Forms.Panel
    $pnlSummary.Location = New-Object System.Drawing.Point(10, 55)
    $pnlSummary.Size = New-Object System.Drawing.Size(1164, 80)
    $pnlSummary.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $panel.Controls.Add($pnlSummary)

    # Helper: create summary card
    $script:CDCreateSummaryCard = {
        param([string]$Title, [int]$X, [System.Drawing.Color]$BGColor)

        $card = New-Object System.Windows.Forms.Panel
        $card.Location = New-Object System.Drawing.Point($X, 5)
        $card.Size = New-Object System.Drawing.Size(182, 70)
        $card.BackColor = $BGColor

        $lblVal = New-Object System.Windows.Forms.Label
        $lblVal.Text = '0'
        $lblVal.Font = New-Object System.Drawing.Font('Segoe UI', 20, [System.Drawing.FontStyle]::Bold)
        $lblVal.ForeColor = [System.Drawing.Color]::White
        $lblVal.TextAlign = 'MiddleCenter'
        $lblVal.Size = New-Object System.Drawing.Size(182, 40)
        $lblVal.Location = New-Object System.Drawing.Point(0, 2)
        $card.Controls.Add($lblVal)

        $lblName = New-Object System.Windows.Forms.Label
        $lblName.Text = $Title
        $lblName.Font = New-Object System.Drawing.Font('Segoe UI', 8)
        $lblName.ForeColor = [System.Drawing.Color]::FromArgb(255, 255, 255)
        $lblName.TextAlign = 'MiddleCenter'
        $lblName.Size = New-Object System.Drawing.Size(182, 20)
        $lblName.Location = New-Object System.Drawing.Point(0, 45)
        $card.Controls.Add($lblName)

        $pnlSummary.Controls.Add($card)
        return $lblVal
    }

    $script:CDLblTotalMachines   = & $script:CDCreateSummaryCard 'Total Machines'    0   ([System.Drawing.Color]::FromArgb(60, 140, 200))
    $script:CDLblFullyCompliant  = & $script:CDCreateSummaryCard 'Fully Compliant'   194 ([System.Drawing.Color]::FromArgb(60, 190, 120))
    $script:CDLblBaselineIssues  = & $script:CDCreateSummaryCard 'Baseline Issues'   388 ([System.Drawing.Color]::FromArgb(200, 70, 70))
    $script:CDLblFirewallIssues  = & $script:CDCreateSummaryCard 'Firewall Issues'   582 ([System.Drawing.Color]::FromArgb(220, 140, 50))
    $script:CDLblDefenderIssues  = & $script:CDCreateSummaryCard 'Defender Issues'   776 ([System.Drawing.Color]::FromArgb(220, 80, 80))
    $script:CDLblDiskCritical    = & $script:CDCreateSummaryCard 'Disk Critical'     970 ([System.Drawing.Color]::FromArgb(180, 60, 180))

    # ==================== Compliance Grid ====================
    $script:CDDgvCompliance = New-Object System.Windows.Forms.DataGridView
    $script:CDDgvCompliance.Location = New-Object System.Drawing.Point(10, 140)
    $script:CDDgvCompliance.Size = New-Object System.Drawing.Size(1164, 520)
    & $script:CDStyleDgv $script:CDDgvCompliance
    $script:CDDgvCompliance.Columns.Add('CComputer', 'Computer') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CBaseline', 'Baseline') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CWinBuild', 'WinBuild') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CFirewall', 'Firewall') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CDefender', 'Defender') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CDiskSpace', 'DiskSpace') | Out-Null
    $script:CDDgvCompliance.Columns.Add('CUpdates', 'Updates') | Out-Null
    $script:CDDgvCompliance.Columns.Add('COverall', 'Overall') | Out-Null
    $script:CDDgvCompliance.Columns['CComputer'].FillWeight = 20
    $script:CDDgvCompliance.Columns['CBaseline'].FillWeight = 11
    $script:CDDgvCompliance.Columns['CWinBuild'].FillWeight = 11
    $script:CDDgvCompliance.Columns['CFirewall'].FillWeight = 11
    $script:CDDgvCompliance.Columns['CDefender'].FillWeight = 11
    $script:CDDgvCompliance.Columns['CDiskSpace'].FillWeight = 11
    $script:CDDgvCompliance.Columns['CUpdates'].FillWeight = 11
    $script:CDDgvCompliance.Columns['COverall'].FillWeight = 14
    $panel.Controls.Add($script:CDDgvCompliance)

    # ==================== Bottom Actions Bar ====================
    $pnlActions = New-Object System.Windows.Forms.Panel
    $pnlActions.Location = New-Object System.Drawing.Point(10, 665)
    $pnlActions.Size = New-Object System.Drawing.Size(1164, 45)
    $pnlActions.BackColor = [System.Drawing.Color]::FromArgb(24, 24, 32)
    $panel.Controls.Add($pnlActions)

    $btnRefresh = New-Object System.Windows.Forms.Button
    $btnRefresh.Text = 'Refresh from Fleet Data'
    $btnRefresh.Font = New-Object System.Drawing.Font('Segoe UI', 9, [System.Drawing.FontStyle]::Bold)
    $btnRefresh.ForeColor = [System.Drawing.Color]::White
    $btnRefresh.BackColor = [System.Drawing.Color]::FromArgb(60, 140, 200)
    $btnRefresh.FlatStyle = 'Flat'; $btnRefresh.FlatAppearance.BorderSize = 0
    $btnRefresh.Size = New-Object System.Drawing.Size(170, 30)
    $btnRefresh.Location = New-Object System.Drawing.Point(0, 5)
    $btnRefresh.Cursor = 'Hand'
    $pnlActions.Controls.Add($btnRefresh)

    $btnRunFleet = New-Object System.Windows.Forms.Button
    $btnRunFleet.Text = 'Run Fleet Scan Now'
    $btnRunFleet.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnRunFleet.ForeColor = [System.Drawing.Color]::White
    $btnRunFleet.BackColor = [System.Drawing.Color]::FromArgb(140, 100, 220)
    $btnRunFleet.FlatStyle = 'Flat'; $btnRunFleet.FlatAppearance.BorderSize = 0
    $btnRunFleet.Size = New-Object System.Drawing.Size(150, 30)
    $btnRunFleet.Location = New-Object System.Drawing.Point(180, 5)
    $btnRunFleet.Cursor = 'Hand'
    $pnlActions.Controls.Add($btnRunFleet)

    $btnExportCDHTML = New-Object System.Windows.Forms.Button
    $btnExportCDHTML.Text = 'Export HTML Report'
    $btnExportCDHTML.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportCDHTML.ForeColor = [System.Drawing.Color]::White
    $btnExportCDHTML.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportCDHTML.FlatStyle = 'Flat'; $btnExportCDHTML.FlatAppearance.BorderSize = 0
    $btnExportCDHTML.Size = New-Object System.Drawing.Size(140, 30)
    $btnExportCDHTML.Location = New-Object System.Drawing.Point(340, 5)
    $btnExportCDHTML.Cursor = 'Hand'
    $pnlActions.Controls.Add($btnExportCDHTML)

    $btnExportCDCSV = New-Object System.Windows.Forms.Button
    $btnExportCDCSV.Text = 'Export CSV'
    $btnExportCDCSV.Font = New-Object System.Drawing.Font('Segoe UI', 9)
    $btnExportCDCSV.ForeColor = [System.Drawing.Color]::White
    $btnExportCDCSV.BackColor = [System.Drawing.Color]::FromArgb(60, 60, 80)
    $btnExportCDCSV.FlatStyle = 'Flat'; $btnExportCDCSV.FlatAppearance.BorderSize = 0
    $btnExportCDCSV.Size = New-Object System.Drawing.Size(100, 30)
    $btnExportCDCSV.Location = New-Object System.Drawing.Point(490, 5)
    $btnExportCDCSV.Cursor = 'Hand'
    $pnlActions.Controls.Add($btnExportCDCSV)

    $script:CDLblLastUpdated = New-Object System.Windows.Forms.Label
    $script:CDLblLastUpdated.Text = 'No data loaded'
    $script:CDLblLastUpdated.Font = New-Object System.Drawing.Font('Segoe UI', 8)
    $script:CDLblLastUpdated.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
    $script:CDLblLastUpdated.TextAlign = 'MiddleRight'
    $script:CDLblLastUpdated.Location = New-Object System.Drawing.Point(800, 8)
    $script:CDLblLastUpdated.Size = New-Object System.Drawing.Size(360, 22)
    $pnlActions.Controls.Add($script:CDLblLastUpdated)

    # ==================== Helper: Color code a cell ====================
    $script:CDColorCell = {
        param($cell, [bool]$pass, [bool]$hasData)
        if (-not $hasData) {
            $cell.Value = 'N/A'
            $cell.Style.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160)
        } elseif ($pass) {
            $cell.Value = 'PASS'
            $cell.Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120)
        } else {
            $cell.Value = 'FAIL'
            $cell.Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70)
        }
    }

    # ==================== Helper: Refresh Dashboard ====================
    $script:CDRefreshDashboard = {
        $script:CDDgvCompliance.Rows.Clear()
        $script:CDComplianceData = @()

        if (-not $script:FleetResults -or $script:FleetResults.Count -eq 0) {
            $script:CDLblLastUpdated.Text = 'No fleet data available - run a Fleet scan first.'
            $script:CDLblTotalMachines.Text = '0'
            $script:CDLblFullyCompliant.Text = '0'
            $script:CDLblBaselineIssues.Text = '0'
            $script:CDLblFirewallIssues.Text = '0'
            $script:CDLblDefenderIssues.Text = '0'
            $script:CDLblDiskCritical.Text = '0'
            return
        }

        # Group by computer - take latest result per computer per action
        $computerResults = @{}
        foreach ($r in $script:FleetResults) {
            if (-not $computerResults.ContainsKey($r.ComputerName)) {
                $computerResults[$r.ComputerName] = @{}
            }
            $computerResults[$r.ComputerName][$r.Action] = $r
        }

        $totalMachines = 0
        $fullyCompliant = 0
        $baselineIssues = 0
        $firewallIssues = 0
        $defenderIssues = 0
        $diskCritical = 0

        foreach ($compName in $computerResults.Keys) {
            $totalMachines++

            # Merge compliance from all result types for this computer
            $merged = [PSCustomObject]@{
                ComputerName  = $compName
                BaselineOK    = $true
                WinBuildOK    = $true
                FirewallOK    = $true
                DefenderOK    = $true
                DiskSpaceOK   = $true
                UpdatesOK     = $true
                OverallStatus = 'Unknown'
                HasData       = $false
            }

            foreach ($action in $computerResults[$compName].Keys) {
                $fleetResult = $computerResults[$compName][$action]
                if ($fleetResult.Status -ne 'Success') { continue }

                $merged.HasData = $true
                $eval = & $script:CDEvaluate $fleetResult

                if (-not $eval.BaselineOK) { $merged.BaselineOK = $false }
                if (-not $eval.WinBuildOK) { $merged.WinBuildOK = $false }
                if (-not $eval.FirewallOK) { $merged.FirewallOK = $false }
                if (-not $eval.DefenderOK) { $merged.DefenderOK = $false }
                if (-not $eval.DiskSpaceOK) { $merged.DiskSpaceOK = $false }
                if (-not $eval.UpdatesOK) { $merged.UpdatesOK = $false }
            }

            # Calculate overall
            if ($merged.HasData) {
                $fields = @($merged.BaselineOK, $merged.WinBuildOK, $merged.FirewallOK,
                           $merged.DefenderOK, $merged.DiskSpaceOK, $merged.UpdatesOK)
                $passCount = ($fields | Where-Object { $_ -eq $true }).Count
                $merged.OverallStatus = if ($passCount -eq 6) { 'Compliant' }
                                        elseif ($passCount -ge 4) { 'Partial' }
                                        else { 'Non-Compliant' }
            }

            $script:CDComplianceData += $merged

            # Add to DGV
            $idx = $script:CDDgvCompliance.Rows.Add($compName)
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CBaseline']  $merged.BaselineOK  $merged.HasData
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CWinBuild']  $merged.WinBuildOK  $merged.HasData
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CFirewall']  $merged.FirewallOK  $merged.HasData
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CDefender']  $merged.DefenderOK  $merged.HasData
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CDiskSpace'] $merged.DiskSpaceOK $merged.HasData
            & $script:CDColorCell $script:CDDgvCompliance.Rows[$idx].Cells['CUpdates']   $merged.UpdatesOK  $merged.HasData

            # Overall with color
            $script:CDDgvCompliance.Rows[$idx].Cells['COverall'].Value = $merged.OverallStatus
            switch ($merged.OverallStatus) {
                'Compliant'     { $script:CDDgvCompliance.Rows[$idx].Cells['COverall'].Style.ForeColor = [System.Drawing.Color]::FromArgb(60, 190, 120) }
                'Partial'       { $script:CDDgvCompliance.Rows[$idx].Cells['COverall'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 180, 50) }
                'Non-Compliant' { $script:CDDgvCompliance.Rows[$idx].Cells['COverall'].Style.ForeColor = [System.Drawing.Color]::FromArgb(220, 70, 70) }
                'Unknown'       { $script:CDDgvCompliance.Rows[$idx].Cells['COverall'].Style.ForeColor = [System.Drawing.Color]::FromArgb(140, 140, 160) }
            }

            # Update counters
            if ($merged.OverallStatus -eq 'Compliant') { $fullyCompliant++ }
            if (-not $merged.BaselineOK -and $merged.HasData) { $baselineIssues++ }
            if (-not $merged.FirewallOK -and $merged.HasData) { $firewallIssues++ }
            if (-not $merged.DefenderOK -and $merged.HasData) { $defenderIssues++ }
            if (-not $merged.DiskSpaceOK -and $merged.HasData) { $diskCritical++ }
        }

        # Update summary cards
        $script:CDLblTotalMachines.Text = $totalMachines.ToString()
        $script:CDLblFullyCompliant.Text = $fullyCompliant.ToString()
        $script:CDLblBaselineIssues.Text = $baselineIssues.ToString()
        $script:CDLblFirewallIssues.Text = $firewallIssues.ToString()
        $script:CDLblDefenderIssues.Text = $defenderIssues.ToString()
        $script:CDLblDiskCritical.Text = $diskCritical.ToString()
        $script:CDLblLastUpdated.Text = "Last updated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"

        Write-WTLog -Message "Compliance dashboard refreshed: $totalMachines machines, $fullyCompliant compliant" -Module 'ComplianceDashboard'
    }

    # ==================== Button: Refresh ====================
    $btnRefresh.Add_Click({ & $script:CDRefreshDashboard })

    # ==================== Button: Run Fleet Scan ====================
    $btnRunFleet.Add_Click({
        [System.Windows.Forms.MessageBox]::Show(
            "Navigate to Fleet Manager to configure and run a fleet scan.`nThen return here and click 'Refresh from Fleet Data'.",
            'Compliance Dashboard', 'OK', 'Information')
    })

    # ==================== Button: Export HTML ====================
    $btnExportCDHTML.Add_Click({
        if ($script:CDComplianceData.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No compliance data to export.', 'Compliance Dashboard', 'OK', 'Warning')
            return
        }

        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'HTML Files|*.html'
        $sfd.FileName = "ComplianceReport_{0}.html" -f (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $total = $script:CDComplianceData.Count
        $compliant = ($script:CDComplianceData | Where-Object { $_.OverallStatus -eq 'Compliant' }).Count
        $partial = ($script:CDComplianceData | Where-Object { $_.OverallStatus -eq 'Partial' }).Count
        $noncomp = ($script:CDComplianceData | Where-Object { $_.OverallStatus -eq 'Non-Compliant' }).Count

        $rows = ''
        foreach ($c in $script:CDComplianceData) {
            $bCls = if ($c.BaselineOK) { 'ok' } else { 'fail' }
            $wCls = if ($c.WinBuildOK) { 'ok' } else { 'fail' }
            $fCls = if ($c.FirewallOK) { 'ok' } else { 'fail' }
            $dCls = if ($c.DefenderOK) { 'ok' } else { 'fail' }
            $sCls = if ($c.DiskSpaceOK) { 'ok' } else { 'fail' }
            $uCls = if ($c.UpdatesOK) { 'ok' } else { 'fail' }
            $oCls = switch ($c.OverallStatus) { 'Compliant' { 'ok' }; 'Partial' { 'warn' }; default { 'fail' } }

            $rows += "<tr><td>$($c.ComputerName)</td>"
            $rows += "<td class='$bCls'>$(if($c.BaselineOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$wCls'>$(if($c.WinBuildOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$fCls'>$(if($c.FirewallOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$dCls'>$(if($c.DefenderOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$sCls'>$(if($c.DiskSpaceOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$uCls'>$(if($c.UpdatesOK){'PASS'}else{'FAIL'})</td>"
            $rows += "<td class='$oCls'>$($c.OverallStatus)</td></tr>`n"
        }

        $html = @"
<!DOCTYPE html>
<html><head><meta charset="UTF-8"><title>Compliance Report</title>
<style>
body { font-family: 'Segoe UI', sans-serif; background: #1a1a2e; color: #d2d7e1; padding: 20px; }
h1 { color: #3c8cc8; } h2 { color: #64a0dc; }
.summary { display: flex; gap: 15px; margin: 15px 0; }
.card { padding: 15px; border-radius: 8px; text-align: center; min-width: 140px; color: white; }
.card .num { font-size: 28px; font-weight: bold; }
.card .label { font-size: 12px; }
table { width: 100%; border-collapse: collapse; margin: 10px 0; }
th { background: #28283a; color: #b4bed2; text-align: left; padding: 8px; }
td { padding: 8px; border-bottom: 1px solid #2a2a3c; text-align: center; }
td:first-child { text-align: left; }
.ok { color: #3cbe78; font-weight: bold; } .fail { color: #dc4646; font-weight: bold; } .warn { color: #dcb432; font-weight: bold; }
</style></head><body>
<h1>Compliance Report</h1>
<p>Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')</p>
<div class="summary">
<div class="card" style="background:#3c8cc8"><div class="num">$total</div><div class="label">Total Machines</div></div>
<div class="card" style="background:#3cbe78"><div class="num">$compliant</div><div class="label">Compliant</div></div>
<div class="card" style="background:#dcb432"><div class="num">$partial</div><div class="label">Partial</div></div>
<div class="card" style="background:#dc4646"><div class="num">$noncomp</div><div class="label">Non-Compliant</div></div>
</div>
<h2>Per-Machine Compliance</h2>
<table>
<tr><th>Computer</th><th>Baseline</th><th>WinBuild</th><th>Firewall</th><th>Defender</th><th>DiskSpace</th><th>Updates</th><th>Overall</th></tr>
$rows
</table>
<p style="color:#666;font-size:12px;">Generated by WinToolkit v2.0</p>
</body></html>
"@
        $html | Out-File -FilePath $sfd.FileName -Encoding UTF8
        $script:CDLblLastUpdated.Text = "HTML exported: $($sfd.FileName)"
        Write-WTLog -Message "Compliance report exported to HTML: $($sfd.FileName)" -Module 'ComplianceDashboard'
    })

    # ==================== Button: Export CSV ====================
    $btnExportCDCSV.Add_Click({
        if ($script:CDComplianceData.Count -eq 0) {
            [System.Windows.Forms.MessageBox]::Show('No compliance data to export.', 'Compliance Dashboard', 'OK', 'Warning')
            return
        }

        $sfd = New-Object System.Windows.Forms.SaveFileDialog
        $sfd.Filter = 'CSV Files|*.csv'
        $sfd.FileName = "ComplianceReport_{0}.csv" -f (Get-Date -Format 'yyyyMMdd_HHmmss')
        if ($sfd.ShowDialog() -ne 'OK') { return }

        $script:CDComplianceData | Select-Object ComputerName, BaselineOK, WinBuildOK, FirewallOK,
            DefenderOK, DiskSpaceOK, UpdatesOK, OverallStatus |
            Export-Csv -Path $sfd.FileName -NoTypeInformation -Encoding UTF8
        $script:CDLblLastUpdated.Text = "CSV exported: $($sfd.FileName)"
        Write-WTLog -Message "Compliance report exported to CSV: $($sfd.FileName)" -Module 'ComplianceDashboard'
    })

    # Auto-refresh when panel becomes visible
    $panel.Add_VisibleChanged({
        if ($this.Visible) { & $script:CDRefreshDashboard }
    })

    return $panel
}
