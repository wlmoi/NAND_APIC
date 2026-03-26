# Tugas 5 — Pembentukan Kelompok dan Desain Layout Gerbang Logika

Mata Kuliah: EL4012 Analisis dan Perancangan IC Digital  
Deadline: 28 Maret 2026, 23:59

## Tujuan
1. Melatih kerja tim dalam alur desain IC.
2. Memahami implementasi gerbang logika kompleks CMOS level transistor.
3. Menguasai layout IC manual untuk gerbang logika.
4. Melakukan verifikasi desain dengan DRC dan LVS.

## Tools
- Xschem
- Ngspice
- Magic VLSI atau KLayout
- Netgen
- GF180MCU PDK

## Gerbang Wajib
1. 2-input NAND dan AND
2. 2-input NOR dan OR
3. 2-input XOR

## Struktur Proyek
- `docs/` laporan, checklist, pembagian peran
- `spice/` library gerbang dan testbench simulasi
- `xschem/` netlist schematic hasil export dari Xschem
- `layout/` file layout, script DRC, hasil extract
- `lvs/` script LVS dan report
- `submission/` script packaging ZIP

## Alur Kerja Disarankan
1. Bentuk kelompok 4-5 orang dan isi pembagian peran di `docs/PEMBAGIAN_KELOMPOK.md`.
2. Gambar schematic transistor-level semua gerbang di Xschem.
3. Export netlist schematic ke `xschem/gates_sch.spice`.
4. Jalankan simulasi fungsional via `spice/logic_gates_tb.spice`.
5. Buat layout manual per gerbang di Magic/KLayout.
6. Jalankan DRC batch via `layout/magic_drc_batch.tcl`.
7. Extract netlist layout per gerbang ke folder `layout/`.
8. Jalankan LVS batch via `lvs/netgen_lvs_auto.tcl`.
9. Lengkapi laporan final di `docs/LAPORAN_TUGAS5_TEMPLATE.md`.
10. Paketkan submit dengan `submission/pack_submission.ps1`.

## Catatan Penting
- Layout harus manual. Hanya device NMOS/PMOS dari PDK yang boleh dipanggil dari library.
- Nama cell dan pin harus konsisten antar schematic-layout.
- Gunakan konvensi pin untuk semua subckt: `A B Y VDD VSS`.
- Untuk gerbang turunan (AND/OR), implementasi transistor-level tetap ditulis eksplisit (NAND/NOR + INV diperbolehkan).

## Referensi
Gunakan folder `REFERENCE/` sebagai acuan format file, skrip, dan alur verifikasi.

## Menjalankan di Linux Container (/foss/designs/NAND)
Jika proyek disimpan di path seperti `/foss/designs/NAND`, gunakan script shell berikut:

```bash
cd /foss/designs/NAND
chmod +x run_*.sh
./run_ngspice_auto.sh
./run_drc_magic.sh
./run_lvs_netgen.sh
```

Atau jalankan semua sekaligus:

```bash
./run_all_tools_once.sh
```

Catatan:
- Script Linux tidak bergantung ke path WSL Windows.
- Pastikan tool `ngspice`, `magic`, dan `netgen` ada di `PATH` container.
- Default `PDK_ROOT` adalah `$HOME/.volare` (bisa dioverride via environment variable).

## Catatan noVNC dari Log
- URL yang benar umumnya: `http://<host>/vnc.html?host=<host>&port=80`
- Jika muncul 404 pada `/websockify`, biasanya koneksi tetap bisa jalan jika dibuka dari URL `vnc.html` di atas.
- Abaikan warning `could not find self.pem` jika memang tidak memakai SSL/TLS lokal.
