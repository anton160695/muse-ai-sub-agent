# Cara Pakai — Muse AI Sub-Agent

Panduan langkah demi langkah untuk Jennifer.

## Langkah 1 — Beri perintah di chat ke Muse

Tulis perintah seperti biasa di chat, dalam Bahasa Indonesia. Contoh:

> "Cek Kantor AI Astudo Dev, lalu siapkan draf tugas pertama tiap divisi."

Jennifer **tidak perlu** menulis file tugas sendiri. Cukup beri perintah
di chat.

## Langkah 2 — Muse membuat file tugas di `tasks/`

Muse (agent utama) akan:

1. Memecah perintah menjadi tugas-tugas kecil yang jelas.
2. Membuat satu file tugas untuk tiap tugas di `tasks/`,
   misalnya `tasks/cek-kantor-ai.md`.
3. Mengisi template tugas: perintah, konteks, hasil yang diharapkan,
   deadline, dan status `baru`.

## Langkah 3 — Sub-agent membaca dan menjalankan tugas

Sub-agent Muse akan:

1. Membaca file tugas di `tasks/`.
2. Mengubah status menjadi `dikerjakan`.
3. Menjalankan tugas sesuai perintah.
4. Kalau bingung atau kurang informasi, sub-agent berhenti dan menulis
   pertanyaannya — ia tidak akan mengarang jawaban.

## Langkah 4 — Hasil disimpan di `results/` dan dikomit ke repo

Setelah selesai, sub-agent akan:

1. Menulis laporan hasil di `results/` dengan nama file yang sama
   seperti file tugasnya, misalnya `results/cek-kantor-ai.md`.
2. Mengubah status tugas menjadi `selesai`.
3. Menyimpan hasil kerjanya (file yang dibuat/diubah) beserta laporan itu
   di repository ini.

Muse lalu memeriksa laporan itu dan menyampaikan ringkasannya
ke Jennifer di chat.

## Kalau ada yang bingung

- **Jennifer bingung:** tanyakan langsung ke Muse di chat.
- **Sub-agent bingung:** ia akan menulis pertanyaannya di laporan hasil
  dan mengubah status tugas menjadi `butuh-info`. Muse akan
  meneruskan pertanyaan itu ke Jennifer.
- **Muse bingung:** Muse akan bertanya ke Jennifer sebelum membuat
  file tugas.

## Yang tidak dilakukan repo ini

- Repo ini **tidak** mengirim pesan, email, atau push ke GitHub
  secara otomatis.
- Repo ini **tidak** menyimpan kredensial, token, atau kunci apa pun.
- Semua langkah di atas terjadi lewat Muse di chat dan file di repo ini.
