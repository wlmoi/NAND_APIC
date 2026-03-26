# Instruksi Submit Tugas 5

1. Lengkapi file berikut terlebih dahulu:
   - `docs/PEMBAGIAN_KELOMPOK.md`
   - `docs/CHECKLIST_SUBMISSION.md`
   - `docs/LAPORAN_TUGAS5_TEMPLATE.md`
2. Pastikan hasil simulasi, DRC, LVS terbaru sudah ada.
3. Jalankan script packaging:

```powershell
powershell -ExecutionPolicy Bypass -File submission/pack_submission.ps1
```

4. Upload ZIP hasil ke LMS sebelum deadline.

## Jika bekerja di Linux Container
Contoh direktori kerja: `/foss/designs/NAND`

Jalankan verifikasi sebelum packaging:

```bash
cd /foss/designs/NAND
./run_all_tools_once.sh
```
