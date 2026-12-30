param(
    [string]$Source = '',
    [string]$InstallDir = (Join-Path $env:LOCALAPPDATA 'Programs\Mountvia')
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not $Source) { $Source = Join-Path $root 'dist\Mountvia-Personal' }
$exeName = 'Mountvia-Personal-Portable.exe'
$sourceExe = Join-Path $Source $exeName
if (-not (Test-Path $sourceExe)) {
    throw "Personal package not found at $sourceExe. Run scripts\package-release.ps1 first."
}

New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
Copy-Item (Join-Path $Source '*') $InstallDir -Recurse -Force
$exe = Join-Path $InstallDir $exeName
if (-not (Test-Path $exe)) { throw "Installed exe not found: $exe" }

$desktop = [Environment]::GetFolderPath('Desktop')
$lnk = Join-Path $desktop 'Mountvia.lnk'
$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnk)
$sc.TargetPath = $exe
$sc.WorkingDirectory = $InstallDir
$sc.IconLocation = "$exe,0"
$sc.Description = 'Mountvia - Telegram as a drive'
$sc.Save()

$check = $ws.CreateShortcut($lnk)
Write-Host "Shortcut: $lnk"
Write-Host "Target: $($check.TargetPath)"
Write-Host "WorkingDir: $($check.WorkingDirectory)"
Write-Host "Key file present: $(Test-Path (Join-Path $InstallDir 'chave-api.dat'))"
Write-Host "Vendor present: $(Test-Path (Join-Path $InstallDir 'vendor\rclone.exe'))"
