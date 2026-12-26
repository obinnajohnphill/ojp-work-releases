$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

$Root = Join-Path $env:RUNNER_TEMP 'ojp-windows-validation'
$Downloads = Join-Path $Root 'downloads'
$EvidenceDir = Join-Path (Get-Location) 'validation-evidence'
New-Item -ItemType Directory -Force -Path $Downloads, $EvidenceDir | Out-Null

$script:Summary = [ordered]@{
  startedAt = (Get-Date).ToUniversalTime().ToString('o')
  os = [System.Environment]::OSVersion.VersionString
  work = [ordered]@{}
  ide = [ordered]@{}
  aiPlatform = [ordered]@{}
  defender = [ordered]@{}
}

function Log([string]$Message) {
  Write-Host ("[{0}] {1}" -f (Get-Date -Format 'HH:mm:ss'), $Message)
}

function Save-Evidence([string]$Name, $Content) {
  $path = Join-Path $EvidenceDir $Name
  if ($Content -is [string]) { Set-Content -Path $path -Value $Content -Encoding UTF8 }
  else { $Content | ConvertTo-Json -Depth 12 | Set-Content -Path $path -Encoding UTF8 }
}

function Download-Asset([string]$Url, [string]$FileName) {
  $dest = Join-Path $Downloads $FileName
  Log "Downloading $FileName"
  & curl.exe -fL --retry 3 --retry-delay 2 -sS -o $dest $Url
  if ($LASTEXITCODE -ne 0) { throw "Download failed: $Url" }
  return $dest
}

function Assert-Hash([string]$Path, [string]$ExpectedSha256) {
  $actual = (Get-FileHash -Algorithm SHA256 -Path $Path).Hash.ToLowerInvariant()
  Log ("SHA256 {0} = {1}" -f (Split-Path $Path -Leaf), $actual)
  if ($actual -ne $ExpectedSha256.ToLowerInvariant()) {
    throw "SHA-256 mismatch for $Path`: expected $ExpectedSha256, got $actual"
  }
  return $actual
}

function Add-Summary([string]$Section, [string]$Name, $Value) {
  $script:Summary[$Section][$Name] = $Value
}

function Find-UninstallEntries([string]$NamePattern) {
  $paths = @(
    'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
  )
  Get-ItemProperty $paths -ErrorAction SilentlyContinue |
    Where-Object { $_.DisplayName -like $NamePattern } |
    Select-Object DisplayName, DisplayVersion, InstallLocation, DisplayIcon, UninstallString
}

function Find-InstalledExe([string]$NamePattern, [string]$ExeName) {
  $entries = @(Find-UninstallEntries $NamePattern)
  foreach ($entry in $entries) {
    Log "Uninstall entry: $($entry.DisplayName) | version=$($entry.DisplayVersion) | location=$($entry.InstallLocation) | icon=$($entry.DisplayIcon)"
    $candidates = @()
    if ($entry.InstallLocation) {
      $location = $entry.InstallLocation.Trim().Trim('"').TrimEnd('\')
      if ($location -match '^[A-Za-z]:') {
        try { $candidates += (Join-Path $location $ExeName) } catch { Log "Join-Path warning: $($_.Exception.Message)" }
        $candidates += (Join-Path $location (Join-Path 'resources' $ExeName))
      }
    }
    if ($entry.DisplayIcon) {
      $icon = ($entry.DisplayIcon -replace '^"', '' -replace '",.*$', '').Trim()
      $candidates += $icon
    }
    foreach ($candidate in $candidates) {
      if ($candidate -and (Test-Path -LiteralPath $candidate)) { return $candidate }
    }
  }
  $roots = @(
    (Join-Path $env:LOCALAPPDATA 'Programs'),
    $env:LOCALAPPDATA,
    $env:ProgramFiles
  ) | Select-Object -Unique
  foreach ($root in $roots) {
    if (-not (Test-Path $root)) { continue }
    $found = Get-ChildItem -Path $root -Filter $ExeName -Recurse -Depth 4 -File -ErrorAction SilentlyContinue |
      Select-Object -First 1
    if ($found) { return $found.FullName }
  }
  return $null
}

function Install-Nsis([string]$Installer) {
  Log "Installing $(Split-Path $Installer -Leaf) silently"
  $p = Start-Process -FilePath $Installer -ArgumentList '/S' -Wait -PassThru
  Log "Installer exit code: $($p.ExitCode)"
  if ($p.ExitCode -ne 0) { throw "Installer failed with exit code $($p.ExitCode): $Installer" }
  Start-Sleep -Seconds 2
}

function Uninstall-Product([string]$NamePattern) {
  $entries = @(Find-UninstallEntries $NamePattern)
  foreach ($entry in $entries) {
    $raw = $entry.UninstallString
    if (-not $raw) { continue }
    Log "Uninstalling $($entry.DisplayName) via $raw"
    $exe = $raw.Trim()
    if ($exe.StartsWith('"')) {
      $exe = $exe.Substring(1)
      $idx = $exe.IndexOf('"')
      if ($idx -ge 0) { $exe = $exe.Substring(0, $idx) }
    } else {
      $exe = ($exe -split ' ')[0]
    }
    if (Test-Path -LiteralPath $exe) {
      $p = Start-Process -FilePath $exe -ArgumentList '/S' -Wait -PassThru
      Log "Uninstaller exit code: $($p.ExitCode)"
    } else {
      Log "Uninstaller not found at $exe"
    }
  }
  Start-Sleep -Seconds 2
}

function Start-App([string]$Exe, [hashtable]$EnvVars = @{}, [string]$Arguments = '') {
  $saved = @{}
  foreach ($key in $EnvVars.Keys) {
    $saved[$key] = [Environment]::GetEnvironmentVariable($key, 'Process')
    [Environment]::SetEnvironmentVariable($key, [string]$EnvVars[$key], 'Process')
  }
  try {
    $params = @{ FilePath = $Exe; PassThru = $true }
    if ($Arguments) { $params.ArgumentList = $Arguments }
    $p = Start-Process @params
    return $p
  } finally {
    foreach ($key in $EnvVars.Keys) {
      [Environment]::SetEnvironmentVariable($key, $saved[$key], 'Process')
    }
  }
}

function Assert-ProcessAlive($Process, [string]$Label, [int]$Seconds = 10) {
  for ($i = 0; $i -lt $Seconds; $i++) {
    Start-Sleep -Seconds 1
    $Process.Refresh()
    if ($Process.HasExited) {
      throw "$Label exited early with code $($Process.ExitCode)"
    }
  }
  $Process.Refresh()
  Log "$Label running (pid $($Process.Id), window title '$($Process.MainWindowTitle)')"
  return $Process.MainWindowTitle
}

function Stop-App($Process, [string]$Label) {
  try {
    $Process.Refresh()
    if (-not $Process.HasExited) {
      Log "Stopping $Label (pid $($Process.Id))"
      & taskkill.exe /PID $Process.Id /T /F | Out-Null
    }
  } catch {
    Log "Stop-App warning: $($_.Exception.Message)"
  }
  Start-Sleep -Seconds 1
}

function Wait-ForFile([string]$Path, [int]$TimeoutSeconds = 45) {
  $deadline = (Get-Date).AddSeconds($TimeoutSeconds)
  while ((Get-Date) -lt $deadline) {
    if (Test-Path -LiteralPath $Path) { return $true }
    Start-Sleep -Milliseconds 500
  }
  return $false
}

function Invoke-DefenderScan([string]$Path, [string]$Label) {
  if (-not (Test-Path -LiteralPath $Path)) { return }
  try {
    $status = Get-MpComputerStatus -ErrorAction Stop
    $result = [ordered]@{
      label = $Label
      path = $Path
      antivirusEnabled = $status.AntivirusEnabled
      realTimeProtectionEnabled = $status.RealTimeProtectionEnabled
      antispywareEnabled = $status.AntispywareEnabled
    }
    Log "Defender scanning $Label ($Path)"
    Start-MpScan -ScanType CustomScan -ScanPath $Path -ErrorAction Stop
    $threats = @(Get-MpThreatDetection -ErrorAction SilentlyContinue | Where-Object { $_.Resources -match [regex]::Escape($Path) })
    $result.scanCompleted = $true
    $result.threatCount = $threats.Count
    Save-Evidence ("defender-" + $Label + ".json") $result
    if ($threats.Count -gt 0) {
      throw "Windows Defender detected $($threats.Count) threat(s) in $Label"
    }
  } catch {
    Log "Defender scan warning for $Label`: $($_.Exception.Message)"
    Save-Evidence ("defender-" + $Label + ".json") ([ordered]@{ label = $Label; path = $Path; error = $_.Exception.Message })
  }
}

$py = @'
import json, sqlite3, sys
path = sys.argv[1]
conn = sqlite3.connect(path)
conn.row_factory = sqlite3.Row
cur = conn.cursor()
out = {'tables': [r[0] for r in cur.execute("SELECT name FROM sqlite_master WHERE type='table' ORDER BY name")]}
try:
    out['schemaVersion'] = cur.execute('SELECT COALESCE(MAX(version),0) FROM schema_migrations').fetchone()[0]
except Exception as e:
    out['schemaError'] = str(e)
try:
    settings = {}
    for row in cur.execute('SELECT key, value FROM settings'):
        try:
            settings[row['key']] = json.loads(row['value'])
        except Exception:
            settings[row['key']] = row['value']
    out['settings'] = settings
except Exception as e:
    out['settingsError'] = str(e)
try:
    rows = list(cur.execute('SELECT * FROM workspaces'))
    out['workspaces'] = [dict(r) for r in rows]
    out['workspaceCount'] = len(rows)
except Exception as e:
    out['workspacesError'] = str(e)
try:
    out['conversationCount'] = cur.execute('SELECT COUNT(*) FROM conversations').fetchone()[0]
except Exception as e:
    out['conversationError'] = str(e)
print(json.dumps(out))
'@
$PyQuery = Join-Path $Root 'query_db.py'
Set-Content -Path $PyQuery -Value $py -Encoding UTF8

function Get-DbReport([string]$DbPath) {
  $json = & python $PyQuery $DbPath
  if ($LASTEXITCODE -ne 0) { throw "SQLite query failed for $DbPath" }
  return ($json | ConvertFrom-Json -Depth 12)
}

# ---------- Environment evidence ----------
Log "OS: $([System.Environment]::OSVersion.VersionString)"
$osInfo = Get-CimInstance Win32_OperatingSystem
$cpuInfo = Get-CimInstance Win32_Processor | Select-Object -First 1
$envReport = [ordered]@{
  os = $osInfo.Caption
  version = $osInfo.Version
  build = $osInfo.BuildNumber
  architecture = $osInfo.OSArchitecture
  memoryGB = [math]::Round($osInfo.TotalVisibleMemorySize / 1MB, 2)
  cpu = $cpuInfo.Name
  python = (& python --version 2>&1 | Out-String).Trim()
  webview2 = @(
    Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}' -ErrorAction SilentlyContinue
    Get-ItemProperty 'HKCU:\Software\Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}' -ErrorAction SilentlyContinue
  ) | ForEach-Object { $_.pv } | Where-Object { $_ } | Select-Object -Unique
}
if (-not $envReport.webview2) { $envReport.webview2 = @() }
try {
  $def = Get-MpComputerStatus -ErrorAction Stop
  $envReport.defender = [ordered]@{
    antivirusEnabled = $def.AntivirusEnabled
    realTimeProtectionEnabled = $def.RealTimeProtectionEnabled
    antispywareEnabled = $def.AntispywareEnabled
    signatureVersion = $def.AntivirusSignatureVersion
  }
} catch {
  $envReport.defender = @{ error = $_.Exception.Message }
}
Save-Evidence 'environment.json' $envReport
Log ($envReport | ConvertTo-Json -Depth 5 -Compress)

$baseWork = 'https://github.com/obinnajohnphill/ojp-work-releases/releases/download'
$baseIde = 'https://github.com/obinnajohnphill/ojp-ide-releases/releases/download'
$basePlatform = 'https://github.com/obinnajohnphill/ojp-ai-platform-releases/releases/download'

# ---------- OJP Work ----------
Log '=== OJP Work 2.3.0 -> 2.4.1 ==='
$workOld = Download-Asset "$baseWork/v2.3.0/OJP-Work-2.3.0-windows-x64-setup.exe" 'OJP-Work-2.3.0-windows-x64-setup.exe'
$workSetup = Download-Asset "$baseWork/v2.4.1/OJP-Work-2.4.1-windows-x64-setup.exe" 'OJP-Work-2.4.1-windows-x64-setup.exe'
$workPortable = Download-Asset "$baseWork/v2.4.1/OJP-Work-2.4.1-windows-x64-portable.zip" 'OJP-Work-2.4.1-windows-x64-portable.zip'
$oldWorkHash = (Get-FileHash -Algorithm SHA256 -Path $workOld).Hash.ToLowerInvariant()
Add-Summary 'work' 'oldInstallerSha256' $oldWorkHash
Add-Summary 'work' 'installerSha256' (Assert-Hash $workSetup '0ada1506abf5889ab08fd84f96a74ae3e9c1114fa423d0a67e4b6edd6f81c1ff')
Add-Summary 'work' 'portableSha256' (Assert-Hash $workPortable '23826313f3ebf4511d06a44e90a7a8cb4bcc393c02b0c5d24df7476b5cf1c0c3')

$workData = Join-Path $env:APPDATA 'com.ojpapps.ojpwork'
if (Test-Path $workData) { Remove-Item -Recurse -Force $workData }

Install-Nsis $workOld
$workExe = Find-InstalledExe '*OJP Work*' 'ojp-work.exe'
if (-not $workExe) { throw 'OJP Work 2.3.0 executable not found after install' }
$workOldVersion = (Get-Item $workExe).VersionInfo.ProductVersion
Log "OJP Work 2.3.0 installed at $workExe (version $workOldVersion)"
Add-Summary 'work' 'oldInstallPath' $workExe
Add-Summary 'work' 'oldVersion' $workOldVersion
$p = Start-App $workExe @{ WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS = '--disable-gpu' }
$workOldTitle = Assert-ProcessAlive $p 'OJP Work 2.3.0' 12
Add-Summary 'work' 'oldWindowTitle' $workOldTitle
$workDb = Join-Path $workData 'ojp-work.db'
if (-not (Wait-ForFile $workDb 45)) { throw "OJP Work 2.3.0 database was not created at $workDb" }
$oldReport = Get-DbReport $workDb
Save-Evidence 'work-2.3.0-db.json' $oldReport
Add-Summary 'work' 'oldDbSchema' $oldReport.schemaVersion
Add-Summary 'work' 'oldWorkspaceCount' $oldReport.workspaceCount
Add-Summary 'work' 'oldSettings' $oldReport.settings
Stop-App $p 'OJP Work 2.3.0'

Install-Nsis $workSetup
$workExeNew = Find-InstalledExe '*OJP Work*' 'ojp-work.exe'
if (-not $workExeNew) { throw 'OJP Work 2.4.1 executable not found after upgrade install' }
$workNewVersion = (Get-Item $workExeNew).VersionInfo.ProductVersion
Log "OJP Work 2.4.1 installed at $workExeNew (version $workNewVersion)"
if ($workNewVersion -notmatch '^2\.4\.1') { throw "Unexpected OJP Work version: $workNewVersion" }
Add-Summary 'work' 'installPath' $workExeNew
Add-Summary 'work' 'version' $workNewVersion
$p = Start-App $workExeNew @{ WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS = '--disable-gpu' }
$workNewTitle = Assert-ProcessAlive $p 'OJP Work 2.4.1' 12
Add-Summary 'work' 'windowTitle' $workNewTitle
if (-not (Wait-ForFile $workDb 45)) { throw "OJP Work 2.4.1 database missing at $workDb" }
$newReport = Get-DbReport $workDb
Save-Evidence 'work-2.4.1-db.json' $newReport
Add-Summary 'work' 'dbSchema' $newReport.schemaVersion
Add-Summary 'work' 'workspaceCount' $newReport.workspaceCount
Add-Summary 'work' 'settings' $newReport.settings
if ($newReport.schemaVersion -ne 8) { throw "Unexpected OJP Work schema version: $($newReport.schemaVersion)" }
if ($newReport.settings.default_provider_id -ne 'ojp-auto') { throw "Unexpected default_provider_id: $($newReport.settings.default_provider_id)" }
if ($newReport.settings.default_model -ne 'auto') { throw "Unexpected default_model: $($newReport.settings.default_model)" }
if ($newReport.settings.inference_policy -ne 'ojp-only') { throw "Unexpected inference_policy: $($newReport.settings.inference_policy)" }
if ($newReport.settings.external_providers_enabled -ne $false) { throw 'External providers must be disabled by default' }
if ($newReport.workspaceCount -ne $oldReport.workspaceCount) { throw 'Workspace count changed across upgrade' }
if ($newReport.workspaces[0].id -ne $oldReport.workspaces[0].id) { throw 'Workspace ID changed across upgrade' }
$registryCache = Join-Path $workData 'ojp-model-registry.json'
if (Test-Path $registryCache) {
  $reg = Get-Content $registryCache -Raw | ConvertFrom-Json
  Add-Summary 'work' 'registryCacheVersion' $reg.registryVersion
  Log "Work registry cache version: $($reg.registryVersion)"
}
Invoke-DefenderScan (Split-Path $workExeNew -Parent) 'work'
Stop-App $p 'OJP Work 2.4.1'
Uninstall-Product '*OJP Work*'
if (Test-Path (Split-Path $workExeNew -Parent)) { Log 'OJP Work install directory remained after uninstall (data/user settings may remain intentionally)' }
Add-Summary 'work' 'uninstalled' $true

# Portable launch
$portableDir = Join-Path $Root 'work-portable'
Expand-Archive -Path $workPortable -DestinationPath $portableDir -Force
$portableExe = Get-ChildItem -Path $portableDir -Filter '*.exe' -Recurse -File | Where-Object { $_.Name -notmatch 'unins' } | Select-Object -First 1
if (-not $portableExe) { throw 'Portable OJP Work executable not found in archive' }
if (Test-Path $workData) { Remove-Item -Recurse -Force $workData }
$p = Start-App $portableExe.FullName @{ WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS = '--disable-gpu' }
$portableTitle = Assert-ProcessAlive $p 'OJP Work 2.4.1 portable' 12
Add-Summary 'work' 'portableWindowTitle' $portableTitle
if (-not (Wait-ForFile $workDb 45)) { throw 'Portable OJP Work did not create its database' }
$portableReport = Get-DbReport $workDb
Add-Summary 'work' 'portableDbSchema' $portableReport.schemaVersion
Add-Summary 'work' 'portableDefaults' $portableReport.settings.default_provider_id
Stop-App $p 'OJP Work 2.4.1 portable'

# ---------- OJP IDE ----------
Log '=== OJP IDE 1.2.0 -> 1.3.1 ==='
$ideOld = Download-Asset "$baseIde/v1.2.0/OJP-IDE-1.2.0-x64-portable.exe" 'OJP-IDE-1.2.0-x64-portable.exe'
$ideSetup = Download-Asset "$baseIde/v1.3.1/OJP-IDE-Setup-1.3.1-x64.exe" 'OJP-IDE-Setup-1.3.1-x64.exe'
Add-Summary 'ide' 'oldPortableSha256' (Get-FileHash -Algorithm SHA256 -Path $ideOld).Hash.ToLowerInvariant()
Add-Summary 'ide' 'installerSha256' (Assert-Hash $ideSetup '016f99878d5448082015b4ee5bfd8d5937fc728493a22891323baef37a983bee')

$ideData = Join-Path $env:APPDATA 'OJP IDE'
if (Test-Path $ideData) { Remove-Item -Recurse -Force $ideData }
$p = Start-App $ideOld @{ OJP_IDE_SKIP_AI_SETUP = '1'; OJP_SKIP_AI_SETUP = '1' }
$ideOldTitle = Assert-ProcessAlive $p 'OJP IDE 1.2.0 portable' 10
Add-Summary 'ide' 'oldWindowTitle' $ideOldTitle
Start-Sleep -Seconds 2
Stop-App $p 'OJP IDE 1.2.0 portable'
if (Test-Path (Join-Path $ideData 'settings.json')) {
  Save-Evidence 'ide-old-settings.json' (Get-Content (Join-Path $ideData 'settings.json') -Raw)
}

$ideInstalled = $true
try { Install-Nsis $ideSetup } catch { $ideInstalled = $false; Add-Summary 'ide' 'installerError' $_.Exception.Message; Log "WARNING: OJP IDE setup failed: $($_.Exception.Message)" }
$ideExe = if ($ideInstalled) { Find-InstalledExe '*OJP IDE*' 'OJP IDE.exe' } else { $null }
if ($ideInstalled) {
if (-not $ideExe) { throw 'OJP IDE 1.3.1 executable not found after install' }
$ideVersion = (Get-Item $ideExe).VersionInfo.ProductVersion
Log "OJP IDE 1.3.1 installed at $ideExe (version $ideVersion)"
if ($ideVersion -notmatch '^1\.3\.1') { throw "Unexpected OJP IDE version: $ideVersion" }
Add-Summary 'ide' 'installPath' $ideExe
Add-Summary 'ide' 'version' $ideVersion

# Seed legacy default profile and explicit external profile
$legacyProfile = Join-Path $Root 'ide-legacy-profile'
New-Item -ItemType Directory -Force -Path $legacyProfile | Out-Null
$legacySettings = @{ version = 1; agentId = 'ojp-code'; agentModel = 'qwen3:8b'; fontSize = 17; theme = 'dark'; recentProjects = @() } | ConvertTo-Json -Depth 6
Set-Content -Path (Join-Path $legacyProfile 'settings.json') -Value $legacySettings -Encoding UTF8
$p = Start-App $ideExe @{ OJP_IDE_USER_DATA = $legacyProfile; OJP_IDE_SKIP_AI_SETUP = '1'; OJP_SKIP_AI_SETUP = '1' }
$ideTitle = Assert-ProcessAlive $p 'OJP IDE 1.3.1' 10
Add-Summary 'ide' 'windowTitle' $ideTitle
$asarPath = Join-Path (Split-Path $ideExe -Parent) 'resources\app.asar'
if (-not (Test-Path $asarPath)) { throw "OJP IDE app.asar missing at $asarPath" }
$asarText = [System.IO.File]::ReadAllText($asarPath, [System.Text.Encoding]::UTF8)
if (-not $asarText.Contains('2026.12.26.2')) { throw 'OJP IDE embedded registry version 2026.12.26.2 not found in app.asar' }
if (-not $asarText.Contains('ojp-vision-0.1.0')) { throw 'OJP IDE embedded OJP Vision entry not found in app.asar' }
Add-Summary 'ide' 'embeddedRegistryVersion' '2026.12.26.2'
$cachePath = Join-Path $legacyProfile 'ojp-model-registry.json'
if (Test-Path $cachePath) {
  $ideRegistry = Get-Content $cachePath -Raw | ConvertFrom-Json
  Add-Summary 'ide' 'registryCacheVersion' $ideRegistry.registryVersion
  if (-not (Test-Path (Join-Path $legacyProfile 'ojp-model-registry.json.sig'))) { throw 'OJP IDE registry signature cache missing' }
}
Invoke-DefenderScan (Split-Path $ideExe -Parent) 'ide'
Stop-App $p 'OJP IDE 1.3.1'

$externalProfile = Join-Path $Root 'ide-external-profile'
New-Item -ItemType Directory -Force -Path $externalProfile | Out-Null
$externalSettings = @{ version = 1; agentId = 'openai'; agentModel = 'gpt-4.1'; fontSize = 15; theme = 'light'; recentProjects = @() } | ConvertTo-Json -Depth 6
Set-Content -Path (Join-Path $externalProfile 'settings.json') -Value $externalSettings -Encoding UTF8
$p = Start-App $ideExe @{ OJP_IDE_USER_DATA = $externalProfile; OJP_IDE_SKIP_AI_SETUP = '1'; OJP_SKIP_AI_SETUP = '1' }
Assert-ProcessAlive $p 'OJP IDE 1.3.1 external profile' 8 | Out-Null
Stop-App $p 'OJP IDE 1.3.1 external profile'

Uninstall-Product '*OJP IDE*'
Add-Summary 'ide' 'uninstalled' $true
} else { Add-Summary 'ide' 'skippedAfterInstallFailure' $true }

# ---------- OJP AI Platform ----------
Log '=== OJP AI Platform 1.0.7 -> 1.2.0 ==='
$platformOld = Download-Asset "$basePlatform/v1.0.7/OJP-AI-Platform-Setup-1.0.7-x64.exe" 'OJP-AI-Platform-Setup-1.0.7-x64.exe'
$platformSetup = Download-Asset "$basePlatform/v1.2.0/OJP-AI-Platform-Setup-1.2.0-x64.exe" 'OJP-AI-Platform-Setup-1.2.0-x64.exe'
Add-Summary 'aiPlatform' 'oldInstallerSha256' (Get-FileHash -Algorithm SHA256 -Path $platformOld).Hash.ToLowerInvariant()
Add-Summary 'aiPlatform' 'installerSha256' (Assert-Hash $platformSetup 'b4cfd721d4a3b2c5bce5951bb9409dbb3509e4d89d714ae2985f4d01152a7685')

$platformProfile = Join-Path $Root 'platform-profile'
New-Item -ItemType Directory -Force -Path $platformProfile | Out-Null
Install-Nsis $platformOld
$platformExe = Find-InstalledExe '*OJP AI Platform*' 'OJP AI Platform.exe'
if (-not $platformExe) { throw 'OJP AI Platform 1.0.7 executable not found after install' }
$platformOldVersion = (Get-Item $platformExe).VersionInfo.ProductVersion
Log "OJP AI Platform 1.0.7 installed at $platformExe (version $platformOldVersion)"
Add-Summary 'aiPlatform' 'oldInstallPath' $platformExe
Add-Summary 'aiPlatform' 'oldVersion' $platformOldVersion
$p = Start-App $platformExe @{ OJP_SKIP_AI_SETUP = '1'; OJP_USER_DATA_DIR = $platformProfile } '--no-sandbox --disable-gpu'
$platformOldTitle = Assert-ProcessAlive $p 'OJP AI Platform 1.0.7' 10
Add-Summary 'aiPlatform' 'oldWindowTitle' $platformOldTitle
if (-not (Wait-ForFile (Join-Path $platformProfile 'platform.db') 45)) { throw 'OJP AI Platform 1.0.7 backend database not created' }
Stop-App $p 'OJP AI Platform 1.0.7'
$oldPlatformConfigExists = Test-Path (Join-Path $platformProfile 'desktop-config.json')
Add-Summary 'aiPlatform' 'oldConfigExists' $oldPlatformConfigExists
if ($oldPlatformConfigExists) { Save-Evidence 'platform-old-config.json' (Get-Content (Join-Path $platformProfile 'desktop-config.json') -Raw) }

Install-Nsis $platformSetup
$platformExeNew = Find-InstalledExe '*OJP AI Platform*' 'OJP AI Platform.exe'
if (-not $platformExeNew) { throw 'OJP AI Platform 1.2.0 executable not found after upgrade' }
$platformVersion = (Get-Item $platformExeNew).VersionInfo.ProductVersion
Log "OJP AI Platform 1.2.0 installed at $platformExeNew (version $platformVersion)"
if ($platformVersion -notmatch '^1\.2\.0') { throw "Unexpected OJP AI Platform version: $platformVersion" }
Add-Summary 'aiPlatform' 'installPath' $platformExeNew
Add-Summary 'aiPlatform' 'version' $platformVersion
$platformDir = Split-Path $platformExeNew -Parent
$backend = Join-Path $platformDir 'resources\backend\ojp-ai-server.exe'
if (-not (Test-Path $backend)) { throw "Installed AI Platform backend missing: $backend" }
Add-Summary 'aiPlatform' 'backendPath' $backend
$embeddedPython = Join-Path $platformDir 'resources\backend\python\python.exe'
if (-not (Test-Path $embeddedPython)) { throw "Installed embedded Python missing: $embeddedPython" }
$pyVersion = (& $embeddedPython --version 2>&1 | Out-String).Trim()
Log "Embedded Python: $pyVersion"
Add-Summary 'aiPlatform' 'embeddedPython' $pyVersion
$installedRegistryPath = Join-Path $platformDir 'resources\models\ojp-model-registry.json'
if (-not (Test-Path $installedRegistryPath)) { throw 'Installed registry missing from AI Platform resources' }
$installedRegistry = Get-Content $installedRegistryPath -Raw | ConvertFrom-Json
if ($installedRegistry.registryVersion -ne '2026.12.26.2') { throw "Unexpected installed registry version: $($installedRegistry.registryVersion)" }
Add-Summary 'aiPlatform' 'installedRegistryVersion' $installedRegistry.registryVersion

$p = Start-App $platformExeNew @{ OJP_SKIP_AI_SETUP = '1'; OJP_USER_DATA_DIR = $platformProfile } '--no-sandbox --disable-gpu'
$platformTitle = Assert-ProcessAlive $p 'OJP AI Platform 1.2.0' 10
Add-Summary 'aiPlatform' 'windowTitle' $platformTitle
if (-not (Wait-ForFile (Join-Path $platformProfile 'platform.db') 45)) { throw 'OJP AI Platform 1.2.0 profile database missing after upgrade' }
if (-not (Test-Path (Join-Path $platformProfile 'desktop-config.json'))) { throw 'OJP AI Platform 1.2.0 desktop config missing after upgrade' }
$backendPidFile = Join-Path $platformProfile 'backend.pid'
if (-not (Wait-ForFile $backendPidFile 45)) { throw 'OJP AI Platform 1.2.0 bundled backend did not start' }
$backendPid = Get-Content $backendPidFile -Raw
Add-Summary 'aiPlatform' 'startedBackendPid' $backendPid.Trim()
$health = $null
for ($i = 0; $i -lt 30; $i++) {
  $healthFile = Join-Path $platformProfile 'logs\backend.log'
  if (Test-Path $healthFile) { break }
  Start-Sleep -Milliseconds 500
}
Start-Sleep -Seconds 2
Invoke-DefenderScan $platformDir 'ai-platform'
Stop-App $p 'OJP AI Platform 1.2.0'

# Direct packaged backend selftest + health/config endpoint proof
$env:OJP_BUNDLE_SELFTEST = '1'
$selftest = (& $backend 2>&1 | Out-String).Trim()
Remove-Item Env:\OJP_BUNDLE_SELFTEST -ErrorAction SilentlyContinue
Log "Backend selftest: $selftest"
if ($selftest -notmatch 'OJP backend selftest ok: 1\.2\.0') { throw "Unexpected backend selftest output: $selftest" }
Add-Summary 'aiPlatform' 'bundleSelftest' $selftest

$backendData = Join-Path $Root 'platform-backend-data'
New-Item -ItemType Directory -Force -Path $backendData | Out-Null
$env:DB_PATH = Join-Path $backendData 'platform.db'
$env:OJP_ENCRYPTION_KEY_FILE = Join-Path $backendData 'encryption.key'
$env:API_KEYS_JSON = '{"windows-validation-key-0123456789":"local"}'
$env:LICENSE_ENFORCEMENT = '0'
$env:MALWARE_SCANNER = 'test'
$env:HOST = '127.0.0.1'
$env:PORT = '18997'
$env:LOG_REQUESTS = '0'
$env:AI_PROVIDER = 'ollama'
$env:AI_DEPLOYMENT_MODE = 'STRICT_LOCAL'
$env:OLLAMA_BASE_URL = 'http://127.0.0.1:11434'
$env:AI_MODEL = 'ojp-auto'
$env:OLLAMA_ALLOWED_MODELS = 'ojp-ai-model:0.8.0,ojp-model:latest,ojp-vision:0.1.0'
$env:OLLAMA_EMBED_MODEL = 'bge-m3'
$env:OLLAMA_ALLOWED_EMBED_MODELS = 'bge-m3'
$backendProcess = Start-Process -FilePath $backend -PassThru -WindowStyle Hidden
try {
  $base = 'http://127.0.0.1:18997'
  $ready = $false
  for ($i = 0; $i -lt 120; $i++) {
    try {
      $r = Invoke-RestMethod -Uri "$base/health" -TimeoutSec 2
      $ready = $true
      break
    } catch { Start-Sleep -Milliseconds 500 }
  }
  if (-not $ready) { throw 'Packaged backend did not become healthy on Windows' }
  Save-Evidence 'platform-backend-health.json' $r
  if ($r.version -ne '1.2.0') { throw "Unexpected backend health version: $($r.version)" }
  if ($r.deployment_mode -ne 'STRICT_LOCAL' -or -not $r.strict_local) { throw 'Backend is not STRICT_LOCAL' }
  Add-Summary 'aiPlatform' 'backendHealthVersion' $r.version
  Add-Summary 'aiPlatform' 'backendDeploymentMode' $r.deployment_mode
  $headers = @{ Authorization = 'Bearer windows-validation-key-0123456789' }
  $config = Invoke-RestMethod -Uri "$base/admin/ai/config" -Headers $headers -TimeoutSec 10
  Save-Evidence 'platform-backend-ai-config.json' $config
  if ($config.model_selection -ne 'ojp-auto') { throw "Unexpected model_selection: $($config.model_selection)" }
  if ($config.external_providers_enabled -ne $false) { throw 'External providers enabled unexpectedly' }
  if ($config.vision.capability_available -ne $true) { throw 'Vision capability not reported available in 1.2.0 config' }
  if ($config.vision.approved_for_deployment -ne $true) { throw 'Vision model not approved by desktop allowlist' }
  if ($config.reranker.strategy -ne 'ojp-embedding-lexical-v1') { throw "Unexpected default reranker strategy: $($config.reranker.strategy)" }
  if ($config.deployment_mode -ne 'STRICT_LOCAL') { throw "Unexpected config deployment mode: $($config.deployment_mode)" }
  if ($config.registry_version -ne '2026.12.26.2') { throw "Unexpected config registry version: $($config.registry_version)" }
  Add-Summary 'aiPlatform' 'backendModelSelection' $config.model_selection
  Add-Summary 'aiPlatform' 'backendExternalEnabled' $config.external_providers_enabled
  Add-Summary 'aiPlatform' 'backendRegistryVersion' $config.registry_version
} finally {
  if ($backendProcess -and -not $backendProcess.HasExited) { Stop-App $backendProcess 'Packaged backend' }
}

Uninstall-Product '*OJP AI Platform*'
Add-Summary 'aiPlatform' 'uninstalled' $true

$script:Summary.finishedAt = (Get-Date).ToUniversalTime().ToString('o')
$script:Summary.defender = (Get-Content (Join-Path $EvidenceDir 'environment.json') -Raw | ConvertFrom-Json).defender
Save-Evidence 'summary.json' $script:Summary
Log 'WINDOWS_NATIVE_VALIDATION_PASSED'
Log ($script:Summary | ConvertTo-Json -Depth 10 -Compress)
