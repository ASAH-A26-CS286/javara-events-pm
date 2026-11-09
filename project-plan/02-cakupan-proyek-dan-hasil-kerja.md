# B. Cakupan Proyek dan Hasil Kerja — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Alur utama ditambah langkah **login, estimasi kehadiran, dan pengingat Telegram (tambahan)**.
> - Mengikuti aturan WBS v2.2: **satu PJ per baris**, ditambah kolom **Pendukung** dan **ID WBS** agar setiap fitur bisa dilacak ke paket kerja.
> - Baris **cleaning** (Krisna) dan **analisis/metrik** (Zaky) dipisah sesuai WBS 5.2 dan 5.3.
> - PJ "Tinjau, sunting, buat ulang, salin, unduh" diubah ke **Farrel** (UI 3.4.2), dengan pendukung Bardana (signed URL, 4.5) dan Naufal.
> - Ditambah baris wajib yang hilang: **login admin, aplikasi online & akses HP, halaman bantuan**. Ketiganya mendukung Main Quest Full-stack.
> - Baris dokumentasi dan baris "Tambahan" yang kosong diisi lengkap.

---

## Alur penggunaan utama

Admin (tim Javara) **login** → membuat event dan mengisi judul, tema, jadwal, lokasi, kolaborator, target peserta, serta status, sambil melihat **estimasi tingkat kehadiran** → menyimpan event → menekan tombol **"Generate Caption dan Gambar"** → sistem menghasilkan draft caption dan gambar promosi Instagram (4:5 dan 9:16) dari data event → admin meninjau, menyunting, atau membuat ulang draft, lalu menyalin caption dan mengunduh gambar untuk diposting secara manual → peserta membuka halaman event dan mendaftar melalui formulir (nama dan kontak), dengan pilihan mengaktifkan pengingat Telegram → *(tambahan)* sehari sebelum acara, peserta yang tertaut menerima pengingat → saat event berlangsung, admin mencatat kehadiran aktual secara manual → data event, pendaftaran, dan kehadiran diolah → admin melihat dashboard perbandingan target, pendaftar, kehadiran, serta tren performa antarkegiatan.

---

## Tabel fitur dan hasil kerja

### Fitur aplikasi (wajib)

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | ID WBS | PJ | Pendukung |
|---|---|---|---|---|---|
| Login admin | Wajib | Halaman admin hanya dapat dibuka setelah login. Endpoint admin menolak permintaan tanpa token dengan pesan yang jelas. | 3.3.1, 4.3.1 | Bardana / FS | Farrel / FS |
| Pengelolaan event | Wajib | Admin dapat membuat dan memperbarui event berisi judul, tema, jadwal, lokasi (pilihan terstruktur: Javara Store Kemang atau lokasi mitra), kolaborator, target peserta, dan status. Perubahan tersimpan dan langsung tampil. Input kosong atau tidak valid ditolak disertai pesan. | 3.3.2, 4.2.1 | Farrel / FS | Bardana / FS |
| Halaman informasi dan pendaftaran event | Wajib | Peserta dapat melihat daftar dan detail event, lalu mendaftar melalui formulir berisi minimal nama dan kontak. Data tersimpan otomatis, pendaftaran ganda dicegah, dan halaman sukses ditampilkan. | 3.2.1, 3.2.2, 4.2.2 | Bardana / FS | Farrel / FS |
| Daftar pendaftar untuk admin | Wajib | Admin dapat melihat daftar pendaftar per event dengan jumlah yang sesuai data tersimpan. | 3.3.3, 4.2.2 | Farrel / FS | Bardana / FS |
| Pencatatan kehadiran aktual | Wajib | Admin dapat menandai peserta yang hadir secara manual. Jumlah kehadiran tercatat per event dan tidak melebihi jumlah pendaftar. | 3.3.3, 4.2.3 | Bardana / FS | Farrel / FS |
| Data synthetic dan data wrangling | Wajib | Dataset synthetic ≥300 event beserta pendaftaran dan kehadiran dibuat sesuai kontrak data dan diberi label "synthetic". Tersedia kamus data, hasil *assessing*, serta *cleaning* dengan log penanganan (duplikat, nilai kosong, hadir > pendaftar, normalisasi lokasi). Dataset fitur dan pembagian train/test disiapkan tanpa kebocoran data (kehadiran aktual tidak dipakai sebagai fitur). | 1.1.2, 5.1, 5.2 | Krisna / DS | Bardana / FS, Aminadab / AE |
| Analisis data dan definisi metrik | Wajib | Peran data dan pertanyaan bisnis tertulis. Metrik didefinisikan: *fill rate* = pendaftar ÷ target; *attendance rate* = hadir ÷ pendaftar; *achievement rate* = hadir ÷ target; *no-show rate* = 1 − *attendance rate*. Analisis menjawab pertanyaan bisnis, termasuk perbandingan Javara Store Kemang dan lokasi mitra, disertai temuan, rekomendasi, dan pernyataan batasan data synthetic. | 5.3 | Zaky / DS | Krisna / DS |
| Dashboard performa event | Wajib | Dashboard di dalam web app menampilkan perbandingan target, pendaftar, dan kehadiran aktual per event, tren performa, filter (lokasi, periode, tema), *tooltip* definisi metrik, dan label "Data synthetic". Angka sama dengan hitungan manual. | 5.4, 3.5.1, 4.6.1 | Zaky / DS | Farrel / FS, Bardana / FS, Krisna / DS |
| Model prediksi tingkat kehadiran (*attendance rate*) | Wajib | Model regresi dilatih dari dataset fitur tim DS setelah preprocessing yang terdokumentasi. Fitur hanya memakai data yang sudah diketahui saat event dibuat. Baseline (Linear Regression) dan minimal 2 model lain (mis. Random Forest, Gradient Boosting) dibandingkan dengan metrik yang sama (MAE, R²) pada data uji yang disisihkan. Hasil *hyperparameter tuning* (sebelum vs sesudah), tabel perbandingan, dan alasan pemilihan ditulis di README. | 6.2, 6.3 | Aminadab / AE | Naufal / AE |
| REST API model (FastAPI `/predict`) dan tampilan estimasi | Wajib | `/predict` pada service `javara-events-ai` online dan dipanggil back-end dengan API key internal. Saat membuat atau mengedit event, admin melihat estimasi tingkat kehadiran. Input tidak valid ditolak dengan pesan yang jelas. Dokumentasi tersedia di `/docs`. | 6.1.1, 6.4.1, 4.4.2, 3.3.2 | Aminadab / AE | Bardana / FS, Farrel / FS |
| Tombol "Generate Caption dan Gambar" | Wajib | Pada event yang sudah tersimpan, tombol menghasilkan caption dan gambar melalui API Generative AI. Caption: Gemini → Claude → caption template. Gambar: background dari model gambar Gemini → model gambar Gemini cadangan → background default, lalu teks event (judul, tanggal, lokasi, kolaborator) ditempel dengan Pillow. Gambar memakai layout dan rasio yang ditetapkan (4:5 dan 9:16). Event yang belum disimpan tidak dapat di-generate. Model yang terpakai dicatat. Hasil diberi label "Draft AI — wajib ditinjau". | 8.1–8.3, 4.4.1, 4.4.4, 3.4.1 | Naufal / AE | Aminadab / AE, Bardana / FS, Farrel / FS |
| Tinjau, sunting, buat ulang, salin, unduh | Wajib | Admin dapat menyunting caption, menghasilkan ulang materi (versi lama tetap tersimpan sebagai riwayat), menyalin caption, dan mengunduh gambar PNG melalui *signed URL*. Riwayat draft (caption, input event, model yang terpakai, waktu) tersimpan di database. Jika upload gambar gagal, caption tetap tersimpan dan gambar dapat diulang. | 3.4.2, 4.4.3, 4.5 | Farrel / FS | Bardana / FS, Naufal / AE |
| Evaluasi kualitas draft promosi | Wajib | Caption dan gambar dari 10 event uji dinilai 2 penilai dengan rubrik 4 kriteria: ketepatan informasi, kelengkapan informasi, keterbacaan teks pada gambar, serta kesesuaian layout dan rasio. Skala 1–5 dengan ambang lulus yang ditetapkan di rubrik. | 8.4 | Naufal / AE | Aminadab / AE |
| Aplikasi online dan dapat dipakai di HP | Wajib | Front-end, back-end, AI service, database, dan storage ter-deploy. Aplikasi dapat dibuka dan digunakan melalui browser di HP maupun desktop tanpa instalasi. | 9.2 | Naufal / AE | Bardana / FS, Farrel / FS, Zaky / DS |
| Halaman bantuan dan petunjuk | Wajib | Halaman `/bantuan` berisi FAQ peserta dan panduan cepat admin 5 langkah. Tersedia petunjuk kontekstual: *empty state* berisi langkah berikutnya, *helper text* pada form, dan *tooltip* definisi metrik. | 3.6 | Farrel / FS | Zaky / DS |

### Dokumentasi (wajib)

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | ID WBS | PJ | Pendukung |
|---|---|---|---|---|---|
| Dokumentasi arsitektur sistem | Wajib | Diagram komponen (FE, BE, AI service, database, storage, Telegram, scheduler) beserta alur data antarkomponen. | 11.1.1 | Bardana / FS | Naufal / AE |
| Skema database | Wajib | Diagram dan penjelasan tabel `events`, `registrations`, `attendances`, `promo_drafts`, `admins`, `telegram_links`, `chat_logs` beserta relasinya. | 4.1.2, 11.1.1 | Bardana / FS | – |
| Struktur, sumber, dan asumsi data | Wajib | README data memuat sumber data (synthetic dan info publik Javara), asumsi pembuatan data, kamus data, serta cara memakai dataset dan file output (daftar file, lokasi, format, kolom penting, pemakai, contoh memuat data). | 5.1, 11.1.4 | Krisna / DS | Zaky / DS |
| Definisi metrik dan tahapan preprocessing | Wajib | Definisi 4 metrik event tertulis. Tahapan preprocessing data (cleaning) dan preprocessing model (encoding, scaling) terdokumentasi. | 5.3.1, 5.2, 6.2.1 | Zaky / DS | Krisna / DS, Aminadab / AE |
| Proses dan hasil analisis data | Wajib | Notebook dan README menjelaskan pertanyaan bisnis, proses analisis, temuan, rekomendasi, dan batasan data synthetic. | 5.3.2, 5.3.3 | Zaky / DS | – |
| Konfigurasi prompt/model AI dan dokumentasi API generator konten | Wajib | README AI memuat provider dan model, prompt template dan *few-shot*, aturan routing dan fallback, serta pipeline Pillow. `/docs` memuat skema, contoh request/response, dan kode error untuk semua endpoint AI. | 8.3.3, 11.1.5 | Naufal / AE | Aminadab / AE |
| Hasil evaluasi kualitas draft promosi | Wajib | Tabel skor 10 event × 4 kriteria × 2 penilai, rata-rata per kriteria, status terhadap ambang, dan catatan perbaikan. | 8.4.2 | Aminadab / AE | Naufal / AE |
| README tiap repository | Wajib | README `javara-events-web`, `-api`, `-data`, dan `-ai` memuat instalasi, penggunaan, dan informasi penting lain tanpa credential. | 11.1.2–11.1.5 | Naufal / AE (koordinator) | Farrel, Bardana, Krisna, Aminadab |
| Panduan pendaftaran bagi peserta | Wajib | Langkah melihat event, mendaftar, mengaktifkan pengingat Telegram, dan berhenti (`/stop`), dilengkapi tangkapan layar. | 11.2.1 | Zaky / DS | – |
| Panduan pengoperasian bagi admin | Wajib | Langkah login, membuat event, generate draft, melihat pendaftar, mencatat kehadiran, dan membaca dashboard. | 11.2.2 | Krisna / DS | – |
| Keterbatasan solusi | Wajib | Memuat pernyataan bahwa seluruh data event, pendaftaran, dan kehadiran adalah synthetic; ketergantungan pada kuota API; dan knowledge base terbatas pada info publik. | 11.2.3 | Semua anggota | – |
| Rekomendasi pengembangan lebih lanjut | Wajib | Langkah menuju produksi: validasi dengan data nyata Javara, persetujuan mitra, pengamanan data, dan pengujian lanjutan. | 11.2.3 | Semua anggota | – |

> Catatan: README tiap repo dikoordinasi Naufal sebagai PJ Manajemen Proyek, sementara penulisan tiap README tetap oleh PJ di WBS 11.1.2–11.1.5.

### Fitur tambahan

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | ID WBS | PJ | Pendukung |
|---|---|---|---|---|---|
| Pengingat H-1 via Telegram | Tambahan | Peserta yang mencentang persetujuan dapat menautkan akun Telegram melalui *deep link* dari halaman sukses. Sehari sebelum event, peserta yang tertaut menerima satu pengingat (tidak terkirim dobel). Perintah `/stop` menghentikan pengingat. Kegagalan kirim tercatat di log. | 3.2.2, 3.2.3, 4.7.1–4.7.5, 4.7.7, 9.2.5 | Bardana / FS | Farrel / FS, Naufal / AE |
| Chatbot Javara di Telegram (intent routing + RAG) | Tambahan | Model klasifikasi 5 intent (2 model dibandingkan dengan F1-macro) mengarahkan pertanyaan: info event dari data aplikasi, cara daftar dengan jawaban template, info Javara dengan RAG, permintaan hubungi admin diteruskan ke grup admin, dan pertanyaan di luar konteks ditolak dengan sopan. Diuji dengan 15 pertanyaan RAG dan 10 pertanyaan di luar konteks. Tetap menjawab dengan template saat kuota LLM habis. | 7, 4.7.6, 9.1.4 | Aminadab / AE | Naufal / AE, Bardana / FS, Krisna / DS, Zaky / DS |
| Dokumentasi API back-end (Swagger) | Tambahan | Spesifikasi OpenAPI 3 tersedia di `/api/v1/docs`; endpoint admin ditandai membutuhkan token. | 4.2.4 | Bardana / FS | – |

> **Aturan potong scope:** chatbot tidak boleh menunda alur utama. Jika alur *end-to-end* pertama belum berjalan pada **10 Desember**, chatbot dibekukan pada versi intent + jawaban template, tanpa RAG.

---

## Yang tidak dikerjakan

- Penjualan tiket dan pembayaran.
- Integrasi CRM.
- Integrasi langsung dengan sistem operasional Javara.
- Publikasi otomatis ke Instagram atau media sosial lain. Semua draft AI ditinjau, disunting, dan disetujui tim Javara sebelum dipublikasikan secara manual.
- Pengiriman pesan promosi massal (*broadcast*) melalui Telegram. Bot hanya mengirim pengingat kepada peserta yang menyetujui dan membalas pertanyaan.
- Pendaftaran atau transaksi melalui chatbot. Pendaftaran tetap melalui website.
- Penggunaan data pribadi asli peserta atau pelanggan Javara.
- Tampilan atau tombol untuk fitur yang belum dikembangkan.

---

## Hasil akhir yang dikumpulkan

1. **Prototype web (MVP) Event Management & AI-Powered Promotional Content**, yang mencakup:
   - Halaman informasi dan pendaftaran event untuk peserta, beserta halaman bantuan;
   - Login admin, pengelolaan event, dan daftar pendaftar;
   - Pencatatan kehadiran aktual secara manual;
   - Estimasi tingkat kehadiran (*attendance rate*) saat membuat atau mengedit event;
   - Dashboard analisis performa kegiatan;
   - Generator caption dan gambar promosi berbasis Generative AI dengan fitur tinjau, sunting, buat ulang, salin, dan unduh;
   - *(Tambahan)* Pengingat H-1 dan chatbot Javara melalui Telegram.
2. **Dokumentasi teknis dan panduan penggunaan**, yang mencakup:
   - Arsitektur sistem dan skema database;
   - Struktur, sumber, dan asumsi data;
   - Definisi metrik event dan tahapan preprocessing;
   - Proses dan hasil analisis data;
   - Perbandingan model prediksi dan alasan pemilihan;
   - Konfigurasi prompt atau model AI dan dokumentasi API generator konten;
   - Hasil evaluasi kualitas draft promosi;
   - Panduan pendaftaran untuk peserta dan panduan pengoperasian untuk admin;
   - Keterbatasan solusi dan rekomendasi pengembangan.
3. **Empat repository GitHub privat** (`javara-events-web`, `javara-events-api`, `javara-events-data`, `javara-events-ai`) dengan README lengkap.
4. **Project Brief** dan **video presentasi** (maksimal 10 menit).

---

## Perubahan dari use case

Tim menambahkan:

1. **Model prediksi tingkat kehadiran** untuk memenuhi Main Quest Gen AI (model yang dibangun sendiri dari data tim DS) dan membantu admin memperkirakan jumlah peserta yang hadir.
2. **Login admin** untuk melindungi data pendaftar.
3. **Fitur tambahan Telegram** (pengingat H-1 dan chatbot) untuk mendukung kehadiran peserta dan mengurangi pertanyaan berulang ke admin. Fitur ini mengikuti aturan potong scope.

Tidak ada fitur use case yang dihapus.
