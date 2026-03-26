$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$tbPath = "spice/logic_gates_tb.spice"
$xschemNetlist = "xschem/gates_sch.spice"
$libPath = "spice/gates_stdcell_lib.spice"

if (!(Test-Path $xschemNetlist)) {
    throw "Netlist schematic tidak ditemukan: $xschemNetlist"
}
if (!(Test-Path $tbPath)) {
    throw "Testbench tidak ditemukan: $tbPath"
}
if (!(Test-Path $libPath)) {
    throw "Library fallback tidak ditemukan: $libPath"
}

Write-Host "Pastikan $xschemNetlist adalah export terbaru dari Xschem."
Write-Host "Jalankan run_ngspice_auto.ps1 untuk simulasi batch."
