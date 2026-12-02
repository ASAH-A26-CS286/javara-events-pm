# B. Cakupan Proyek dan Hasil Kerja

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. Kondisi aktual dilacak di WBS Notion.

## Alur penggunaan utama

1. Admin (tim Javara) **login**, lalu membuat event dengan mengisi judul, tema, jadwal, lokasi, kolaborator, target peserta, dan status.
2. Admin menyimpan event, lalu menekan tombol **"Generate Caption dan Gambar"**. Sistem menghasilkan draft caption dan gambar promosi Instagram (4:5 dan 9:16) dari data event.
3. Admin meninjau, menyunting, atau membuat ulang draft, lalu menyalin caption dan mengunduh gambar untuk diposting secara manual.
4. Peserta membuka halaman event. Peserta dapat bertanya lewat asisten chat **"Tanya Javara"**, lalu mendaftar melalui formulir (nama dan kontak), dengan pilihan menautkan Telegram.
5. *(Tambahan)* Sehari sebelum acara, peserta yang tertaut menerima pengingat.
6. Saat event berlangsung, admin mencatat kehadiran aktual secara manual.
7. *(Tambahan)* Sehari setelah acara, bot meminta kesan peserta yang hadir, dan kesan itu diklasifikasi positif/negatif.
8. Data event, pendaftaran, dan kehadiran diolah. Admin melihat dashboard perbandingan target, pendaftar, kehadiran, serta tren performa antarkegiatan.

---

## Tabel fitur dan hasil kerja

Empat kolom pertama mengikuti template; kolom **ID WBS** dan **Pendukung** di ujung kanan adalah tambahan tim untuk pelacakan ke WBS v3.2.

### Fitur aplikasi (wajib)

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | Penanggung jawab | ID WBS | Pendukung |
|---|---|---|---|---|---|
| Login admin | Wajib | Halaman admin hanya dapat dibuka setelah login. Endpoint admin menolak permintaan tanpa token dengan pesan yang jelas. | Bardana / FS | 3.3.1, 4.3.1 | Farrel / FS |
| Pengelolaan event | Wajib | Admin dapat membuat dan memperbarui event berisi judul, tema, jadwal, lokasi (pilihan terstruktur: Javara Store Kemang atau lokasi mitra), kolaborator, target peserta, dan status. Perubahan tersimpan dan langsung tampil. Input kosong atau tidak valid ditolak disertai pesan. | Farrel / FS | 3.3.2, 4.2.1 | Bardana / FS |
| Halaman informasi dan pendaftaran event | Wajib | Peserta dapat melihat daftar dan detail event, lalu mendaftar melalui formulir berisi minimal nama dan kontak. Data tersimpan otomatis, pendaftaran ganda dicegah, dan halaman sukses ditampilkan. | Bardana / FS | 3.2.1–3.2.3, 4.2.2 | Farrel / FS |
| Daftar pendaftar untuk admin | Wajib | Admin dapat melihat daftar pendaftar per event dengan jumlah yang sesuai data tersimpan. | Farrel / FS | 3.3.3, 4.2.2 | Bardana / FS |
| Pencatatan kehadiran aktual | Wajib | Admin dapat menandai peserta yang hadir secara manual. Jumlah kehadiran tercatat per event dan tidak melebihi jumlah pendaftar. | Bardana / FS | 3.3.3, 4.2.3 | Farrel / FS |
| Data synthetic dan data wrangling | Wajib | Dataset synthetic ≥300 event beserta pendaftaran, kehadiran, dan teks feedback dibuat sesuai kontrak data dan diberi label "synthetic". Tersedia kamus data, hasil *assessing*, serta *cleaning* dengan log penanganan (duplikat, nilai kosong, hadir > pendaftar, normalisasi lokasi). | Krisna / DS | 1.1.4, 5.1, 5.2 | Bardana / FS, Aminadab / AE |
| Analisis data dan definisi metrik | Wajib | Peran data dan pertanyaan bisnis tertulis. Metrik didefinisikan: *fill rate* = pendaftar ÷ target; *attendance rate* = hadir ÷ pendaftar; *achievement rate* = hadir ÷ target; *no-show rate* = 1 − *attendance rate*; *positive feedback rate* = feedback positif ÷ total feedback. Analisis menjawab pertanyaan bisnis, termasuk perbandingan Javara Store Kemang dan lokasi mitra, disertai temuan, rekomendasi, dan pernyataan batasan data synthetic. | Zaky / DS | 5.3 | Krisna / DS |
| Dashboard performa event | Wajib | Dashboard di dalam web app menampilkan perbandingan target, pendaftar, dan kehadiran aktual per event, tren performa, filter (lokasi, periode, tema), *tooltip* definisi metrik, dan label "Data synthetic". Angka sama dengan hitungan manual. | Zaky / DS | 5.4, 3.5.1, 4.6.1 | Farrel / FS, Bardana / FS, Krisna / DS |
| Dataset intent berlabel | Wajib | Dataset synthetic ≥100 contoh per intent (5 intent) dengan variasi bahasa santai/formal dan salah ketik, diberi label "synthetic" beserta cara pembuatannya. Pembagian train/test mencegah kebocoran (kalimat hampir sama tidak ada di train dan test sekaligus). Kamus data tersedia. Diserahkan ke AE ≤28 Nov. | Krisna / DS | 5.5.1 | Aminadab / AE |
| Model AI utama: klasifikasi intent | Wajib | Model dilatih dari dataset intent setelah preprocessing teks yang terdokumentasi (lowercase, normalisasi slang, TF-IDF). Keseimbangan kelas diperiksa. Baseline dan minimal 2 model (TF-IDF + Logistic Regression vs TF-IDF + Linear SVM) dibandingkan dengan F1-macro pada data uji yang disisihkan. Hasil *hyperparameter tuning* dan augmentasi (sebelum vs sesudah), *confusion matrix*, ambang confidence, tabel perbandingan, dan alasan pemilihan ditulis di README. | Aminadab / AE | 6.2, 6.3 | Naufal / AE |
| REST API model (FastAPI `/predict-intent` dan `/chat`) | Wajib | `/predict-intent` dan `/chat` pada service `javara-events-ai` online dan dipanggil back-end dengan API key internal. Input tidak valid ditolak dengan pesan yang jelas. Dokumentasi tersedia di `/docs`. | Aminadab / AE | 6.1.1, 6.4.1, 6.4.2 | Bardana / FS |
| Asisten chat "Tanya Javara" (widget web dan Telegram) | Wajib | Widget di halaman event dan bot Telegram mengirim pesan ke `/chat` lewat back-end. Pesan diarahkan sesuai intent: info event dari data aplikasi, cara daftar dengan jawaban template, info Javara (template + arahan hubungi admin bila RAG tidak dipakai), hubungi admin (diteruskan ke grup admin dari Telegram, atau arahan ke bot Telegram dari web), dan pertanyaan di luar konteks ditolak dengan sopan. Pesan dengan confidence rendah dibalas dengan pertanyaan klarifikasi. Endpoint chat publik dibatasi *rate limit*. Log tersimpan beserta kanalnya. | Aminadab / AE | 3.2.5, 3.2.6, 4.7.1–4.7.4, 4.7.6, 4.7.7, 4.8.1, 10.1.3 | Bardana / FS, Farrel / FS |
| Tombol "Generate Caption dan Gambar" | Wajib | Pada event yang sudah tersimpan, tombol menghasilkan caption dan gambar melalui API Generative AI. Caption: Gemini → Claude → caption template. Gambar: background dari model gambar Gemini → model gambar Gemini cadangan → background default, lalu teks event (judul, tanggal, lokasi, kolaborator) ditempel dengan Pillow. Gambar memakai layout dan rasio yang ditetapkan (4:5 dan 9:16). Event yang belum disimpan tidak dapat di-generate. Model yang terpakai dicatat. Hasil diberi label "Draft AI — wajib ditinjau". | Naufal / AE | 7.1–7.3, 4.4.2, 4.4.4, 3.4.1 | Aminadab / AE, Bardana / FS, Farrel / FS |
| Tinjau, sunting, buat ulang, salin, unduh | Wajib | Admin dapat menyunting caption, menghasilkan ulang materi (versi lama tetap tersimpan sebagai riwayat), menyalin caption, dan mengunduh gambar PNG melalui *signed URL*. Riwayat draft (caption, input event, model yang terpakai, waktu) tersimpan di database. Jika upload gambar gagal, caption tetap tersimpan dan gambar dapat diulang. | Farrel / FS | 3.4.2, 4.4.3, 4.5 | Bardana / FS, Naufal / AE |
| Evaluasi kualitas draft promosi | Wajib | Caption dan gambar dari 10 event uji dinilai 2 penilai dengan rubrik 4 kriteria: ketepatan informasi, kelengkapan informasi, keterbacaan teks pada gambar, serta kesesuaian layout dan rasio. Skala 1–5 dengan ambang lulus yang ditetapkan di rubrik. | Naufal / AE | 7.4 | Aminadab / AE |
| Integrasi aplikasi | Wajib | Kontrak data dan kontrak API disepakati sebelum pengembangan (≤21 dan ≤23 Nov). Front-end, back-end, AI service, dan Telegram saling terhubung sesuai kontrak. Alur *end-to-end* pertama (buat event → generate draft → daftar → catat kehadiran → dashboard) berjalan di versi online pada 10 Des, dan asisten chat menjawab di widget web dan Telegram. | Bardana / FS | 1.1.3, 1.1.4, 10.1.1–10.1.4 | Farrel / FS, Aminadab / AE, semua anggota |
| Pengujian | Wajib | Uji fungsional *black-box* (endpoint lewat Swagger dan UI) dimulai bertahap sejak 27 Nov untuk setiap fitur yang selesai, termasuk input salah atau tidak lengkap. Model diuji pada data uji yang disisihkan. Uji *end-to-end*, HP/browser, skenario API gagal, dan kemudahan penggunaan (2–3 orang di luar tim) dilakukan 11–15 Des. Hasil tercatat di tab Test Cases, bug di GitHub Issues, dan semua issue prioritas tinggi tertutup sebelum code freeze 17 Des. | Aminadab / AE (koordinator) | 11 | Krisna / DS, Zaky / DS, semua anggota |
| Aplikasi online dan dapat dipakai di HP | Wajib | Front-end, back-end, AI service, database, dan storage ter-deploy. Aplikasi dapat dibuka dan digunakan melalui browser di HP maupun desktop tanpa instalasi. | Naufal / AE | 10.2, 6.4.3 | Bardana / FS, Farrel / FS, Zaky / DS |
| Halaman bantuan dan petunjuk | Wajib | Halaman `/bantuan` berisi FAQ peserta dan panduan cepat admin 5 langkah. Tersedia petunjuk kontekstual: *empty state* berisi langkah berikutnya, *helper text* pada form, dan *tooltip* definisi metrik. | Farrel / FS | 3.6 | Zaky / DS |

### Dokumentasi (wajib)

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | Penanggung jawab | ID WBS | Pendukung |
|---|---|---|---|---|---|
| Dokumentasi arsitektur sistem | Wajib | Diagram komponen (FE, BE, AI service, SLM service, database, storage, Telegram, scheduler) beserta alur data antarkomponen. | Bardana / FS | 12.1.1 | Naufal / AE |
| Skema database | Wajib | Diagram dan penjelasan tabel `events`, `registrations`, `attendances`, `feedbacks`, `promo_drafts`, `admins`, `telegram_links`, `chat_logs` beserta relasinya. | Bardana / FS | 4.1.2, 12.1.1 | – |
| Struktur, sumber, dan asumsi data | Wajib | README data memuat sumber data (synthetic dan info publik Javara), asumsi pembuatan data, kamus data, dataset intent dan feedback, knowledge base, serta cara memakai dataset dan file output (daftar file, lokasi, format, kolom penting, pemakai, contoh memuat data). | Krisna / DS | 5.1, 5.5, 12.1.4 | Zaky / DS |
| Definisi metrik dan tahapan preprocessing | Wajib | Definisi 5 metrik event tertulis. Tahapan preprocessing data (cleaning) dan preprocessing teks untuk model (lowercase, normalisasi slang, TF-IDF) terdokumentasi. | Zaky / DS | 5.3.1, 5.2, 6.2.2 | Krisna / DS, Aminadab / AE |
| Proses dan hasil analisis data | Wajib | Notebook dan README menjelaskan pertanyaan bisnis, proses analisis, temuan, rekomendasi, dan batasan data synthetic. | Zaky / DS | 5.3.2, 5.3.3 | – |
| Konfigurasi prompt/model AI dan dokumentasi API generator konten | Wajib | README AI memuat provider dan model, prompt template dan *few-shot*, aturan routing dan fallback, serta pipeline Pillow. `/docs` memuat skema, contoh request/response, dan kode error untuk semua endpoint AI. | Naufal / AE | 7.3.3, 12.1.5 | Aminadab / AE |
| Hasil evaluasi kualitas draft promosi | Wajib | Tabel skor 10 event × 4 kriteria × 2 penilai, rata-rata per kriteria, status terhadap ambang, dan catatan perbaikan. | Aminadab / AE | 7.4.2 | Naufal / AE |
| README tiap repository | Wajib | README `javara-events-web`, `-api`, `-data`, dan `-ai` memuat instalasi, penggunaan, dan informasi penting lain tanpa credential. | Naufal / AE (koordinator) | 12.1.2–12.1.5 | Farrel, Bardana, Krisna, Aminadab |
| Panduan pendaftaran bagi peserta | Wajib | Langkah melihat event, bertanya lewat "Tanya Javara", mendaftar, menautkan Telegram, memberi feedback, dan berhenti (`/stop`), dilengkapi tangkapan layar. | Zaky / DS | 12.2.1 | – |
| Panduan pengoperasian bagi admin | Wajib | Langkah login, membuat event, generate draft, melihat pendaftar, mencatat kehadiran, dan membaca dashboard. | Krisna / DS | 12.2.2 | – |
| Keterbatasan solusi | Wajib | Memuat pernyataan bahwa seluruh data event, pendaftaran, kehadiran, feedback, dan dataset model adalah synthetic; ketergantungan pada kuota API; knowledge base terbatas pada info publik; dan model bahasa yang di-host sendiri lambat di CPU. | Semua anggota | 12.2.3 | – |
| Rekomendasi pengembangan lebih lanjut | Wajib | Langkah menuju produksi: validasi dengan data nyata Javara, persetujuan mitra, pengamanan data, dan pengujian lanjutan. | Semua anggota | 12.2.3 | – |

> Catatan: README tiap repo dikoordinasi Naufal sebagai PJ Manajemen Proyek, sementara penulisan tiap README tetap oleh PJ di WBS 12.1.2–12.1.5.

### Fitur tambahan

| Fitur / hasil kerja | Wajib / tambahan | Indikator keberhasilan | Penanggung jawab | ID WBS | Pendukung |
|---|---|---|---|---|---|
| Jawaban info Javara dengan RAG + model bahasa open-source *self-host* | Tambahan | Pertanyaan `info_javara` dijawab dari knowledge base (info publik Javara + FAQ event dummy, dengan sumber per dokumen) melalui ChromaDB dan SLM di service `javara-events-slm`. Jawaban hanya dari konteks, menyatakan "tidak tahu" bila tidak ada, dan ditutup dengan ajakan ke event terdekat di Javara Store Kemang. Fallback: SLM → Gemini → template. Diuji dengan 15 pertanyaan (SLM vs Gemini: ketepatan, halusinasi, latensi) dan 10 pertanyaan di luar konteks. | Naufal / AE | 5.5.3, 8, 10.2.6 | Aminadab / AE, Zaky / DS |
| Feedback peserta H+1 dan model sentimen | Tambahan | Sehari setelah event, peserta yang hadir dan tertaut menerima satu permintaan feedback. Balasannya disimpan (tidak diteruskan ke chatbot) dan diklasifikasi positif/negatif oleh model sentimen (2 model dibandingkan dengan F1 pada data uji tersisih). Dashboard menampilkan *positive feedback rate* per event dan feedback negatif terbaru. | Krisna / DS | 3.2.4, 3.5.2, 4.4.1, 4.6.2, 4.7.8, 4.7.9, 5.5.2, 9, 10.1.5 | Bardana / FS, Farrel / FS, Aminadab / AE |
| Pengingat H-1 via Telegram | Tambahan | Peserta yang mencentang persetujuan dapat menautkan akun Telegram melalui *deep link* dari halaman sukses. Sehari sebelum event, peserta yang tertaut menerima satu pengingat (tidak terkirim dobel). Perintah `/stop` menghentikan pengingat. Kegagalan kirim tercatat di log. | Bardana / FS | 3.2.4, 4.7.5, 10.2.5 | Farrel / FS, Naufal / AE |
| Dokumentasi API back-end (Swagger) | Tambahan | Spesifikasi OpenAPI 3 tersedia di `/api/v1/docs`; endpoint admin ditandai membutuhkan token. | Bardana / FS | 4.2.4 | – |

> **Aturan potong scope:** fitur tambahan tidak boleh menunda alur utama. Jika alur *end-to-end* pertama belum berjalan pada **10 Desember**:
> - RAG + SLM dibekukan. Asisten chat tetap berjalan dengan routing intent, dan `info_javara` dijawab dengan template + arahan hubungi admin.
> - Feedback H+1 dan model sentimen ditunda. Panel feedback tidak ditampilkan, agar tidak ada tampilan fitur yang belum berfungsi.

---

## Yang tidak dikerjakan

- Penjualan tiket dan pembayaran.
- Integrasi CRM.
- Integrasi langsung dengan sistem operasional Javara.
- Publikasi otomatis ke Instagram atau media sosial lain. Semua draft AI ditinjau, disunting, dan disetujui tim Javara sebelum dipublikasikan secara manual.
- Pengiriman pesan promosi massal (*broadcast*) melalui Telegram. Bot hanya mengirim pengingat H-1 dan satu permintaan feedback H+1 kepada peserta yang menyetujui, serta membalas pertanyaan.
- Pendaftaran atau transaksi melalui asisten chat. Pendaftaran tetap melalui formulir website.
- Prediksi jumlah kehadiran peserta, karena jumlah peserta bukan masalah bagi Javara.
- Penggunaan data pribadi asli peserta atau pelanggan Javara.
- Tampilan atau tombol untuk fitur yang belum dikembangkan.

---

## Hasil akhir yang dikumpulkan

1. **Prototype web (MVP) Event Management & AI-Powered Promotional Content**, yang mencakup:
   - Halaman informasi dan pendaftaran event untuk peserta, beserta halaman bantuan;
   - Login admin, pengelolaan event, dan daftar pendaftar;
   - Pencatatan kehadiran aktual secara manual;
   - Dashboard analisis performa kegiatan;
   - Generator caption dan gambar promosi berbasis Generative AI dengan fitur tinjau, sunting, buat ulang, salin, dan unduh;
   - Asisten chat "Tanya Javara" di website dan Telegram dengan model klasifikasi intent buatan tim;
   - *(Tambahan)* Jawaban info Javara dengan RAG + model bahasa *self-host*, pengingat H-1, serta feedback peserta dengan model sentimen.
2. **Dokumentasi teknis dan panduan penggunaan**, yang mencakup:
   - Arsitektur sistem dan skema database;
   - Struktur, sumber, dan asumsi data;
   - Definisi metrik event dan tahapan preprocessing;
   - Proses dan hasil analisis data;
   - Perbandingan model AI (klasifikasi intent dan sentimen) dan alasan pemilihan;
   - Konfigurasi prompt atau model AI dan dokumentasi API generator konten;
   - Hasil evaluasi kualitas draft promosi;
   - Panduan pendaftaran untuk peserta dan panduan pengoperasian untuk admin;
   - Keterbatasan solusi dan rekomendasi pengembangan.
3. **Empat repository GitHub privat** (`javara-events-web`, `javara-events-api`, `javara-events-data`, `javara-events-ai`) dengan README lengkap.
4. **Catatan hasil pengujian**: spreadsheet Test Cases (uji fungsional, evaluasi draft promosi, perbandingan metrik model, uji chatbot) dan GitHub Issues beserta status perbaikannya.
5. **Project Brief** dan **video presentasi** (maksimal 10 menit).

---

## Perubahan dari use case

Tim menambahkan:

1. **Asisten chat "Tanya Javara"** (website dan Telegram) dengan model klasifikasi intent yang dibangun sendiri dari data tim DS, untuk memenuhi Main Quest Gen AI. Asisten ini membantu calon peserta mendapat informasi event dan Javara, sehingga mendukung tujuan meningkatkan *traffic* ke Javara Store Kemang.
2. **Login admin** untuk melindungi data pendaftar.
3. **Fitur tambahan:** RAG + model bahasa *self-host* untuk info Javara, pengingat H-1, serta feedback peserta H+1 dengan model sentimen sebagai bahan pembelajaran event berikutnya. Fitur-fitur ini mengikuti aturan potong scope.

Tidak ada fitur use case yang dihapus.
