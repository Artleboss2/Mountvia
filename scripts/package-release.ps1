param(
    [string]$Version = '',
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

if (-not $Version) {
    $cargo = Get-Content (Join-Path $root 'Cargo.toml') -Raw
    if ($cargo -match '(?m)^version\s*=\s*"([^"]+)"') { $Version = $Matches[1] }
    else { throw 'Could not read the package version from Cargo.toml.' }
}

$rclone = Join-Path $root 'vendor\rclone.exe'
$winfsp = Join-Path $root 'vendor\winfsp.msi'
if (-not (Test-Path $rclone) -or -not (Test-Path $winfsp)) {
    throw 'Put rclone.exe and winfsp.msi in vendor\ before packaging a release.'
}

if (-not $SkipBuild) {
    & cargo build --release --locked --features public
    if ($LASTEXITCODE -ne 0) { throw 'cargo build failed.' }
}

$exe = Join-Path $root 'target\release\tele2drive.exe'
if (-not (Test-Path $exe)) { throw 'target\release\tele2drive.exe was not built.' }

$dist = Join-Path $root 'dist'
$stage = Join-Path $dist 'Tele2Drive-Rust-Public'
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Force -Path $stage | Out-Null
New-Item -ItemType Directory -Force -Path (Join-Path $stage 'vendor') | Out-Null

Copy-Item $exe (Join-Path $stage 'Tele2Drive-Public-Portable.exe') -Force
Copy-Item $rclone (Join-Path $stage 'vendor\rclone.exe') -Force
Copy-Item $winfsp (Join-Path $stage 'vendor\winfsp.msi') -Force
Copy-Item (Join-Path $root 'vendor\LICENSE-rclone.txt') (Join-Path $stage 'vendor\LICENSE-rclone.txt') -Force
Copy-Item (Join-Path $root 'vendor\LICENSE-winfsp.txt') (Join-Path $stage 'vendor\LICENSE-winfsp.txt') -Force
Copy-Item (Join-Path $root 'LICENSE') (Join-Path $stage 'LICENSE') -Force
Copy-Item (Join-Path $root 'LICENCA.txt') (Join-Path $stage 'LICENCA.txt') -Force
Copy-Item (Join-Path $root 'README.md') (Join-Path $stage 'README.md') -Force

$zip = Join-Path $dist 'Tele2Drive-Rust-Public.zip'
if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path (Join-Path $stage '*') -DestinationPath $zip -CompressionLevel Optimal
Copy-Item (Join-Path $stage 'Tele2Drive-Public-Portable.exe') (Join-Path $dist 'Tele2Drive-Public-Portable.exe') -Force

$sums = @()
foreach ($file in @('Tele2Drive-Public-Portable.exe', 'Tele2Drive-Rust-Public.zip')) {
    $path = Join-Path $dist $file
    $hash = (Get-FileHash -Algorithm SHA256 $path).Hash.ToLowerInvariant()
    $sums += "$hash *$file"
}
# Write plain LF line endings so GNU sha256sum -c and other standard tools accept the file.
$sumsPath = Join-Path $dist 'SHA256SUMS.txt'
[System.IO.File]::WriteAllText($sumsPath, (($sums -join "`n") + "`n"), [System.Text.Encoding]::ASCII)
$sums | ForEach-Object { Write-Host $_ }
Write-Host "Release files for v$Version are in $dist"
