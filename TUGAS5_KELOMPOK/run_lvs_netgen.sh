#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

if ! command -v netgen >/dev/null 2>&1; then
  echo "ERROR: netgen tidak ditemukan di PATH"
  exit 1
fi

echo "Running LVS batch with Netgen..."
netgen -batch source lvs/netgen_lvs_auto.tcl

echo "Done. Report: lvs/lvs_report.log"
