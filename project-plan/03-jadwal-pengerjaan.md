# C. Jadwal Pengerjaan — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Ditambah kolom **ID WBS** sesuai instruksi "Cara Memakai WBS". Setiap baris merujuk ke paket kerja Tingkat 3.
> - Baris Krisna Minggu 1 yang **salah salin** (berisi pekerjaan BE) diganti dengan kontrak data dan data synthetic.
> - Urutan model diperbaiki: preprocessing dan baseline dimulai **setelah dataset fitur diserahkan 28 Nov** (bukan Minggu 1).
> - Seluruh deploy dipindah ke **Naufal** (WBS v2.2), dengan platform Cloud Run, Cloud SQL, Firebase, dan Cloud Storage.
> - Ditambah pekerjaan yang belum ada: kontrak data dan API, Telegram, storage gambar, Swagger, halaman bantuan, *hyperparameter tuning*, chatbot, uji kemudahan penggunaan.
> - Baris 18–19 Des diperbaiki (sebelumnya sama dengan 14–17 Des).
> - Format PJ: **PJ (Pendukung)**.

**Keterangan:** M1 = 20–26 Nov · M2 = 27 Nov–3 Des · M3 = 4–10 Des · M4 = 11–20 Des

---

## Jadwal

### Minggu 1 · 20–26 November

| Waktu | ID WBS | Pekerjaan | Hasil yang ditargetkan | PJ (Pendukung) |
|---|---|---|---|---|
| 20–22 Nov | 1.1.3, 1.1.4 | Setup GitHub organization, 4 repo privat, team, aturan branch; setup Notion task board | Semua anggota punya akses repo; board berisi tugas M1 | Naufal / AE |
| ≤21 Nov | 1.1.2 | Kontrak data: nama kolom, tipe, satuan, aturan nilai dataset synthetic | Kontrak data disepakati BE, DS, AE | Krisna / DS (Bardana, Aminadab) |
| ≤23 Nov | 1.1.1 | Kontrak API BE ↔ AI service: `/predict`, `/generate-*`, `/chat`, endpoint data dashboard | Kontrak API disepakati (endpoint, request/response, kode error) | Bardana / FS (Naufal, Aminadab, Krisna) |
| 20–26 Nov | 2.1.1, 2.1.2, 2.2.1, 2.2.2 | Design system berbasis shadcn/ui, dokumen alasan desain, mockup halaman peserta dan admin (mobile & desktop) | Mockup *high-fidelity* di Figma + dokumen alasan desain | Farrel / FS |
| 20–26 Nov | 3.1.1, 3.1.2, 3.2.1 | Setup Vite, React, React Router, Tailwind CSS, shadcn/ui, Axios; layout responsif; halaman daftar & detail event | Halaman daftar & detail event tampil dengan status loading/sukses/gagal | Farrel / FS |
| 20–26 Nov | 4.1.1, 4.1.2, 4.1.3, 4.2.1, 4.3.2 | Setup Express, PostgreSQL, Prisma, Joi; skema 7 tabel; migrasi & seed dari dataset v1 (24–26 Nov); API CRUD event; pengelolaan secret | API CRUD event berjalan lokal dengan data seed; tidak ada secret di repo | Bardana / FS |
| 20–23 Nov | 5.1.1, 5.1.2 | Rancang asumsi dan buat data synthetic ≥300 event beserta pendaftaran & kehadiran; kamus data | Dataset v1 berlabel "synthetic" + kamus data diserahkan ≤23 Nov | Krisna / DS |
| 24–25 Nov | 5.2.1 | Assessing kualitas dan struktur data | Laporan hasil assessing | Krisna / DS |
| 20–26 Nov | 5.3.1 | Peran data dalam solusi, pertanyaan bisnis, definisi metrik (*fill*, *attendance*, *achievement*, *no-show rate*) | Dokumen pertanyaan bisnis & metrik | Zaky / DS |
| 20–26 Nov | 8.1.1, 8.1.2 | Ringkasan profil brand Javara dari info publik; prompt template + *few-shot* caption | Script generate caption berjalan lokal dari data event contoh | Naufal / AE |
| 20–26 Nov | 6.1.1, 8.2.1 | Setup service FastAPI `javara-events-ai` + mock `/predict` sesuai kontrak; template layout 4:5 & 9:16 | Mock `/predict` dapat dipanggil BE; template layout siap | Aminadab / AE |

### Minggu 2 · 27 November – 3 Desember

| Waktu | ID WBS | Pekerjaan | Hasil yang ditargetkan | PJ (Pendukung) |
|---|---|---|---|---|
| 26–28 Nov | 5.2.2, 5.2.3 | Cleaning + log (duplikat, kosong, hadir > pendaftar, normalisasi lokasi); dataset fitur + pembagian train/test | Dataset bersih + log; dataset fitur diserahkan ke AE **≤28 Nov** | Krisna / DS |
| ≤3 Des | 7.1.2 | Dataset ucapan berlabel synthetic (±60 contoh per intent) + kamus data | Dataset intent siap | Krisna / DS |
| 27 Nov–3 Des | 5.3.2, 5.4.1 | EDA dan analisis pertanyaan bisnis, termasuk Kemang vs lokasi mitra; prototipe dashboard | Jawaban pertanyaan bisnis + dashboard v1 dengan data dummy | Zaky / DS |
| ≤3 Des | 7.1.3 | Knowledge base dari info publik Javara + FAQ event dummy, dengan sumber per dokumen | Knowledge base chatbot siap | Zaky / DS |
| ≤28 Nov | 7.1.1 | Definisi 5 intent, aturan routing, kontrak `/chat` | Definisi intent disepakati | Aminadab / AE (Bardana) |
| 29 Nov–2 Des | 6.2.1, 6.2.2, 6.3.1 | Preprocessing (29–30 Nov); baseline Linear Regression (1 Des); mulai latih Random Forest & Gradient Boosting (2 Des) | Notebook preprocessing + MAE & R² baseline | Aminadab / AE (Naufal) |
| 27 Nov–3 Des | 8.2.4 | Penempelan teks event dengan Pillow (auto-wrap, font adaptif, lapisan gelap) | Gambar 4:5 & 9:16 dengan teks terbaca | Aminadab / AE |
| 27 Nov–3 Des | 8.2.2, 8.2.3, 8.3.1, 8.3.2 | Prompt background; routing model gambar; endpoint `/generate-caption` & `/generate-image`; generate ulang, batas generate, fallback caption | Endpoint generator dapat dipanggil BE; fallback berjalan | Naufal / AE (Aminadab) |
| 27 Nov–3 Des | 6.4.2, 9.2.4 | Deploy `javara-events-ai` versi awal (mock + generator) ke Cloud Run; deploy Cloud Storage | AI service online; bucket siap dipakai BE | Naufal / AE (Bardana) |
| 27 Nov–3 Des | 3.2.2, 3.3.1, 3.3.2, 3.3.3, 9.1.1 | Form pendaftaran + centang Telegram; login admin; form buat/ubah event + estimasi; daftar pendaftar & tandai hadir; integrasi FE ↔ BE | Alur pendaftaran → kehadiran berjalan di UI | Farrel / FS (Bardana) |
| 27 Nov–3 Des | 4.2.2, 4.2.3, 4.2.4, 4.3.1, 4.3.3, 4.4.1, 4.5.1 | API pendaftaran + Joi + cegah daftar ganda; API kehadiran; Swagger; autentikasi admin; API key internal BE → AI; penghubung generator; bucket + service account | Endpoint inti lolos uji input valid & tidak valid di Swagger | Bardana / FS |
| 27 Nov–3 Des | 4.7.1–4.7.4 | Bot Telegram, webhook + secret, penautan *deep link*, opt-in & `/stop` | Peserta dapat menautkan dan melepas akun Telegram | Bardana / FS |

### Minggu 3 · 4–10 Desember

| Waktu | ID WBS | Pekerjaan | Hasil yang ditargetkan | PJ (Pendukung) |
|---|---|---|---|---|
| 2–7 Des | 6.3.1, 6.3.3, 6.4.1 | Selesai latih ≥2 model; tabel perbandingan & alasan pemilihan (5–6 Des); `/predict` memakai model terpilih | `/predict` memakai model asli **≤7 Des** | Aminadab / AE (Naufal) |
| 4–5 Des | 6.3.2 | *Hyperparameter tuning* (`RandomizedSearchCV` + CV pada data train) | Catatan MAE & R² sebelum/sesudah tuning | Naufal / AE (Aminadab) |
| 4–10 Des | 7.2.1–7.2.3, 7.4.1, 7.4.2, 7.5.1 | Preprocessing teks; latih & bandingkan 2 model intent; ambang confidence; endpoint `/chat`; fallback `/chat`; uji F1-macro | `/chat` berjalan; F1-macro & *confusion matrix* tercatat | Aminadab / AE |
| 4–8 Des | 7.3.1, 7.3.2 | Chunking + embedding + indeks ChromaDB; prompt RAG (Gemini, cadangan Claude) | RAG menjawab dari knowledge base | Naufal / AE |
| 4–10 Des | 8.3.3, 8.4.1 | Dokumentasi `/docs` seluruh endpoint AI; rubrik & ambang evaluasi draft | `/docs` lengkap; rubrik disepakati | Naufal / AE |
| 4–10 Des | 8.4.2, 10.2.2 | Penilaian 10 event uji oleh 2 penilai; uji model prediksi pada data uji tersisih | Tabel skor evaluasi draft; hasil uji model | Aminadab / AE (Naufal) |
| 4–10 Des | 9.2.1, 9.2.2, 9.2.3, 9.2.5, 6.4.2 | Deploy FE (Firebase), BE (Cloud Run), database (Cloud SQL), Cloud Scheduler, AI service versi final | Aplikasi dapat dibuka di browser dan HP | Naufal / AE (Farrel, Bardana) |
| 4–10 Des | 3.2.3, 3.4.1, 3.4.2, 3.5.1, 9.1.1 | Halaman sukses + Telegram; UI generator (pratinjau, sunting, generate ulang, salin, unduh); UI dashboard + filter | Fitur generator & dashboard dapat dipakai dari UI | Farrel / FS (Zaky) |
| 4–10 Des | 4.4.2–4.4.4, 4.5.2–4.5.5, 4.6.1, 9.1.2 | Penghubung `/predict`; riwayat draft; penanganan error/timeout/kuota; upload gambar & signed URL; API agregasi dashboard; integrasi BE ↔ AI service | Estimasi, draft, dan dashboard tersaji lewat API | Bardana / FS (Krisna, Aminadab) |
| 4–10 Des | 4.7.5–4.7.7 | Job reminder H-1, penerusan pesan ke `/chat`, penanganan gagal kirim | Pengingat H-1 terkirim satu kali ke pendaftar yang tertaut | Bardana / FS |
| 4–10 Des | 5.3.3, 5.4.2, 3.6.1 | Temuan & rekomendasi + pernyataan batasan; dashboard terhubung ke data aplikasi; isi teks halaman bantuan (≤10 Des) | Dashboard final terintegrasi; teks bantuan siap | Zaky / DS (Krisna) |
| 4–10 Des | 10.1.1, 10.1.3, 10.1.4 | Uji endpoint (Swagger), uji Telegram, uji upload/unduh & signed URL | Hasil uji di tab Test Cases; bug tercatat sebagai GitHub Issue | Krisna / DS (Bardana) |
| 4–10 Des | 10.1.2, 10.2.1, 9.2.6 | Uji UI & pesan umpan balik; validasi angka dashboard; cek akses lewat HP | Hasil uji di tab Test Cases | Zaky / DS (Farrel) |
| **10 Des** | 9.1.3 | Alur *end-to-end* pertama berjalan — **titik putus scope chatbot** | Satu event berjalan dari pembuatan hingga dashboard | Semua anggota |

### Minggu 4 · 11–20 Desember

| Waktu | ID WBS | Pekerjaan | Hasil yang ditargetkan | PJ (Pendukung) |
|---|---|---|---|---|
| ≤12 Des | 3.6.2 | Halaman `/bantuan` + petunjuk kontekstual | Halaman bantuan tampil di aplikasi | Farrel / FS |
| 11–12 Des | 9.1.4 | Integrasi Telegram ↔ BE ↔ `/chat` | Chatbot menjawab di Telegram | Bardana / FS (Aminadab) |
| 11–12 Des | 7.5.2, 7.5.3 | Uji RAG (15 pertanyaan) dan uji 10 pertanyaan di luar konteks | Tabel hasil uji chatbot | Zaky / DS (Naufal, Aminadab) |
| 11–13 Des | 10.3.1 | Uji *end-to-end* menyeluruh | Laporan pengujian | Semua anggota (koordinator Aminadab) |
| 14–15 Des | 10.3.2, 10.3.3 | Uji HP/browser & skenario API gagal; uji kemudahan penggunaan dengan 2–3 orang di luar tim | Catatan kendala pengguna dan daftar perbaikan | Semua anggota; uji kemudahan: Zaky / DS |
| 14–17 Des | 10.3.4, 10.2.3 | Perbaikan bug oleh pembuat kode & uji ulang; rekap hasil uji chatbot | Semua issue prioritas tinggi tertutup; **code freeze 17 Des** | Semua anggota; rekap: Aminadab / AE |
| 14–17 Des | 11.1.1–11.1.5 | Dokumentasi arsitektur & skema DB; README web, api, data, ai | README lengkap di 4 repo | Bardana (11.1.1, 11.1.3), Farrel (11.1.2), Krisna (11.1.4), Aminadab (11.1.5) |
| 14–17 Des | 11.2.1–11.2.3 | Panduan peserta & admin; keterbatasan solusi & rekomendasi | Panduan pengguna (peserta dan admin) + bagian keterbatasan | Zaky (11.2.1), Krisna (11.2.2), Semua (11.2.3) |
| 18–19 Des | 11.3.1, 11.3.2 | Penyusunan Project Brief; rekaman dan editing video demo (≤10 menit) | Project Brief & video presentasi final | Semua anggota |
| 20 Des, 23.59 WIB | 11.3.3 | Pengumpulan seluruh deliverable | Seluruh deliverable terkumpul | Naufal / AE |

---

## Milestone

| Tanggal | Milestone |
|---|---|
| 21 Nov | Kontrak data disepakati |
| 23 Nov | Kontrak API disepakati; dataset synthetic v1 diserahkan |
| 28 Nov | Dataset fitur + split train/test diserahkan ke AE; definisi intent disepakati |
| 3 Des | Dataset intent & knowledge base chatbot siap |
| 7 Des | `/predict` memakai model asli |
| 10 Des | Alur *end-to-end* pertama berjalan; titik putus scope chatbot |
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
