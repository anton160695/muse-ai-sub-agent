#!/usr/bin/env bash
# buat-tugas.sh — buat file tugas baru dari template
# Cara pakai:
#   ./scripts/buat-tugas.sh nama-tugas
# Contoh:
#   ./scripts/buat-tugas.sh cek-kantor-ai
# Hasil:
#   tasks/cek-kantor-ai.md (status: baru)
#
# Catatan: skrip ini hanya membuat file tugas kosong dari template.
# Isi perintah, konteks, dan hasil yang diharapkan tetap harus
# ditulis oleh Muse (agent utama) sebelum tugas diberikan ke sub-agent.

set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Cara pakai: $0 <nama-tugas>"
  echo "Contoh: $0 cek-kantor-ai"
  exit 1
fi

NAMA="$1"
DIR="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATE="$DIR/tasks/_template.md"
TARGET="$DIR/tasks/$NAMA.md"

if [ ! -f "$TEMPLATE" ]; then
  echo "Template tidak ditemukan: $TEMPLATE"
  exit 1
fi

if [ -f "$TARGET" ]; then
  echo "File tugas sudah ada: $TARGET"
  exit 1
fi

TANGGAL="$(date +%Y-%m-%d)"

cp "$TEMPLATE" "$TARGET"
sed -i "s/# Tugas: \[Judul tugas\]/# Tugas: $NAMA/" "$TARGET"
sed -i "s/- \*\*Tanggal dibuat:\*\* YYYY-MM-DD/- **Tanggal dibuat:** $TANGGAL/" "$TARGET"

echo "File tugas dibuat: $TARGET"
echo "Isi perintah, konteks, dan hasil yang diharapkan sebelum memberikan tugas ini ke sub-agent."
