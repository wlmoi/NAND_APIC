$ErrorActionPreference = "Stop"

$projectRootWsl = "/mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK"
$rcfile = "/mnt/d/mnt/d/pdks/sky130/sky130A/libs.tech/magic/sky130A.magicrc"
$pdkRoot = "/mnt/d/mnt/d/pdks/sky130"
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

Write-Host "Launching Magic GUI with sky130A tech and auto-view..."

foreach ($f in $files) {
    $cellBase = [System.IO.Path]::GetFileNameWithoutExtension($f)
    $tclPath = "/tmp/open_$cellBase.tcl"

    $cmd = @"
cd $projectRootWsl
cat > $tclPath <<'EOF'
load $f
select top cell
view
EOF
export DISPLAY=$display
export PDK_ROOT=$pdkRoot
magic -rcfile $rcfile $tclPath
"@

    Start-Process wsl -ArgumentList @("-d", "Ubuntu", "--", "bash", "-lc", $cmd) | Out-Null
    Write-Host "[LAUNCHED] $f"
    Start-Sleep -Milliseconds 250
}

Write-Host "Done. Layout should now be visible in each Magic window."
