#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

echo "[1/3] Run Ngspice"
bash ./run_ngspice_auto.sh

echo "[2/3] Run DRC (Magic)"
export PDK_ROOT="${PDK_ROOT:-/foss/pdks}"
bash ./run_drc_magic.sh

echo "[3/3] Run LVS (Netgen)"
bash ./run_lvs_netgen.sh

echo "Done. Outputs:"
echo "- spice/ngspice_logic_gates.log"
echo "- layout/drc_report.txt"
echo "- lvs/lvs_report.log"
