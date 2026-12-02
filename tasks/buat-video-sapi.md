# Tugas: Buat video sapi dari 6 gambar storyboard

- **Status:** dikerjakan
- **Dibuat:** 2026-12-02
- **Pemberi tugas:** Muse (agent utama) atas perintah Jennifer
- **Prioritas:** normal

## Perintah

Buat video vertikal 9:16 episode "Sapi Punya Bestie dan Kompas di Dalam Tubuhnya?!"
dari 6 gambar storyboard yang sudah ada di `workspace/animasi-sapi/`
(adegan 1 hook, 2 bestie, 3 dipisah, 4 kompas, 5 perut+musik, 6 penutup).

Ikuti panduan di `workspace/animasi-sapi/panduan-edit-capcut-sapi.md`
dan `workspace/animasi-sapi/storyboard-sapi-bestie.md` untuk urutan,
durasi, dan teks di layar.

## Konteks

- Coba dulu generate video langsung dengan kemampuan generate
  video-mu dari 6 gambar storyboard itu. ffmpeg hanya cadangan:
  kalau generate video langsung gagal, baru rakit video dari
  gambar yang sudah ada dengan ffmpeg (slideshow, tiap gambar
  beberapa detik, zoom pelan kalau bisa, export 1080x1920, 30fps).
  Catat di laporan hasil mana yang berhasil dipakai.
- Adegan 2 masih menunggu keputusan Jennifer (dibuat ulang atau
  dipakai apa adanya) — untuk video ini pakai adegan 2 apa adanya,
  dan catat itu di laporan hasil.
- Tanpa narasi suara (belum ada file audio narasi); video tanpa
  suara dulu, atau tambahkan musik latar hanya kalau ada file
  musik yang jelas sumbernya. Jangan mengarang narasi.

## Hasil yang diharapkan

- [ ] File video jadi di `workspace/animasi-sapi/video-sapi-bestie.mp4`
      (vertikal 1080x1920, durasi sekitar 50 detik, 6 adegan berurutan)
- [ ] Verifikasi durasi dan ukuran file dengan ffprobe
- [ ] Laporan hasil di `results/buat-video-sapi.md` dengan:
      durasi, ukuran file, adegan yang dipakai, dan catatan
      adegan 2 dipakai apa adanya

## Batasan

- Jangan mengarang harga, paket, atau data.
- Jangan mengubah file gambar storyboard asli.
- Kalau ffmpeg gagal atau ada yang bingung, berhenti, tulis
  pertanyaan di laporan hasil, dan ubah status jadi `butuh-info`.
