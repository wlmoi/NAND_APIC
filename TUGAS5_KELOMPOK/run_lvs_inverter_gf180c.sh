#!/usr/bin/env bash
set -euo pipefail

cd /mnt/d/LinkedinProjects/NAND_APIC/TUGAS5_KELOMPOK/lvs

if [[ -n "${PDK_SETUP:-}" ]]; then
  NETGEN_SETUP="$PDK_SETUP"
elif [[ -f "/foss/pdks/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl" ]]; then
  NETGEN_SETUP="/foss/pdks/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl"
else
  NETGEN_SETUP=$(ls -1 "$HOME/.volare/volare/gf180mcu/versions"/*/gf180mcuC/libs.tech/netgen/gf180mcuC_setup.tcl 2>/dev/null | head -n 1 || true)
fi

if [[ ! -f "$NETGEN_SETUP" ]]; then
  echo "ERROR: PDK setup tidak ditemukan: $NETGEN_SETUP"
  exit 1
fi

if [[ ! -f "inverter_layout.spice" ]]; then
  echo "ERROR: inverter_layout.spice tidak ditemukan"
  exit 1
fi

if [[ ! -f "inverter.spice" ]]; then
  echo "ERROR: inverter.spice tidak ditemukan"
  exit 1
fi

# Exact command requested by user (with GF180MCU C PDK setup)
netgen -batch lvs "inverter_layout.spice inverter" "inverter.spice inverter" "$NETGEN_SETUP" | tee lvs_inverter_gf180c.log
