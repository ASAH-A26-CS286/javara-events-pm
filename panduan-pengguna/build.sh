#!/usr/bin/env bash
# Membuat PDF Panduan Pengguna dengan tema Javara.
# Butuh: pandoc dan weasyprint (brew install pandoc weasyprint).
# Pakai: ./build.sh   → menghasilkan "[Asah 2026] Panduan Pengguna - A26-CS286.pdf" di folder ini.
set -euo pipefail
cd "$(dirname "$0")"

SUMBER="panduan-pengguna-javara-events.md"
HASIL="[Asah 2026] Panduan Pengguna - A26-CS286.pdf"
HTML=".panduan-build.html"
trap 'rm -f "$HTML"' EXIT

pandoc "$SUMBER" \
  --from markdown-implicit_figures \
  --to html5 --standalone \
  --metadata pagetitle="Panduan Pengguna Javara Events" \
  --metadata lang=id \
  --css assets/style.css \
  --lua-filter assets/javara.lua \
  --output "$HTML"

# Gambar yang belum ada dilaporkan di sini, PDF tetap dibuat.
# Gambar di dalam komentar HTML (<!-- -->) diabaikan.
for img in $(perl -0pe 's/<!--.*?-->//gs' "$SUMBER" | grep -oE 'img/[a-z]+/[0-9a-z-]+\.png' | sort -u); do
  [ -f "$img" ] || echo "Peringatan: gambar belum ada: $img" >&2
done

# --dpi 150 + --optimize-images: screenshot besar diperkecil (PDF ±3,5 MB, bukan ±34 MB).
weasyprint --dpi 150 --optimize-images --base-url . "$HTML" "$HASIL" 2> >(grep -v -E 'WARNING: (Ignored|Expected)' >&2)
echo "Selesai: $HASIL"
