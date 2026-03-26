#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

NETLIST="spice/logic_gates_tb.spice"
LOGFILE="spice/ngspice_logic_gates.log"

if ! command -v ngspice >/dev/null 2>&1; then
  echo "ERROR: ngspice tidak ditemukan di PATH"
  exit 1
fi

if [[ ! -f "$NETLIST" ]]; then
  echo "ERROR: file netlist tidak ditemukan: $NETLIST"
  exit 1
fi

echo "[1/2] Running ngspice batch..."
echo "Run timestamp: $(date '+%Y-%m-%d %H:%M:%S')"
ngspice -b -o "$LOGFILE" "$NETLIST"

echo "[2/2] Measurement summary:"
grep -Ei "No\. of Data Rows|nand_|and_|nor_|or_|xor_|Simulation" "$LOGFILE" || true

echo "Done. Log: $LOGFILE"
echo "CSV : spice/logic_gates_waveforms.csv"
