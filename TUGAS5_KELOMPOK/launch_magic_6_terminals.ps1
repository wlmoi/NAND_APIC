$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$files = @(
  "and.mag",
  "compressor.mag",
  "mux.mag",
  "nand.mag",
  "or.mag",
  "xor2.mag"
)

foreach ($f in $files) {
  $cmd = "wsl -d Ubuntu -- bash -lc 'cd /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK; export DISPLAY=:0; magic -T scmos layout/$f'"
  Start-Process powershell -ArgumentList @("-NoExit", "-Command", $cmd) | Out-Null
  Write-Host "[TERMINAL OPENED] $f"
  Start-Sleep -Milliseconds 300
}

Write-Host "Done. 6 terminal windows launched, each runs one Magic app instance."
