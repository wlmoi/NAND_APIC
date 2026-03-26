$ErrorActionPreference = "Stop"

$submissionDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectRoot = Split-Path -Parent $submissionDir
Set-Location $projectRoot

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$zipName = "Tugas5_LogicGates_$timestamp.zip"
$zipPath = Join-Path $submissionDir $zipName

if (Test-Path $zipPath) {
    Remove-Item $zipPath -Force
}

$items = @(
    "README.md",
    "run_ngspice_auto.sh",
    "run_drc_magic.sh",
    "run_lvs_netgen.sh",
    "run_all_tools_once.sh",
    "docs",
    "spice",
    "xschem",
    "layout",
    "lvs",
    "submission\README_SUBMISSION.md"
)

Compress-Archive -Path $items -DestinationPath $zipPath -Force
Write-Host "Submission package created: $zipPath"
