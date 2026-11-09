# Work Breakdown Structure (WBS)

**Proyek:** Prototype Event Management & AI-Powered Promotional Content Javara
**ID Tim:** A26-CS286
**Periode pengerjaan:** 20 November – 20 Desember 2026
**Versi:** v2.5 (5 November 2026)

## Struktur Tingkatan

| Tingkat | Arti | Contoh |
|---|---|---|
| 1 | Area kerja | `3` Front-End |
| 2 | Hasil kerja (deliverable) | `3.2` Halaman peserta |
| 3 | Paket kerja (1–5 hari, satu PJ, hasil jelas) | `3.2.2` Form pendaftaran |

> **Keputusan & asumsi:**
> - **Model AI utama (WBS 6 - Main Quest)** = regresi untuk memprediksi *attendance rate* per event (hadir ÷ pendaftar), dengan metrik MAE & R². Fitur hanya memakai data yang sudah diketahui saat event dibuat.
> - **Gambar promosi** = background dihasilkan API Generative AI dengan model routing (utama → cadangan → background default), lalu teks event ditempel dengan Pillow.
> - **Provider GenAI:** **Gemini** sebagai utama untuk teks, gambar, dan embedding; **Claude** sebagai cadangan khusus teks (caption & jawaban chatbot). Claude tidak membuat gambar, jadi cadangan gambar memakai model gambar Gemini lain lalu background default. Rincian di bagian *Konfigurasi Layanan GenAI*.
> - **Satu service AI:** `/predict`, `/generate-caption`, `/generate-image`, dan `/chat` berada di satu service FastAPI `javara-events-ai` (satu repo, satu deploy Cloud Run). Dokumentasi API otomatis tersedia di `/docs`.
> - **Chatbot (WBS 8)** berjalan di bot Telegram yang sama dengan reminder H-1. Back-end menjadi penghubung, sehingga token bot dan API key tetap di server.

**Keterangan waktu:** M1 = 20–26 Nov · M2 = 27 Nov–3 Des · M3 = 4–10 Des · M4 = 11–20 Des

---

## WBS

| ID | Uraian | PJ | Pendukung | Waktu |
|---|---|---|---|---|
| **1** | **Manajemen Proyek** | **Naufal** |  |  |
| 1.1 | Perencanaan & koordinasi |  |  |  |
| 1.1.1 | Setup Notion task board | Naufal |  | M1 |
| 1.1.2 | Setup GitHub organization, repo private, team, aturan branch | Naufal |  | M1 |
| 1.1.3 | Kontrak API (endpoint, format request/response, kode error) untuk BE ↔ AI service, termasuk `/predict`, `/generate-*`, `/chat`, dan endpoint data dashboard | Bardana | Naufal, Aminadab, Krisna | M1 (≤23 Nov) |
| 1.1.4 | Kontrak data: nama kolom, tipe, satuan, dan aturan nilai dataset synthetic yang dipakai bersama oleh BE (seed), DS (analisis), dan AE (model) | Krisna | Bardana, Aminadab | M1 (≤21 Nov) |
| **2** | **Desain UI/UX** | **Farrel** |  |  |
| 2.1 | Design system |  |  |  |
| 2.1.1 | Setup Figma | Farrel |  | M1 |
| 2.1.2 | Palet warna, tipografi | Farrel |  | M1 |
| 2.1.3 | Dokumen alasan desain: sumber palet (diturunkan dari identitas visual Javara), pasangan font judul & isi, kontras teks ≥4.5:1 (WCAG AA), breakpoint mobile/tablet/desktop | Farrel |  | M1 |
| 2.2 | Mockup, versi mobile & desktop |  |  |  |
| 2.2.1 | Mockup halaman peserta (daftar event, detail, form, halaman sukses + Telegram, bantuan) | Farrel |  | M1 |
| 2.2.2 | Mockup halaman admin (event, pendaftar, kehadiran, generator, dashboard, bantuan) | Farrel |  | M1 |
| **3** | **Front-End** | **Farrel** |  |  |
| 3.1 | Fondasi aplikasi |  |  |  |
| 3.1.1 | Setup Vite + React + React Router + Tailwind CSS + **shadcn/ui** + Axios | Farrel |  | M1 |
| 3.1.2 | Layout responsif (mobile-first), routing, status loading/sukses/gagal | Farrel |  | M1 |
| 3.2 | Halaman peserta |  |  |  |
| 3.2.1 | Daftar dan detail event | Farrel |  | M1 |
| 3.2.2 | Form pendaftaran + validasi + pesan | Farrel |  | M2 |
| 3.2.3 | Halaman sukses daftar  | Farrel |  | M3 |
| 3.2.4 | Update form pendaftaran: Centang opsional "Kirim pengingat via Telegram" | Farrel |  | M3 |
| 3.2.5 | Update halaman sukses daftar: tombol "Aktifkan pengingat Telegram" (deep link), tautan "Tanya lewat Telegram" | Farrel |  | M3 |
| 3.3 | Halaman admin |  |  |  |
| 3.3.1 | Halaman login admin | Farrel |  | M2 |
| 3.3.2 | Form buat/ubah event + tampilan estimasi kehadiran | Farrel |  | M2 |
| 3.3.3 | Daftar pendaftar dan tandai hadir | Farrel |  | M2 |
| 3.4 | UI generator promosi |  |  |  |
| 3.4.1 | Tombol generate + pratinjau gambar 4:5 dan 9:16 (dimuat dari signed URL) + label "Draft AI — wajib ditinjau" | Farrel |  | M3 |
| 3.4.2 | Sunting caption, generate ulang, salin, unduh | Farrel |  | M3 |
| 3.5 | UI dashboard |  |  |  |
| 3.5.1 | Grafik target vs pendaftar vs hadir, tren, filter (lokasi: Javara Store Kemang / lokasi mitra, periode, tema), label "Data synthetic" | Farrel | Zaky | M3 |
| 3.6 | Bantuan & petunjuk |  |  |  |
| 3.6.1 | Isi teks halaman bantuan: FAQ peserta + panduan cepat admin 5 langkah (mengikuti alur end-to-end) | Zaky |  | M3 (≤10 Des) |
| 3.6.2 | Halaman `/bantuan` + petunjuk kontekstual: empty state berisi langkah berikutnya, helper text form, tooltip definisi metrik dashboard | Farrel |  | M3 (≤12 Des) |
| **4** | **Back-End** | **Bardana** |  |  |
| 4.1 | Database |  |  |  |
| 4.1.1 | Setup Express, PostgreSQL, Prisma, Joi | Bardana |  | M1 |
| 4.1.2 | Skema tabel: `events`, `registrations`, `attendances`, `promo_drafts` (+ path gambar, model yang dipakai), `admins`, `telegram_links`, `chat_logs` | Bardana |  | M1 |
| 4.1.3 | Migrasi dan seed dari dataset synthetic v1 (5.1.1) | Bardana |  | M1 (24–26 Nov) |
| 4.2 | API inti (`/api/v1/...`) |  |  |  |
| 4.2.1 | CRUD event | Bardana |  | M1 |
| 4.2.2 | API pendaftaran + validasi Joi + cegah daftar ganda | Bardana |  | M2 |
| 4.2.3 | API kehadiran | Bardana |  | M2 |
| 4.2.4 | Dokumentasi API Express: spesifikasi OpenAPI 3 + `swagger-ui-express` di `/api/v1/docs` (endpoint admin ditandai butuh token) | Bardana |  | M2–M3 |
| 4.3 | Keamanan |  |  |  |
| 4.3.1 | Autentikasi admin | Bardana |  | M2 |
| 4.3.2 | Pengelolaan secret (`.env`, `.gitignore`), termasuk API key Gemini & Claude di AI service | Bardana |  | M1 |
| 4.3.3 | API key internal BE → AI service (AI service menolak panggilan tanpa key) | Bardana |  | M2 |
| 4.4 | Penghubung layanan AI (service `javara-events-ai`) |  |  |  |
| 4.4.1 | Endpoint penghubung ke `/predict` | Bardana |  | M3 |
| 4.4.2 | Endpoint penghubung ke `/generate-caption` dan `/generate-image` | Bardana |  | M2 |
| 4.4.3 | Simpan riwayat draft AI (caption, input event, model hasil routing, waktu) | Bardana |  | M3 |
| 4.4.4 | Penanganan error, timeout, kuota habis | Bardana |  | M3 |
| 4.5 | Penyimpanan gambar promosi |  |  |  |
| 4.5.1 | Setup bucket Cloud Storage privat + service account dengan akses minimum | Bardana |  | M2 |
| 4.5.2 | Upload PNG 4:5 dan 9:16 hasil `/generate-image` ke bucket dengan pola nama `drafts/{eventId}/{draftId}-{rasio}.png` | Bardana |  | M3 |
| 4.5.3 | Simpan path objek di `promo_drafts`; generate ulang membuat objek baru, versi lama tetap menjadi riwayat | Bardana |  | M3 |
| 4.5.4 | Endpoint pratinjau & unduh lewat signed URL berumur pendek (mis. 15 menit) | Bardana |  | M3 |
| 4.5.5 | Validasi tipe & ukuran file; jika upload gagal, caption tetap tersimpan, gambar berstatus "gagal" dan bisa diulang | Bardana |  | M3 |
| 4.6 | API data dashboard |  |  |  |
| 4.6.1 | Endpoint agregasi metrik (fill rate, attendance rate, achievement rate) dengan parameter filter lokasi, periode, tema | Bardana | Krisna | M3 |
| 4.7 | Integrasi Telegram (reminder H-1 + kanal chatbot) |  |  |  |
| 4.7.1 | Buat bot (BotFather), simpan token sebagai secret, daftarkan webhook dengan `secret_token` | Bardana |  | M2 |
| 4.7.2 | Endpoint `POST /api/v1/telegram/webhook` + verifikasi header secret | Bardana |  | M2 |
| 4.7.3 | Penautan: token acak sekali pakai per pendaftaran → deep link `t.me/<bot>?start=<token>` → simpan `chat_id` di `telegram_links` | Bardana |  | M2 |
| 4.7.4 | Opt-in & berhenti: hanya pendaftar yang mencentang persetujuan; perintah `/stop` menghapus `chat_id` | Bardana |  | M2 |
| 4.7.5 | Job reminder H-1: Cloud Scheduler 1×/hari → endpoint internal terlindungi → kirim ke pendaftar event besok yang sudah tertaut → catat `reminded_at` agar tidak terkirim dobel | Bardana |  | M3 |
| 4.7.6 | Pesan teks biasa diteruskan ke `/chat`, balasan dikirim ke user; intent `hubungi_admin` diteruskan ke grup Telegram admin | Bardana |  | M3 |
| 4.7.7 | Penanganan gagal kirim (bot diblokir user, rate limit) + log | Bardana |  | M3 |
| **5** | **Data Science** | **Krisna** |  |  |
| 5.1 | Penyiapan data |  |  |  |
| 5.1.1 | Rancang asumsi dan buat data synthetic sesuai kontrak data 1.1.2 (≥300 event beserta pendaftaran & kehadiran) | Krisna |  | M1 (serah ≤23 Nov) |
| 5.1.2 | Kamus data | Krisna |  | M1 |
| 5.2 | Data wrangling |  |  |  |
| 5.2.1 | Assessing kualitas dan struktur data | Krisna |  | 24–25 Nov |
| 5.2.2 | Cleaning + log (duplikat, kosong, hadir > pendaftar, normalisasi lokasi) | Krisna |  | 26–27 Nov |
| 5.2.3 | Dataset fitur untuk model + pembagian train/test (data kehadiran aktual tidak dipakai sebagai fitur) | Krisna |  | **≤28 Nov (serah ke AE)** |
| 5.3 | Analisis |  |  |  |
| 5.3.1 | Peran data dalam solusi, pertanyaan bisnis, dan definisi metrik: fill rate = pendaftar ÷ target; attendance rate = hadir ÷ pendaftar; achievement rate = hadir ÷ target; no-show rate = 1 − attendance rate | Zaky |  | M1 |
| 5.3.2 | EDA dan analisis untuk menjawab pertanyaan bisnis, termasuk perbandingan Javara Store Kemang vs lokasi mitra | Zaky |  | M2 |
| 5.3.3 | Temuan dan rekomendasi, disertai pernyataan batasan: temuan berasal dari data synthetic yang dibuat dari asumsi tim, sehingga belum menggambarkan perilaku peserta Javara yang sebenarnya dan perlu divalidasi dengan data nyata | Zaky |  | M3 |
| 5.4 | Dashboard |  |  |  |
| 5.4.1 | Prototipe dashboard dengan data dummy | Zaky |  | M2 |
| 5.4.2 | Hubungkan ke data aplikasi + cocokkan dengan hitungan manual | Zaky | Krisna | M3 |
| **6** | **Model AI Utama - Prediksi Kehadiran (regresi)** | **Aminadab** |  |  |
| 6.1 | Fondasi service |  |  |  |
| 6.1.1 | Setup service FastAPI `javara-events-ai` (router `/predict`, `/generate-*`, `/chat`) + mock `/predict` sesuai kontrak agar BE bisa integrasi lebih awal | Aminadab |  | M1 |
| 6.2 | Persiapan model |  |  |  |
| 6.2.1 | Preprocessing (encoding, scaling) pada dataset fitur 5.2.3 | Aminadab |  | 29–30 Nov |
| 6.2.2 | Model baseline (mis. Linear Regression) | Aminadab |  | 1 Des |
| 6.3 | Pengembangan model (scikit-learn) |  |  |  |
| 6.3.1 | Latih minimal 2 model (mis. Random Forest, Gradient Boosting) dengan metrik sama (MAE, R²) | Aminadab | Naufal | 2–4 Des |
| 6.3.2 | Hyperparameter tuning (`RandomizedSearchCV` + cross-validation pada data train saja), catat pengaruh terhadap MAE & R² sebelum/sesudah | Naufal | Aminadab | 4–5 Des |
| 6.3.3 | Tabel perbandingan dan alasan pemilihan | Aminadab | Naufal | 5–6 Des |
| 6.4 | Serving model |  |  |  |
| 6.4.1 | `/predict` dengan model terpilih menggantikan mock + validasi input | Aminadab |  | ≤7 Des |
| 6.4.2 | Deploy `javara-events-ai` ke Cloud Run: versi awal (mock + generator) di M2, versi final di M3 | Naufal |  | M2–M3 |
| **7** | **Generative AI Konten Promosi** | **Naufal** |  |  |
| 7.1 | Prompt |  |  |  |
| 7.1.1 | Ringkasan profil brand Javara dari info publik | Naufal |  | M1 |
| 7.1.2 | Prompt template + few-shot caption dari data event | Naufal |  | M1 |
| 7.2 | Gambar promosi |  |  |  |
| 7.2.1 | Template layout 4:5 dan 9:16 (zona teks, font, margin aman) | Aminadab |  | M1 |
| 7.2.2 | Prompt gambar background (Gemini) dari data event (tema, bahan pangan, suasana), tanpa teks di dalam gambar | Naufal |  | M2 |
| 7.2.3 | Model routing gambar: model gambar Gemini utama → model gambar Gemini cadangan bila error/timeout/kuota habis → background default; model yang terpakai dicatat | Naufal |  | M2 |
| 7.2.4 | Penempelan teks event (judul, tanggal, lokasi, kolaborator) dengan Pillow: auto-wrap, ukuran font adaptif, lapisan gelap untuk keterbacaan | Aminadab |  | M2 |
| 7.3 | Layanan generator (di service `javara-events-ai`) |  |  |  |
| 7.3.1 | FastAPI `/generate-caption` dan `/generate-image` | Naufal | Aminadab | M2 |
| 7.3.2 | Generate ulang, batas generate, fallback caption: Gemini → Claude → caption template | Naufal |  | M2 |
| 7.3.3 | Lengkapi dokumentasi `/docs` untuk semua endpoint AI: skema response, contoh request/response, kode error | Naufal |  | M3 |
| 7.4 | Evaluasi draft |  |  |  |
| 7.4.1 | Rubrik dan ambang penilaian (ketepatan info, kelengkapan, keterbacaan teks pada gambar, kesesuaian rasio) | Naufal |  | M3 |
| 7.4.2 | Penilaian 10 event uji oleh 2 penilai | Aminadab | Naufal | M3 |
| **8** | **Chatbot Javara: Intent Routing + RAG + SLM/LLM open source di-host local (fitur tambahan)** | **Aminadab** |  |  |
| 8.1 | Persiapan |  |  |  |
| 8.1.1 | Definisi 5 intent & aturan routing + kontrak `/chat`: `tanya_event` → data event dari BE · `cara_daftar` → jawaban template + tautan · `info_javara` (toko Kemang, produk, Javara Culture) → RAG · `hubungi_admin` → diteruskan ke admin · `di_luar_konteks` → ditolak dengan sopan | Aminadab | Bardana | ≤28 Nov |
| 8.1.2 | Dataset ucapan berlabel synthetic (±60 contoh per intent, variasi bahasa santai/formal) + kamus data | Krisna |  | ≤3 Des |
| 8.1.3 | Knowledge base dari info publik Javara + FAQ event dummy; setiap dokumen mencantumkan sumber | Zaky |  | ≤3 Des |
| 8.2 | Model klasifikasi intent (multi-class) |  |  |  |
| 8.2.1 | Preprocessing teks (lowercase, normalisasi slang, TF-IDF) + cek keseimbangan kelas | Aminadab |  | 4–5 Des |
| 8.2.2 | Latih & bandingkan 2 model (TF-IDF + Logistic Regression vs TF-IDF + Linear SVM), F1-macro pada data uji tersisih | Aminadab |  | 5–8 Des |
| 8.2.3 | Ambang confidence: di bawah ambang → minta klarifikasi atau `di_luar_konteks` | Aminadab |  | 8 Des |
| 8.3 | RAG |  |  |  |
| 8.3.1 | Chunking + embedding (Gemini embedding) + indeks ChromaDB yang dibangun saat build container | Naufal |  | 4–6 Des |
| 8.3.2 | Prompt RAG terstruktur (Gemini, cadangan Claude): jawab hanya dari konteks, katakan "tidak tahu" bila tidak ada, gaya bahasa Javara; prompt diuji sama di kedua model | Naufal |  | 8–8 Des |
| 8.4 | Endpoint `/chat` |  |  |  |
| 8.4.1 | `/chat`: klasifikasi intent → routing → jawaban; log dikirim ke BE (`chat_logs`) | Aminadab |  | 8–10 Des |
| 8.4.2 | Fallback `/chat`: Gemini → Claude → jawaban template ("layanan sedang sibuk" + arahan hubungi admin) bila error, timeout, atau kuota habis; intent `tanya_event` & `cara_daftar` dijawab tanpa LLM sehingga tetap berjalan; batas waktu per panggilan & model terpakai dicatat | Aminadab |  | 9–10 Des |
| 8.5 | Evaluasi |  |  |  |
| 8.5.1 | Uji intent: F1-macro + confusion matrix | Aminadab |  | ≤10 Des |
| 8.5.2 | Uji RAG: 15 pertanyaan dengan jawaban acuan; nilai ketepatan & ada/tidaknya halusinasi | Zaky | Naufal | 11–12 Des |
| 8.5.3 | Uji 10 pertanyaan di luar konteks; catat apakah ditolak dengan sopan | Zaky | Aminadab | 11–12 Des |
| **9** | **Integrasi & Deploy** | **Bardana** |  |  |
| 9.1 | Integrasi |  |  |  |
| 9.1.1 | Integrasi FE ↔ BE | Farrel | Bardana | M2–M3 |
| 9.1.2 | Integrasi BE ↔ service `javara-events-ai` | Bardana | Aminadab | M3 |
| 9.1.3 | Alur end-to-end pertama berjalan | Semua |  | 10 Des |
| 9.1.4 | Integrasi Telegram ↔ BE ↔ `/chat` | Bardana | Aminadab | 11–12 Des |
| 9.2 | Deploy |  |  |  |
| 9.2.1 | Deploy front-end (Firebase) | Naufal | Farrel | M3 |
| 9.2.2 | Deploy back-end (Cloud Run) | Naufal | Bardana | M3 |
| 9.2.3 | Deploy database (Cloud SQL for PostgreSQL) | Naufal | Bardana | M3 |
| 9.2.4 | Deploy storage (Cloud Storage) | Naufal |  | M2 |
| 9.2.5 | Job Cloud Scheduler untuk reminder H-1 | Naufal |  | M3 |
| 9.2.6 | Cek akses lewat HP | Zaky |  | M3 |
| **10** | **Pengujian** | **Semua (koordinator: Aminadab)** |  |  |
| 10.1 | Uji fungsional |  |  |  |
| 10.1.1 | Uji endpoint dengan input valid dan tidak valid lewat Swagger, berdasarkan daftar kasus uji dari PJ fitur; bug dilaporkan ke pembuat kode | Krisna | Bardana | M3 |
| 10.1.2 | Uji UI dan pesan umpan balik berdasarkan daftar kasus uji dari PJ fitur; bug dilaporkan ke pembuat kode | Zaky | Farrel | M3 |
| 10.1.3 | Uji upload/unduh gambar dan signed URL kedaluwarsa | Krisna | Bardana | M3 |
| 10.1.4 | Uji Telegram: penautan, reminder, `/stop`, gagal kirim | Krisna | Bardana | M3 |
| 10.2 | Uji data dan model |  |  |  |
| 10.2.1 | Validasi angka dashboard | Zaky |  | M3 |
| 10.2.2 | Uji model prediksi pada data uji tersisih | Aminadab |  | M3 |
| 10.2.3 | Rekap hasil uji chatbot (7.5) | Aminadab |  | M4 |
| 10.3 | Uji sistem |  |  |  |
| 10.3.1 | Uji end-to-end menyeluruh | Semua |  | 11–13 Des |
| 10.3.2 | Uji HP/browser dan skenario API gagal | Semua |  | 14–15 Des |
| 10.3.3 | Uji kemudahan penggunaan (2–3 orang di luar tim), termasuk halaman bantuan | Zaky |  | 14–15 Des |
| 10.3.4 | Perbaikan bug dan uji ulang | Semua |  | 14–17 Des |
| **11** | **Dokumentasi & Penyerahan** | **Semua** |  |  |
| 11.1 | Dokumentasi teknis |  |  |  |
| 11.1.1 | Arsitektur sistem (FE, BE, AI service, DB, Storage, Telegram, Scheduler) dan skema database | Bardana |  | M4 |
| 11.1.2 | README `javara-events-web`: instalasi, penggunaan, alasan desain | Farrel |  | M4 |
| 11.1.3 | README `javara-events-api`: instalasi, penggunaan, tautan Swagger, alur Telegram & storage | Bardana |  | M4 |
| 11.1.4 | README `javara-events-data`: peran data, sumber, asumsi, preprocessing, metrik, analisis, serta **cara memakai dataset & file output** (daftar file, lokasi, format, kolom penting, siapa pemakainya, contoh memuat data) | Krisna | Zaky | M4 |
| 11.1.5 | README `javara-events-ai`: (isi minimum di bawah) | Aminadab | Naufal | M4 |
| 11.2 | Panduan dan catatan |  |  |  |
| 11.2.1 | Panduan pendaftaran peserta (termasuk Telegram) | Zaky |  | M4 |
| 11.2.2 | Panduan pengoperasian admin | Krisna |  | M4 |
| 11.2.3 | Keterbatasan solusi dan rekomendasi pengembangan, termasuk pernyataan bahwa seluruh data event, pendaftaran, dan kehadiran adalah synthetic; angka dashboard, performa model, dan temuan analisis belum bisa diklaim sebagai hasil nyata Javara | Semua |  | M4 |
| 11.3 | Penyerahan |  |  |  |
| 11.3.1 | Project Brief | Semua |  | 18–19 Des |
| 11.3.2 | Video demo (≤10 menit) | Semua |  | 18–19 Des |
| 11.3.3 | Pengumpulan seluruh deliverable | Naufal |  | 20 Des, 23.59 WIB |

---

## Isi Minimum README `javara-events-ai` (11.1.5)

1. **Masalah yang diselesaikan:** siapa pengguna sasaran (admin Javara, calon peserta event) dan bagaimana masalah ditangani **sebelum ada solusi** (estimasi kehadiran berdasarkan perkiraan, caption dan desain dibuat manual, pertanyaan peserta dijawab satu per satu).
2. **Data & sumber:** dataset synthetic dari tim DS (tautan ke kamus data), knowledge base dari info publik Javara beserta sumbernya, dan tahapan preprocessing.
3. **Model prediksi kehadiran:** tabel perbandingan ≥2 model dengan metrik yang sama (MAE, R²), hasil hyperparameter tuning (sebelum vs sesudah), dan alasan pemilihan model terbaik.
4. **Generator konten:** provider & model yang dipakai (Gemini utama, Claude cadangan teks), konfigurasi prompt (template + few-shot), aturan model routing & fallback, pipeline penempelan teks dengan Pillow, rasio 4:5 dan 9:16.
5. **Chatbot:** daftar intent & aturan routing, rantai fallback saat kuota habis, hasil F1 model intent, konfigurasi RAG (embedding, ChromaDB, prompt), tabel hasil 10 pertanyaan di luar konteks.
6. **Dokumentasi API:** tautan `/docs` online, contoh request/response, kode error, cara autentikasi (API key internal).
7. **Hasil evaluasi draft promosi** (8.4).
8. **Keterbatasan:** model dilatih dari data synthetic, ketergantungan pada kuota API, knowledge base terbatas pada info publik.

---

## Konfigurasi Layanan GenAI

| Kebutuhan | Utama | Cadangan | Jika semua gagal |
|---|---|---|---|
| Caption promosi (7.3.2) | Gemini (model teks) | Claude | Caption template dari data event |
| Gambar background (7.2.3) | Gemini (model gambar) | Model gambar Gemini lain | Background default; teks tetap ditempel Pillow |
| Embedding RAG (8.3.1) | Gemini embedding | – (indeks dibuat saat build) | Pertanyaan `info_javara` dijawab template + arahan hubungi admin |
| Jawaban chatbot (8.4.2) | Gemini (model teks) | Claude | Jawaban template + arahan hubungi admin |

Catatan:
- API key Gemini & Claude hanya disimpan di service `javara-events-ai` (4.3.2), tidak pernah di front-end.
- Nama model persis ditentukan saat 8.1.2 dan dicatat di README AI.
- Claude dipakai hanya untuk teks; gambar dan embedding tetap di Gemini.

## Milestone Utama

| Tanggal | Milestone |
|---|---|
| 21 Nov | Kontrak data disepakati |
| 23 Nov | Kontrak API disepakati; dataset synthetic v1 diserahkan |
| 28 Nov | Dataset fitur + split train/test diserahkan ke tim AE; definisi intent disepakati |
| 3 Des | Dataset intent & knowledge base chatbot siap |
| 7 Des | `/predict` memakai model asli |
| 10 Des | Alur end-to-end pertama berjalan; **titik putus scope WBS 7** |
| 13 Des | Uji end-to-end menyeluruh selesai; batas sesi mentoring |
| 17 Des | Code freeze |
| 20 Des, 23.59 WIB | Pengumpulan Project Brief dan seluruh deliverable |

## Cara Memakai WBS Ini

- Tambahkan kolom **"ID WBS"** di tabel Jadwal Pengerjaan. Setiap baris jadwal merujuk ke ID Tingkat 3, misalnya `3.2.2, 4.2.2`.
- Pastikan seluruh isi tabel **Cakupan Proyek** muncul di WBS, dan tidak ada pekerjaan di WBS yang berada di luar cakupan. WBS 7 dicantumkan sebagai fitur tambahan (Side Quest).
- **PJ** bertanggung jawab atas hasil paket kerja; **Pendukung** memberi masukan atau membantu sebagian pekerjaan.
- WBS menjawab *apa saja yang dikerjakan*; jadwal menjawab *kapan dan oleh siapa*.
