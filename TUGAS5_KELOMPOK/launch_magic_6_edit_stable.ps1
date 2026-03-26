$ErrorActionPreference = "Stop"

Set-Location (Split-Path -Parent $MyInvocation.MyCommand.Path)
wsl -d Ubuntu -- bash -lc "bash /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK/launch_all_mag_wsl.sh"
