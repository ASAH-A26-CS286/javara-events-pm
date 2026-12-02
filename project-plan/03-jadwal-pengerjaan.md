# C. Jadwal Pengerjaan

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. Kondisi aktual dilacak di WBS Notion.

**Keterangan:** M1 = 20–26 Nov · M2 = 27 Nov–3 Des · M3 = 4–10 Des · M4 = 11–20 Des. Empat kolom pertama mengikuti template; kolom **ID WBS** di ujung kanan merujuk ke paket kerja Tingkat 3 di WBS v3.2. Format penanggung jawab: **PJ (Pendukung)**. Pengujian fungsional dimulai bertahap sejak Minggu 2, setiap kali fitur selesai dikembangkan.

---

## Jadwal

### Minggu 1 · 20–26 November

| Waktu | Pekerjaan | Hasil yang ditargetkan | Penanggung jawab (Pendukung) | ID WBS |
|---|---|---|---|---|
| 20–22 Nov | Setup Notion task board; setup GitHub organization, 4 repo privat, team, aturan branch | Semua anggota punya akses repo; board berisi tugas M1 | Naufal / AE | 1.1.1, 1.1.2 |
| ≤21 Nov | Kontrak data: nama kolom, tipe, satuan, aturan nilai dataset synthetic (event, pendaftaran, kehadiran, feedback) | Kontrak data disepakati BE, DS, AE | Krisna / DS (Bardana, Aminadab) | 1.1.4 |
| ≤21 Nov | Definisi 5 intent, aturan routing per kanal (web dan Telegram), kontrak `/chat` | Definisi intent disepakati sebagai dasar dataset intent | Aminadab / AE (Bardana) | 6.2.1 |
| ≤23 Nov | Kontrak API BE ↔ AI service: `/predict-intent`, `/predict-sentiment`, `/generate-*`, `/chat` (kanal + konteks event), endpoint data dashboard | Kontrak API disepakati (endpoint, request/response, kode error) | Bardana / FS (Naufal, Aminadab, Krisna) | 1.1.3 |
| 20–26 Nov | Design system berbasis shadcn/ui, dokumen alasan desain, mockup halaman peserta (termasuk widget "Tanya Javara") dan admin (termasuk panel feedback), mobile & desktop | Mockup *high-fidelity* di Figma + dokumen alasan desain | Farrel / FS | 2.1.1–2.1.3, 2.2.1, 2.2.2 |
| 20–26 Nov | Setup Vite, React, React Router, Tailwind CSS, shadcn/ui, Axios; layout responsif; halaman daftar & detail event | Halaman daftar & detail event tampil dengan status loading/sukses/gagal | Farrel / FS | 3.1.1, 3.1.2, 3.2.1 |
| 20–26 Nov | Setup Express, PostgreSQL, Prisma, Joi; skema 8 tabel; migrasi & seed dari dataset v1 (24–26 Nov); API CRUD event; pengelolaan secret | API CRUD event berjalan lokal dengan data seed; tidak ada secret di repo | Bardana / FS | 4.1.1–4.1.3, 4.2.1, 4.3.2 |
| 20–23 Nov | Rancang asumsi dan buat data synthetic ≥300 event beserta pendaftaran, kehadiran, dan teks feedback; kamus data | Dataset v1 berlabel "synthetic" + kamus data diserahkan ≤23 Nov | Krisna / DS | 5.1.1, 5.1.2 |
| 24–25 Nov | Assessing kualitas dan struktur data | Laporan hasil assessing | Krisna / DS | 5.2.1 |
| 20–26 Nov | Peran data dalam solusi, pertanyaan bisnis, definisi 5 metrik (*fill*, *attendance*, *achievement*, *no-show*, *positive feedback rate*) | Dokumen pertanyaan bisnis & metrik | Zaky / DS | 5.3.1 |
| 20–26 Nov | Ringkasan profil brand Javara dari info publik; prompt template + *few-shot* caption | Script generate caption berjalan lokal dari data event contoh | Naufal / AE | 7.1.1, 7.1.2 |
| 20–26 Nov | Setup service FastAPI `javara-events-ai` + mock `/predict-intent`, `/predict-sentiment`, `/chat` sesuai kontrak; template layout 4:5 & 9:16 | Mock dapat dipanggil BE; template layout siap | Aminadab / AE | 6.1.1, 7.2.1 |

### Minggu 2 · 27 November – 3 Desember

| Waktu | Pekerjaan | Hasil yang ditargetkan | Penanggung jawab (Pendukung) | ID WBS |
|---|---|---|---|---|
| 26–27 Nov | Cleaning + log (duplikat, kosong, hadir > pendaftar, normalisasi lokasi) | Dataset bersih + log cleaning | Krisna / DS | 5.2.2 |
| 22–28 Nov | Dataset intent berlabel synthetic (≥100 contoh per intent) + split train/test tanpa kebocoran + kamus data | Dataset intent diserahkan ke AE **≤28 Nov** | Krisna / DS (Aminadab) | 5.5.1 |
| 29 Nov–3 Des | Dataset feedback berlabel synthetic (positif/negatif, ≥150 per kelas) + split tanpa kebocoran + kamus data | Dataset feedback siap **≤3 Des** | Krisna / DS | 5.5.2 |
| 27 Nov–3 Des | EDA dan analisis pertanyaan bisnis, termasuk Kemang vs lokasi mitra dan feedback per tema/kolaborator; prototipe dashboard | Jawaban pertanyaan bisnis + dashboard v1 dengan data dummy | Zaky / DS | 5.3.2, 5.4.1 |
| ≤3 Des | Knowledge base dari info publik Javara + FAQ event dummy, dengan sumber per dokumen | Knowledge base siap untuk RAG | Zaky / DS | 5.5.3 |
| 29 Nov–4 Des | Preprocessing teks + cek keseimbangan kelas (29–30 Nov); baseline Naive Bayes (1 Des); latih TF-IDF + Logistic Regression & Linear SVM (2–4 Des) | Notebook preprocessing + F1-macro baseline dan 2 model | Aminadab / AE (Naufal) | 6.2.2, 6.2.3, 6.3.1 |
| 27 Nov–3 Des | Penempelan teks event dengan Pillow (auto-wrap, font adaptif, lapisan gelap) | Gambar 4:5 & 9:16 dengan teks terbaca | Aminadab / AE | 7.2.4 |
| 27 Nov–3 Des | Prompt background; routing model gambar; endpoint `/generate-caption` & `/generate-image`; generate ulang, batas generate, fallback caption | Endpoint generator dapat dipanggil BE; fallback berjalan | Naufal / AE (Aminadab) | 7.2.2, 7.2.3, 7.3.1, 7.3.2 |
| ≤30 Nov | Pilih SLM: uji 2 kandidat model 1–4B terkuantisasi pada 5 pertanyaan contoh (bahasa Indonesia, latensi CPU, ukuran) | SLM terpilih dan alasannya tercatat | Naufal / AE | 8.2.1 |
| ≤3 Des | Service `javara-events-slm` (Ollama, model di dalam image) di Cloud Run, hanya bisa dipanggil AI service | SLM online dan dapat dipanggil `javara-events-ai` | Naufal / AE | 8.2.2 |
| 27 Nov–3 Des | Deploy `javara-events-ai` versi awal (mock + generator) ke Cloud Run; deploy Cloud Storage | AI service online; bucket siap dipakai BE | Naufal / AE (Bardana) | 6.4.3, 10.2.4 |
| 27 Nov–3 Des | Form pendaftaran; login admin; form buat/ubah event; daftar pendaftar & tandai hadir; integrasi FE ↔ BE | Alur pendaftaran → kehadiran berjalan di UI | Farrel / FS (Bardana) | 3.2.2, 3.3.1, 3.3.2, 3.3.3, 10.1.1 |
| 27 Nov–3 Des | API pendaftaran + Joi + cegah daftar ganda; API kehadiran; Swagger; autentikasi admin; API key internal BE → AI; penghubung generator; bucket + service account | Endpoint inti lolos uji input valid & tidak valid di Swagger | Bardana / FS | 4.2.2–4.2.4, 4.3.1, 4.3.3, 4.4.2, 4.5.1 |
| 27 Nov–3 Des | Bot Telegram, webhook + secret, penautan *deep link*, opt-in & `/stop` | Peserta dapat menautkan dan melepas akun Telegram | Bardana / FS | 4.7.1–4.7.4 |
| 27 Nov–3 Des | Uji endpoint fitur M1–M2 lewat Swagger (CRUD event, pendaftaran, kehadiran, login), termasuk input kosong, salah format, dan tanpa token | Hasil uji di tab Test Cases; bug tercatat sebagai GitHub Issue | Krisna / DS (Bardana) | 11.1.1 |
| 27 Nov–3 Des | Uji UI fitur M1–M2 (daftar & detail event, form pendaftaran, login, form event, tandai hadir) dan pesan umpan balik | Hasil uji di tab Test Cases; bug tercatat sebagai GitHub Issue | Zaky / DS (Farrel) | 11.1.2 |

### Minggu 3 · 4–10 Desember

| Waktu | Pekerjaan | Hasil yang ditargetkan | Penanggung jawab (Pendukung) | ID WBS |
|---|---|---|---|---|
| 4–5 Des | *Hyperparameter tuning* (`RandomizedSearchCV` + CV pada data train) dan augmentasi teks | Catatan F1-macro sebelum/sesudah tuning & augmentasi | Naufal / AE (Aminadab) | 6.3.2 |
| 5–6 Des | Ambang confidence; uji pada data uji tersisih (F1-macro + *confusion matrix*); tabel perbandingan & alasan pemilihan | Model intent terpilih beserta buktinya | Aminadab / AE (Naufal) | 6.3.3, 6.3.4 |
| ≤8 Des | `/predict-intent` memakai model terpilih (≤7 Des); `/chat` dengan routing intent, `info_javara` sementara dijawab template (6–8 Des) | `/predict-intent` memakai model asli **≤7 Des**; `/chat` berjalan | Aminadab / AE | 6.4.1, 6.4.2 |
| 4–8 Des | Preprocessing (pakai ulang pipeline intent) + cek kelas; latih & bandingkan 2 model sentimen; tuning ringan; `/predict-sentiment` | `/predict-sentiment` memakai model asli **≤8 Des**; F1 tercatat | Krisna / DS (Aminadab) | 9.1.1–9.1.3, 9.2.1 |
| 4–8 Des | Chunking + embedding + indeks ChromaDB; prompt RAG terstruktur, diuji di SLM dan Gemini | RAG menjawab dari knowledge base | Naufal / AE | 8.1.1, 8.1.2 |
| 8–10 Des | `info_javara` di `/chat` memanggil RAG; fallback SLM → Gemini → template, model terpakai dan latensi dicatat | Chatbot menjawab info Javara lewat RAG; fallback berjalan | Aminadab / AE (Naufal) | 8.3.1, 8.3.2 |
| 4–10 Des | Dokumentasi `/docs` seluruh endpoint AI; rubrik & ambang evaluasi draft | `/docs` lengkap; rubrik disepakati | Naufal / AE | 7.3.3, 7.4.1 |
| 4–10 Des | Penilaian 10 event uji oleh 2 penilai | Tabel skor evaluasi draft | Aminadab / AE (Naufal) | 7.4.2 |
| 4–10 Des | Deploy FE (Firebase), BE (Cloud Run), database (Cloud SQL), Cloud Scheduler (reminder H-1 & feedback H+1), *budget alert*, AI service versi final | Aplikasi dapat dibuka di browser dan HP; biaya terpantau | Naufal / AE (Farrel, Bardana) | 10.2.1–10.2.3, 10.2.5, 10.2.6, 6.4.3 |
| 4–10 Des | Halaman sukses + Telegram; widget "Tanya Javara" (≤9 Des); UI generator (pratinjau, sunting, generate ulang, salin, unduh); UI dashboard + filter; panel feedback | Widget chat, generator, dan dashboard dapat dipakai dari UI | Farrel / FS (Zaky, Krisna, Aminadab) | 3.2.3–3.2.6, 3.4.1, 3.4.2, 3.5.1, 3.5.2 |
| 4–10 Des | Penghubung `/predict-sentiment` + backfill; riwayat draft; penanganan error/timeout/kuota; upload gambar & signed URL; API agregasi dashboard & daftar feedback; endpoint chat publik + rate limit; integrasi BE ↔ AI service | Draft, dashboard, feedback, dan chat web tersaji lewat API | Bardana / FS (Krisna, Aminadab) | 4.4.1, 4.4.3, 4.4.4, 4.5.2–4.5.5, 4.6.1, 4.6.2, 4.8.1, 10.1.2 |
| 4–10 Des | Job reminder H-1; penerusan pesan ke `/chat`; penanganan gagal kirim; job feedback H+1; penyimpanan balasan feedback | Pengingat dan permintaan feedback terkirim satu kali ke peserta yang tertaut | Bardana / FS | 4.7.5–4.7.9 |
| 8–10 Des | Integrasi kanal chat (widget web dan Telegram) ↔ BE ↔ `/chat` | Routing intent berjalan di kedua kanal | Bardana / FS (Aminadab, Farrel) | 10.1.3 |
| 4–10 Des | Temuan & rekomendasi + pernyataan batasan; dashboard terhubung ke data aplikasi; isi teks halaman bantuan (≤10 Des) | Dashboard final terintegrasi; teks bantuan siap | Zaky / DS (Krisna) | 5.3.3, 5.4.2, 3.6.1 |
| 8–10 Des | Lanjutan uji endpoint untuk fitur M3 (Swagger), uji upload/unduh & signed URL, uji Telegram (dimulai setelah `/predict-sentiment` selesai) | Hasil uji di tab Test Cases; bug tercatat sebagai GitHub Issue | Krisna / DS (Bardana) | 11.1.1, 11.1.3, 11.1.4 |
| 4–10 Des | Lanjutan uji UI untuk fitur M3 (termasuk widget chat) & pesan umpan balik; validasi angka dashboard; cek akses lewat HP | Hasil uji di tab Test Cases | Zaky / DS (Farrel) | 11.1.2, 11.2.1, 10.2.7 |
| 6–10 Des | Rekap uji model intent dan sentimen pada data uji tersisih | Tabel metrik kedua model | Aminadab / AE (Krisna) | 11.2.2 |
| **10 Des** | Alur *end-to-end* pertama berjalan — **titik putus scope WBS 8 dan 9** | Satu event berjalan dari pembuatan hingga dashboard | Semua anggota | 10.1.4 |

### Minggu 4 · 11–20 Desember

| Waktu | Pekerjaan | Hasil yang ditargetkan | Penanggung jawab (Pendukung) | ID WBS |
|---|---|---|---|---|
| ≤12 Des | Halaman `/bantuan` + petunjuk kontekstual | Halaman bantuan tampil di aplikasi | Farrel / FS | 3.6.2 |
| 11–12 Des | Alur feedback: job H+1 → balasan peserta → `/predict-sentiment` → panel feedback | Feedback tampil di dashboard beserta sentimennya | Bardana / FS (Krisna) | 10.1.5 |
| 11–12 Des | Uji RAG 15 pertanyaan (SLM vs Gemini: ketepatan, halusinasi, latensi); uji 10 pertanyaan di luar konteks | Tabel hasil uji chatbot | Zaky / DS (Naufal, Aminadab) | 8.4.1, 8.4.2 |
| 11–13 Des | Uji *end-to-end* menyeluruh | Laporan pengujian | Semua anggota (koordinator Aminadab) | 11.3.1 |
| 14–15 Des | Uji HP/browser & skenario API gagal (termasuk SLM lambat atau mati); uji kemudahan penggunaan dengan 2–3 orang di luar tim | Catatan kendala pengguna dan daftar perbaikan | Semua anggota; uji kemudahan: Zaky / DS | 11.3.2, 11.3.3 |
| 14–17 Des | Perbaikan bug oleh pembuat kode & uji ulang; rekap hasil uji chatbot | Semua issue prioritas tinggi tertutup; **code freeze 17 Des** | Semua anggota; rekap: Aminadab / AE | 11.3.4, 11.2.3 |
| 14–17 Des | Dokumentasi arsitektur & skema DB; README web, api, data, ai | README lengkap di 4 repo | Bardana (12.1.1, 12.1.3), Farrel (12.1.2), Krisna (12.1.4), Aminadab (12.1.5) | 12.1.1–12.1.5 |
| 14–17 Des | Panduan peserta & admin; keterbatasan solusi & rekomendasi | Panduan pengguna (peserta dan admin) + bagian keterbatasan | Zaky (12.2.1), Krisna (12.2.2), Semua (12.2.3) | 12.2.1–12.2.3 |
| 18–19 Des | Penyusunan Project Brief; rekaman dan editing video demo (≤10 menit) | Project Brief & video presentasi final | Semua anggota | 12.3.1, 12.3.2 |
| 20 Des, 23.59 WIB | Pengumpulan seluruh deliverable | Seluruh deliverable terkumpul | Naufal / AE | 12.3.3 |

---

## Milestone

| Tanggal | Milestone |
|---|---|
| 21 Nov | Kontrak data disepakati; definisi intent disepakati |
| 23 Nov | Kontrak API disepakati; dataset synthetic v1 diserahkan |
| 28 Nov | Dataset intent + split train/test diserahkan ke tim AE |
| 30 Nov | SLM terpilih |
| 3 Des | Dataset feedback, knowledge base, dan service SLM siap |
| 7 Des | `/predict-intent` memakai model asli |
| 10 Des | Alur *end-to-end* pertama dan routing intent di widget web dan Telegram berjalan; **titik putus scope WBS 8 dan 9** |
| 13 Des | Uji *end-to-end* menyeluruh selesai; batas sesi mentoring |
| 17 Des | Code freeze |
| 20 Des, 23.59 WIB | Pengumpulan Project Brief dan seluruh deliverable |

## Agenda program yang perlu diikuti (di luar WBS)

| Tanggal | Agenda | Catatan |
|---|---|---|
| 23 Nov – 13 Des | Sesi mentoring bersama Advisor | Kehadiran sesi wajib masuk nilai partisipasi individu |
| 2 Des & 16 Des, 15.00–17.00 WIB | Capstone Briefing 2 & 3 | – |
| 4–6 Des (batas 6 Des, 23.59 WIB) | Laporan Kemajuan / Checkpoint 2 | Diisi setiap anggota |
| 20–22 Des (batas 22 Des, 17.00 WIB) | 360 Feedback | Diisi setiap anggota |
