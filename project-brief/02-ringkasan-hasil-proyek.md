# 2. Ringkasan Hasil Proyek

## Kerangka bantu (hapus setelah narasi jadi)

| Poin | Isi singkat tim |
|---|---|
| Masalah utama Javara | Informasi event, target peserta, pendaftaran, kehadiran, dan hasil event belum tercatat dalam satu alur, sehingga performa antarevent sulit dibandingkan. Materi promosi media sosial dibuat manual untuk setiap event. (Use case, interview 20 Okt 2026) |
| Pengguna | Admin tim Javara (panel `/admin/*`) dan calon peserta event (halaman publik) |
| Cara kerja sebelumnya | Pencatatan event, pendaftar, dan kehadiran terpisah-pisah; konten promosi disusun manual per event. Tidak ada metrik baku untuk keterisian dan *no-show*. |
| Peran Full-stack | Halaman daftar & detail event, pendaftaran + kode pendaftaran, login admin, pengelolaan event, daftar pendaftar + check-in, halaman promosi (tinjau, sunting, buat ulang, salin, unduh), dashboard, halaman Bantuan; back-end Express + PostgreSQL yang menghubungkan layanan AI dan data. |
| Peran Gen AI | Model intent buatan tim (TF-IDF + Logistic Regression, 5 intent) yang mengarahkan asisten chat "Tanya Javara"; model sentimen feedback; RAG untuk info Javara; generator caption & poster 4:5 dan 9:16 berbasis Gemini dengan cadangan template, lalu teks event ditempel dengan Pillow. |
| Peran Data Science | Data sintetis event (320 event), wrangling (28.188 → 27.188 baris, log pembersihan), 5 metrik performa event, EDA + rekomendasi, dataset intent (600) dan sentimen (400), knowledge base, spesifikasi dashboard. |
| Hasil yang **sudah terbukti** (+ angka) | F1-macro intent 0,846 (150 data uji, terpisah per klaster); F1-macro sentimen 0,725 (80 data uji); 5 alur chat diverifikasi di aplikasi online; 14 pertanyaan di luar konteks: 7 ditolak, 2 diminta mengulang, 5 salah alur, 0 jawaban karangan; pengingat H-1 dan permintaan feedback H+1 dari Cloud Scheduler terkirim satu kali ke peserta event uji; 469 test otomatis lulus (api 124, ai 315, data 30); draft promosi 10 event uji lulus ambang rubrik 2 penilai (rata-rata ketepatan 4,95, kelengkapan 5,00, keterbacaan 4,45, layout & rasio 4,45 dari 5). |
| Manfaat yang **masih harapan** | Draft promosi lebih cepat disiapkan; performa event lebih mudah dibandingkan; calon peserta mendapat jawaban kapan saja. Penghematan waktu belum diukur. |
| Keterbatasan utama | Semua data sintetis; belum diuji pada operasional Javara; pencocokan angka dashboard live dengan notebook belum dilakukan. Bot Telegram baru aktif menjelang pengumpulan. Pengingat H-1 dan permintaan feedback H+1 terjadwal sudah terkirim satu kali ke peserta pada event uji, tetapi belum ada balasan feedback dari peserta nyata, sehingga feedback di dashboard masih berasal dari data seed. |

## Ringkasan

Javara, UMKM pangan lokal dengan *flagship store* di Kemang, menggelar event dan kolaborasi bersama chef, restoran, dan komunitas untuk menarik pengunjung ke toko. Sebelumnya, informasi event, target peserta, pendaftaran, kehadiran, dan hasil event belum tercatat dalam satu alur, sehingga performa antarevent sulit dibandingkan. Materi promosi media sosial juga dibuat manual untuk setiap event. Pengguna solusi adalah admin tim Javara dan calon peserta event.

Tim membangun aplikasi web Javara Events yang dapat dibuka di browser desktop dan ponsel. Anggota Full-stack membangun halaman event dan pendaftaran, panel admin untuk mengelola event, pendaftar, kehadiran, dan dashboard, serta back-end yang menghubungkan semua layanan. Anggota Gen AI melatih model klasifikasi intent sendiri untuk asisten chat "Tanya Javara", model sentimen feedback, jawaban info Javara berbasis RAG, dan generator draft caption serta poster berbasis Gemini. Anggota Data Science menyiapkan dan membersihkan data sintetis, mendefinisikan lima metrik performa event, menganalisisnya, dan menyediakan dataset model.

Pada pengujian internal, model intent mencapai F1-macro 0,846 pada 150 data uji terpisah, dan kelima alur chat berjalan di aplikasi online. Dari 14 pertanyaan di luar konteks, tidak ada yang dijawab dengan informasi karangan, walaupun 5 masih masuk alur yang salah. Draft caption dan poster untuk 10 event uji lulus ambang rubrik dua penilai, dengan rata-rata ketepatan informasi 4,95 dari 5. Semua data bersifat sintetis, dan solusi belum diuji pada operasional Javara. Solusi diharapkan mempercepat penyiapan promosi dan memudahkan evaluasi event, tetapi penghematan waktunya belum diukur.

<!-- Jumlah kata: 232 -->
