# 4. Checklist Teknis dan Bukti

**Acuan:** Dokumen Checklist Tech Stack ([tautan dokumen acuan])

## A. Main Quest (wajib, semua dicantumkan)

| LP / jenis quest | List Tech Stack | Status | Lokasi bukti |
|---|---|---|---|
| Full-stack / Main Quest | [MQ-FS-01] Aplikasi menyelesaikan satu permasalahan UMKM yang jelas dengan sasaran pengguna yang dapat diidentifikasi. | [Status] | [Tautan + bagian] |
| Full-stack / Main Quest | [MQ-FS-02] Minimal 2 fitur utama yang menyelesaikan permasalahan UMKM. | [Status] | [Tautan + bagian] |
| Full-stack / Main Quest | [MQ-FS-03] Aplikasi merespons aksi pengguna dengan hasil yang sesuai input. | [Status] | [Tautan + bagian] |
| Full-stack / Main Quest | [MQ-FS-04] Umpan balik jelas atas setiap aksi (berhasil, gagal, sedang diproses). | [Status] | [Tautan + bagian] |
| Full-stack / Main Quest | [MQ-FS-05] Mudah digunakan pelaku UMKM, dengan panduan yang jelas. | [Status] | [Tautan + bagian] |
| Full-stack / Main Quest | [MQ-FS-06] Dapat dibuka dan digunakan lewat browser, termasuk di ponsel, tanpa instalasi. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-01] README menjelaskan masalah yang diselesaikan model, pengguna sasaran, dan cara penanganan sebelumnya. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-02] Model AI dibangun dengan data dari tim Data Science. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-03] Tahapan preprocessing data sebelum digunakan model. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-04] Sumber setiap API, dataset, dan library dicantumkan di README. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-05] Fitur generatif AI dengan API model proprietary (mis. Gemini). | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-06] Perbandingan minimal 2 model/konfigurasi dengan metrik sama + tabel dan alasan pemilihan di README. | [Status] | [Tautan + bagian] |
| Gen AI / Main Quest | [MQ-AI-07] REST API (FastAPI/Flask) untuk serving model, diakses online oleh back-end. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-01] Identifikasi masalah UMKM dan peran data dalam solusi. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-02] Pertanyaan bisnis yang dapat dijawab melalui analisis data. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-03] Data wrangling lengkap: gathering, assessing, cleaning (atau hasil assessing jika tidak perlu cleaning). | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-04] Pengolahan & analisis data untuk menjawab pertanyaan bisnis, dengan penjelasan proses dan hasil. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-05] Temuan dan rekomendasi yang mudah dipahami dan relevan. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-06] Data/hasil analisis tersedia untuk anggota lain beserta cara penggunaannya. | [Status] | [Tautan + bagian] |
| Data Science / Main Quest | [MQ-DS-07] Pemeriksaan ketepatan data dan hasil analisis sebelum dipakai. | [Status] | [Tautan + bagian] |

## B. Side Quest (hanya yang dikerjakan)

| LP / jenis quest | List Tech Stack | Status | Lokasi bukti |
|---|---|---|---|
| Full-stack / Side Quest | [SQ-FS-01] Arsitektur decoupled (FE & BE terpisah) via Fetch/Axios. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-02] Module bundler (Vite/Webpack) untuk front-end. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-03] CSS framework + modern UI components. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-04] HTTP library (Axios). | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-05] Penyimpanan data persistent. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-06] RESTful API dengan Express, URL `/api/v1/resource`. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-07] Riwayat hasil inferensi Gen AI disimpan ke database. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-08a] Back-end menjadi penghubung ke layanan Gen AI (API key aman di server). | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-08b] Front-end menampilkan hasil Data Science (dashboard). | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-09] Schema validation (mis. Joi). | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-10] Penanganan kegagalan aplikasi & layanan AI/DS dengan pesan jelas. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-11] App mockup sebelum pengembangan. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-12] UI responsif dengan keputusan desain yang dapat dipertanggungjawabkan. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-13] Git & GitHub untuk seluruh perubahan kode. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-14] Kontrak API/format data disepakati sebelum pengembangan. | [Status] | [Tautan + bagian] |
| Full-stack / Side Quest | [SQ-FS-15] Deploy ke layanan gratis/free tier. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-01] Cek & tangani ketidakseimbangan kelas, dijelaskan di README. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-02] Teknik peningkatan kinerja (augmentasi, tuning) + pengaruhnya di README. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-03] Uji pada data uji tersisih dengan metrik sesuai (F1). | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-04] Model tambahan: klasifikasi sentimen feedback (positif/negatif). | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-05] Sistem RAG (generation + embedding + vector DB). | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-06] Model Main Quest sebagai klasifikasi intent (≥4 intent) yang mengarahkan alur. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-07] Prompt terstruktur (template, few-shot) sesuai gaya bahasa usaha. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-08] Chatbot menolak pertanyaan di luar konteks; diuji ≥10 pertanyaan, hasil di README. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-09] Kontrak API (endpoint, request/response, kode error) disepakati dengan Full-stack. | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-10] Penanganan input tidak valid & kegagalan layanan AI (lambat/kuota habis). | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-11] Integrasi ke kanal UMKM (Telegram). | [Status] | [Tautan + bagian] |
| Gen AI / Side Quest | [SQ-AI-12] Dokumentasi API yang bisa dicoba (Swagger/OpenAPI). | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-A01] Dashboard interaktif. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-A02] Indikator bisnis dan filter relevan. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-A03] Pembaruan data (unggah file / koneksi sumber data). | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-A04] Data primer UMKM diprioritaskan; jika tidak ada, dummy/publik yang sesuai karakteristik. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-A05] Dashboard terintegrasi ke aplikasi web. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-B01] Kebutuhan & format data disepakati dengan Gen AI; data dummy berlabel jelas. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-B02] Pelabelan / transformasi / feature engineering untuk model. | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-B03] Kamus data (data dictionary). | [Status] | [Tautan + bagian] |
| Data Science / Side Quest | [SQ-DS-B04] Split train/test dan pencegahan kebocoran data. | [Status] | [Tautan + bagian] |
| [LP] / Side Quest | [Item lain yang dikerjakan] | [Status] | [Tautan + bagian] |
