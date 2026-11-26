# List Tech Stack Capstone Project (Checklist Tugas Wajib dan Opsional)

> Sumber: Asah 2026 Capstone Playbook, hlm. 12–18

Terdapat 2 jenis checklist (Tech Stack): **Main Quest** (wajib) dan **Side Quest** (opsional, nilai tambah). Fungsinya:

1. Memandu tim melalui checklist tugas wajib dan opsional untuk mencapai MVP.
2. Membantu tim menyusun pembagian tugas antar anggota.
3. Membuat pengerjaan capstone lebih terarah.

> Pemenuhan Main Quest bernilai **40%** dari penilaian Project Brief (lihat `14-standar-penilaian.md`).

### Format ID Quest

Setiap butir diberi ID agar mudah dirujuk di WBS, README, dan diskusi tim. Format: `[Jenis]-[Area]-[Nomor]`.

| Bagian | Kode | Contoh |
|---|---|---|
| Jenis | `MQ` = Main Quest, `SQ` = Side Quest | `MQ-…` |
| Area | `FS` = Front-End & Back-End, `AI` = Gen AI, `DS` = Data Science | `MQ-AI-…` |
| Tindakan yang dilarang | `L` + nomor | `MQ-AI-L01` |
| Sub-bagian Side Quest DS (a/b/c) | huruf `A`/`B`/`C` + nomor | `SQ-DS-A01` |
| Butir turunan | akhiran huruf kecil | `SQ-FS-08a` |

---

## A. Main Quest (Checklist yang Wajib Terpenuhi)

**Definisi:** Checklist wajib yang harus dipenuhi untuk mencapai MVP.

**Tugas:** Buat aplikasi yang mengintegrasikan dua teknologi utama, Front-End dan Back-End, untuk memberikan solusi terhadap permasalahan sesuai tema.

### 1. Front-End and Back-End (Full-stack)

- [ ] **[MQ-FS-01]** Aplikasi menyelesaikan satu permasalahan UMKM yang jelas, dengan sasaran pengguna yang dapat diidentifikasi.
- [ ] **[MQ-FS-02]** Aplikasi menyediakan **minimal 2 fitur utama** yang menyelesaikan permasalahan UMKM sasaran.
- [ ] **[MQ-FS-03]** Aplikasi merespons aksi pengguna dengan hasil yang sesuai dengan input.
- [ ] **[MQ-FS-04]** Aplikasi memberikan umpan balik yang jelas atas setiap aksi (berhasil, gagal, atau sedang diproses).
- [ ] **[MQ-FS-05]** Aplikasi mudah digunakan pelaku UMKM, dengan panduan yang jelas.
- [ ] **[MQ-FS-06]** Aplikasi dapat dibuka dan digunakan melalui browser, termasuk di ponsel, tanpa instalasi atau menjalankan kode secara lokal.

**Tindakan yang Dilarang:**

- ❌ **[MQ-FS-L01]** Menampilkan fitur utama yang belum berfungsi, seperti tombol tanpa aksi atau halaman "segera hadir".
- ❌ **[MQ-FS-L02]** Membagikan kata sandi, kunci akses, atau informasi rahasia di berkas yang dapat dilihat publik.
- ❌ **[MQ-FS-L03]** Menggunakan data pribadi nyata pelaku UMKM atau pelanggan tanpa izin, termasuk di video demo dan repositori.

### 2. Gen AI

- [ ] **[MQ-AI-01]** Menjelaskan di README permasalahan yang diselesaikan model:
  - siapa pengguna sasarannya
  - bagaimana masalah ditangani sebelum ada solusi
- [ ] **[MQ-AI-02]** Membangun model AI yang disesuaikan dengan data dari tim Data Science.
- [ ] **[MQ-AI-03]** Menerapkan tahapan preprocessing data sebelum digunakan model.
- [ ] **[MQ-AI-04]** Boleh menggunakan API data publik, sumber data, dataset, library, maupun data pribadi apa pun, dengan mencantumkan sumber setiap item di README.
- [ ] **[MQ-AI-05]** Membangun fitur tambahan generatif AI yang memanfaatkan API model proprietary (ChatGPT, Gemini, dll.).
- [ ] **[MQ-AI-06]** Membandingkan **minimal 2 model atau konfigurasi** dengan metrik yang sama, lalu menulis tabel perbandingan dan alasan pemilihan model terbaik di README.
- [ ] **[MQ-AI-07]** Bekerja sama dengan tim Full-stack mengembangkan **REST API menggunakan FastAPI atau Flask** untuk *serving* model AI yang dapat diakses online oleh back-end.

**Tindakan yang Dilarang:**

- ❌ **[MQ-AI-L01]** Menggunakan model yang sudah ada dari TensorFlow Hub dan sejenisnya sebagai **model AI utama** di Main Quest. Model pendukung siap pakai (embedding, OCR, LLM) tetap boleh untuk fitur Side Quest.
- ❌ **[MQ-AI-L02]** Menggunakan model langsung dari layanan API (ChatGPT API, Gemini API, dll.) sebagai pengganti model AI yang dibangun sendiri.
- ❌ **[MQ-AI-L03]** Menggunakan AutoML untuk membuat model AI.
- ❌ **[MQ-AI-L04]** Melakukan *forking* atau memodifikasi repositori proyek/aplikasi AI milik pengembang lain sebagai dasar proyek.

### 3. Data Science

- [ ] **[MQ-DS-01]** Mengidentifikasi dan menganalisis bersama tim masalah UMKM serta menjelaskan peran data dalam solusi.
- [ ] **[MQ-DS-02]** Merumuskan pertanyaan bisnis yang dapat dijawab melalui analisis data.
- [ ] **[MQ-DS-03]** Melakukan seluruh tahapan data wrangling:
  - **Gathering Data:** mengumpulkan data atau mencari dataset yang relevan.
  - **Assessing Data:** mengevaluasi kualitas, struktur, dan kesesuaian data dengan tujuan analisis.
  - **Cleaning Data:** membersihkan dan menyiapkan data serta mendokumentasikan penanganannya. Jika tidak perlu cleaning, sertakan hasil assessing yang mendukung.
- [ ] **[MQ-DS-04]** Mengolah dan menganalisis data untuk menjawab pertanyaan bisnis, disertai penjelasan proses dan hasil.
- [ ] **[MQ-DS-05]** Menyajikan temuan dan rekomendasi yang mudah dipahami dan relevan dengan solusi tim.
- [ ] **[MQ-DS-06]** Menyediakan data/hasil analisis dalam bentuk yang dapat digunakan anggota lain, disertai cara penggunaannya.
- [ ] **[MQ-DS-07]** Memeriksa ketepatan data dan hasil analisis sebelum digunakan dalam solusi akhir.

**Tindakan yang Dilarang:**

- ❌ **[MQ-DS-L01]** Menggunakan data tanpa menjelaskan sumber atau cara pembuatannya.
- ❌ **[MQ-DS-L02]** Menyajikan data dummy atau publik seolah-olah data operasional nyata UMKM.
- ❌ **[MQ-DS-L03]** Mengubah atau menghilangkan data untuk mengarahkan hasil tanpa alasan yang dapat dipertanggungjawabkan.
- ❌ **[MQ-DS-L04]** Menyajikan hasil analisis tanpa menjelaskan makna dan hubungannya dengan masalah bisnis.
- ❌ **[MQ-DS-L05]** Memberikan kesimpulan, rekomendasi, atau klaim manfaat yang tidak didukung hasil analisis.
- ❌ **[MQ-DS-L06]** Memublikasikan data pribadi atau informasi bisnis sensitif tanpa izin.

---

## B. Side Quest (Checklist Opsional, Nilai Tambah)

### 1. Front-End dan Back-End

**Arsitektur & Teknologi**

- [ ] **[SQ-FS-01]** Aplikasi web dengan arsitektur decoupled (Frontend dan Backend terpisah) yang terhubung melalui networking calls (Fetch/Axios).
- [ ] **[SQ-FS-02]** Menggunakan module bundler (Vite, Webpack, dsb.) untuk Frontend.
- [ ] **[SQ-FS-03]** Menggunakan CSS Framework (Bootstrap atau Tailwind CSS) dan Modern UI Components (Radix UI, Shadcn UI, TamaGui, MUI, atau UntitledUI).
- [ ] **[SQ-FS-04]** Menggunakan HTTP Library (Axios) untuk manajemen networking calls.

**Integrasi & Data**

- [ ] **[SQ-FS-05]** Menyediakan penyimpanan data secara *persistent*.
- [ ] **[SQ-FS-06]** Membangun RESTful API menggunakan **Express Framework** dengan URL mengikuti standard convention (misal `/api/v1/resource`).
- [ ] **[SQ-FS-07]** Menyimpan riwayat hasil *inferensi* layanan Gen AI ke database.
- [ ] **[SQ-FS-08]** Mengintegrasikan layanan Gen AI dan hasil Data Science sebagai fitur utama:
  - [ ] **[SQ-FS-08a]** **Back-End:** menjadi penghubung antara aplikasi dan layanan model Gen AI. Frontend tidak memanggil layanan tersebut langsung, sehingga API key dan URL tetap aman di server.
  - [ ] **[SQ-FS-08b]** **Front-End:** menampilkan hasil Data Science (dasbor, prediksi, rekomendasi) pada fitur yang relevan dan mudah dipahami pelaku UMKM.

**Keandalan**

- [ ] **[SQ-FS-09]** Validasi data dengan Schema Validation (seperti Joi).
- [ ] **[SQ-FS-10]** Menangani kegagalan, baik dari aplikasi sendiri (server tidak merespons, koneksi terputus, data gagal dimuat) maupun dari layanan Gen AI dan Data Science, dengan pesan yang jelas sehingga aplikasi tetap bisa dipakai.

**Pengalaman Pengguna**

- [ ] **[SQ-FS-11]** Membuat App Mockup sebelum memulai pengembangan.
- [ ] **[SQ-FS-12]** Antarmuka responsif (Mobile, Tablet, Desktop) dengan keputusan desain yang dapat dipertanggungjawabkan (warna, tipografi, tata letak) yang mencerminkan identitas solusi, bukan sekadar template umum.

**Kolaborasi & Distribusi**

- [ ] **[SQ-FS-13]** Mendokumentasikan seluruh perubahan kode dengan Git dan mengelolanya di GitHub.
- [ ] **[SQ-FS-14]** Menyepakati kontrak API atau format data dengan tim Gen AI dan Data Science sebelum pengembangan.
- [ ] **[SQ-FS-15]** Deploy aplikasi web ke layanan **gratis/free tier** (GitHub Pages, Netlify, Vercel, Firebase, AWS Free Tier, Render, Neon, Cloudflare Pages).

### 2. Gen AI

**Pengembangan Model AI**

- [ ] **[SQ-AI-01]** Memeriksa keseimbangan jumlah data antarkelas dan menanganinya JIKA tidak seimbang, lalu menjelaskannya di README.
- [ ] **[SQ-AI-02]** Menerapkan teknik peningkatan kinerja (augmentasi data, penyetelan hyperparameter) dan menuliskan pengaruhnya di README.
- [ ] **[SQ-AI-03]** Menguji model dengan data uji yang disisihkan menggunakan metrik yang sesuai (F1-score untuk klasifikasi, precision@k untuk rekomendasi), lalu menuliskan hasilnya di README.
- [ ] **[SQ-AI-04]** Melatih model tambahan yang melengkapi solusi, misalnya klasifikasi sentimen ulasan pelanggan (minimal 2 kelas: positif dan negatif). Hasil dapat ditampilkan di aplikasi web atau dasbor Data Science.

**Fitur AI Generatif dan Model Pendukung**

- [ ] **[SQ-AI-05]** Membangun sistem **RAG**: model generation (API proprietary atau SLM/LLM open-source yang di-host lokal), model embedding, dan vector database (ChromaDB, FAISS, Pinecone, Weaviate).
- [ ] **[SQ-AI-06]** Menjadikan model Main Quest sebagai **klasifikasi intent** dengan minimal 4 intent (tanya produk, pemesanan, keluhan, dll.). Hasil klasifikasi mengarahkan pertanyaan ke alur yang sesuai, misalnya pertanyaan produk dijawab RAG, keluhan diteruskan ke pemilik usaha.
- [ ] **[SQ-AI-07]** Menyusun prompt terstruktur (template, few-shot) agar hasil konsisten dengan gaya bahasa usaha.
- [ ] **[SQ-AI-08]** Membatasi chatbot agar menolak pertanyaan di luar konteks usaha dengan sopan, lalu mengujinya dengan minimal 10 pertanyaan di luar konteks dan menuliskan hasilnya di README.

> Catatan: Menggunakan SLM/LLM open-source yang di-host lokal sebagai komponen generation mendapat nilai tambah, selama model dapat diakses tim Web (Full-stack).

**Penyajian dan Integrasi Model**

- [ ] **[SQ-AI-09]** Menyepakati kontrak API bersama tim Full-stack (endpoint, format request/response, kode error) sebelum pengembangan.
- [ ] **[SQ-AI-10]** Menangani input tidak valid dan kegagalan layanan AI, termasuk saat API generatif lambat atau mencapai batas kuota gratis, dengan pesan yang jelas.
- [ ] **[SQ-AI-11]** Mengintegrasikan solusi ke kanal yang dipakai UMKM, seperti Telegram atau WhatsApp (bisa memakai nomor uji gratis dari WhatsApp Cloud API).
- [ ] **[SQ-AI-12]** Menyediakan dokumentasi API yang dapat dicoba langsung (Swagger/OpenAPI). Contoh:

```
POST /predict-intent
Mengklasifikasikan maksud pertanyaan pelanggan.

Request:  { "text": "Ada menu yang tidak pedas?" }
Response: { "intent": "tanya_produk", "confidence": 0.91 }
```

### 3. Data Science

**a. Dasbor untuk Memantau Bisnis** (contoh: dasbor penjualan atau persediaan di aplikasi web)

- [ ] **[SQ-DS-A01]** Mengembangkan dasbor interaktif menggunakan Streamlit atau teknologi visualisasi lain.
- [ ] **[SQ-DS-A02]** Menampilkan indikator bisnis dan filter yang relevan.
- [ ] **[SQ-DS-A03]** Menyediakan pembaruan data melalui unggahan file atau koneksi ke sumber data.
- [ ] **[SQ-DS-A04]** Memprioritaskan data primer dari UMKM. Jika tidak tersedia/mencukupi, boleh memakai data dummy atau publik yang sesuai karakteristik data asli.
- [ ] **[SQ-DS-A05]** Mengintegrasikan dasbor ke aplikasi web bersama tim Full-stack.

**b. Penyediaan Data untuk Model AI** (contoh: data produk, transaksi, atau dokumen usaha untuk tim Gen AI)

- [ ] **[SQ-DS-B01]** Menyepakati kebutuhan dan format data bersama tim Gen AI. Data dummy/publik harus diberi label jelas, disertai sumber atau cara pembuatan dan keterbatasannya.
- [ ] **[SQ-DS-B02]** Melakukan pelabelan, transformasi, atau feature engineering sesuai kebutuhan model.
- [ ] **[SQ-DS-B03]** Menyusun kamus data (data dictionary) atau penjelasan isi dataset.
- [ ] **[SQ-DS-B04]** Menyiapkan pembagian data training dan testing serta mencegah kebocoran data.

**c. Model Prediksi untuk Fitur Aplikasi** (contoh: prediksi permintaan atau klasifikasi risiko kehabisan stok)

- [ ] **[SQ-DS-C01]** Mengembangkan model classification, regression, forecasting, atau model lain sesuai kebutuhan fitur.
- [ ] **[SQ-DS-C02]** Melakukan feature engineering dan mengevaluasi pengaruhnya terhadap kinerja model.
- [ ] **[SQ-DS-C03]** Menguji model pada data yang tidak digunakan untuk training dengan pembagian data dan metrik yang sesuai.
- [ ] **[SQ-DS-C04]** Membandingkan hasil model dan menjelaskan keterbatasannya jika menguji lebih dari satu model.
- [ ] **[SQ-DS-C05]** Mengintegrasikan hasil prediksi ke aplikasi web bersama tim Full-stack.
