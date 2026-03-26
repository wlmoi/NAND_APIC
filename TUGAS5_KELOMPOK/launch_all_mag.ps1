param(
    [string]$Distro = "Ubuntu",
    [string]$Display = ":0",
    [string]$Tech = "scmos",
    [string]$LayoutDir = "layout"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

if (!(Test-Path $LayoutDir)) {
    throw "Layout directory tidak ditemukan: $LayoutDir"
}

$magFiles = Get-ChildItem -Path $LayoutDir -Filter *.mag -File | Sort-Object Name
if ($magFiles.Count -eq 0) {
    throw "Tidak ada file .mag di folder: $LayoutDir"
}

Write-Host "Launching Magic for all MAG files..."
Write-Host "Project : $projectRoot"
Write-Host "Distro  : $Distro"
Write-Host "Display : $Display"
Write-Host "Tech    : $Tech"
Write-Host "Files   : $($magFiles.Count)"

$projectRootWsl = "/mnt/" + $projectRoot.Substring(0,1).ToLower() + (($projectRoot.Substring(2)) -replace '\\','/')

foreach ($f in $magFiles) {
    $rel = "$LayoutDir/$($f.Name)"
    $cmd = "cd $projectRootWsl; export DISPLAY=$Display; magic -T $Tech $rel"
    Start-Process wsl -ArgumentList @("-d", $Distro, "--", "bash", "-lc", $cmd) | Out-Null
    Write-Host "[LAUNCHED] $rel"
    Start-Sleep -Milliseconds 300
}

Write-Host "Done. Semua MAG sudah di-launch ke Magic GUI."
