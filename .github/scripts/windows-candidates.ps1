param([string]$Product = "all")
$ErrorActionPreference = 'Stop'
$Root = Join-Path $env:RUNNER_TEMP 'ojp-windows-candidates'
$Downloads = Join-Path $Root 'downloads'
New-Item -ItemType Directory -Force -Path $Downloads | Out-Null
$Candidates = Join-Path (Get-Location) 'candidate-downloads'

function Log($m) { Write-Host ("[{0}] {1}" -f (Get-Date -Format 'HH:mm:ss'), $m) }
function Find-Entries($pattern) {
  Get-ItemProperty @(
    'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*',
    'HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*'
  ) -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -like $pattern }
}
function Find-Exe($pattern, $name) {
  foreach ($e in @(Find-Entries $pattern)) {
    if ($e.DisplayIcon) {
      $p = (($e.DisplayIcon -replace '^"', '') -replace '",.*$', '' -replace ',0$', '').Trim()
      if ($p -and (Test-Path -LiteralPath $p)) { return $p }
    }
    if ($e.InstallLocation) {
      $loc = $e.InstallLocation.Trim().Trim('"').TrimEnd('\')
      foreach ($candidate in @((Join-Path $loc $name), (Join-Path $loc ('resources\' + $name)))) {
        if (Test-Path -LiteralPath $candidate) { return $candidate }
      }
    }
  }
  $found = Get-ChildItem -Path (Join-Path $env:LOCALAPPDATA 'Programs'), $env:LOCALAPPDATA -Filter $name -Recurse -Depth 4 -File -ErrorAction SilentlyContinue | Select-Object -First 1
  if ($found) { return $found.FullName }
  return $null
}
function Install-Silent($installer) {
  Log "Installing $installer"
  $p = Start-Process -FilePath $installer -ArgumentList '/S' -PassThru
  if (-not $p.WaitForExit(180000)) { try { $p.Kill() } catch {}; throw "Installer timed out after 180s: $installer" }
  Log "Installer exit code: $($p.ExitCode)"
  if ($p.ExitCode -ne 0) { throw "Installer failed with $($p.ExitCode): $installer" }
  Start-Sleep -Seconds 2
}
function Uninstall-Product($pattern) {
  foreach ($e in @(Find-Entries $pattern)) {
    if (-not $e.UninstallString) { continue }
    $raw = $e.UninstallString.Trim().Trim('"')
    $exe = ($raw -split '"')[0]
    if (-not (Test-Path -LiteralPath $exe)) { $exe = ($raw -split ' ')[0] }
    if (Test-Path -LiteralPath $exe) {
      Log "Uninstalling via $exe"
      $p = Start-Process -FilePath $exe -ArgumentList '/S' -PassThru
      if (-not $p.WaitForExit(120000)) { try { $p.Kill() } catch {}; Log 'Uninstaller timeout'; }
      else { Log "Uninstall exit: $($p.ExitCode)" }
    }
  }
  Start-Sleep -Seconds 2
}
function Start-App($exe, $envVars = @{}, $args = '') {
  $saved = @{}
  foreach ($k in $envVars.Keys) { $saved[$k] = [Environment]::GetEnvironmentVariable($k, 'Process'); [Environment]::SetEnvironmentVariable($k, [string]$envVars[$k], 'Process') }
  try {
    $ps = @{ FilePath = $exe; PassThru = $true }
    if ($args) { $ps.ArgumentList = $args }
    return Start-Process @ps
  } finally {
    foreach ($k in $envVars.Keys) { [Environment]::SetEnvironmentVariable($k, $saved[$k], 'Process') }
  }
}
function Assert-Alive($p, $label) {
  for ($i = 0; $i -lt 10; $i++) {
    Start-Sleep -Seconds 1
    $p.Refresh()
    if ($p.HasExited) { throw "$label exited early with $($p.ExitCode)" }
  }
  $p.Refresh()
  Log "$label running pid=$($p.Id) title='$($p.MainWindowTitle)'"
}
function Stop-App($p, $label) {
  try { $p.Refresh(); if (-not $p.HasExited) { & taskkill.exe /PID $p.Id /T /F | Out-Null; Log "Stopped $label" } } catch {}
  Start-Sleep -Seconds 1
}

$workSetup = Join-Path $Candidates 'OJP-Work-2.4.1-windows-x64-setup.exe'
$workPortableZip = Join-Path $Candidates 'OJP-Work-2.4.1-windows-x64-portable.zip'
$ideSetup = Join-Path $Candidates 'OJP-IDE-Setup-1.3.1-x64.exe'
$platformSetup = Join-Path $Candidates 'OJP-AI-Platform-Setup-1.2.0-x64.exe'
$results = [ordered]@{ work = $null; ide = $null; aiPlatform = $null }

if (($Product -eq 'all' -or $Product -eq 'work') -and (Test-Path $workSetup)) {
  Log '=== Work 2.4.1 candidate ==='
  $workData = Join-Path $env:APPDATA 'com.ojpapps.ojpwork'
  if (Test-Path $workData) { Remove-Item -Recurse -Force $workData }
  Install-Silent $workSetup
  $exe = Find-Exe '*OJP Work*' 'ojp-work.exe'
  if (-not $exe) { throw 'Work exe not found' }
  $ver = (Get-Item $exe).VersionInfo.ProductVersion
  Log "Installed Work version $ver at $exe"
  if ($ver -notmatch '^2\.4\.1') { throw "Expected Work 2.4.1, got $ver" }
  $p = Start-App $exe @{ WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS = '--disable-gpu' }
  Assert-Alive $p 'OJP Work 2.4.1'
  $db = Join-Path $workData 'ojp-work.db'
  $deadline = (Get-Date).AddSeconds(45)
  while (-not (Test-Path $db) -and (Get-Date) -lt $deadline) { Start-Sleep -Milliseconds 500 }
  if (-not (Test-Path $db)) { throw 'Work DB missing' }
  $report = @'
import json, sqlite3, sys
c = sqlite3.connect(sys.argv[1]); c.row_factory = sqlite3.Row
settings = {r['key']: json.loads(r['value']) for r in c.execute('SELECT key,value FROM settings')}
schema = c.execute('SELECT COALESCE(MAX(version),0) FROM schema_migrations').fetchone()[0]
ws = [r['id'] for r in c.execute('SELECT id FROM workspaces')]
print(json.dumps({'schema': schema, 'settings': settings, 'workspaces': ws}))
'@
  $pyfile = Join-Path $Root 'q.py'; Set-Content $pyfile $report -Encoding UTF8
  $dbjson = (& python $pyfile $db | ConvertFrom-Json)
  Log ("Work DB schema=$($dbjson.schema) provider=$($dbjson.settings.default_provider_id) model=$($dbjson.settings.default_model) policy=$($dbjson.settings.inference_policy) external=$($dbjson.settings.external_providers_enabled) workspaces=$($dbjson.workspaces.Count)")
  if ($dbjson.schema -ne 8 -or $dbjson.settings.default_provider_id -ne 'ojp-auto' -or $dbjson.settings.inference_policy -ne 'ojp-only' -or $dbjson.settings.external_providers_enabled -ne $false) { throw 'Work defaults/schema incorrect' }
  Stop-App $p 'Work'
  Uninstall-Product '*OJP Work*'
  $results.work = @{ version = $ver; schema = $dbjson.schema; provider = $dbjson.settings.default_provider_id; model = $dbjson.settings.default_model; policy = $dbjson.settings.inference_policy; workspaceCount = $dbjson.workspaces.Count }
  if (Test-Path $workPortableZip) {
    $pd = Join-Path $Root 'portable'; Expand-Archive -Path $workPortableZip -DestinationPath $pd -Force
    $pex = Get-ChildItem -Path $pd -Filter '*.exe' -Recurse | Where-Object { $_.Name -notmatch 'unins' } | Select-Object -First 1
    if (-not $pex) { throw 'Portable exe missing' }
    Log "Portable exe version $($pex.VersionInfo.ProductVersion)"
    if ($pex.VersionInfo.ProductVersion -notmatch '^2\.4\.1') { throw 'Portable version mismatch' }
    if (Test-Path $workData) { Remove-Item -Recurse -Force $workData }
    $p = Start-App $pex.FullName @{ WEBVIEW2_ADDITIONAL_BROWSER_ARGUMENTS = '--disable-gpu' }
    Assert-Alive $p 'OJP Work 2.4.1 portable'
    Stop-App $p 'Work portable'
    $results.work.portableVersion = $pex.VersionInfo.ProductVersion
  }
}

if (($Product -eq 'all' -or $Product -eq 'ide') -and (Test-Path $ideSetup)) {
  Log '=== IDE 1.3.1 candidate ==='
  Install-Silent $ideSetup
  $ideExe = Find-Exe '*OJP IDE*' 'OJP IDE.exe'
  if (-not $ideExe) { throw 'IDE exe not found' }
  $version = (Get-Item $ideExe).VersionInfo.ProductVersion
  Log "Installed IDE version $version at $ideExe"
  if ($version -notmatch '^1\.3\.1') { throw "Expected IDE 1.3.1, got $version" }
  $profile = Join-Path $Root 'ide-profile'; New-Item -ItemType Directory -Force -Path $profile | Out-Null
  $p = Start-App $ideExe @{ OJP_IDE_USER_DATA = $profile; OJP_IDE_SKIP_AI_SETUP = '1'; OJP_SKIP_AI_SETUP = '1' }
  Assert-Alive $p 'OJP IDE 1.3.1'
  $regfile = Join-Path $profile 'ojp-model-registry.json'
  $deadline = (Get-Date).AddSeconds(30)
  while (-not (Test-Path $regfile) -and (Get-Date) -lt $deadline) { Start-Sleep -Milliseconds 500 }
  if (-not (Test-Path $regfile)) { throw 'IDE registry cache missing' }
  $reg = Get-Content $regfile -Raw | ConvertFrom-Json
  $sigExists = Test-Path (Join-Path $profile 'ojp-model-registry.json.sig')
  Log "IDE registry cache version=$($reg.registryVersion) sig=$sigExists"
  if ($reg.registryVersion -ne '2026.12.26.2' -or -not $sigExists) { throw 'IDE registry cache incorrect' }
  Stop-App $p 'IDE'
  Uninstall-Product '*OJP IDE*'
  $results.ide = @{ version = $version; registryVersion = $reg.registryVersion; registrySignature = $sigExists }
}

if (($Product -eq 'all' -or $Product -eq 'platform') -and (Test-Path $platformSetup)) {
  Log '=== AI Platform 1.2.0 candidate ==='
  Install-Silent $platformSetup
  $pExe = Find-Exe '*OJP AI Platform*' 'OJP AI Platform.exe'
  if (-not $pExe) { throw 'Platform exe not found' }
  $pVersion = (Get-Item $pExe).VersionInfo.ProductVersion
  Log "Installed Platform version $pVersion at $pExe"
  if ($pVersion -notmatch '^1\.2\.0') { throw "Expected Platform 1.2.0, got $pVersion" }
  $profile = Join-Path $Root 'platform-profile'; New-Item -ItemType Directory -Force -Path $profile | Out-Null
  $p = Start-App $pExe @{ OJP_SKIP_AI_SETUP = '1'; OJP_USER_DATA_DIR = $profile } '--no-sandbox --disable-gpu'
  Assert-Alive $p 'OJP AI Platform 1.2.0'
  $deadline = (Get-Date).AddSeconds(45)
  while (-not (Test-Path (Join-Path $profile 'backend.pid')) -and (Get-Date) -lt $deadline) { Start-Sleep -Milliseconds 500 }
  if (-not (Test-Path (Join-Path $profile 'backend.pid'))) { throw 'Platform backend did not start' }
  $platformDir = Split-Path $pExe -Parent
  $backend = Join-Path $platformDir 'resources\backend\ojp-ai-server.exe'
  $installedReg = Get-Content (Join-Path $platformDir 'resources\models\ojp-model-registry.json') -Raw | ConvertFrom-Json
  Log "Platform installed registry=$($installedReg.registryVersion) backend=$(Test-Path $backend)"
  if ($installedReg.registryVersion -ne '2026.12.26.2' -or -not (Test-Path $backend)) { throw 'Platform installed payload incorrect' }
  Stop-App $p 'Platform'
  Uninstall-Product '*OJP AI Platform*'
  $results.aiPlatform = @{ version = $pVersion; registryVersion = $installedReg.registryVersion }
}

Log ('CANDIDATE_RESULTS ' + ($results | ConvertTo-Json -Depth 8 -Compress))
Log 'WINDOWS_CANDIDATE_VALIDATION_PASSED'
