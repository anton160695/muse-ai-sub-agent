# tasks/ — Daftar Tugas untuk Sub-Agent

Folder ini berisi file tugas yang ditulis oleh Muse (agent utama) untuk
dikerjakan oleh sub-agent Muse.

## Aturan

- Satu tugas = satu file `.md`.
- Nama file: huruf kecil, dipisah tanda hubung, misalnya
  `cek-kantor-ai.md`.
- File tugas dibuat dari template `tasks/_template.md`.
- Sub-agent **tidak** membuat file tugas sendiri. Tugas dibuat oleh Muse.
- Status tugas ditulis di bagian atas file tugas:
  `baru` → `dikerjakan` → `selesai` (atau `butuh-info` / `batal`).
- Tugas yang sudah selesai jangan dihapus. Simpan sebagai arsip.

## Cara sub-agent mengerjakan tugas

1. Baca file tugas sampai paham.
2. Ubah status menjadi `dikerjakan`.
3. Kerjakan sesuai perintah di file tugas.
4. Tulis laporan hasil di `results/` dengan nama file yang sama.
5. Ubah status menjadi `selesai` (atau `butuh-info` kalau menunggu jawaban).

Lihat instruksi lengkap di [AGENTS.md](../AGENTS.md).
