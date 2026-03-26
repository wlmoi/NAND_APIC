#!/usr/bin/env bash
set -euo pipefail

paths=(
  "$HOME/.volare"
  "/foss/pdks"
  "/usr/local/share/pdk"
  "/opt/pdks"
  "/mnt/d/pdks"
  "/mnt/d/mnt/d/pdks"
)

for p in "${paths[@]}"; do
  echo "=== $p ==="
  if [[ -d "$p" ]]; then
    find "$p" -type f \( -name "gf180mcu*.magicrc" -o -name "gf180mcu*_setup.tcl" \) 2>/dev/null | sed -n '1,80p'
  else
    echo "missing"
  fi
done
