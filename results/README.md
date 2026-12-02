# results/ — Laporan Hasil Sub-Agent

Folder ini berisi laporan hasil dari sub-agent Muse untuk setiap tugas
yang dikerjakan.

## Aturan

- Satu tugas = satu laporan hasil, dengan **nama file yang sama**
  seperti file tugasnya. Contoh: tugas `tasks/cek-kantor-ai.md` →
  laporan `results/cek-kantor-ai.md`.
- Laporan dibuat dari template `results/_template.md`.
- Laporan ditulis oleh sub-agent setelah tugas selesai (atau saat
  status menjadi `butuh-info`).
- Laporan yang sudah selesai jangan dihapus. Simpan sebagai arsip.
- Jangan sertakan kredensial, token, atau data rahasia di laporan.

## Cara membaca laporan

Setiap laporan berisi:

1. Ringkasan hasil — apa yang selesai.
2. Daftar file yang dibuat/diubah — dengan path lengkap.
3. Hal yang belum selesai atau butuh tindak lanjut.
4. Pertanyaan untuk Jennifer/Muse, kalau ada.

Muse (agent utama) membaca laporan ini, memeriksanya, lalu
melaporkannya ke Jennifer di chat.
