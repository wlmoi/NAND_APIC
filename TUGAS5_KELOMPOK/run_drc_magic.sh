#!/usr/bin/env bash
set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_ROOT"

if [[ -z "${PDK_ROOT:-}" ]]; then
  if [[ -d "/foss/pdks" ]]; then
    PDK_ROOT="/foss/pdks"
  else
    ver_dir=$(ls -d "$HOME/.volare/volare/gf180mcu/versions"/* 2>/dev/null | head -n 1 || true)
    if [[ -n "$ver_dir" ]]; then
      PDK_ROOT="$ver_dir"
    else
      PDK_ROOT="/foss/pdks"
    fi
  fi
fi

MAGIC_RC="${MAGIC_RC:-$PDK_ROOT/gf180mcuC/libs.tech/magic/gf180mcuC.magicrc}"
export PDK_ROOT

if [[ ! -f "$MAGIC_RC" ]]; then
  echo "ERROR: magicrc tidak ditemukan: $MAGIC_RC"
  exit 1
fi

if ! command -v magic >/dev/null 2>&1; then
  echo "ERROR: magic tidak ditemukan di PATH"
  exit 1
fi

echo "Running DRC batch with Magic..."
magic -dnull -noconsole -rcfile "$MAGIC_RC" layout/magic_drc_batch.tcl

echo "Done. Report: layout/drc_report.txt"
