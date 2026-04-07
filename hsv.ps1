# ============================================================
#  HonestVL PC Optimization - GUI Launcher
#  Run as Administrator
# ============================================================

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

[System.Windows.Forms.Application]::EnableVisualStyles()

# ---- COLORS (matching honestvl.com) ----
$bgDark     = [System.Drawing.Color]::FromArgb(8, 10, 18)
$bgCard     = [System.Drawing.Color]::FromArgb(14, 18, 30)
$bgCard2    = [System.Drawing.Color]::FromArgb(20, 26, 44)
$blue       = [System.Drawing.Color]::FromArgb(55, 138, 221)
$blueDark   = [System.Drawing.Color]::FromArgb(24, 95, 165)
$white      = [System.Drawing.Color]::White
$gray       = [System.Drawing.Color]::FromArgb(140, 150, 170)
$green      = [System.Drawing.Color]::FromArgb(99, 196, 99)
$red        = [System.Drawing.Color]::FromArgb(220, 80, 80)
$yellow     = [System.Drawing.Color]::FromArgb(250, 200, 80)

# ---- FORM ----
$form = New-Object System.Windows.Forms.Form
$form.Text = "HonestVL PC Optimization"
$form.Size = New-Object System.Drawing.Size(620, 940)
$form.StartPosition = "CenterScreen"
$form.BackColor = $bgDark
$form.ForeColor = $white
$form.FormBorderStyle = "FixedSingle"
$form.MaximizeBox = $false
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9)

# ---- HEADER PANEL ----
$header = New-Object System.Windows.Forms.Panel
$header.Size = New-Object System.Drawing.Size(620, 70)
$header.Location = New-Object System.Drawing.Point(0, 0)
$header.BackColor = $bgCard
$form.Controls.Add($header)

$lblSite = New-Object System.Windows.Forms.Label
$lblSite.Text = "HonestVL"
$lblSite.Font = New-Object System.Drawing.Font("Segoe UI", 18, [System.Drawing.FontStyle]::Bold)
$lblSite.ForeColor = $blue
$lblSite.Location = New-Object System.Drawing.Point(20, 12)
$lblSite.AutoSize = $true
$header.Controls.Add($lblSite)

$lblDomain = New-Object System.Windows.Forms.Label
$lblDomain.Text = ".com"
$lblDomain.Font = New-Object System.Drawing.Font("Segoe UI", 18, [System.Drawing.FontStyle]::Bold)
$lblDomain.ForeColor = $white
$lblDomain.Location = New-Object System.Drawing.Point(118, 12)
$lblDomain.AutoSize = $true
$header.Controls.Add($lblDomain)

$lblTagline = New-Object System.Windows.Forms.Label
$lblTagline.Text = "PC Optimization Suite  //  Valorant Performance"
$lblTagline.Font = New-Object System.Drawing.Font("Segoe UI", 8)
$lblTagline.ForeColor = $gray
$lblTagline.Location = New-Object System.Drawing.Point(22, 46)
$lblTagline.AutoSize = $true
$header.Controls.Add($lblTagline)

# ---- SYSTEM INFO PANEL ----
$sysPanel = New-Object System.Windows.Forms.Panel
$sysPanel.Size = New-Object System.Drawing.Size(578, 60)
$sysPanel.Location = New-Object System.Drawing.Point(20, 82)
$sysPanel.BackColor = $bgCard2
$sysPanel.BorderStyle = "FixedSingle"
$form.Controls.Add($sysPanel)

$cpuName = (Get-WmiObject Win32_Processor).Name.Trim()
$gpuName = (Get-WmiObject Win32_VideoController | Select-Object -First 1).Caption.Trim()
$ramGB   = [math]::Round((Get-WmiObject Win32_ComputerSystem).TotalPhysicalMemory / 1GB)

$lblSysInfo = New-Object System.Windows.Forms.Label
$lblSysInfo.Text = "CPU: $cpuName"
$lblSysInfo.Font = New-Object System.Drawing.Font("Segoe UI", 8)
$lblSysInfo.ForeColor = $gray
$lblSysInfo.Location = New-Object System.Drawing.Point(10, 8)
$lblSysInfo.AutoSize = $true
$sysPanel.Controls.Add($lblSysInfo)

$lblSysInfo2 = New-Object System.Windows.Forms.Label
$lblSysInfo2.Text = "GPU: $gpuName    //    RAM: ${ramGB}GB"
$lblSysInfo2.Font = New-Object System.Drawing.Font("Segoe UI", 8)
$lblSysInfo2.ForeColor = $gray
$lblSysInfo2.Location = New-Object System.Drawing.Point(10, 32)
$lblSysInfo2.AutoSize = $true
$sysPanel.Controls.Add($lblSysInfo2)

# ---- TWEAKS CHECKLIST ----
$lblChoose = New-Object System.Windows.Forms.Label
$lblChoose.Text = "SELECT TWEAKS TO APPLY"
$lblChoose.Font = New-Object System.Drawing.Font("Segoe UI", 8, [System.Drawing.FontStyle]::Bold)
$lblChoose.ForeColor = $blue
$lblChoose.Location = New-Object System.Drawing.Point(22, 158)
$lblChoose.AutoSize = $true
$form.Controls.Add($lblChoose)

$tweaks = @(
    @{ Name="cb1"; Text="Remove Bloatware (Xbox, Teams, Bing, etc.)"; Checked=$true },
    @{ Name="cb2"; Text="Disable Telemetry & Tracking"; Checked=$true },
    @{ Name="cb3"; Text="Install HonestVL.COM ULTRA POWER PLAN"; Checked=$true },
    @{ Name="cb4"; Text="Network Latency Tuning (Nagle off, Cloudflare DNS)"; Checked=$true },
    @{ Name="cb5"; Text="NVIDIA GPU Optimizations (HAGS, Fullscreen fix)"; Checked=$true },
    @{ Name="cb6"; Text="Disable Animations & Visual Bloat"; Checked=$true },
    @{ Name="cb7"; Text="Valorant Input & Priority Tweaks"; Checked=$true },
    @{ Name="cb8"; Text="Configure BSOD Crash Dumps (for diagnosis)"; Checked=$true },
    @{ Name="cb9"; Text="Taskbar & Explorer Tweaks (Clean, Fast, No Bloat)"; Checked=$true },
    @{ Name="cb10"; Text="Remove OneDrive & Disable Startup Apps"; Checked=$true },
    @{ Name="cb11"; Text="Install Brave & Remove Microsoft Edge"; Checked=$true },
    @{ Name="cb12"; Text="Disable Windows Updates"; Checked=$true },
    @{ Name="cb13"; Text="Disable Defender Real-Time Protection (Vanguard Safe)"; Checked=$true },
    @{ Name="cb14"; Text="Disable UAC, Cortana, Error Reporting, Remote Access"; Checked=$true },
    @{ Name="cb15"; Text="Clean Temp Files, Fix Fast Startup, IPv6 Off"; Checked=$true }
)

$checkboxes = @{}
$yPos = 182
foreach ($t in $tweaks) {
    $cb = New-Object System.Windows.Forms.CheckBox
    $cb.Text = "  " + $t.Text
    $cb.Checked = $t.Checked
    $cb.Location = New-Object System.Drawing.Point(22, $yPos)
    $cb.Size = New-Object System.Drawing.Size(570, 26)
    $cb.ForeColor = $white
    $cb.BackColor = [System.Drawing.Color]::FromArgb(14, 18, 30)
    $cb.FlatStyle = "Flat"
    $cb.FlatAppearance.CheckedBackColor   = [System.Drawing.Color]::FromArgb(55, 138, 221)
    $cb.FlatAppearance.BorderColor        = [System.Drawing.Color]::FromArgb(55, 138, 221)
    $cb.FlatAppearance.BorderSize         = 1
    $cb.FlatAppearance.MouseOverBackColor = [System.Drawing.Color]::FromArgb(20, 26, 44)
    $cb.Font = New-Object System.Drawing.Font("Segoe UI", 9)
    $form.Controls.Add($cb)
    $checkboxes[$t.Name] = $cb
    $yPos += 30
}

# ---- LOG BOX ----
$logBox = New-Object System.Windows.Forms.RichTextBox
$logBox.Location = New-Object System.Drawing.Point(20, 650)
$logBox.Size = New-Object System.Drawing.Size(578, 140)
$logBox.BackColor = [System.Drawing.Color]::FromArgb(6, 8, 15)
$logBox.ForeColor = $gray
$logBox.Font = New-Object System.Drawing.Font("Consolas", 8)
$logBox.ReadOnly = $true
$logBox.BorderStyle = "None"
$logBox.Text = "[ HonestVL Optimizer ready. Select tweaks and press Start. ]`r`n"
$form.Controls.Add($logBox)

function Write-Log {
    param($msg, $color = $null)
    $logBox.AppendText("$msg`r`n")
    if ($color) {
        $start = $logBox.TextLength - $msg.Length - 2
        $logBox.Select($start, $msg.Length)
        $logBox.SelectionColor = $color
    }
    $logBox.ScrollToCaret()
    [System.Windows.Forms.Application]::DoEvents()
}

# ---- START BUTTON ----
$btnStart = New-Object System.Windows.Forms.Button
$btnStart.Text = "START TWEAKS / DEBLOAT"
$btnStart.Size = New-Object System.Drawing.Size(578, 48)
$btnStart.Location = New-Object System.Drawing.Point(20, 840)
$btnStart.BackColor = $blue
$btnStart.ForeColor = $white
$btnStart.FlatStyle = "Flat"
$btnStart.FlatAppearance.BorderSize = 0
$btnStart.Font = New-Object System.Drawing.Font("Segoe UI", 11, [System.Drawing.FontStyle]::Bold)
$btnStart.Cursor = "Hand"
$form.Controls.Add($btnStart)

# ---- BUTTON LOGIC ----
$btnStart.Add_Click({
    $btnStart.Enabled = $false
    $btnStart.Text = "RUNNING..."
    $btnStart.BackColor = $blueDark
    $logBox.Clear()
    Write-Log "[ HonestVL Optimizer - Starting ]" $blue

    # --- 1. Bloatware ---
    if ($checkboxes["cb1"].Checked) {
        Write-Log "`r`n[1/8] Removing bloatware..." $yellow
        $bloat = @(
            "Microsoft.BingNews","Microsoft.BingWeather","Microsoft.BingFinance","Microsoft.BingSports",
            "Microsoft.GetHelp","Microsoft.Getstarted","Microsoft.MicrosoftOfficeHub",
            "Microsoft.MicrosoftSolitaireCollection","Microsoft.MixedReality.Portal","Microsoft.People",
            "Microsoft.SkypeApp","Microsoft.Todos","Microsoft.WindowsAlarms","Microsoft.WindowsFeedbackHub",
            "Microsoft.WindowsMaps","Microsoft.WindowsSoundRecorder","Microsoft.Xbox.TCUI","Microsoft.XboxApp",
            "Microsoft.XboxGameOverlay","Microsoft.XboxGamingOverlay","Microsoft.XboxIdentityProvider",
            "Microsoft.XboxSpeechToTextOverlay","Microsoft.YourPhone","Microsoft.ZuneMusic",
            "Microsoft.ZuneVideo","MicrosoftTeams","Microsoft.Clipchamp","Microsoft.Windows.DevHome",
            "Microsoft.OutlookForWindows","Microsoft.OneDriveSync"
        )
        foreach ($app in $bloat) {
            Get-AppxPackage -Name $app -AllUsers | Remove-AppxPackage -ErrorAction SilentlyContinue
            Get-AppxProvisionedPackage -Online | Where-Object DisplayName -EQ $app | Remove-AppxProvisionedPackage -Online -ErrorAction SilentlyContinue
        }
        Write-Log "    Bloatware removed." $green
    }

    # --- 2. Telemetry ---
    if ($checkboxes["cb2"].Checked) {
        Write-Log "`r`n[2/8] Disabling telemetry..." $yellow
        foreach ($svc in @("DiagTrack","dmwappushservice","SysMain","WSearch")) {
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        }
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v AllowTelemetry /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo" /v Enabled /t REG_DWORD /d 0 /f | Out-Null
        Write-Log "    Telemetry disabled." $green
    }

    # --- 3. HonestVL ULTRA POWER PLAN ---
    if ($checkboxes["cb3"].Checked) {
        Write-Log "`r`n[3/8] Creating HonestVL.COM ULTRA POWER PLAN..." $yellow

        # Remove any existing HonestVL plan to avoid duplicates
        $existing = powercfg -list | Select-String "HonestVL"
        if ($existing) {
            $existing | ForEach-Object {
                if ($_ -match '([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})') {
                    powercfg -delete $Matches[1] 2>$null
                }
            }
        }

        # Duplicate Ultimate Performance as the base
        $dupOut = powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
        $newGuid = if ($dupOut -match '([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})') { $Matches[1] } else { $null }

        if ($newGuid) {
            # Rename the plan
            powercfg -changename $newGuid "HonestVL.COM ULTRA POWER PLAN" "Maximum performance for Valorant. Created by HonestVL.com" | Out-Null

            # Activate it
            powercfg -setactive $newGuid | Out-Null

            # --- CPU: Always 100%, no parking, no throttle ---
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR PROCTHROTTLEMIN 100      # Min CPU state 100%
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR PROCTHROTTLEMAX 100      # Max CPU state 100%
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR PERFBOOSTMODE 2          # Aggressive boost
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR PERFBOOSTPOL 100         # Boost policy 100%
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR CPMINCORES 100           # No core parking
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR CPPERF 100               # Core performance
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR HETEROPOLICY 1           # Prefer performance cores

            # --- Disable CPU idle (C-states) ---
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR IDLEDISABLE 1            # Disable idle
            powercfg /setacvalueindex $newGuid SUB_PROCESSOR IDLESCALING 0            # No idle scaling

            # --- PCI Express: Max performance ---
            powercfg /setacvalueindex $newGuid SUB_PCIEXPRESS ASPM 0                  # Disable PCIe power saving

            # --- USB: No selective suspend ---
            powercfg /setacvalueindex $newGuid 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0

            # --- Display: Never sleep ---
            powercfg /setacvalueindex $newGuid SUB_VIDEO VIDEOIDLE 0
            powercfg /setacvalueindex $newGuid SUB_SLEEP STANDBYIDLE 0
            powercfg /setacvalueindex $newGuid SUB_SLEEP HIBERNATEIDLE 0

            # --- Hard disk: Never sleep ---
            powercfg /setacvalueindex $newGuid SUB_DISK DISKIDLE 0

            # Apply all settings
            powercfg /setactive $newGuid | Out-Null

            # Disable HPET (High Precision Event Timer) - reduces timer overhead
            bcdedit /deletevalue useplatformclock 2>$null | Out-Null
            bcdedit /set useplatformtick yes 2>$null | Out-Null
            bcdedit /set disabledynamictick yes 2>$null | Out-Null

            Write-Log "    HonestVL.COM ULTRA POWER PLAN created and active." $green
            Write-Log "    HPET disabled, CPU parking off, aggressive boost enabled." $green
        } else {
            Write-Log "    [WARN] Could not create custom plan. Falling back to Ultimate Performance." $yellow
            powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61 2>$null | Out-Null
        }
    }

    # --- 4. Network ---
    if ($checkboxes["cb4"].Checked) {
        Write-Log "`r`n[4/8] Tuning network..." $yellow
        $adapters = Get-ChildItem "HKLM:\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
        foreach ($a in $adapters) {
            Set-ItemProperty -Path $a.PSPath -Name "TcpAckFrequency" -Value 1 -Type DWord -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $a.PSPath -Name "TCPNoDelay" -Value 1 -Type DWord -ErrorAction SilentlyContinue
        }
        netsh int tcp set global autotuninglevel=normal | Out-Null
        netsh int tcp set global chimney=disabled | Out-Null
        netsh int tcp set global ecncapability=disabled | Out-Null
        $nic = Get-NetAdapter | Where-Object { $_.Status -eq "Up" } | Select-Object -First 1
        if ($nic) { Set-DnsClientServerAddress -InterfaceAlias $nic.Name -ServerAddresses ("1.1.1.1","1.0.0.1") -ErrorAction SilentlyContinue }
        Write-Log "    Network tuned. DNS set to Cloudflare." $green
    }

    # --- 5. NVIDIA ---
    if ($checkboxes["cb5"].Checked) {
        Write-Log "`r`n[5/8] Applying NVIDIA optimizations..." $yellow
        foreach ($svc in @("NvTelemetryContainer","NVDisplay.ContainerLocalSystem")) {
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        }
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f | Out-Null
        reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCU\System\GameConfigStore" /v GameDVR_FSEBehaviorMode /t REG_DWORD /d 2 /f | Out-Null
        reg add "HKCU\System\GameConfigStore" /v GameDVR_HonorUserFSEBehaviorMode /t REG_DWORD /d 1 /f | Out-Null
        Write-Log "    NVIDIA tweaks applied." $green
    }

    # --- 6. Visuals ---
    if ($checkboxes["cb6"].Checked) {
        Write-Log "`r`n[6/8] Disabling animations..." $yellow
        reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f | Out-Null
        reg add "HKCU\Control Panel\Desktop\WindowMetrics" /v MinAnimate /t REG_SZ /d 0 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f | Out-Null
        Write-Log "    Visual bloat disabled." $green
    }

    # --- 7. Valorant ---
    if ($checkboxes["cb7"].Checked) {
        Write-Log "`r`n[7/8] Valorant optimizations..." $yellow
        reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR" /v AllowGameDVR /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f | Out-Null
        reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f | Out-Null
        reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f | Out-Null
        Write-Log "    Valorant tweaks applied." $green
    }

    # --- 8. BSOD ---
    if ($checkboxes["cb8"].Checked) {
        Write-Log "`r`n[8/8] Configuring crash dumps..." $yellow
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\CrashControl" /v CrashDumpEnabled /t REG_DWORD /d 3 /f | Out-Null
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\CrashControl" /v AutoReboot /t REG_DWORD /d 1 /f | Out-Null
        Write-Log "    BSOD dump configured." $green
    }

    # --- 9. TASKBAR & EXPLORER ---
    if ($checkboxes["cb9"].Checked) {
        Write-Log "`r`n[9/9] Applying taskbar & Explorer tweaks..." $yellow

        # Remove Search box / show icon only
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search" /v SearchboxTaskbarMode /t REG_DWORD /d 0 /f | Out-Null

        # Remove Task View button
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowTaskViewButton /t REG_DWORD /d 0 /f | Out-Null

        # Remove Widgets button
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarDa /t REG_DWORD /d 0 /f | Out-Null

        # Remove Chat / Teams button
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarMn /t REG_DWORD /d 0 /f | Out-Null

        # Remove Copilot button
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowCopilotButton /t REG_DWORD /d 0 /f | Out-Null

        # Taskbar alignment: Left (0 = Left, 1 = Center)
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 /f | Out-Null

        # Show all tray icons
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer" /v EnableAutoTray /t REG_DWORD /d 0 /f | Out-Null

        # Disable News and Interests on taskbar
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds" /v EnableFeeds /t REG_DWORD /d 0 /f | Out-Null

        # Never combine taskbar buttons (show labels)
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarGlomLevel /t REG_DWORD /d 2 /f | Out-Null

        # Disable Start menu suggestions / ads
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Start_IrisRecommendations /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338389Enabled /t REG_DWORD /d 0 /f | Out-Null

        # Show file extensions in Explorer
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v HideFileExt /t REG_DWORD /d 0 /f | Out-Null

        # Show hidden files
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v Hidden /t REG_DWORD /d 1 /f | Out-Null

        # Open Explorer to This PC instead of Quick Access
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v LaunchTo /t REG_DWORD /d 1 /f | Out-Null

        # Disable Snap suggestions / layout tips
        reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v SnapAssist /t REG_DWORD /d 0 /f | Out-Null

        # Restart Explorer to apply taskbar changes live
        Stop-Process -Name explorer -Force -ErrorAction SilentlyContinue
        Start-Sleep -Milliseconds 800
        Start-Process explorer

        Write-Log "    Taskbar & Explorer tweaks applied." $green
    }

    # --- 10. ONEDRIVE + STARTUP ---
    if ($checkboxes["cb10"].Checked) {
        Write-Log "`r`n[10/10] Removing OneDrive & disabling startup apps..." $yellow

        # --- Kill and uninstall OneDrive ---
        Stop-Process -Name OneDrive -Force -ErrorAction SilentlyContinue
        Start-Sleep -Milliseconds 500

        $od32 = "$env:SystemRoot\System32\OneDriveSetup.exe"
        $od64 = "$env:SystemRoot\SysWOW64\OneDriveSetup.exe"
        if (Test-Path $od64) { Start-Process $od64 "/uninstall" -Wait -ErrorAction SilentlyContinue }
        elseif (Test-Path $od32) { Start-Process $od32 "/uninstall" -Wait -ErrorAction SilentlyContinue }

        # Remove OneDrive folders and leftovers
        Remove-Item "$env:USERPROFILE\OneDrive" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$env:LOCALAPPDATA\Microsoft\OneDrive" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$env:PROGRAMDATA\Microsoft OneDrive" -Recurse -Force -ErrorAction SilentlyContinue
        Remove-Item "$env:SYSTEMDRIVE\OneDriveTemp" -Recurse -Force -ErrorAction SilentlyContinue

        # Remove from Explorer sidebar
        reg add "HKCR\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v System.IsPinnedToNameSpaceTree /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKCR\Wow6432Node\CLSID\{018D5C66-4533-4307-9B53-224DE2ED1FE6}" /v System.IsPinnedToNameSpaceTree /t REG_DWORD /d 0 /f | Out-Null

        # Prevent OneDrive from reinstalling via policy
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v DisableFileSyncNGSC /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive" /v DisableLibrariesDefaultSaveToOneDrive /t REG_DWORD /d 1 /f | Out-Null

        Write-Log "    OneDrive removed." $green

        # --- Disable startup apps via registry ---
        $startupKeys = @(
            "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run",
            "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run",
            "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run"
        )

        $keepApps = @("SecurityHealth", "WindowsDefender", "BulldogAgent")  # whitelist - never disable these

        foreach ($key in $startupKeys) {
            if (Test-Path $key) {
                $entries = Get-ItemProperty -Path $key -ErrorAction SilentlyContinue
                $entries.PSObject.Properties | Where-Object {
                    $_.MemberType -eq "NoteProperty" -and
                    $_.Name -notlike "PS*" -and
                    $keepApps -notcontains $_.Name
                } | ForEach-Object {
                    Remove-ItemProperty -Path $key -Name $_.Name -ErrorAction SilentlyContinue
                    Write-Log "    Removed startup: $($_.Name)" $gray
                }
            }
        }

        # Disable known startup bloat via Task Scheduler
        $scheduledBloat = @(
            "MicrosoftEdgeUpdateTaskMachineCore",
            "MicrosoftEdgeUpdateTaskMachineUA",
            "GoogleUpdateTaskMachineCore",
            "GoogleUpdateTaskMachineUA",
            "OneDrive Standalone Update Task",
            "Adobe Acrobat Update Task",
            "CCleaner Update",
            "Spotify",
            "Discord"
        )
        foreach ($task in $scheduledBloat) {
            Disable-ScheduledTask -TaskName $task -ErrorAction SilentlyContinue | Out-Null
        }

        # Disable specific startup services that aren't needed for gaming
        $startupServices = @(
            "OneDrive",
            "XblAuthManager",
            "XblGameSave",
            "XboxNetApiSvc",
            "XboxGipSvc",
            "MapsBroker",
            "PhoneSvc",
            "Fax",
            "RetailDemo",
            "WalletService",
            "SharedAccess"
        )
        foreach ($svc in $startupServices) {
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        }

        Write-Log "    Startup apps minimized." $green
    }

    # --- 11. BRAVE + REMOVE EDGE ---
    if ($checkboxes["cb11"].Checked) {
        Write-Log "`r`n[11] Installing Brave & removing Edge..." $yellow
        try {
            $braveInstaller = "$env:TEMP\BraveSetup.exe"
            Invoke-WebRequest -Uri "https://laptop-updates.brave.com/latest/winx64" -OutFile $braveInstaller -UseBasicParsing -ErrorAction Stop
            Start-Process $braveInstaller -ArgumentList "/silent /install" -Wait -ErrorAction Stop
            Write-Log "    Brave installed." $green
        } catch {
            Write-Log "    [WARN] Brave download failed. Check internet." $yellow
        }
        foreach ($pkg in @("Microsoft.MicrosoftEdge.Stable","Microsoft.Edge")) {
            winget uninstall --id $pkg --silent --accept-source-agreements 2>$null | Out-Null
        }
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v StartupBoostEnabled /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Edge" /v BackgroundModeEnabled /t REG_DWORD /d 0 /f | Out-Null
        Disable-ScheduledTask -TaskName "MicrosoftEdgeUpdateTaskMachineCore" -ErrorAction SilentlyContinue | Out-Null
        Disable-ScheduledTask -TaskName "MicrosoftEdgeUpdateTaskMachineUA" -ErrorAction SilentlyContinue | Out-Null
        Write-Log "    Edge removed & startup boost killed." $green
    }

    # --- 12. DISABLE WINDOWS UPDATES ---
    if ($checkboxes["cb12"].Checked) {
        Write-Log "`r`n[12] Disabling Windows Updates..." $yellow
        foreach ($svc in @("wuauserv","UsoSvc","DoSvc")) {
            Stop-Service -Name $svc -Force -ErrorAction SilentlyContinue
            Set-Service -Name $svc -StartupType Disabled -ErrorAction SilentlyContinue
        }
        reg add "HKLM\SYSTEM\CurrentControlSet\Services\WaaSMedicSvc" /v Start /t REG_DWORD /d 4 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v NoAutoUpdate /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v AUOptions /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v DisableWindowsUpdateAccess /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization" /v DODownloadMode /t REG_DWORD /d 0 /f | Out-Null
        schtasks /Change /TN "\Microsoft\Windows\WindowsUpdate\Scheduled Start" /Disable 2>$null | Out-Null
        schtasks /Change /TN "\Microsoft\Windows\UpdateOrchestrator\Schedule Scan" /Disable 2>$null | Out-Null
        Write-Log "    Windows Updates disabled." $green
    }

    # --- 13. DEFENDER REAL-TIME OFF ---
    if ($checkboxes["cb13"].Checked) {
        Write-Log "`r`n[13] Disabling Defender real-time protection..." $yellow
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender" /v DisableAntiSpyware /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableRealtimeMonitoring /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableBehaviorMonitoring /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection" /v DisableOnAccessProtection /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v SpynetReporting /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Spynet" /v SubmitSamplesConsent /t REG_DWORD /d 2 /f | Out-Null
        schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Disable 2>$null | Out-Null
        schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Disable 2>$null | Out-Null
        schtasks /Change /TN "\Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Disable 2>$null | Out-Null
        Write-Log "    Defender real-time off. Vanguard compatible." $green
    }

    # --- 14. UAC + CORTANA + ERROR REPORTING + REMOTE ---
    if ($checkboxes["cb14"].Checked) {
        Write-Log "`r`n[14] Disabling UAC, Cortana, Error Reporting, Remote Access..." $yellow
        reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v EnableLUA /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v ConsentPromptBehaviorAdmin /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" /v PromptOnSecureDesktop /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v DisableWebSearch /t REG_DWORD /d 1 /f | Out-Null
        reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v Disabled /t REG_DWORD /d 1 /f | Out-Null
        Stop-Service -Name WerSvc -Force -ErrorAction SilentlyContinue
        Set-Service -Name WerSvc -StartupType Disabled -ErrorAction SilentlyContinue
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\Terminal Server" /v fDenyTSConnections /t REG_DWORD /d 1 /f | Out-Null
        Set-Service -Name TermService -StartupType Disabled -ErrorAction SilentlyContinue
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v fAllowToGetHelp /t REG_DWORD /d 0 /f | Out-Null
        Stop-Service -Name RemoteRegistry -Force -ErrorAction SilentlyContinue
        Set-Service -Name RemoteRegistry -StartupType Disabled -ErrorAction SilentlyContinue
        Stop-Process -Name Cortana -Force -ErrorAction SilentlyContinue
        Write-Log "    UAC off, Cortana off, Error Reporting off, Remote Access off." $green
    }

    # --- 15. TEMP CLEANUP + FAST STARTUP + IPv6 ---
    if ($checkboxes["cb15"].Checked) {
        Write-Log "`r`n[15] Cleaning junk, fixing Fast Startup, disabling IPv6..." $yellow
        foreach ($path in @($env:TEMP, $env:TMP, "$env:WINDIR\Temp", "$env:LOCALAPPDATA\Temp")) {
            if (Test-Path $path) {
                Get-ChildItem -Path $path -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
        Remove-Item "$env:WINDIR\Prefetch\*" -Force -ErrorAction SilentlyContinue
        Clear-RecycleBin -Force -ErrorAction SilentlyContinue
        Write-Log "    Temp files cleaned." $green
        reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Power" /v HiberbootEnabled /t REG_DWORD /d 0 /f | Out-Null
        powercfg /hibernate off | Out-Null
        Write-Log "    Fast Startup disabled." $green
        Get-NetAdapter | ForEach-Object {
            Disable-NetAdapterBinding -Name $_.Name -ComponentID ms_tcpip6 -ErrorAction SilentlyContinue
        }
        reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip6\Parameters" /v DisabledComponents /t REG_DWORD /d 255 /f | Out-Null
        Write-Log "    IPv6 disabled." $green
        w32tm /resync /force 2>$null | Out-Null
        Set-TimeZone -Name "GMT Standard Time" -ErrorAction SilentlyContinue
        Write-Log "    Time synced (GMT - adjust if needed)." $green
    }

    # --- WALLPAPER ---
    Write-Log "`r`n[+] Setting HonestVL wallpaper..." $yellow
    try {
        $wallpaperUrl  = "https://raw.githubusercontent.com/hsvlx/walp/main/s.png"
        $wallpaperPath = "$env:APPDATA\HonestVL_wallpaper.png"

        Invoke-WebRequest -Uri $wallpaperUrl -OutFile $wallpaperPath -UseBasicParsing -ErrorAction Stop

        Add-Type @"
using System;
using System.Runtime.InteropServices;
public class Wallpaper {
    [DllImport("user32.dll", CharSet = CharSet.Auto)]
    public static extern int SystemParametersInfo(int uAction, int uParam, string lpvParam, int fuWinIni);
}
"@
        reg add "HKCU\Control Panel\Desktop" /v WallpaperStyle /t REG_SZ /d 10 /f | Out-Null
        reg add "HKCU\Control Panel\Desktop" /v TileWallpaper /t REG_SZ /d 0 /f | Out-Null
        [Wallpaper]::SystemParametersInfo(0x0014, 0, $wallpaperPath, 0x0001 -bor 0x0002) | Out-Null
        Write-Log "    Wallpaper set successfully." $green
    } catch {
        Write-Log "    [WARN] Could not download wallpaper. Check internet connection." $yellow
    }

    Write-Log "`r`n[ ALL DONE - Optimization Complete! ]" $blue
    Write-Log "  Restart recommended for all changes to take effect." $gray

    $btnStart.Text = "COMPLETE - RESTART PC"
    $btnStart.BackColor = $green
    $btnStart.ForeColor = [System.Drawing.Color]::FromArgb(10, 30, 10)
    $btnStart.Enabled = $true
    $btnStart.Add_Click({ Restart-Computer -Force })
})

[System.Windows.Forms.Application]::Run($form)
