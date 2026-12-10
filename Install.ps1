# SWAT4 Arabic Pack installer
# Usage: powershell -ExecutionPolicy Bypass -File .\Install.ps1 -ContentPath "C:\Path\To\SWAT4\Content"
param(
    [Parameter(Mandatory = $true)]
    [string]$ContentPath
)

$ErrorActionPreference = "Stop"
$packRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$srcSystem = Join-Path $packRoot "Content\System"
$srcTextures = Join-Path $packRoot "Content\Textures"
$dstSystem = Join-Path $ContentPath "System"
$dstTextures = Join-Path $ContentPath "Textures"

if (-not (Test-Path $dstSystem)) { throw "System folder not found under: $ContentPath" }
if (-not (Test-Path $dstTextures)) { throw "Textures folder not found under: $ContentPath" }

$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backup = Join-Path $ContentPath "Backup_before_arabic_$stamp"
New-Item -ItemType Directory -Force $backup | Out-Null
Write-Host "Backup folder: $backup"

$files = @()
$files += Get-ChildItem $srcSystem -File
$files += Get-ChildItem $srcTextures -File

foreach ($f in $files) {
    $destDir = if ($f.Directory.Name -eq "Textures") { $dstTextures } else { $dstSystem }
    $dest = Join-Path $destDir $f.Name
    if (Test-Path $dest) {
        Copy-Item $dest (Join-Path $backup $f.Name) -Force
    }
    Copy-Item $f.FullName $dest -Force
    Write-Host "Installed: $($f.Name)"
}

Write-Host ""
Write-Host "Done. Launch Swat4.exe from Content\System."
Write-Host "If the hardware-unsupported dialog appears, click Yes."
Write-Host "To uninstall, restore files from the backup folder above."
