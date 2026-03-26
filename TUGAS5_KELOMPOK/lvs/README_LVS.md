# Panduan LVS (Netgen) — Tugas 5

## Prasyarat
- Netgen terpasang
- GF180MCU PDK terpasang
- Environment `PDK_ROOT` tersedia (umum: `$HOME/.volare` di WSL)
- File netlist schematic: `xschem/gates_sch.spice`
- File netlist layout per gerbang tersedia di folder `layout/`

## Cell yang Diverifikasi
- `nand2`
- `and2`
- `nor2`
- `or2`
- `xor2`

## Jalankan LVS Batch
Dari root proyek:

```bash
netgen -batch source lvs/netgen_lvs_auto.tcl
```

## Output
- `lvs/lvs_report.log`

## Tips Debug Mismatch
1. Cek nama topcell sama persis antara schematic/layout.
2. Cek urutan dan nama pin: `A B Y VDD VSS`.
3. Cek body/bulk connection PMOS dan NMOS.
4. Cek net power: gunakan konsisten `VDD` dan `VSS`.
5. Cek bahwa file layout extract benar mengarah ke cell yang sesuai.
