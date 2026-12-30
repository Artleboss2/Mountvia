param(
    [switch]$SkipBuild,
    [string]$Version = ''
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

$exe = Join-Path $root 'target\release\mountvia.exe'
if (-not (Test-Path $exe)) { throw 'target\release\mountvia.exe was not built.' }

$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force -Path $dist | Out-Null
# A key file must never sit loose in dist or inside the public package.
$localKey = Join-Path $root 'chave-api.dat'
Remove-Item (Join-Path $dist 'chave-api.dat') -Force -ErrorAction SilentlyContinue

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

function New-PortablePackage {
    param(
        [string]$FolderName,
        [string]$PortableName,
        [bool]$WithKey
    )
    $stage = Join-Path $dist $FolderName
    if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $stage | Out-Null
    New-Item -ItemType Directory -Force -Path (Join-Path $stage 'vendor') | Out-Null
    Copy-Item $exe (Join-Path $stage $PortableName) -Force
    Copy-Item $rclone (Join-Path $stage 'vendor\rclone.exe') -Force
    Copy-Item $winfsp (Join-Path $stage 'vendor\winfsp.msi') -Force
    Copy-Item (Join-Path $root 'vendor\LICENSE-rclone.txt') (Join-Path $stage 'vendor\LICENSE-rclone.txt') -Force
    Copy-Item (Join-Path $root 'vendor\LICENSE-winfsp.txt') (Join-Path $stage 'vendor\LICENSE-winfsp.txt') -Force
    Copy-Item (Join-Path $root 'LICENSE') (Join-Path $stage 'LICENSE') -Force
    Copy-Item (Join-Path $root 'LICENCA.txt') (Join-Path $stage 'LICENCA.txt') -Force
    Copy-Item (Join-Path $root 'README.md') (Join-Path $stage 'README.md') -Force
    if ($WithKey) { Copy-Item $localKey (Join-Path $stage 'chave-api.dat') -Force }

    $zip = Join-Path $dist ($FolderName + '.zip')
    if (Test-Path $zip) { Remove-Item $zip -Force }
    $archive = [System.IO.Compression.ZipFile]::Open($zip, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        $stagePrefix = (Resolve-Path $stage).Path.TrimEnd('\') + '\'
        Get-ChildItem -Path $stage -Recurse -File | Sort-Object FullName | ForEach-Object {
            $entryName = $_.FullName.Substring($stagePrefix.Length).Replace('\', '/')
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $_.FullName, $entryName, [System.IO.Compression.CompressionLevel]::Optimal) | Out-Null
        }
    } finally {
        $archive.Dispose()
    }
    return $stage
}

# Public release package: never includes chave-api.dat.
$publicStage = New-PortablePackage -FolderName 'Mountvia-Public' -PortableName 'Mountvia-Public-Portable.exe' -WithKey $false
if (Test-Path (Join-Path $publicStage 'chave-api.dat')) { throw 'Public package must not contain chave-api.dat.' }
Copy-Item (Join-Path $publicStage 'Mountvia-Public-Portable.exe') (Join-Path $dist 'Mountvia-Public-Portable.exe') -Force

$sums = @()
foreach ($file in @('Mountvia-Public-Portable.exe', 'Mountvia-Public.zip')) {
    $path = Join-Path $dist $file
    $hash = (Get-FileHash -Algorithm SHA256 $path).Hash.ToLowerInvariant()
    $sums += "$hash *$file"
}
# Write plain LF line endings so GNU sha256sum -c and other standard tools accept the file.
$sumsPath = Join-Path $dist 'SHA256SUMS.txt'
[System.IO.File]::WriteAllText($sumsPath, (($sums -join "`n") + "`n"), [System.Text.Encoding]::ASCII)
$sums | ForEach-Object { Write-Host $_ }

# Local personal package: only when the user put chave-api.dat in the repository root.
# Keep it in its own folder/zip so it is not uploaded with the public release assets.
if (Test-Path $localKey) {
    $null = New-PortablePackage -FolderName 'Mountvia-Personal' -PortableName 'Mountvia-Personal-Portable.exe' -WithKey $true
    $personalZip = Join-Path $dist 'Mountvia-Personal.zip'
    $personalHash = (Get-FileHash -Algorithm SHA256 $personalZip).Hash.ToLowerInvariant()
    Write-Host "$personalHash *Mountvia-Personal.zip"
    Write-Host 'Local personal package (do not publish): dist\Mountvia-Personal\Mountvia-Personal-Portable.exe and dist\Mountvia-Personal.zip'
}

Write-Host "Release files for v$Version are in $dist"
