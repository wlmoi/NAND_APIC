param(
    [string]$Distro = "Ubuntu",
    [string]$Display = ":0",
    [string]$Tech = "scmos"
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$targetFiles = @(
    "layout/and.mag",
    "layout/compressor.mag",
    "layout/mux.mag",
    "layout/nand.mag",
    "layout/or.mag",
    "layout/xor2.mag"
)

foreach ($f in $targetFiles) {
    if (!(Test-Path $f)) {
        throw "File tidak ditemukan: $f"
    }
}

$projectRootWsl = "/mnt/" + $projectRoot.Substring(0,1).ToLower() + (($projectRoot.Substring(2)) -replace '\\','/')

Write-Host "Launching 6 editable Magic windows..."
Write-Host "Display : $Display"
Write-Host "Tech    : $Tech"

foreach ($f in $targetFiles) {
    $cmd = "cd $projectRootWsl; export DISPLAY=$Display; magic -T $Tech $f"
    Start-Process wsl -ArgumentList @("-d", $Distro, "--", "bash", "-lc", $cmd) | Out-Null
    Write-Host "[LAUNCHED] $f"
    Start-Sleep -Milliseconds 400
}

Write-Host "Done. 6 jendela Magic sudah dibuka dan siap diedit."
