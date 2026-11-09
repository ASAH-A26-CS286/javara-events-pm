# List Tech Stack Capstone Project (Checklist Tugas Wajib dan Opsional)

> Sumber: Asah 2026 Capstone Playbook, hlm. 12–18

Terdapat 2 jenis checklist (Tech Stack): **Main Quest** (wajib) dan **Side Quest** (opsional, nilai tambah). Fungsinya:

1. Memandu tim melalui checklist tugas wajib dan opsional untuk mencapai MVP.
2. Membantu tim menyusun pembagian tugas antar anggota.
3. Membuat pengerjaan capstone lebih terarah.

> Pemenuhan Main Quest bernilai **40%** dari penilaian Project Brief (lihat `14-standar-penilaian.md`).

---

## A. Main Quest (Checklist yang Wajib Terpenuhi)

**Definisi:** Checklist wajib yang harus dipenuhi untuk mencapai MVP.

**Tugas:** Buat aplikasi yang mengintegrasikan dua teknologi utama, Front-End dan Back-End, untuk memberikan solusi terhadap permasalahan sesuai tema.

### 1. Front-End and Back-End (Full-stack)

- [ ] Aplikasi menyelesaikan satu permasalahan UMKM yang jelas, dengan sasaran pengguna yang dapat diidentifikasi.
- [ ] Aplikasi menyediakan **minimal 2 fitur utama** yang menyelesaikan permasalahan UMKM sasaran.
- [ ] Aplikasi merespons aksi pengguna dengan hasil yang sesuai dengan input.
- [ ] Aplikasi memberikan umpan balik yang jelas atas setiap aksi (berhasil, gagal, atau sedang diproses).
- [ ] Aplikasi mudah digunakan pelaku UMKM, dengan panduan yang jelas.
- [ ] Aplikasi dapat dibuka dan digunakan melalui browser, termasuk di ponsel, tanpa instalasi atau menjalankan kode secara lokal.

**Tindakan yang Dilarang:**

- ❌ Menampilkan fitur utama yang belum berfungsi, seperti tombol tanpa aksi atau halaman "segera hadir".
- ❌ Membagikan kata sandi, kunci akses, atau informasi rahasia di berkas yang dapat dilihat publik.
- ❌ Menggunakan data pribadi nyata pelaku UMKM atau pelanggan tanpa izin, termasuk di video demo dan repositori.

### 2. Gen AI

- [ ] Menjelaskan di README permasalahan yang diselesaikan model:
  - siapa pengguna sasarannya
  - bagaimana masalah ditangani sebelum ada solusi
- [ ] Membangun model AI yang disesuaikan dengan data dari tim Data Science.
- [ ] Menerapkan tahapan preprocessing data sebelum digunakan model.
- [ ] Boleh menggunakan API data publik, sumber data, dataset, library, maupun data pribadi apa pun, dengan mencantumkan sumber setiap item di README.
- [ ] Membangun fitur tambahan generatif AI yang memanfaatkan API model proprietary (ChatGPT, Gemini, dll.).
- [ ] Membandingkan **minimal 2 model atau konfigurasi** dengan metrik yang sama, lalu menulis tabel perbandingan dan alasan pemilihan model terbaik di README.
- [ ] Bekerja sama dengan tim Full-stack mengembangkan **REST API menggunakan FastAPI atau Flask** untuk *serving* model AI yang dapat diakses online oleh back-end.

**Tindakan yang Dilarang:**

- ❌ Menggunakan model yang sudah ada dari TensorFlow Hub dan sejenisnya sebagai **model AI utama** di Main Quest. Model pendukung siap pakai (embedding, OCR, LLM) tetap boleh untuk fitur Side Quest.
- ❌ Menggunakan model langsung dari layanan API (ChatGPT API, Gemini API, dll.) sebagai pengganti model AI yang dibangun sendiri.
- ❌ Menggunakan AutoML untuk membuat model AI.
- ❌ Melakukan *forking* atau memodifikasi repositori proyek/aplikasi AI milik pengembang lain sebagai dasar proyek.

### 3. Data Science

- [ ] Mengidentifikasi dan menganalisis bersama tim masalah UMKM serta menjelaskan peran data dalam solusi.
- [ ] Merumuskan pertanyaan bisnis yang dapat dijawab melalui analisis data.
- [ ] Melakukan seluruh tahapan data wrangling:
  - **Gathering Data:** mengumpulkan data atau mencari dataset yang relevan.
  - **Assessing Data:** mengevaluasi kualitas, struktur, dan kesesuaian data dengan tujuan analisis.
  - **Cleaning Data:** membersihkan dan menyiapkan data serta mendokumentasikan penanganannya. Jika tidak perlu cleaning, sertakan hasil assessing yang mendukung.
- [ ] Mengolah dan menganalisis data untuk menjawab pertanyaan bisnis, disertai penjelasan proses dan hasil.
- [ ] Menyajikan temuan dan rekomendasi yang mudah dipahami dan relevan dengan solusi tim.
- [ ] Menyediakan data/hasil analisis dalam bentuk yang dapat digunakan anggota lain, disertai cara penggunaannya.
- [ ] Memeriksa ketepatan data dan hasil analisis sebelum digunakan dalam solusi akhir.

**Tindakan yang Dilarang:**

- ❌ Menggunakan data tanpa menjelaskan sumber atau cara pembuatannya.
- ❌ Menyajikan data dummy atau publik seolah-olah data operasional nyata UMKM.
- ❌ Mengubah atau menghilangkan data untuk mengarahkan hasil tanpa alasan yang dapat dipertanggungjawabkan.
- ❌ Menyajikan hasil analisis tanpa menjelaskan makna dan hubungannya dengan masalah bisnis.
- ❌ Memberikan kesimpulan, rekomendasi, atau klaim manfaat yang tidak didukung hasil analisis.
- ❌ Memublikasikan data pribadi atau informasi bisnis sensitif tanpa izin.

---

## B. Side Quest (Checklist Opsional, Nilai Tambah)

### 1. Front-End dan Back-End

**Arsitektur & Teknologi**

- [ ] Aplikasi web dengan arsitektur decoupled (Frontend dan Backend terpisah) yang terhubung melalui networking calls (Fetch/Axios).
- [ ] Menggunakan module bundler (Vite, Webpack, dsb.) untuk Frontend.
- [ ] Menggunakan CSS Framework (Bootstrap atau Tailwind CSS) dan Modern UI Components (Radix UI, Shadcn UI, TamaGui, MUI, atau UntitledUI).
- [ ] Menggunakan HTTP Library (Axios) untuk manajemen networking calls.

**Integrasi & Data**

- [ ] Menyediakan penyimpanan data secara *persistent*.
- [ ] Membangun RESTful API menggunakan **Express Framework** dengan URL mengikuti standard convention (misal `/api/v1/resource`).
- [ ] Menyimpan riwayat hasil *inferensi* layanan Gen AI ke database.
- [ ] Mengintegrasikan layanan Gen AI dan hasil Data Science sebagai fitur utama:
  - [ ] **Back-End:** menjadi penghubung antara aplikasi dan layanan model Gen AI. Frontend tidak memanggil layanan tersebut langsung, sehingga API key dan URL tetap aman di server.
  - [ ] **Front-End:** menampilkan hasil Data Science (dasbor, prediksi, rekomendasi) pada fitur yang relevan dan mudah dipahami pelaku UMKM.

**Keandalan**

- [ ] Validasi data dengan Schema Validation (seperti Joi).
- [ ] Menangani kegagalan, baik dari aplikasi sendiri (server tidak merespons, koneksi terputus, data gagal dimuat) maupun dari layanan Gen AI dan Data Science, dengan pesan yang jelas sehingga aplikasi tetap bisa dipakai.

**Pengalaman Pengguna**

- [ ] Membuat App Mockup sebelum memulai pengembangan.
- [ ] Antarmuka responsif (Mobile, Tablet, Desktop) dengan keputusan desain yang dapat dipertanggungjawabkan (warna, tipografi, tata letak) yang mencerminkan identitas solusi, bukan sekadar template umum.

**Kolaborasi & Distribusi**

- [ ] Mendokumentasikan seluruh perubahan kode dengan Git dan mengelolanya di GitHub.
- [ ] Menyepakati kontrak API atau format data dengan tim Gen AI dan Data Science sebelum pengembangan.
- [ ] Deploy aplikasi web ke layanan **gratis/free tier** (GitHub Pages, Netlify, Vercel, Firebase, AWS Free Tier, Render, Neon, Cloudflare Pages).

### 2. Gen AI

**Pengembangan Model AI**

- [ ] Memeriksa keseimbangan jumlah data antarkelas dan menanganinya JIKA tidak seimbang, lalu menjelaskannya di README.
- [ ] Menerapkan teknik peningkatan kinerja (augmentasi data, penyetelan hyperparameter) dan menuliskan pengaruhnya di README.
- [ ] Menguji model dengan data uji yang disisihkan menggunakan metrik yang sesuai (F1-score untuk klasifikasi, precision@k untuk rekomendasi), lalu menuliskan hasilnya di README.
- [ ] Melatih model tambahan yang melengkapi solusi, misalnya klasifikasi sentimen ulasan pelanggan (minimal 2 kelas: positif dan negatif). Hasil dapat ditampilkan di aplikasi web atau dasbor Data Science.

**Fitur AI Generatif dan Model Pendukung**

- [ ] Membangun sistem **RAG**: model generation (API proprietary atau SLM/LLM open-source yang di-host lokal), model embedding, dan vector database (ChromaDB, FAISS, Pinecone, Weaviate).
- [ ] Menjadikan model Main Quest sebagai **klasifikasi intent** dengan minimal 4 intent (tanya produk, pemesanan, keluhan, dll.). Hasil klasifikasi mengarahkan pertanyaan ke alur yang sesuai, misalnya pertanyaan produk dijawab RAG, keluhan diteruskan ke pemilik usaha.
- [ ] Menyusun prompt terstruktur (template, few-shot) agar hasil konsisten dengan gaya bahasa usaha.
- [ ] Membatasi chatbot agar menolak pertanyaan di luar konteks usaha dengan sopan, lalu mengujinya dengan minimal 10 pertanyaan di luar konteks dan menuliskan hasilnya di README.

> Catatan: Menggunakan SLM/LLM open-source yang di-host lokal sebagai komponen generation mendapat nilai tambah, selama model dapat diakses tim Web (Full-stack).

**Penyajian dan Integrasi Model**

- [ ] Menyepakati kontrak API bersama tim Full-stack (endpoint, format request/response, kode error) sebelum pengembangan.
- [ ] Menangani input tidak valid dan kegagalan layanan AI, termasuk saat API generatif lambat atau mencapai batas kuota gratis, dengan pesan yang jelas.
- [ ] Mengintegrasikan solusi ke kanal yang dipakai UMKM, seperti Telegram atau WhatsApp (bisa memakai nomor uji gratis dari WhatsApp Cloud API).
- [ ] Menyediakan dokumentasi API yang dapat dicoba langsung (Swagger/OpenAPI). Contoh:

```
POST /predict-intent
Mengklasifikasikan maksud pertanyaan pelanggan.

Request:  { "text": "Ada menu yang tidak pedas?" }
Response: { "intent": "tanya_produk", "confidence": 0.91 }
```

### 3. Data Science

**a. Dasbor untuk Memantau Bisnis** (contoh: dasbor penjualan atau persediaan di aplikasi web)

- [ ] Mengembangkan dasbor interaktif menggunakan Streamlit atau teknologi visualisasi lain.
- [ ] Menampilkan indikator bisnis dan filter yang relevan.
- [ ] Menyediakan pembaruan data melalui unggahan file atau koneksi ke sumber data.
- [ ] Memprioritaskan data primer dari UMKM. Jika tidak tersedia/mencukupi, boleh memakai data dummy atau publik yang sesuai karakteristik data asli.
- [ ] Mengintegrasikan dasbor ke aplikasi web bersama tim Full-stack.

**b. Penyediaan Data untuk Model AI** (contoh: data produk, transaksi, atau dokumen usaha untuk tim Gen AI)

- [ ] Menyepakati kebutuhan dan format data bersama tim Gen AI. Data dummy/publik harus diberi label jelas, disertai sumber atau cara pembuatan dan keterbatasannya.
- [ ] Melakukan pelabelan, transformasi, atau feature engineering sesuai kebutuhan model.
- [ ] Menyusun kamus data (data dictionary) atau penjelasan isi dataset.
- [ ] Menyiapkan pembagian data training dan testing serta mencegah kebocoran data.

**c. Model Prediksi untuk Fitur Aplikasi** (contoh: prediksi permintaan atau klasifikasi risiko kehabisan stok)

- [ ] Mengembangkan model classification, regression, forecasting, atau model lain sesuai kebutuhan fitur.
- [ ] Melakukan feature engineering dan mengevaluasi pengaruhnya terhadap kinerja model.
- [ ] Menguji model pada data yang tidak digunakan untuk training dengan pembagian data dan metrik yang sesuai.
- [ ] Membandingkan hasil model dan menjelaskan keterbatasannya jika menguji lebih dari satu model.
- [ ] Mengintegrasikan hasil prediksi ke aplikasi web bersama tim Full-stack.
