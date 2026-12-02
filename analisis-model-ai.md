# Analisis Jumlah Model AI untuk Memenuhi Semua Main Quest & Side Quest

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. Kondisi aktual dilacak di WBS Notion dan repo `ai`.
>
> Sumber: [04-tech-stack-checklist.md](guidebook/04-tech-stack-checklist.md). ID quest di dokumen ini mengikuti ID di checklist tersebut.
>
> **Catatan:** Daftar quest per model berbasis checklist. Bagian **Output akhir** tiap model sudah disesuaikan dengan use case Javara ([01-javara-use-case.md](use-case/01-javara-use-case.md)). Dokumen ini sudah disinkronkan dengan [wbs.md](wbs.md) v3.2; nomor WBS tiap model tercantum di judul bagiannya.

---

## Ringkasan

| Jenis | Jumlah | Model | WBS |
|---|---|---|---|
| **Diskriminatif / prediktif** (dilatih sendiri) | **2 dibangun, 1 ditunda** | 1. Klasifikasi intent chatbot Telegram (model AI utama) · 2. Klasifikasi sentimen feedback peserta · 3. Model prediksi bisnis (ditunda) | 6 · 9 · – |
| **Generatif** (pakai model jadi, tidak dilatih) | **3** | 1. LLM generator konten promosi event (use case Javara) · 2. LLM lewat API proprietary (Gemini), sebagai cadangan RAG · 3. SLM open-source yang di-host sendiri, sebagai generator utama RAG | 7 · 8.3.2 · 8.2 |
| **Pendukung** (bukan diskriminatif, bukan generatif) | 1 | Model embedding untuk RAG | 8.1.1 |

Jika hanya mengejar Main Quest, cukup **1 diskriminatif + 1 generatif**: model AI utama ([MQ-AI-02]) dan fitur generatif berbasis API ([MQ-AI-05]). Generator konten promosi event tetap wajib karena merupakan MVP use case Javara.

---

## Diskriminatif

### 1. Klasifikasi Intent (model AI utama) · WBS 6

Model ini wajib dibangun sendiri. Model jadi dari TensorFlow Hub/sejenisnya ([MQ-AI-L01]), model dari layanan API sebagai pengganti ([MQ-AI-L02]), dan AutoML ([MQ-AI-L03]) tidak boleh dipakai.

- **Main Quest Gen AI:**
  - **[MQ-AI-01]** README menjelaskan masalah, pengguna sasaran, dan cara masalah ditangani sebelum ada solusi
  - **[MQ-AI-02]** Model disesuaikan dengan data dari tim DS
  - **[MQ-AI-03]** Ada tahap preprocessing
  - **[MQ-AI-04]** Sumber data dicantumkan di README
  - **[MQ-AI-06]** Membandingkan minimal 2 model/konfigurasi dengan metrik yang sama, lalu menulis tabel dan alasan pemilihannya
  - **[MQ-AI-07]** Disajikan lewat REST API FastAPI/Flask
- **Side Quest Gen AI, Pengembangan Model:**
  - **[SQ-AI-01]** Cek keseimbangan kelas
  - **[SQ-AI-02]** Augmentasi atau tuning hyperparameter
  - **[SQ-AI-03]** Uji pada data uji yang disisihkan dengan F1-score
- **Side Quest Gen AI, Fitur Generatif:**
  - **[SQ-AI-06]** Minimal 4 intent, dan hasilnya mengarahkan alur (tanya produk → RAG, keluhan → pemilik usaha)
- **Side Quest Gen AI, Penyajian:**
  - **[SQ-AI-09]** Kontrak API disepakati dengan tim Full-stack
  - **[SQ-AI-10]** Input tidak valid ditangani
  - **[SQ-AI-11]** Terhubung ke Telegram/WhatsApp
  - **[SQ-AI-12]** Ada Swagger untuk `POST /predict-intent`
- **Side Quest DS b, Penyediaan Data:**
  - **[SQ-DS-B01]** Kebutuhan dan format data disepakati dengan tim Gen AI
  - **[SQ-DS-B02]** Pelabelan data intent
  - **[SQ-DS-B03]** Kamus data
  - **[SQ-DS-B04]** Pembagian train/test tanpa kebocoran data

> **Output akhir (Javara):** Model klasifikasi intent 5 kelas di endpoint `POST /predict-intent` (dipanggil di dalam `/chat`) dengan response `{ intent, confidence }`. Model ini menjadi *router* chatbot "Tanya Javara" di dua kanal: widget chat di website dan bot Telegram (bot yang sama dengan reminder H-1):
>
> | Intent | Contoh pesan | Dijawab oleh | Pakai LLM? |
> |---|---|---|---|
> | `tanya_event` | "Kelas masak minggu ini jam berapa?" | Data event dari BE (jadwal, lokasi, sisa kuota) | Tidak |
> | `cara_daftar` | "Gimana cara daftarnya?" | Template + tautan pendaftaran | Tidak |
> | `info_javara` | "Toko Kemang buka sampai jam berapa?" | RAG | Ya |
> | `hubungi_admin` | "Saya mau batal ikut" | Diteruskan ke grup Telegram admin | Tidak |
> | `di_luar_konteks` | "Siapa presiden Indonesia?" | Penolakan sopan | Tidak |
>
> - Jika confidence di bawah ambang, bot bertanya balik atau menganggap pesan sebagai `di_luar_konteks`.
> - `chat_id` sudah tertaut ke data pendaftaran, jadi pertanyaan `tanya_event` tanpa nama event otomatis merujuk ke event yang diikuti peserta. Tidak perlu model ekstraksi entitas.
> - Hanya 1 dari 5 intent yang memakai LLM. Kuota API jadi hemat, dan bot tetap berjalan saat layanan LLM bermasalah.

### 2. Klasifikasi Sentimen Feedback Peserta · WBS 9

- **[SQ-AI-04]** Model tambahan dengan minimal 2 kelas (positif/negatif), hasilnya tampil di web atau dasbor
- **[SQ-AI-01]**, **[SQ-AI-02]**, **[SQ-AI-03]** Pengembangan model (cek keseimbangan kelas, augmentasi/tuning, uji F1) sebaiknya diterapkan juga
- **[SQ-DS-A02]** Hasil sentimen bisa jadi indikator di dasbor
- **[SQ-DS-B01]**, **[SQ-DS-B02]** Penyediaan dan pelabelan data ulasan

> **Output akhir (Javara):** Model klasifikasi sentimen (positif/negatif) untuk **feedback peserta setelah event**, disajikan lewat endpoint `POST /predict-sentiment`.
>
> - **Pengumpulan:** pada H+1 setelah event, bot Telegram bertanya *"Bagaimana kesan kamu di event X?"*. Fitur ini memakai ulang job dan penautan Telegram dari reminder H-1.
> - **Pemisahan dari chatbot:** setelah pertanyaan feedback terkirim, balasan berikutnya dari `chat_id` itu ditandai sebagai feedback dan tidak diteruskan ke `/chat`. Tanpa penanda ini, model intent akan salah membaca kalimat kesan sebagai pertanyaan.
> - **Tampilan:** dasbor menampilkan **% feedback positif per event** di samping target, pendaftar, dan kehadiran, beserta contoh feedback negatif sebagai bahan perbaikan event berikutnya.

### 3. Model Prediksi Bisnis — ditunda (catatan untuk masa depan)

Bagian ini sengaja disimpan sebagai catatan. Jika di tengah pengerjaan tim ternyata punya waktu, model ini bisa ditambahkan sebagai Side Quest DS c.

Contohnya forecasting permintaan atau klasifikasi risiko stok habis. Jika bentuknya regresi/forecasting, istilah yang tepat adalah model **prediktif**, bukan diskriminatif.

- **Side Quest DS c:**
  - **[SQ-DS-C01]** Model classification/regression/forecasting
  - **[SQ-DS-C02]** Feature engineering dan evaluasi pengaruhnya
  - **[SQ-DS-C03]** Diuji pada data yang tidak dipakai untuk training
  - **[SQ-DS-C04]** Perbandingan model dan keterbatasannya
  - **[SQ-DS-C05]** Diintegrasikan ke web
- **Side Quest FE/BE:**
  - **[SQ-FS-08b]** Front-End menampilkan hasil DS (prediksi/rekomendasi)
  - **[SQ-FS-10]** Kegagalan layanan DS ditangani

> **Output akhir (Javara): tidak dibangun untuk saat ini (keputusan D).** Model prediksi DS bersifat opsional karena model AI utama sudah klasifikasi intent, dan tim sudah menangani 2 model yang dilatih sendiri ditambah generator konten, RAG, dan SLM dalam 4 minggu. Prediksi jumlah kehadiran (attendance rate) juga dibatalkan, karena Javara tidak bermasalah dengan jumlah peserta: event kolaborasi biasanya mengundang peserta yang jelas dan hampir pasti datang (misalnya karyawan perusahaan mitra).
>
> **Ide jika nanti dibangun:**
>
> | Opsi | Yang diprediksi | Output untuk admin | Catatan |
> |---|---|---|---|
> | **A. Kepuasan event** (regresi) — paling disarankan | % feedback positif sebuah event, dari tema, jenis kolaborator, lokasi, hari/jam, durasi, kapasitas | Saat membuat event: *"Perkiraan feedback positif: 82%"*, ditambah faktor yang paling berpengaruh | Memakai hasil model sentimen (WBS 9) sebagai label dan dataset ≥300 event (WBS 5.1.1). Cocok dengan "pembelajaran untuk event berikutnya" di use case |
> | B. Peserta yang akan kembali (klasifikasi per peserta) | Apakah peserta ikut event Javara lagi dalam 90 hari | Daftar peserta yang berpeluang kembali, lalu diundang ke event Kemang berikutnya lewat Telegram | Dekat dengan tujuan traffic, tetapi peserta event kolaborasi jarang kembali secara pribadi, data synthetic-nya lebih rumit, dan ada isu privasi |
> | C. Engagement konten Instagram | Jumlah like/komentar draft konten | Skor perkiraan per draft | Tidak disarankan: integrasi Instagram di luar scope, jadi datanya murni asumsi |
>
> Apa pun opsinya, model yang dilatih dari data synthetic hanya mempelajari asumsi tim. Ini wajib ditulis sebagai keterbatasan agar tidak melanggar [MQ-DS-L05].

---

## Generatif

### 1. LLM Generator Konten Promosi Event — wajib (use case Javara) · WBS 7

Model ini tidak berasal dari quest di checklist, tetapi dari MVP use case Javara ([01-javara-use-case.md](use-case/01-javara-use-case.md)): *"Generator caption dan gambar promosi berbasis Generative AI melalui API"*.

- **Indikator keberhasilan use case:**
  - Setelah event tersimpan, admin menekan tombol **"Generate Caption dan Gambar"** untuk menghasilkan materi promosi dari data event melalui API Generative AI
  - Admin dapat meninjau hasil, menyunting caption, menghasilkan ulang materi, menyalin caption, dan mengunduh gambar untuk Instagram
  - Tim mengevaluasi kualitas caption dan gambar secara terukur: ketepatan dan kelengkapan informasi terhadap data event, keterbacaan gambar, serta kesesuaian dengan layout dan rasio aspek
- **Dokumentasi teknis yang diminta use case:** konfigurasi prompt atau model AI, dokumentasi API generator konten, dan hasil evaluasi kualitas draft promosi
- **Batasan scope:** konten tidak dipublikasikan otomatis ke Instagram. Draft harus ditinjau dan disetujui tim Javara.
- Bagian gambar membutuhkan model pembuat gambar (image generation) yang terpisah dari LLM teks, walaupun keduanya bisa berasal dari provider yang sama.

> **Output akhir:** Fitur generator konten promosi di halaman admin. Fitur ini memanggil endpoint generator (misalnya `POST /generate-caption` dan `POST /generate-image`) lewat back-end, lalu menghasilkan draft caption Instagram dan gambar promosi dengan layout dan rasio aspek yang sudah ditetapkan. Draft bisa disunting, dibuat ulang, disalin, dan diunduh.

### 2. LLM (API proprietary) — wajib · WBS 8.3.2

- **[MQ-AI-05]** Fitur tambahan generatif berbasis API proprietary
- **[SQ-AI-05]** Menjadi komponen *generation* di RAG
- **Side Quest Gen AI:**
  - **[SQ-AI-07]** Prompt terstruktur (template, few-shot)
  - **[SQ-AI-08]** Chatbot menolak pertanyaan di luar konteks usaha dengan sopan, diuji dengan minimal 10 pertanyaan, hasilnya ditulis di README
  - **[SQ-AI-10]** Menangani API yang lambat atau kuota gratis yang habis
- **Side Quest FE/BE:**
  - **[SQ-FS-08a]** Back-End jadi perantara, jadi API key tidak terlihat di Front-End
  - **[SQ-FS-07]** Riwayat hasil inferensi Gen AI disimpan ke database
  - **[SQ-FS-10]** Kegagalan layanan Gen AI ditangani

> **Output akhir (Javara):** Chatbot RAG di widget chat website dan bot Telegram Javara lewat endpoint `POST /chat`, dipakai peserta dan calon pengunjung.
>
> - **Hanya intent `info_javara` yang masuk RAG.** Data yang berubah-ubah (jadwal, kuota event) selalu diambil langsung dari database BE, sehingga bot tidak menjawab dengan jadwal lama yang tersimpan di dokumen.
> - **Peran Gemini API:** menjadi **cadangan** generator RAG jika SLM lokal (Generatif #3) gagal atau melewati batas waktu.
> - **Kaitan dengan tujuan bisnis:** setiap jawaban `info_javara` ditutup dengan ajakan ringan ke event terdekat di Javara Store Kemang, yang datanya diambil dari BE.
> - Riwayat jawaban disimpan ke `chat_logs`.

### 3. SLM/LLM open-source yang di-host sendiri — dipilih · WBS 8.2

- **[SQ-AI-05]** Mendapat nilai tambah sebagai komponen *generation* RAG. Syaratnya, model harus bisa diakses oleh tim Full-stack.
- **Alasan dipilih:** biaya. Pada volume capstone (ratusan hingga beberapa ribu jawaban per bulan), SLM di Cloud Run kemungkinan besar masih masuk kuota gratis bulanan. Sebaliknya, kuota gratis Gemini API sekarang sangat ketat per hari dan langsung menolak permintaan (HTTP 429) jika habis. Lihat bagian *Perbandingan Biaya*.

> **Output akhir (Javara):** SLM instruct kecil (1–4B parameter, terkuantisasi, misalnya keluarga Gemma atau Qwen) yang dijalankan lewat Ollama di **service Cloud Run terpisah**. Service ini dipisah supaya `javara-events-ai` tetap ringan. SLM menjadi generator utama jawaban `info_javara`. Ada batas waktu per panggilan, dan jika terlewati, rantai cadangannya: SLM → Gemini → jawaban template + arahan hubungi admin. Hasil uji RAG 15 pertanyaan dibandingkan antara SLM dan Gemini (ketepatan, halusinasi, latensi), lalu ditulis di README.

### Model embedding (pendukung) · WBS 8.1.1

- **[SQ-AI-05]** Model encoder untuk RAG, dipasangkan dengan vector DB (ChromaDB/FAISS).
- **[MQ-AI-L01]** Model embedding jadi boleh dipakai karena checklist mengizinkan model pendukung siap pakai untuk Side Quest.

> **Output akhir (Javara):** Indeks ChromaDB berisi knowledge base Javara yang sudah diubah menjadi embedding, beserta fungsi *retrieval* yang mengambil potongan dokumen paling relevan untuk SLM. Setiap dokumen mencantumkan sumbernya:
>
> - Profil Javara dan Javara Culture (javara.co.id)
> - Flagship store Kemang: alamat, jam buka, fasilitas
> - Kategori produk (informasi publik)
> - FAQ event: apa yang perlu dibawa, parkir, kebijakan pembatalan, alergen. Bagian ini data dummy dan diberi label dummy.

---

## Perbandingan Biaya: SLM Self-host vs Gemini API

Perkiraan kasar per jawaban RAG (±1.500 token input, ±200 token output). Harga dan kuota sering berubah, jadi cek ulang di halaman resmi sebelum deploy.

| | SLM di Cloud Run (4 vCPU, 8 GiB, ±15 detik/jawaban) | Gemini API (Flash-Lite berbayar) |
|---|---|---|
| Kuota gratis | 180.000 vCPU-detik dan 360.000 GiB-detik per bulan, cukup untuk ±3.000 jawaban/bulan. Kuota ini dipakai bersama service lain dalam satu billing account. | Ada kuota gratis, tetapi batas hariannya sangat kecil (laporan per Oktober 2026: puluhan sampai ratusan request/hari) dan langsung ditolak HTTP 429 jika habis |
| Biaya setelah kuota gratis habis | ±$0,0017 per jawaban | ±$0,0007 per jawaban |
| Biaya tetap | Penyimpanan image ±3 GB di Artifact Registry, sekitar $0,25/bulan | Tidak ada |
| Risiko | *Cold start* lama (memuat model), jawaban lambat di CPU | Kuota gratis habis saat demo |

**Kesimpulan:** pada volume capstone, SLM self-host paling hemat (hampir $0) dan tidak punya batas harian. Gemini cukup dijadikan cadangan.

---

## Catatan Risiko

Fine-tuning IndoBERT atau model pretrained lain untuk model AI utama bisa dianggap memakai "model yang sudah ada" (**[MQ-AI-L01]**). Pilihan yang lebih aman adalah membandingkan arsitektur yang dibangun sendiri (**[MQ-AI-06]**), misalnya TF-IDF + Logistic Regression vs. Embedding + BiLSTM/CNN di Keras. Jika ingin memakai IndoBERT, sebaiknya konfirmasi dulu ke mentor.
