# A. Ringkasan Eksekutif — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Menambahkan **estimasi tingkat kehadiran** (model regresi, Main Quest Gen AI) dan **login admin** ke daftar fitur utama, karena keduanya ada di cakupan dan WBS tetapi belum disebut.
> - Menambahkan **fitur tambahan Telegram** (pengingat H-1 dan chatbot) dengan label "tambahan" agar asesor tahu fitur ini bukan inti.
> - Menyebut **pengguna, masalah, tujuan, solusi, manfaat** secara eksplisit sesuai rubrik Ringkasan Eksekutif.
> - Menambahkan kalimat batasan (data synthetic, draft wajib ditinjau) agar manfaat tidak diklaim berlebihan.

---

## Teks siap pakai

Javara adalah UMKM pangan yang memasarkan produk natural, organik, dan artisan dari berbagai daerah di Indonesia, dengan *flagship store* di Kemang, Jakarta Selatan. Untuk menarik pengunjung ke toko, terutama Javara Store Kemang, Javara menggelar event dan kolaborasi bersama restoran, chef, dan komunitas, baik di toko maupun di lokasi mitra.

**Masalah prioritas.** Pengelolaan event belum terstruktur. Informasi kegiatan, target peserta, RSVP, kehadiran aktual, dan hasil event tidak tercatat dalam satu alur, sehingga performa antarkegiatan sulit dibandingkan dan jumlah peserta yang benar-benar hadir sulit diperkirakan sejak awal. Selain itu, materi promosi media sosial untuk setiap event masih disiapkan secara manual.

**Pengguna.** Aplikasi digunakan oleh dua pihak. **Admin (tim Javara)** memakainya untuk mengelola event, mencatat kehadiran, melihat performa, dan menyiapkan draft promosi. **Peserta (calon pengunjung)** memakainya untuk melihat informasi event dan mendaftar.

**Tujuan.** Membangun prototype website Event Management & AI-Powered Promotional Content yang menyatukan seluruh proses dalam satu alur *end-to-end*: pembuatan event → pembuatan draft promosi → pendaftaran peserta → pencatatan kehadiran aktual → analisis performa event.

**Solusi.** Fitur utama:

1. **Pengelolaan event oleh admin** (setelah login), meliputi judul, tema, jadwal, lokasi, kolaborator, target peserta, dan status.
2. **Halaman informasi dan formulir pendaftaran** bagi peserta (minimal nama dan kontak).
3. **Daftar pendaftar dan pencatatan kehadiran aktual** secara manual saat event berlangsung.
4. **Estimasi tingkat kehadiran** (*attendance rate*) dari model regresi yang dilatih tim menggunakan data event. Estimasi tampil saat admin membuat atau mengedit event, sehingga admin dapat membandingkan perkiraan jumlah hadir dengan target.
5. **Dashboard performa event** yang membandingkan target, jumlah pendaftar, dan kehadiran aktual, menampilkan tren, serta dapat difilter berdasarkan lokasi (Javara Store Kemang atau lokasi mitra), periode, dan tema.
6. **Tombol "Generate Caption dan Gambar"** berbasis API Generative AI (Gemini, dengan cadangan otomatis bila layanan gagal). Sistem menghasilkan draft caption dan gambar promosi Instagram dari data event, dengan layout tetap dan rasio 4:5 serta 9:16. Teks event pada gambar ditempel langsung dari data agar akurat. Draft dapat ditinjau, disunting, dibuat ulang, disalin, dan diunduh, serta diberi label "Draft AI — wajib ditinjau".

Sebagai **fitur tambahan**, peserta dapat mengaktifkan **pengingat H-1 melalui Telegram** dan bertanya lewat **chatbot Javara di Telegram** seputar event, cara mendaftar, dan informasi umum Javara.

**Manfaat yang diharapkan.** Tim Javara memiliki satu alur kerja dari pembuatan event hingga evaluasi. Draft promosi dapat disiapkan lebih cepat, sementara keputusan publikasi tetap berada di tangan tim Javara. Perencanaan event berikutnya dapat didasarkan pada data dan estimasi kehadiran, dan peserta lebih mudah mendaftar serta diingatkan sebelum acara. Solusi ini mendukung tujuan utama Javara, yaitu meningkatkan *traffic* ke Javara Store, terutama di Kemang.

Prototype ini menggunakan **data synthetic** yang dibuat tim berdasarkan asumsi terdokumentasi. Angka dashboard, performa model, dan temuan analisis belum menggambarkan kondisi nyata Javara dan perlu divalidasi dengan data asli sebelum digunakan untuk keputusan bisnis.

---

## Bahan untuk presentasi (pahami, jangan dihafal)

- **Kenapa ada model prediksi padahal use case tidak memintanya?** Main Quest Gen AI mewajibkan model yang dibangun sendiri dari data tim DS. Estimasi kehadiran dipilih karena langsung menjawab masalah "sulit memperkirakan berapa yang hadir" dan memakai data yang memang ada di alur event.
- **Kenapa teks pada gambar ditempel sistem, bukan dibuat AI?** Model gambar sering salah menulis teks. Dengan menempelkan judul, tanggal, lokasi, dan kolaborator dari database, informasi penting dijamin sesuai data event.
- **Kenapa Telegram hanya tambahan?** Tidak diminta use case, tetapi mendukung kehadiran (pengingat) dan mengurangi pertanyaan berulang ke admin. Jika waktu tidak cukup, fitur ini dipangkas lebih dulu.
