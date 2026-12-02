# Muse AI Sub-Agent

Repository tugas untuk **Jennifer / Astudo Dev**.

Repo ini adalah tempat perintah dan hasil kerja antara **Muse sebagai agent utama**
dan **sub-agent Muse**. Jennifer memberi perintah di chat ke Muse, Muse memecah
perintah itu menjadi tugas, sub-agent membaca tugas dari repo, menjalankannya,
dan menyimpan hasilnya kembali ke repo.

> Repo ini bersifat lokal. Belum di-push ke GitHub.
> Jangan sertakan kredensial, token, atau kunci apa pun di repo ini.

## Cara kerja

```
Jennifer (chat)
   │  memberi perintah
   ▼
Muse — agent utama
   │  memecah perintah menjadi tugas
   │  menulis file tugas di tasks/
   ▼
Sub-agent Muse
   │  membaca tugas di tasks/
   │  menjalankan tugas
   │  menulis laporan hasil di results/
   ▼
Muse — agent utama
   │  memeriksa hasil, lalu melaporkan ke Jennifer
   ▼
Jennifer
```

## Cara Jennifer memberi perintah

1. Tulis perintah di chat ke Muse, seperti biasa, dalam Bahasa Indonesia.
2. Muse akan membuat file tugas di `tasks/` (misalnya `tasks/cek-kantor-ai.md`).
3. Sub-agent membaca file tugas itu dan langsung menjalankannya.
4. Hasilnya disimpan di `results/` dengan nama yang sama
   (misalnya `results/cek-kantor-ai.md`).
5. Muse memeriksa hasil itu, lalu menyampaikan ringkasannya ke Jennifer di chat.

Jennifer **tidak perlu** menulis file tugas sendiri. Cukup beri perintah di chat.

## Struktur folder

```
muse-ai-sub-agent/
├── README.md                 # file ini
├── AGENTS.md                 # instruksi utama untuk semua sub-agent
├── MAIN-AGENT.md             # instruksi khusus untuk Muse (agent utama)
├── tasks/
│   ├── README.md             # cara membaca dan mengerjakan tugas
│   ├── _template.md          # template tugas baru
│   └── contoh-tugas-pertama.md
├── results/
│   ├── README.md             # cara membaca dan menulis laporan hasil
│   └── _template.md          # template laporan hasil
├── scripts/
│   └── buat-tugas.sh         # buat file tugas baru dari template
└── docs/
    └── cara-pakai.md         # langkah lengkap untuk Jennifer
```

## Alur tugas

| Status | Arti |
| ------ | ---- |
| `baru` | Tugas baru dibuat oleh Muse, belum dikerjakan. |
| `dikerjakan` | Sub-agent sedang mengerjakan tugas. |
| `selesai` | Tugas selesai, laporan hasil ada di `results/`. |
| `butuh-info` | Sub-agent butuh jawaban Jennifer sebelum bisa lanjut. |
| `batal` | Tugas dibatalkan. |

Aturan alur:

- Satu tugas = satu file di `tasks/`, dan satu laporan hasil di `results/`
  dengan nama file yang sama.
- Sub-agent mengubah status di file tugas saat mulai mengerjakan
  (`baru` → `dikerjakan`) dan saat selesai (`dikerjakan` → `selesai`).
- Tugas yang sudah selesai **jangan dihapus**. Simpan sebagai arsip.
- Kalau sub-agent bingung atau kurang informasi, ubah status menjadi
  `butuh-info` dan tulis pertanyaannya di laporan hasil — jangan mengarang.

## Aturan keamanan

- **Jangan jalankan perintah berbahaya.** Jangan menghapus file di luar
  tugas, jangan mengubah pengaturan sistem, jangan menginstal hal yang
  tidak diminta.
- **Jangan bocorkan kredensial.** Jangan menulis, menyalin, atau mengirim
  kata sandi, token, kunci API, nomor rekening, atau kode rahasia apa pun.
  Kalau tugas membutuhkan login, berhenti dan tanyakan ke Muse/Jennifer.
- **Jangan mengirim data ke luar tanpa perintah.** Jangan push ke GitHub,
  jangan upload file ke layanan lain, dan jangan mengirim pesan/email ke
  orang lain, kecuali tugas itu memang memintanya secara jelas.
- **Tanya dulu kalau bingung.** Kalau perintah tidak jelas, bertentangan,
  atau hasilnya berisiko, berhenti dan tanyakan — jangan menebak.
- **Jangan mengarang.** Kalau tidak menemukan datanya, tulis
  "tidak ditemukan" beserta apa yang sudah dicoba. Jangan membuat angka,
  nama, alamat, atau fakta dari kepala.

## Bahasa

Semua perintah, tugas, dan laporan hasil ditulis dalam **Bahasa Indonesia**,
kecuali nama file, nama teknis, dan kutipan yang memang berbahasa lain.

## File terkait

- Instruksi sub-agent: [AGENTS.md](AGENTS.md)
- Instruksi agent utama: [MAIN-AGENT.md](MAIN-AGENT.md)
- Cara pakai lengkap: [docs/cara-pakai.md](docs/cara-pakai.md)
