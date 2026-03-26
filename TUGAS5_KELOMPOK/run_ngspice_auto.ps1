$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$ngspiceConLocal = Join-Path $projectRoot "tools\ngspice_bin\Spice64\bin\ngspice_con.exe"
$ngspiceConRef = Join-Path $projectRoot "..\REFERENCE\tools\ngspice_bin\Spice64\bin\ngspice_con.exe"
$netlist = "spice/logic_gates_tb.spice"
$logFile = "spice/ngspice_logic_gates.log"

if (Test-Path $ngspiceConLocal) {
    $ngspiceCon = $ngspiceConLocal
} elseif (Test-Path $ngspiceConRef) {
    $ngspiceCon = $ngspiceConRef
} else {
    throw "Binary ngspice_con.exe tidak ditemukan di tools lokal maupun REFERENCE/tools."
}

if (!(Test-Path $netlist)) {
    throw "File netlist tidak ditemukan: $netlist"
}

Write-Host "[1/2] Running ngspice batch..."
Write-Host ("Run timestamp: {0}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"))
& $ngspiceCon -b -o $logFile $netlist

Write-Host "[2/2] Measurement summary:"
Select-String -Path $logFile -Pattern "NAND_|AND_|NOR_|OR_|XOR_|No. of Data Rows|Simulation" |
    ForEach-Object { $_.Line }

Write-Host "Done. Log: $logFile"
Write-Host "CSV : spice/logic_gates_waveforms.csv"
