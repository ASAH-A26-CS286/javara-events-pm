# 3. Status Akhir dan Perubahan Proyek

## A. Fitur aplikasi (wajib)

| Fitur / hasil kerja | Target awal / indikator selesai | Status dan bukti | Perubahan / kendala |
|---|---|---|---|
| Login admin | Halaman admin hanya bisa dibuka setelah login; endpoint admin menolak permintaan tanpa token dengan pesan jelas. | [Status]. Bukti: [tautan] | [Perubahan, alasan, konfirmasi UMKM / Tidak ada] |
| Pengelolaan event | Admin membuat & memperbarui event (judul, tema, jadwal, lokasi terstruktur, kolaborator, target, status); perubahan tersimpan & tampil; input tidak valid ditolak dengan pesan. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Halaman informasi & pendaftaran event | Peserta melihat daftar & detail event, mendaftar (nama + kontak); data tersimpan, pendaftaran ganda dicegah, halaman sukses tampil. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Daftar pendaftar untuk admin | Admin melihat pendaftar per event; jumlah sesuai data tersimpan. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Pencatatan kehadiran aktual | Admin menandai kehadiran manual; jumlah hadir tercatat per event dan tidak melebihi pendaftar. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Data sintetis & data wrangling | Dataset sintetis ≥300 event (+ pendaftaran, kehadiran, feedback) berlabel "synthetic"; kamus data, hasil assessing, cleaning + log penanganan. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Analisis data & definisi metrik | Pertanyaan bisnis tertulis; 5 metrik (fill, attendance, achievement, no-show, positive feedback rate) terdefinisi; analisis + perbandingan Javara Store Kemang vs lokasi mitra, temuan, rekomendasi, batasan. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Dashboard performa event | Dashboard di web app: target vs pendaftar vs hadir, tren, filter (lokasi, periode, tema), tooltip metrik, label "Data synthetic"; angka sama dengan hitungan manual. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Dataset intent berlabel | ≥100 contoh per intent (5 intent), variasi bahasa, label "synthetic"; split train/test tanpa kebocoran; kamus data. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Model AI utama: klasifikasi intent | Preprocessing terdokumentasi; cek keseimbangan kelas; baseline + ≥2 model (TF-IDF+LogReg vs TF-IDF+Linear SVM) dibandingkan F1-macro di data uji; tuning/augmentasi, confusion matrix, ambang confidence di README. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| REST API model (FastAPI `/predict-intent`, `/chat`) | Online, dipanggil back-end dengan API key internal; input tidak valid ditolak; dokumentasi di `/docs`. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Asisten chat "Tanya Javara" (web & Telegram) | Pesan dirutekan sesuai intent; di luar konteks ditolak sopan; confidence rendah → klarifikasi; rate limit; log tersimpan dengan kanal. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Tombol "Generate Caption dan Gambar" | Hanya untuk event tersimpan; caption (Gemini → Claude → template) & gambar 4:5 dan 9:16 (model gambar → cadangan → default + Pillow); model tercatat; label "Draft AI — wajib ditinjau". | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Tinjau, sunting, buat ulang, salin, unduh | Sunting caption, generate ulang (riwayat tersimpan), salin caption, unduh PNG via signed URL; jika upload gambar gagal, caption tetap tersimpan. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Evaluasi kualitas draft promosi | 10 event uji × 4 kriteria × 2 penilai, skala 1–5, ambang lulus sesuai rubrik. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Integrasi aplikasi | Kontrak data & API disepakati; FE, BE, AI service, Telegram terhubung; alur end-to-end berjalan online. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Pengujian | Uji fungsional black-box, uji model, end-to-end, HP/browser, API gagal, kemudahan penggunaan; hasil di tab Test Cases; issue prioritas tinggi tertutup sebelum code freeze. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Aplikasi online & dapat dipakai di HP | FE, BE, AI service, database, storage ter-deploy; bisa dipakai di browser HP & desktop tanpa instalasi. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Halaman bantuan & petunjuk | `/bantuan` berisi FAQ peserta & panduan cepat admin; empty state, helper text, tooltip metrik. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |

## B. Dokumentasi (wajib)

| Fitur / hasil kerja | Target awal / indikator selesai | Status dan bukti | Perubahan / kendala |
|---|---|---|---|
| Arsitektur sistem & skema database | Diagram komponen + alur data; diagram & penjelasan tabel beserta relasi. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Struktur, sumber, asumsi data; metrik & preprocessing | README data (sumber, asumsi, kamus data, cara pakai); definisi 5 metrik; preprocessing data & teks terdokumentasi. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Proses & hasil analisis data | Notebook/README: pertanyaan bisnis, proses, temuan, rekomendasi, batasan data sintetis. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Konfigurasi prompt/model AI & dokumentasi API | README AI: provider, model, prompt & few-shot, routing & fallback, pipeline Pillow; `/docs` lengkap. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| README tiap repository | README `javara-events-web`, `-api`, `-data`, `-ai`: instalasi, penggunaan, tanpa credential. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Panduan peserta & panduan admin | Langkah penggunaan dengan tangkapan layar (peserta) dan langkah operasional (admin). | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Keterbatasan & rekomendasi pengembangan | Pernyataan data sintetis, ketergantungan kuota API, batas knowledge base, dll.; langkah menuju produksi. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |

## C. Fitur tambahan

| Fitur / hasil kerja | Target awal / indikator selesai | Status dan bukti | Perubahan / kendala |
|---|---|---|---|
| Info Javara dengan RAG + SLM self-host | Jawaban dari knowledge base via ChromaDB + SLM; "tidak tahu" bila tak ada konteks; fallback SLM → Gemini → template; uji 15 pertanyaan + 10 di luar konteks. | [Status]. Bukti: [tautan] | [Isi; sebutkan bila dibekukan sesuai aturan potong scope] |
| Feedback peserta H+1 & model sentimen | Satu permintaan feedback H+1; diklasifikasi positif/negatif (2 model dibandingkan F1); tampil di dashboard. | [Status]. Bukti: [tautan] | [Isi / ditunda sesuai aturan potong scope] |
| Pengingat H-1 via Telegram | Tautan Telegram via deep link; satu pengingat H-1 tanpa dobel; `/stop` berfungsi; kegagalan tercatat. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
| Dokumentasi API back-end (Swagger) | OpenAPI 3 di `/api/v1/docs`; endpoint admin ditandai butuh token. | [Status]. Bukti: [tautan] | [Isi / Tidak ada] |
