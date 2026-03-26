$ErrorActionPreference = "Stop"

$projectRootWsl = "/mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK"
$display = ":1"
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

Write-Host "Launching Magic GUI windows..."
foreach ($f in $files) {
    $cmd = "cd $projectRootWsl; export DISPLAY=$display; magic '$f'"
    Start-Process wsl -ArgumentList @("-d", "Ubuntu", "--", "bash", "-lc", $cmd) | Out-Null
    Write-Host "[LAUNCHED] $f"
    Start-Sleep -Milliseconds 300
}

Write-Host "Done. All MAG files have been launched in Magic GUI."
