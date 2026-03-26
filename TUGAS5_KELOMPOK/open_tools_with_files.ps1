$ErrorActionPreference = "Continue"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$ngspiceGuiLocal = Join-Path $projectRoot "tools\ngspice_bin\Spice64\bin\ngspice.exe"
$ngspiceGuiRef = Join-Path $projectRoot "..\REFERENCE\tools\ngspice_bin\Spice64\bin\ngspice.exe"
$klayoutExe = "C:\Users\$env:USERNAME\AppData\Roaming\KLayout\klayout_app.exe"

if (Test-Path $ngspiceGuiLocal) {
    Start-Process $ngspiceGuiLocal -ArgumentList @("-i", "-a", "spice/logic_gates_tb.spice")
} elseif (Test-Path $ngspiceGuiRef) {
    Start-Process $ngspiceGuiRef -ArgumentList @("-i", "-a", "spice/logic_gates_tb.spice")
} else {
    Write-Warning "Ngspice GUI tidak ditemukan."
}

if (Test-Path $klayoutExe) {
    Start-Process $klayoutExe -ArgumentList @("layout/nand2.mag")
} else {
    Write-Warning "KLayout executable tidak ditemukan di path default."
}

Write-Host "Xschem dapat dibuka via WSL secara manual pada xschem/gates_sch.spice."
