# Perbaikan Adegan 2 — Sapi Punya Bestie (Siap Regenerate)

Gambar adegan 2 yang sekarang tidak cocok dengan panduan CapCut: panduan menulis
"kedua sapi makan rumput berdampingan", tapi gambarnya dua sapi berhadapan, hidung
menempel, lidah bersentuhan, dengan hati pink di atasnya — terbaca seperti berciuman.

Penyebabnya ada di prompt aslinya (`workspace/animasi-sapi/storyboard-sapi-bestie.md`,
adegan 2): prompt itu menulis "eating grass side by side ... licking each other
affectionately" plus "a small pink clay heart floating above them".

## Prompt perbaikan (pakai ini untuk regenerate, hanya adegan 2)

> Clay animation style, vertical 9:16, the same white clay cow with black spots,
> pink nose and a small red ribbon around its neck and the same light brown clay
> cow with white spots, light pink nose and a small blue ribbon around its neck,
> standing side by side in profile, both facing the same direction to the right,
> heads lowered eating green grass together in a soft green meadow, calm and
> content, soft clay texture, warm cheerful colors, blue sky, small flowers.

Yang diubah dari prompt lama:
- Dihapus: "licking each other affectionately" dan hati pink di atasnya.
- Ditambah: keduanya profil menghadap arah yang sama (ke kanan), kepala menunduk
  makan rumput — jadi tidak bisa terbaca berhadapan/berciuman.
- Deskripsi kedua sapi diulang kata demi kata seperti storyboard, supaya
  konsisten dengan adegan 1, 3, 5, dan 6.

## File yang diganti

- Lama: `workspace/animasi-sapi/media-generation-sapi-adegan-2-bestie-0-f2f84722-defe-4c6e-a209-7e572fd1a7d2.webp`
- Baru: simpan hasil regenerate dengan nama yang sama polanya
  (`media-generation-sapi-adegan-2-bestie-baru-...webp`) di folder yang sama,
  lalu pakai file baru itu di CapCut. Jangan hapus file lama sebelum file baru
  dicek.

## Cek sebelum dipakai di CapCut

- [ ] Kedua sapi menghadap arah yang sama, kepala menunduk ke rumput
- [ ] Tidak ada hati pink, tidak ada lidah bersentuhan
- [ ] Sapi utama: putih bercak hitam, hidung pink, pita merah
- [ ] Sapi bestie: cokelat muda bercak putih, pita biru
- [ ] Vertikal 9:16

## Catatan kecil untuk panduan CapCut

Kalau gambar baru dipakai, satu baris di `workspace/animasi-sapi/panduan-edit-capcut-sapi.md`
(tabel adegan 2) sebaiknya dihapus frasa "hati pink di atasnya" — gambar barunya
sudah tidak pakai hati. Durasi adegan 2 (0:03–0:11) dan narasinya tidak berubah.
Adegan 1, 3, 4, 5, 6 tidak perlu dibuat ulang.
