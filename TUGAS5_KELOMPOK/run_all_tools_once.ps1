$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

Write-Host "[1/3] Run Ngspice simulation"
powershell -ExecutionPolicy Bypass -File "$projectRoot\run_ngspice_auto.ps1"

Write-Host "[2/3] Run DRC with Magic via WSL"
$wslRoot = "/mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK"
$magicCmd = 'export PDK_ROOT=${PDK_ROOT:-/foss/pdks}; cd /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK; bash ./run_drc_magic.sh'
wsl -d Ubuntu -- bash -lc $magicCmd

Write-Host "[3/3] Run LVS with Netgen via WSL"
$netgenCmd = 'export PDK_ROOT=${PDK_ROOT:-/foss/pdks}; cd /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK; bash ./run_lvs_netgen.sh'
wsl -d Ubuntu -- bash -lc $netgenCmd

Write-Host "Done. Outputs:"
Write-Host "- spice/ngspice_logic_gates.log"
Write-Host "- layout/drc_report.txt"
Write-Host "- lvs/lvs_report.log"
