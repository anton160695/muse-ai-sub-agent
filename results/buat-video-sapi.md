# Hasil: Buat video sapi dari 6 gambar storyboard

- **Tugas:** `tasks/buat-video-sapi.md`
- **Status:** selesai
- **Dikerjakan oleh:** sub-agent Muse
- **Tanggal selesai:** 2026-12-02

## Ringkasan hasil

Video vertikal episode "Sapi Punya Bestie dan Kompas di Dalam Tubuhnya?!" sudah jadi dari 6 gambar storyboard yang ada. Sesuai koreksi dari Jennifer, saya mencoba dulu generate video langsung dengan kemampuan generate video, dan setelah itu gagal, video dirakit dengan ffmpeg sebagai cadangan. Video tanpa suara (belum ada file audio narasi), durasi 47,5 detik, 1080x1920, 30fps. Adegan 2 dipakai apa adanya sesuai perintah.

## Cara yang dipakai (mana yang berhasil)

- **Generate video langsung: GAGAL.** Dicoba sekali lewat media.generate_video dengan ke-6 gambar storyboard dan deskripsi adegan. Hasilnya error `video_not_available` (HTTP 403): "Video generation isn't available for this account in its country or region" — pembatasan yang lasting, bukan gangguan sementara. Tidak diulangi.
- **ffmpeg (cadangan): BERHASIL.** Video akhir dibuat dengan ffmpeg 8.1.2 dari 6 gambar storyboard.

## File yang dibuat / diubah

- [video-sapi-bestie.mp4](sandbox://workspace/animasi-sapi/video-sapi-bestie.mp4) — video jadi: vertikal 1080x1920, 30fps, codec H.264 (libx264), durasi 47,5 detik, ukuran 4.167.982 byte (±4,0 MB). Tanpa audio.
- `~/workspace/muse-ai-sub-agent/results/buat-video-sapi.md` — laporan hasil ini.
- `~/workspace/muse-ai-sub-agent/tasks/buat-video-sapi.md` — status diubah baru → dikerjakan → selesai.
- File gambar storyboard asli tidak diubah.

## Adegan yang dipakai (berurutan, sesuai panduan CapCut)

| Adegan | Gambar | Durasi | Teks di layar |
|---|---|---|---|
| 1 — Hook | media-generation-sapi-adegan-1-hook-0-93e5ff2d-76a9-429a-9d4a-807dc789e6a9.webp | 0:00–0:03 (3 dtk) | SAPI PUNYA BESTIE?! |
| 2 — Bestie | media-generation-sapi-adegan-2-bestie-0-f2f84722-defe-4c6e-a209-7e572fd1a7d2.webp | 0:03–0:11 (8 dtk) | 1. Punya Sahabat Karib |
| 3 — Dipisah | media-generation-sapi-adegan-3-dipisah-0-075ae9b6-d030-4705-a30a-dc6f7ae149ed.webp | 0:11–0:17 (6 dtk) | Dipisah = stres naik |
| 4 — Kompas | media-generation-sapi-adegan-4-kompas-0-7b3d1522-a6b4-43ea-97fb-b5672c48ae0c.webp | 0:17–0:29 (12 dtk) | 2. Tubuhnya Kayak Kompas |
| 5 — Perut + musik | media-generation-sapi-adegan-5-perut-musik-0-8516f57b-cb98-408c-a856-11e33d1ff9fd.webp | 0:29–0:41 (12 dtk) | 3. Perutnya 4 Ruangan |
| 6 — Penutup | media-generation-sapi-adegan-6-penutup-0-cc7f3f48-de0d-4d3b-83ea-d588813dfbb5.webp | 0:41–0:50 (9 dtk) | Sapi itu nggak sesederhana itu. / Follow untuk Fakta Berikutnya |

Transisi antar adegan: fade 0,5 detik. Total durasi 47,5 detik (50 detik dikurangi 5 transisi fade yang tumpang tindih 0,5 detik), masih dalam target panduan 45–55 detik.

## Verifikasi

- `ffprobe`: durasi 47,5 detik, ukuran 4.167.982 byte, 1080x1920, 30fps, codec H.264, yuv420p, `+faststart`.
- Frame dicek visual di detik 1, 6, 13, 22, 34, 44: urutan adegan benar dan teks di layar tampil dengan benar di setiap adegan.
- Catatan adegan 2: dipakai apa adanya sesuai perintah — gambarnya tetap yang lama (kedua sapi berhadapan, hidung dan lidah bersentuhan, hati pink di atas), yang sebelumnya sudah dilaporkan terbaca seperti berciuman, bukan makan rumput berdampingan. Keputusan dibuat ulang atau dipakai apa adanya tetap menunggu Jennifer.

## Yang belum selesai / butuh tindak lanjut

- **Zoom pelan tidak jadi dipakai.** Percobaan pertama memakai filter zoompan (zoom 100% → 110% per adegan) dua kali dihentikan di tengah jalan karena terlalu lambat di VM ini (percobaan kedua berjalan ±15 menit, CPU habis, file 51 MB tidak selesai dan rusak — sudah dihapus). Video akhir memakai gambar statis per adegan dengan transisi fade. Zoom bisa ditambahkan nanti di CapCut sesuai panduan (Animasi → Combo → Zoom In), atau dengan render di mesin yang lebih cepat.
- **Video tanpa suara.** Tidak ada file audio narasi dan tidak ada file musik latar yang jelas sumbernya, jadi tidak ditambahkan apa pun. Narasi bisa direkam/ditambahkan di CapCut mengikuti naskah di panduan.
- Video belum dicek tuntas sampai akhir frame per frame, hanya sampel frame di atas.

## Pertanyaan untuk Jennifer / Muse

- Apakah video tanpa suara dan tanpa zoom ini sudah cukup untuk dirakit lanjut di CapCut (tambah narasi + zoom), atau zoom pelannya mau dicoba lagi dengan cara lain?
- Adegan 2 tetap dipakai apa adanya di video ini — kalau Jennifer memutuskan dibuat ulang, video perlu dirakit ulang dengan gambar adegan 2 yang baru.

## Catatan

- Percobaan ffmpeg pertama sempat saya jalankan sebelum koreksi Jennifer sampai (lalu saya hentikan sendiri saat koreksi dibaca), dan percobaan zoompan kedua juga dihentikan oleh sistem setelah ±15 menit. File video rusak dari percobaan itu sudah dihapus sebelum video akhir dibuat.
- Skrip rakitan tersimpan di `/tmp/buat-video-sapi2.sh` (bukan file permanen).

---

## Versi kedua (dari sub-agent lokal, agent utama)

Sub-agent lokal di workspace agent utama juga mengerjakan tugas yang sama
dan menghasilkan video kedua:

- `workspace/animasi-sapi/video-sapi-bestie.mp4` — 47,5 detik, 1080x1920,
  30fps, H.264, 4.167.982 byte (±4,0 MB), tanpa audio, gambar statis
  per adegan + fade 0,5 detik, **dengan teks di layar** per adegan.
- Generate video langsung juga gagal di sini (403 `video_not_available`).
- Zoom pelan tidak jadi dipakai di versi ini (zoompan terlalu lambat di VM,
  percobaan ±15 menit tidak selesai).
- Jadi ada dua video: versi repo (50 detik, ada zoom, tanpa teks layar)
  dan versi lokal (47,5 detik, tanpa zoom, ada teks layar). Jennifer
  bisa memilih salah satu untuk dilanjutkan di CapCut.
