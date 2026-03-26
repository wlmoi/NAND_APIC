#!/usr/bin/env bash
set -euo pipefail

cd /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK
export DISPLAY=:0

files=(
  layout/and.mag
  layout/compressor.mag
  layout/mux.mag
  layout/nand.mag
  layout/or.mag
  layout/xor2.mag
)

for f in "${files[@]}"; do
  if [[ -f "$f" ]]; then
    nohup magic -T scmos "$f" >/tmp/magic_$(basename "$f" .mag).log 2>&1 </dev/null &
    echo "LAUNCHED $f"
    sleep 0.4
  else
    echo "MISSING $f"
  fi
done

echo "DONE"
