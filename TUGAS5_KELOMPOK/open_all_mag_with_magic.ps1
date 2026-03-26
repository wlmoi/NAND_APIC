$ErrorActionPreference = "Stop"

$projectRootWin = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRootWin

$projectRootWsl = "/mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK"
$files = @(
    "layout/nand2.mag",
    "layout/nor2.mag",
    "layout/or2.mag",
    "imported_from_pc/NAND.mag",
    "imported_from_pc/NOR.mag",
    "imported_from_pc/MY_OR.mag",
    "imported_from_pc/INV2.mag",
    "imported_from_pc/AND_COMMON_3.mag"
)

Write-Host "Opening all MAG files with Magic (batch load)..."

foreach ($f in $files) {
    Write-Host "[OPEN] $f"
    $cmd = "cd $projectRootWsl; printf 'quit -noprompt\n' | magic -dnull -noconsole '$f'"
    wsl -d Ubuntu -- bash -lc $cmd
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] $f"
    } else {
        Write-Host "[FAIL] $f"
    }
}

Write-Host "Done."
