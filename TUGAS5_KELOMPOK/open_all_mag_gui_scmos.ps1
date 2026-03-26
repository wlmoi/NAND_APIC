$ErrorActionPreference = "Stop"

$projectRootWsl = "/mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK"
$display = ":1"
$layoutDirWin = "d:\LinkedinProjects\NAND_APIC\TUGAS5_KELOMPOK\layout"
$files = Get-ChildItem -Path $layoutDirWin -Filter *.mag -File |
    Sort-Object Name |
    ForEach-Object { "layout/$($_.Name)" }

Write-Host "Launching Magic GUI windows with SCMOS technology..."

foreach ($f in $files) {
    $cmd = "cd $projectRootWsl; export DISPLAY=$display; magic -T scmos '$f'"
    Start-Process wsl -ArgumentList @("-d", "Ubuntu", "--", "bash", "-lc", $cmd) | Out-Null
    Write-Host "[LAUNCHED] $f"
    Start-Sleep -Milliseconds 300
}

Write-Host "Done."
