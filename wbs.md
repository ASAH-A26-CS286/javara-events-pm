# Work Breakdown Structure (WBS)

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. WBS aktual dilacak di Notion.

**Proyek:** Prototype Event Management & AI-Powered Promotional Content Javara
**ID Tim:** A26-CS286
**Periode pengerjaan:** 20 November – 20 Desember 2026
**Versi:** v3.2 (10 November 2026)

## Struktur Tingkatan

| Tingkat | Arti | Contoh |
|---|---|---|
| 1 | Area kerja | `3` Front-End |
| 2 | Hasil kerja (deliverable) | `3.2` Halaman peserta |
| 3 | Paket kerja (1–5 hari, satu PJ, hasil jelas) | `3.2.2` Form pendaftaran |

> **Keputusan & asumsi:**
> - **Model AI utama (WBS 6 - Main Quest)** = klasifikasi intent 5 kelas untuk chatbot Telegram Javara, dengan metrik F1-macro. Model ini mengarahkan pesan peserta ke penjawab yang sesuai (data event, template, RAG, admin, atau penolakan sopan).
> - **Prediksi kehadiran dihapus.** Jumlah peserta bukan masalah bagi Javara, karena event kolaborasi biasanya mengundang peserta yang jelas dan hampir pasti datang. Model prediksi bisnis lain ditunda; catatan dan quest terkaitnya ada di `analisis-model-ai.md`.
> - **Model sentimen (WBS 9 - Side Quest)** mengklasifikasi feedback peserta (positif/negatif) yang dikumpulkan lewat bot Telegram pada H+1 setelah event. Hasilnya tampil di dashboard.
> - **Gambar promosi** = background dihasilkan API Generative AI dengan model routing (utama → cadangan → background default), lalu teks event ditempel dengan Pillow.
> - **Provider GenAI:** **Gemini** sebagai utama untuk caption, gambar, dan embedding; **Claude** sebagai cadangan khusus caption. **SLM open-source yang di-host sendiri** menjadi generator utama jawaban chatbot RAG, dengan Gemini sebagai cadangan. SLM dipilih karena biaya: pada volume capstone, SLM di Cloud Run kemungkinan masih masuk kuota gratis, sedangkan kuota gratis Gemini sangat ketat per hari. Rincian di bagian *Konfigurasi Layanan GenAI*.
> - **Dua service AI:**
>   - `javara-events-ai` (FastAPI): `/predict-intent`, `/predict-sentiment`, `/generate-caption`, `/generate-image`, dan `/chat`. Dokumentasi API otomatis tersedia di `/docs`.
>   - `javara-events-slm` (Ollama): SLM untuk RAG, dideploy sebagai service Cloud Run terpisah dan hanya bisa dipanggil oleh `javara-events-ai`.
> - **Chatbot "Tanya Javara" punya dua kanal:** widget chat di website (bisa dicoba langsung di browser tanpa akun) dan bot Telegram. Keduanya memanggil `/chat` yang sama lewat back-end. Back-end mengirim konteks event ke `/chat` (event yang sedang dibuka atau diikuti peserta, dan event mendatang), sehingga service AI tidak perlu memanggil database.
> - **Bot Telegram** juga dipakai untuk reminder H-1 dan permintaan feedback H+1. Back-end menjadi penghubung, sehingga token bot dan API key tetap di server.
> - **Status fitur:** chatbot dengan routing intent (kedua kanal) adalah **wajib** karena memuat model AI utama. RAG + SLM (WBS 8), model sentimen dan feedback H+1 (WBS 9), serta reminder H-1 adalah **tambahan**.

**Keterangan waktu:** M1 = 20–26 Nov · M2 = 27 Nov–3 Des · M3 = 4–10 Des · M4 = 11–20 Des

---

## WBS

| ID | Uraian | PJ | Pendukung | Waktu |
|---|---|---|---|---|
| **1** | **Manajemen Proyek** | **Naufal** |  |  |
| 1.1 | Perencanaan & koordinasi |  |  |  |
| 1.1.1 | Setup Notion task board | Naufal |  | M1 |
| 1.1.2 | Setup GitHub organization, repo private, team, aturan branch | Naufal |  | M1 |
| 1.1.3 | Kontrak API (endpoint, format request/response, kode error) untuk BE ↔ AI service, termasuk `/predict-intent`, `/predict-sentiment`, `/generate-*`, `/chat` (beserta kanal web/Telegram dan konteks event yang dikirim BE), dan endpoint data dashboard | Bardana | Naufal, Aminadab, Krisna | M1 (≤23 Nov) |
| 1.1.4 | Kontrak data: nama kolom, tipe, satuan, dan aturan nilai dataset synthetic (event, pendaftaran, kehadiran, feedback) yang dipakai bersama oleh BE (seed), DS (analisis), dan AE (model) | Krisna | Bardana, Aminadab | M1 (≤21 Nov) |
| **2** | **Desain UI/UX** | **Farrel** |  |  |
| 2.1 | Design system |  |  |  |
| 2.1.1 | Setup Figma | Farrel |  | M1 |
| 2.1.2 | Palet warna, tipografi | Farrel |  | M1 |
| 2.1.3 | Dokumen alasan desain: sumber palet (diturunkan dari identitas visual Javara), pasangan font judul & isi, kontras teks ≥4.5:1 (WCAG AA), breakpoint mobile/tablet/desktop | Farrel |  | M1 |
| 2.2 | Mockup, versi mobile & desktop |  |  |  |
| 2.2.1 | Mockup halaman peserta (daftar event, detail, form, halaman sukses + Telegram, widget chat "Tanya Javara", bantuan) | Farrel |  | M1 |
| 2.2.2 | Mockup halaman admin (event, pendaftar, kehadiran, generator, dashboard + panel feedback peserta, bantuan) | Farrel |  | M1 |
| **3** | **Front-End** | **Farrel** |  |  |
| 3.1 | Fondasi aplikasi |  |  |  |
| 3.1.1 | Setup Vite + React + React Router + Tailwind CSS + **shadcn/ui** + Axios | Farrel |  | M1 |
| 3.1.2 | Layout responsif (mobile-first), routing, status loading/sukses/gagal | Farrel |  | M1 |
| 3.2 | Halaman peserta |  |  |  |
| 3.2.1 | Daftar dan detail event | Farrel |  | M1 |
| 3.2.2 | Form pendaftaran + validasi + pesan | Farrel |  | M2 |
| 3.2.3 | Halaman sukses daftar  | Farrel |  | M3 |
| 3.2.4 | Update form pendaftaran: centang opsional "Kirim pengingat dan permintaan feedback via Telegram" | Farrel |  | M3 |
| 3.2.5 | Update halaman sukses daftar: tombol "Aktifkan pengingat Telegram" (deep link), tautan "Tanya lewat Telegram" | Farrel |  | M3 |
| 3.2.6 | Widget chat "Tanya Javara" di halaman daftar dan detail event: kirim pesan, tampilkan balasan, status sedang memproses/gagal, label "Asisten otomatis"; sesi anonim tanpa login | Farrel | Aminadab | M3 (≤9 Des) |
| 3.3 | Halaman admin |  |  |  |
| 3.3.1 | Halaman login admin | Farrel |  | M2 |
| 3.3.2 | Form buat/ubah event | Farrel |  | M2 |
| 3.3.3 | Daftar pendaftar dan tandai hadir | Farrel |  | M2 |
| 3.4 | UI generator promosi |  |  |  |
| 3.4.1 | Tombol generate + pratinjau gambar 4:5 dan 9:16 (dimuat dari signed URL) + label "Draft AI — wajib ditinjau" | Farrel |  | M3 |
| 3.4.2 | Sunting caption, generate ulang, salin, unduh | Farrel |  | M3 |
| 3.5 | UI dashboard |  |  |  |
| 3.5.1 | Grafik target vs pendaftar vs hadir, tren, filter (lokasi: Javara Store Kemang / lokasi mitra, periode, tema), label "Data synthetic" | Farrel | Zaky | M3 |
| 3.5.2 | Panel feedback peserta: % feedback positif per event, daftar feedback negatif terbaru, label "Hasil klasifikasi model AI" | Farrel | Krisna | M3 |
| 3.6 | Bantuan & petunjuk |  |  |  |
| 3.6.1 | Isi teks halaman bantuan: FAQ peserta + panduan cepat admin 5 langkah (mengikuti alur end-to-end) | Zaky |  | M3 (≤10 Des) |
| 3.6.2 | Halaman `/bantuan` + petunjuk kontekstual: empty state berisi langkah berikutnya, helper text form, tooltip definisi metrik dashboard | Farrel |  | M3 (≤12 Des) |
| **4** | **Back-End** | **Bardana** |  |  |
| 4.1 | Database |  |  |  |
| 4.1.1 | Setup Express, PostgreSQL, Prisma, Joi | Bardana |  | M1 |
| 4.1.2 | Skema tabel: `events`, `registrations`, `attendances`, `feedbacks` (teks, sentimen, confidence, waktu), `promo_drafts` (+ path gambar, model yang dipakai), `admins`, `telegram_links` (+ status menunggu feedback), `chat_logs` (+ kanal web/Telegram) | Bardana |  | M1 |
| 4.1.3 | Migrasi dan seed dari dataset synthetic v1 (5.1.1) | Bardana |  | M1 (24–26 Nov) |
| 4.2 | API inti (`/api/v1/...`) |  |  |  |
| 4.2.1 | CRUD event | Bardana |  | M1 |
| 4.2.2 | API pendaftaran + validasi Joi + cegah daftar ganda | Bardana |  | M2 |
| 4.2.3 | API kehadiran | Bardana |  | M2 |
| 4.2.4 | Dokumentasi API Express: spesifikasi OpenAPI 3 + `swagger-ui-express` di `/api/v1/docs` (endpoint admin ditandai butuh token) | Bardana |  | M2–M3 |
| 4.3 | Keamanan |  |  |  |
| 4.3.1 | Autentikasi admin | Bardana |  | M2 |
| 4.3.2 | Pengelolaan secret (`.env`, `.gitignore`), termasuk API key Gemini & Claude dan alamat service SLM di AI service | Bardana |  | M1 |
| 4.3.3 | API key internal BE → AI service (AI service menolak panggilan tanpa key) | Bardana |  | M2 |
| 4.4 | Penghubung layanan AI (service `javara-events-ai`) |  |  |  |
| 4.4.1 | Penghubung ke `/predict-sentiment`: feedback baru diklasifikasi saat diterima; feedback hasil seed diklasifikasi sekali lewat skrip backfill | Bardana | Krisna | M3 |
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
| 4.6.1 | Endpoint agregasi metrik (fill rate, attendance rate, achievement rate, positive feedback rate) dengan parameter filter lokasi, periode, tema | Bardana | Krisna | M3 |
| 4.6.2 | Endpoint daftar feedback per event (filter sentimen) untuk panel feedback 3.5.2 | Bardana |  | M3 |
| 4.7 | Integrasi Telegram (reminder H-1, feedback H+1, kanal chatbot) |  |  |  |
| 4.7.1 | Buat bot (BotFather), simpan token sebagai secret, daftarkan webhook dengan `secret_token` | Bardana |  | M2 |
| 4.7.2 | Endpoint `POST /api/v1/telegram/webhook` + verifikasi header secret | Bardana |  | M2 |
| 4.7.3 | Penautan: token acak sekali pakai per pendaftaran → deep link `t.me/<bot>?start=<token>` → simpan `chat_id` di `telegram_links` | Bardana |  | M2 |
| 4.7.4 | Opt-in & berhenti: hanya pendaftar yang mencentang persetujuan; perintah `/stop` menghapus `chat_id` | Bardana |  | M2 |
| 4.7.5 | Job reminder H-1: Cloud Scheduler 1×/hari → endpoint internal terlindungi → kirim ke pendaftar event besok yang sudah tertaut → catat `reminded_at` agar tidak terkirim dobel | Bardana |  | M3 |
| 4.7.6 | Pesan teks biasa diteruskan ke `/chat` beserta konteks event (event yang diikuti peserta + event mendatang), balasan dikirim ke user; intent `hubungi_admin` diteruskan ke grup Telegram admin. Pengecualian: balasan saat status menunggu feedback (4.7.9) | Bardana |  | M3 |
| 4.7.7 | Penanganan gagal kirim (bot diblokir user, rate limit) + log | Bardana |  | M3 |
| 4.7.8 | Job feedback H+1: Cloud Scheduler 1×/hari → kirim *"Bagaimana kesan kamu di event X?"* ke peserta yang tercatat hadir dan tertaut → set status menunggu feedback (berlaku 48 jam) → catat `feedback_requested_at` agar tidak terkirim dobel | Bardana |  | M3 |
| 4.7.9 | Balasan saat status menunggu feedback disimpan ke `feedbacks` (tidak diteruskan ke `/chat`), diklasifikasi lewat 4.4.1, bot membalas terima kasih, lalu status dihapus | Bardana |  | M3 |
| 4.8 | Kanal chat web |  |  |  |
| 4.8.1 | Endpoint publik `POST /api/v1/chat`: validasi Joi (pesan wajib, panjang maksimum), rate limit per IP/sesi, kirim pesan + konteks event (event yang sedang dibuka + event mendatang) ke `/chat`, simpan ke `chat_logs` dengan kanal `web`. Intent `hubungi_admin` dari web dijawab dengan arahan ke bot Telegram, karena pengguna web anonim tidak bisa dibalas admin | Bardana |  | M3 |
| **5** | **Data Science** | **Krisna** |  |  |
| 5.1 | Penyiapan data |  |  |  |
| 5.1.1 | Rancang asumsi dan buat data synthetic sesuai kontrak data 1.1.4 (≥300 event beserta pendaftaran, kehadiran, dan teks feedback peserta) | Krisna |  | M1 (serah ≤23 Nov) |
| 5.1.2 | Kamus data | Krisna |  | M1 |
| 5.2 | Data wrangling |  |  |  |
| 5.2.1 | Assessing kualitas dan struktur data | Krisna |  | 24–25 Nov |
| 5.2.2 | Cleaning + log (duplikat, kosong, hadir > pendaftar, normalisasi lokasi) | Krisna |  | 26–27 Nov |
| 5.3 | Analisis |  |  |  |
| 5.3.1 | Peran data dalam solusi, pertanyaan bisnis, dan definisi metrik: fill rate = pendaftar ÷ target; attendance rate = hadir ÷ pendaftar; achievement rate = hadir ÷ target; no-show rate = 1 − attendance rate; positive feedback rate = feedback positif ÷ total feedback | Zaky |  | M1 |
| 5.3.2 | EDA dan analisis untuk menjawab pertanyaan bisnis, termasuk perbandingan Javara Store Kemang vs lokasi mitra dan feedback per tema/kolaborator | Zaky |  | M2 |
| 5.3.3 | Temuan dan rekomendasi, disertai pernyataan batasan: temuan berasal dari data synthetic yang dibuat dari asumsi tim, sehingga belum menggambarkan perilaku peserta Javara yang sebenarnya dan perlu divalidasi dengan data nyata | Zaky |  | M3 |
| 5.4 | Dashboard |  |  |  |
| 5.4.1 | Prototipe dashboard dengan data dummy, termasuk indikator positive feedback rate | Zaky |  | M2 |
| 5.4.2 | Hubungkan ke data aplikasi + cocokkan dengan hitungan manual | Zaky | Krisna | M3 |
| 5.5 | Penyediaan data untuk model AI |  |  |  |
| 5.5.1 | Dataset intent berlabel synthetic: ≥100 contoh per intent (5 intent), variasi bahasa santai/formal dan salah ketik; split train/test dengan pencegahan kebocoran (kalimat hampir sama tidak boleh ada di train dan test sekaligus) + kamus data | Krisna | Aminadab | **≤28 Nov (serah ke AE)** |
| 5.5.2 | Dataset feedback berlabel synthetic (positif/negatif, ≥150 contoh per kelas) + split train/test tanpa kebocoran + kamus data | Krisna |  | ≤3 Des |
| 5.5.3 | Knowledge base dari info publik Javara (profil, Javara Culture, flagship store Kemang, kategori produk) + FAQ event dummy; setiap dokumen mencantumkan sumber, dan data dummy diberi label | Zaky |  | ≤3 Des |
| **6** | **Model AI Utama - Klasifikasi Intent Chatbot (Main Quest)** | **Aminadab** |  |  |
| 6.1 | Fondasi service |  |  |  |
| 6.1.1 | Setup service FastAPI `javara-events-ai` (router `/predict-intent`, `/predict-sentiment`, `/generate-*`, `/chat`) + mock `/predict-intent`, `/predict-sentiment`, dan `/chat` sesuai kontrak agar BE bisa integrasi lebih awal | Aminadab |  | M1 |
| 6.2 | Persiapan model |  |  |  |
| 6.2.1 | Definisi 5 intent & aturan routing + kontrak `/chat`: `tanya_event` → data event dari konteks BE · `cara_daftar` → jawaban template + tautan · `info_javara` (toko Kemang, produk, Javara Culture) → RAG · `hubungi_admin` → diteruskan ke admin (Telegram) atau arahan ke bot Telegram (web) · `di_luar_konteks` → ditolak dengan sopan | Aminadab | Bardana | ≤21 Nov |
| 6.2.2 | Preprocessing teks (lowercase, normalisasi slang, TF-IDF) pada dataset 5.5.1 + cek keseimbangan kelas | Aminadab |  | 29–30 Nov |
| 6.2.3 | Model baseline (mis. TF-IDF + Multinomial Naive Bayes) | Aminadab |  | 1 Des |
| 6.3 | Pengembangan model (scikit-learn) |  |  |  |
| 6.3.1 | Latih minimal 2 model (TF-IDF + Logistic Regression vs TF-IDF + Linear SVM) dengan metrik sama (F1-macro) | Aminadab | Naufal | 2–4 Des |
| 6.3.2 | Hyperparameter tuning (`RandomizedSearchCV` + cross-validation pada data train saja) dan augmentasi teks (variasi slang/salah ketik); catat pengaruh terhadap F1-macro sebelum/sesudah | Naufal | Aminadab | 4–5 Des |
| 6.3.3 | Ambang confidence: di bawah ambang → minta klarifikasi atau `di_luar_konteks` | Aminadab |  | 5 Des |
| 6.3.4 | Uji pada data uji tersisih (F1-macro + confusion matrix), tabel perbandingan, dan alasan pemilihan | Aminadab | Naufal | 5–6 Des |
| 6.4 | Serving model |  |  |  |
| 6.4.1 | `/predict-intent` dengan model terpilih menggantikan mock + validasi input | Aminadab |  | ≤7 Des |
| 6.4.2 | `/chat`: klasifikasi intent → routing → jawaban. `tanya_event`, `cara_daftar`, `hubungi_admin`, dan `di_luar_konteks` dijawab tanpa LLM; `info_javara` sementara dijawab template + arahan hubungi admin sampai RAG siap (8.3.1); log dikirim ke BE (`chat_logs`) | Aminadab |  | 6–8 Des |
| 6.4.3 | Deploy `javara-events-ai` ke Cloud Run: versi awal (mock + generator) di M2, versi final di M3 | Naufal |  | M2–M3 |
| **7** | **Fitur Generative AI Utama - Generator Konten Promosi** | **Naufal** |  |  |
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
| **8** | **Chatbot Javara: RAG + SLM Open-Source Self-Host (Side Quest)** | **Naufal** |  |  |
| 8.1 | RAG |  |  |  |
| 8.1.1 | Chunking + embedding (Gemini embedding) knowledge base 5.5.3 + indeks ChromaDB yang dibangun saat build container | Naufal |  | 4–6 Des |
| 8.1.2 | Prompt RAG terstruktur (template + few-shot): jawab hanya dari konteks, katakan "tidak tahu" bila tidak ada, gaya bahasa Javara, tutup dengan ajakan ke event terdekat di Javara Store Kemang (dari konteks BE); prompt diuji sama di SLM dan Gemini | Naufal |  | 7–8 Des |
| 8.2 | SLM self-host (service `javara-events-slm`) |  |  |  |
| 8.2.1 | Pilih SLM: uji 2 kandidat model instruct 1–4B terkuantisasi (mis. keluarga Gemma atau Qwen) pada 5 pertanyaan contoh; kriteria kualitas bahasa Indonesia, latensi di CPU, dan ukuran model | Naufal |  | ≤30 Nov |
| 8.2.2 | Service Ollama dengan model dimasukkan ke image (tidak diunduh saat *cold start*), deploy ke Cloud Run (mis. 4 vCPU, 8 GiB, min instance 0), hanya bisa dipanggil `javara-events-ai` (IAM invoker atau API key internal) | Naufal |  | M2 (≤3 Des) |
| 8.3 | Integrasi ke `/chat` |  |  |  |
| 8.3.1 | Intent `info_javara` di `/chat` memanggil RAG, menggantikan jawaban template sementara dari 6.4.2 | Aminadab | Naufal | 8–9 Des |
| 8.3.2 | Fallback jawaban RAG: SLM (batas waktu, mis. 20 detik) → Gemini → jawaban template ("layanan sedang sibuk" + arahan hubungi admin) bila error, timeout, atau kuota habis; model terpakai dan latensi dicatat | Aminadab | Naufal | 9–10 Des |
| 8.4 | Evaluasi |  |  |  |
| 8.4.1 | Uji RAG: 15 pertanyaan dengan jawaban acuan, dijalankan di SLM dan Gemini; nilai ketepatan, ada/tidaknya halusinasi, dan latensi → tabel perbandingan | Zaky | Naufal | 11–12 Des |
| 8.4.2 | Uji 10 pertanyaan di luar konteks; catat apakah ditolak dengan sopan | Zaky | Aminadab | 11–12 Des |
| **9** | **Model Sentimen Feedback Peserta (Side Quest)** | **Krisna** |  |  |
| 9.1 | Pengembangan model |  |  |  |
| 9.1.1 | Preprocessing teks (pakai ulang pipeline 6.2.2) pada dataset 5.5.2 + cek keseimbangan kelas | Krisna | Aminadab | 4 Des |
| 9.1.2 | Latih & bandingkan 2 model (mis. TF-IDF + Logistic Regression vs TF-IDF + Multinomial Naive Bayes); uji F1 + confusion matrix pada data uji tersisih | Krisna |  | 5–6 Des |
| 9.1.3 | Hyperparameter tuning ringan (cross-validation pada data train saja); catat pengaruh sebelum/sesudah | Krisna |  | 7 Des |
| 9.2 | Serving model |  |  |  |
| 9.2.1 | `/predict-sentiment` di `javara-events-ai` dengan model terpilih menggantikan mock + validasi input | Krisna | Aminadab | 8 Des |
| **10** | **Integrasi & Deploy** | **Bardana** |  |  |
| 10.1 | Integrasi |  |  |  |
| 10.1.1 | Integrasi FE ↔ BE | Farrel | Bardana | M2–M3 |
| 10.1.2 | Integrasi BE ↔ service `javara-events-ai` | Bardana | Aminadab | M3 |
| 10.1.3 | Integrasi kanal chat (widget web dan Telegram) ↔ BE ↔ `/chat` (routing intent) | Bardana | Aminadab, Farrel | 8–10 Des |
| 10.1.4 | Alur end-to-end pertama berjalan | Semua |  | 10 Des |
| 10.1.5 | Alur feedback: job H+1 → balasan peserta → `/predict-sentiment` → panel feedback di dashboard | Bardana | Krisna | 11–12 Des |
| 10.2 | Deploy |  |  |  |
| 10.2.1 | Deploy front-end (Firebase) | Naufal | Farrel | M3 |
| 10.2.2 | Deploy back-end (Cloud Run) | Naufal | Bardana | M3 |
| 10.2.3 | Deploy database (Cloud SQL for PostgreSQL) | Naufal | Bardana | M3 |
| 10.2.4 | Deploy storage (Cloud Storage) | Naufal |  | M2 |
| 10.2.5 | Job Cloud Scheduler untuk reminder H-1 dan feedback H+1 | Naufal |  | M3 |
| 10.2.6 | Budget alert di billing account + pantau pemakaian kuota gratis Cloud Run dan Gemini | Naufal |  | M3 |
| 10.2.7 | Cek akses lewat HP | Zaky |  | M3 |
| **11** | **Pengujian** | **Semua (koordinator: Aminadab)** |  |  |
| 11.1 | Uji fungsional |  |  |  |
| 11.1.1 | Uji endpoint dengan input valid dan tidak valid lewat Swagger, berdasarkan daftar kasus uji dari PJ fitur; dilakukan bertahap setiap fitur selesai (fitur M1–M2 mulai 27 Nov); bug dilaporkan ke pembuat kode | Krisna | Bardana | M2–M3 |
| 11.1.2 | Uji UI (termasuk widget chat) dan pesan umpan balik berdasarkan daftar kasus uji dari PJ fitur; dilakukan bertahap setiap fitur selesai (fitur M1–M2 mulai 27 Nov); bug dilaporkan ke pembuat kode | Zaky | Farrel | M2–M3 |
| 11.1.3 | Uji upload/unduh gambar dan signed URL kedaluwarsa | Krisna | Bardana | M3 |
| 11.1.4 | Uji Telegram: penautan, reminder H-1, feedback H+1 (balasan tidak masuk ke `/chat`), `/stop`, gagal kirim | Krisna | Bardana | M3 |
| 11.2 | Uji data dan model |  |  |  |
| 11.2.1 | Validasi angka dashboard, termasuk positive feedback rate | Zaky |  | M3 |
| 11.2.2 | Rekap uji model intent (6.3.4) dan model sentimen (9.1.2) pada data uji tersisih | Aminadab | Krisna | M3 |
| 11.2.3 | Rekap hasil uji chatbot (8.4) | Aminadab |  | M4 |
| 11.3 | Uji sistem |  |  |  |
| 11.3.1 | Uji end-to-end menyeluruh | Semua |  | 11–13 Des |
| 11.3.2 | Uji HP/browser dan skenario API gagal (termasuk SLM lambat atau mati) | Semua |  | 14–15 Des |
| 11.3.3 | Uji kemudahan penggunaan (2–3 orang di luar tim), termasuk halaman bantuan | Zaky |  | 14–15 Des |
| 11.3.4 | Perbaikan bug dan uji ulang | Semua |  | 14–17 Des |
| **12** | **Dokumentasi & Penyerahan** | **Semua** |  |  |
| 12.1 | Dokumentasi teknis |  |  |  |
| 12.1.1 | Arsitektur sistem (FE, BE, AI service, SLM service, DB, Storage, Telegram, Scheduler) dan skema database | Bardana |  | M4 |
| 12.1.2 | README `javara-events-web`: instalasi, penggunaan, alasan desain | Farrel |  | M4 |
| 12.1.3 | README `javara-events-api`: instalasi, penggunaan, tautan Swagger, alur Telegram (reminder, feedback, chatbot) & storage | Bardana |  | M4 |
| 12.1.4 | README `javara-events-data`: peran data, sumber, asumsi, preprocessing, metrik, analisis, dataset intent & feedback, knowledge base, serta **cara memakai dataset & file output** (daftar file, lokasi, format, kolom penting, siapa pemakainya, contoh memuat data) | Krisna | Zaky | M4 |
| 12.1.5 | README `javara-events-ai`: (isi minimum di bawah) | Aminadab | Naufal | M4 |
| 12.2 | Panduan dan catatan |  |  |  |
| 12.2.1 | Panduan pendaftaran peserta (termasuk Telegram dan feedback) | Zaky |  | M4 |
| 12.2.2 | Panduan pengoperasian admin | Krisna |  | M4 |
| 12.2.3 | Keterbatasan solusi dan rekomendasi pengembangan, termasuk pernyataan bahwa seluruh data event, pendaftaran, kehadiran, feedback, dan dataset model adalah synthetic; angka dashboard, performa model, dan temuan analisis belum bisa diklaim sebagai hasil nyata Javara | Semua |  | M4 |
| 12.3 | Penyerahan |  |  |  |
| 12.3.1 | Project Brief | Semua |  | 18–19 Des |
| 12.3.2 | Video demo (≤10 menit) | Semua |  | 18–19 Des |
| 12.3.3 | Pengumpulan seluruh deliverable | Naufal |  | 20 Des, 23.59 WIB |

---

## Isi Minimum README `javara-events-ai` (12.1.5)

1. **Masalah yang diselesaikan:** siapa pengguna sasaran (admin Javara, calon peserta event) dan bagaimana masalah ditangani **sebelum ada solusi** (pertanyaan peserta dijawab admin satu per satu, caption dan desain dibuat manual, kesan peserta tidak terkumpul secara terstruktur).
2. **Data & sumber:** dataset intent dan feedback berlabel synthetic dari tim DS (tautan ke kamus data), knowledge base dari info publik Javara beserta sumbernya, dan tahapan preprocessing.
3. **Model AI utama, klasifikasi intent:** keseimbangan kelas, tabel perbandingan ≥2 model dengan metrik yang sama (F1-macro), hasil hyperparameter tuning dan augmentasi (sebelum vs sesudah), confusion matrix, ambang confidence, dan alasan pemilihan model terbaik.
4. **Model sentimen feedback:** keseimbangan kelas, tabel perbandingan 2 model (F1), dan alasan pemilihan.
5. **Generator konten:** provider & model yang dipakai (Gemini utama, Claude cadangan caption), konfigurasi prompt (template + few-shot), aturan model routing & fallback, pipeline penempelan teks dengan Pillow, rasio 4:5 dan 9:16.
6. **Chatbot:** kanal (widget web dan Telegram), daftar intent & aturan routing, konfigurasi RAG (embedding, ChromaDB, prompt), SLM yang dipakai beserta alasan biaya, tabel perbandingan SLM vs Gemini (ketepatan, halusinasi, latensi), rantai fallback, tabel hasil 10 pertanyaan di luar konteks.
7. **Dokumentasi API:** tautan `/docs` online, contoh request/response, kode error, cara autentikasi (API key internal).
8. **Hasil evaluasi draft promosi** (7.4).
9. **Keterbatasan:** model dilatih dari data synthetic, ketergantungan pada kuota API, knowledge base terbatas pada info publik, SLM di CPU lambat dan punya *cold start*.

---

## Konfigurasi Layanan GenAI

| Kebutuhan | Utama | Cadangan | Jika semua gagal |
|---|---|---|---|
| Caption promosi (7.3.2) | Gemini (model teks) | Claude | Caption template dari data event |
| Gambar background (7.2.3) | Gemini (model gambar) | Model gambar Gemini lain | Background default; teks tetap ditempel Pillow |
| Embedding RAG (8.1.1) | Gemini embedding | – (indeks dibuat saat build) | Pertanyaan `info_javara` dijawab template + arahan hubungi admin |
| Jawaban chatbot `info_javara` (8.3.2) | SLM self-host (`javara-events-slm`) | Gemini (model teks) | Jawaban template + arahan hubungi admin |

Catatan:
- API key Gemini & Claude hanya disimpan di service `javara-events-ai` (4.3.2), tidak pernah di front-end. Service SLM tidak bisa dipanggil langsung dari luar.
- Nama model persis ditentukan saat 7.1.2 (teks), 7.2.2 (gambar), dan 8.2.1 (SLM), lalu dicatat di README AI.
- Claude dipakai hanya untuk caption; gambar dan embedding tetap di Gemini.
- Intent selain `info_javara` dijawab tanpa LLM, sehingga chatbot tetap berjalan walaupun semua layanan LLM gagal.

## Milestone Utama

| Tanggal | Milestone |
|---|---|
| 21 Nov | Kontrak data disepakati; definisi intent disepakati |
| 23 Nov | Kontrak API disepakati; dataset synthetic v1 diserahkan |
| 28 Nov | Dataset intent + split train/test diserahkan ke tim AE |
| 30 Nov | SLM terpilih |
| 3 Des | Dataset feedback, knowledge base, dan service SLM siap |
| 7 Des | `/predict-intent` memakai model asli |
| 10 Des | Alur end-to-end pertama dan routing intent di widget web dan Telegram berjalan; **titik putus scope WBS 8 dan 9** |
| 13 Des | Uji end-to-end menyeluruh selesai; batas sesi mentoring |
| 17 Des | Code freeze |
| 20 Des, 23.59 WIB | Pengumpulan Project Brief dan seluruh deliverable |

## Cara Memakai WBS Ini

- Tambahkan kolom **"ID WBS"** di tabel Jadwal Pengerjaan. Setiap baris jadwal merujuk ke ID Tingkat 3, misalnya `3.2.2, 4.2.2`.
- Pastikan seluruh isi tabel **Cakupan Proyek** muncul di WBS, dan tidak ada pekerjaan di WBS yang berada di luar cakupan. WBS 8 dan 9 dicantumkan sebagai fitur tambahan (Side Quest), begitu pula reminder H-1 (4.7.5). Chatbot dengan routing intent (3.2.6, 4.7, 4.8, 6.4.2) wajib karena memuat model AI utama.
- **PJ** bertanggung jawab atas hasil paket kerja; **Pendukung** memberi masukan atau membantu sebagian pekerjaan.
- WBS menjawab *apa saja yang dikerjakan*; jadwal menjawab *kapan dan oleh siapa*.
