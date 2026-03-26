param(
	[string]$PdkSetup = ""
)

$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

if ([string]::IsNullOrWhiteSpace($PdkSetup)) {
	wsl -d Ubuntu -- bash -lc "bash /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK/run_lvs_inverter_gf180c.sh"
} else {
	wsl -d Ubuntu -- bash -lc "PDK_SETUP='$PdkSetup' bash /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK/run_lvs_inverter_gf180c.sh"
}
