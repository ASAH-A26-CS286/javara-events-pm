# Asah 2026 Use Case UMKM — Javara

**Use Case: Event Management & AI-Powered Promotional Content**

> Sumber: dokumen *Javara – Event Management and AI-Powered Promotional Content* (Asah 2026 Use Case UMKM). Sumber use case: interview Javara bersama Dicoding, 20 Oktober 2026.

---

## Javara

### Latar Belakang

Javara merupakan bisnis pangan yang menghadirkan beragam produk natural, organik, dan artisan dari berbagai daerah di Indonesia. Selain memasarkan produk, **Javara Culture** juga menjadi ruang untuk berbelanja, menikmati pangan, dan mengikuti kegiatan pembelajaran mengenai budaya serta bahan pangan Indonesia. Javara memiliki **flagship store di Kemang, Jakarta Selatan**.

Untuk memperkenalkan produk dan menghadirkan pengalaman langsung bagi customer, Javara menyelenggarakan kegiatan atau kolaborasi dengan restoran, chef, dan komunitas. Javara ingin menarik lebih banyak pengunjung ke tokonya, terutama **Javara Store Kemang**, melalui event dan promosi di media sosial.

Tim membutuhkan aplikasi untuk mengelola event, mencatat pendaftaran dan kehadiran peserta, serta melihat hasil setiap kegiatan. Aplikasi ini juga diharapkan dapat membantu menyiapkan draft konten promosi berdasarkan informasi event.

---

## Use Case: Event Management & AI-Powered Promotional Content

### Problem

Javara ingin meningkatkan traffic ke Javara Store, terutama Kemang. Event dan kolaborasi merupakan salah satu cara untuk memperkenalkan pengalaman Javara kepada audiens serta mendorong kunjungan ke toko.

Karena event bersifat kondisional dan dapat berlangsung di lokasi yang berbeda, tim memerlukan **satu alur** untuk mencatat informasi kegiatan, target peserta, RSVP, kehadiran aktual, dan hasil event. Tanpa ringkasan yang terstruktur, perbandingan performa antarkegiatan dan pembelajaran untuk event berikutnya menjadi lebih sulit dilakukan.

Setiap event juga membutuhkan materi promosi untuk media sosial. Javara membutuhkan alat bantu yang dapat menghasilkan **draft konten** berdasarkan informasi event, sementara peninjauan, penyesuaian dengan brand, dan keputusan publikasi tetap dilakukan oleh tim Javara.

### Tujuan Utama

Membangun **prototype website pengelolaan event** untuk membantu Javara meningkatkan traffic ke Javara Store. Website membantu:

- **Peserta:** melihat informasi dan mendaftar event.
- **Admin:** mengelola kegiatan, mencatat kehadiran aktual, menganalisis performa event, dan membuat draft konten promosi berbasis AI.

### Indikator Keberhasilan

- [ ] Admin dapat **membuat dan memperbarui event** yang mencakup judul, tema, jadwal, lokasi, kolaborator, target jumlah peserta, dan status kegiatan.
- [ ] Peserta dapat **melihat informasi event dan mendaftar** melalui formulir yang minimal memuat nama serta kontak. Data pendaftaran tersimpan otomatis dan dapat dilihat admin.
- [ ] Admin dapat **mencatat kehadiran aktual** peserta secara manual saat event berlangsung.
- [ ] Data event, pendaftaran, dan kehadiran **dibersihkan, divalidasi, serta dianalisis** untuk menampilkan **dashboard** perbandingan target jumlah peserta, jumlah pendaftar, kehadiran aktual, dan tren performa kegiatan.
- [ ] Setelah event tersimpan, pengguna dapat menekan tombol **"Generate Caption dan Gambar"** untuk menghasilkan materi promosi berdasarkan data event melalui **API Generative AI**. Gambar menggunakan layout dan rasio aspek yang telah ditetapkan pada prototype.
- [ ] Pengguna dapat **meninjau hasil, menyunting caption, menghasilkan ulang** materi promosi, serta **menyalin caption dan mengunduh gambar** untuk diposting di Instagram.
- [ ] Tim **mengevaluasi kualitas caption dan gambar secara terukur** berdasarkan ketepatan dan kelengkapan informasi terhadap data event, keterbacaan gambar, serta kesesuaian dengan layout dan rasio aspek yang ditetapkan.
- [ ] Alur berikut dapat berjalan secara **end-to-end**:

```
Pembuatan event → Generate caption dan gambar → Pendaftaran peserta
→ Pencatatan kehadiran aktual → Analisis performa event
```

### Hasil yang Diharapkan

1. **Minimum Viable Product (MVP):** Prototype web Event Management & AI-Powered Promotional Content yang mencakup:
   - Halaman informasi dan pendaftaran event bagi peserta
   - Pengelolaan event dan daftar pendaftar bagi admin
   - Pencatatan kehadiran aktual secara manual
   - Dashboard dan analisis performa kegiatan
   - Generator caption dan gambar promosi berbasis Generative AI melalui API

   Materi promosi dihasilkan dari data event yang tersimpan, dengan layout dan rasio aspek gambar yang ditetapkan pada prototype. Pengguna dapat meninjau hasil, menyunting caption, menghasilkan ulang materi promosi, serta menyalin caption dan mengunduh gambar untuk diposting di Instagram.

2. **Dokumentasi Teknis & Panduan Penggunaan**, mencakup:
   - Arsitektur sistem
   - Skema database
   - Struktur dan sumber data
   - Asumsi data
   - Definisi metrik event
   - Tahapan preprocessing
   - Proses dan hasil analisis data event
   - Konfigurasi prompt atau model AI
   - Dokumentasi API generator konten
   - Hasil evaluasi kualitas draft promosi
   - Panduan pendaftaran bagi peserta
   - Panduan pengoperasian bagi admin
   - Keterbatasan solusi
   - Rekomendasi pengembangan lebih lanjut

### Referensi

- **Website:** https://javara.co.id/
- **Social Media:** https://www.instagram.com/javaraindonesia/
- **Informasi Flagship Store:** https://javara.co.id/flagship-store/
- **Model Bisnis & Produk:** Produk pangan natural, organik, dan artisan Indonesia serta pengalaman *shop, eat, and learn* melalui Javara Culture.
- **Konteks Operasional:** Event dan kolaborasi diselenggarakan secara kondisional bersama restoran, chef, atau komunitas; lokasi kegiatan dapat berada di Javara Store maupun tempat mitra.
- **Sumber Data Capstone:** Data dummy/synthetic yang merepresentasikan event, target peserta, RSVP, kehadiran, lokasi, kolaborator, dan metrik performa; informasi publik Javara dapat digunakan dengan sumber yang didokumentasikan.
- **Sumber Use Case:** Interview Javara bersama Dicoding pada 20 Oktober 2026.

### Catatan (Batasan Scope)

- Use case difokuskan pada **satu alur utama**: membuat event, menyiapkan draft promosi, mencatat RSVP dan kehadiran, lalu mengevaluasi performa kegiatan. Tujuan bisnis utamanya adalah mendukung peningkatan traffic ke Javara Store, terutama Kemang.
- Event contoh dapat menggunakan lokasi Javara Store atau lokasi kolaborator, tetapi fokus evaluasi prototype tetap pada relevansinya terhadap **Javara Store Kemang**.
- Prototype **tidak mencakup** penjualan tiket, pembayaran, integrasi CRM, atau integrasi langsung dengan sistem operasional Javara.
- Publikasi konten ke Instagram atau kanal media sosial lain **tidak dilakukan secara otomatis**. Draft yang dihasilkan AI harus ditinjau, disunting, dan disetujui oleh tim Javara sebelum digunakan.
- Data peserta, customer, dan performa event aktual **tidak diasumsikan tersedia**. Tim menggunakan data dummy/synthetic dan mendokumentasikan struktur, asumsi, metode analisis, serta keterbatasannya.
- Hasil capstone merupakan **prototype untuk demonstrasi dan validasi relevansi**. Implementasi produksi memerlukan persetujuan mitra, akses dan integrasi data, penyesuaian proses, pengamanan data, serta pengembangan dan pengujian lebih lanjut.
