# F. Rencana Pengujian — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Mengikuti WBS v2.2: **uji black-box dilakukan tim DS** (Krisna untuk endpoint lewat Swagger, Zaky untuk UI), sedangkan **perbaikan bug tetap oleh pembuat kode**. PJ fitur menyiapkan daftar kasus uji.
> - Alur *end-to-end* diuji **semua anggota** dengan Aminadab sebagai koordinator (WBS 10.3.1).
> - Ditambah pengujian yang belum ada: login, `/predict`, model prediksi, fallback GenAI, signed URL, Telegram, chatbot, akses HP, dan uji kemudahan penggunaan.
> - "Memenuhi ambang 1–5" diganti dengan **ambang yang terukur**.

---

## Tabel pengujian

| Fitur yang diuji | Cara menguji | Hasil yang diharapkan | Penguji (PJ) | Pembuat / perbaikan | ID WBS |
|---|---|---|---|---|---|
| Login admin | Login dengan kredensial benar dan salah. Buka halaman admin dan panggil endpoint admin tanpa token. | Kredensial benar masuk ke dashboard admin; salah ditolak dengan pesan. Akses tanpa token ditolak (401). | Zaky / DS (UI), Krisna / DS (endpoint) | Farrel, Bardana | 10.1.1, 10.1.2 |
| Pengelolaan event | Buat event dengan semua kolom terisi, lalu ubah statusnya. Ulangi dengan judul atau jadwal kosong dan target peserta ≤0. | Event tersimpan dan perubahan langsung tampil. Input kosong atau tidak valid ditolak disertai pesan untuk melengkapi. | Zaky / DS, Krisna / DS | Farrel, Bardana | 10.1.1, 10.1.2 |
| Pendaftaran peserta | Daftar dengan nama dan kontak valid. Ulangi dengan nama kosong, format kontak salah, dan kontak yang sama untuk event yang sama. | Data valid tersimpan, halaman sukses tampil, dan peserta muncul di daftar pendaftar admin. Input tidak valid dan pendaftaran ganda ditolak disertai pesan. | Krisna / DS, Zaky / DS | Bardana, Farrel | 10.1.1, 10.1.2 |
| Pencatatan kehadiran | Tandai beberapa pendaftar sebagai hadir, lalu batalkan satu. | Jumlah kehadiran per event sesuai yang ditandai dan tidak melebihi jumlah pendaftar. | Krisna / DS, Zaky / DS | Bardana, Farrel | 10.1.1, 10.1.2 |
| Cleaning dan validasi data | Sisipkan data duplikat, kosong, tidak logis (kehadiran melebihi pendaftar), dan nama lokasi tidak baku. | Data bermasalah terdeteksi dan ditangani sesuai log cleaning. | Krisna / DS | Krisna (ditinjau Zaky) | 5.2.2 |
| Dashboard performa | Bandingkan angka dashboard dengan hitungan manual untuk minimal 5 event dan setiap filter (lokasi, periode, tema). | Target, pendaftar, kehadiran, metrik, dan tren sama dengan hitungan manual. Label "Data synthetic" tampil. | Zaky / DS | Farrel, Bardana | 10.2.1 |
| Model prediksi kehadiran | Evaluasi pada data uji yang disisihkan. Bandingkan baseline, ≥2 model, dan model setelah tuning dengan MAE dan R². | Metrik tercatat untuk setiap model. Model terpilih lebih baik dari baseline, atau alasannya dijelaskan jika tidak. | Aminadab / AE | Aminadab, Naufal | 10.2.2 |
| Endpoint `/predict` | Kirim input valid, field hilang, tipe data salah, nilai di luar rentang, dan permintaan tanpa API key internal. | Input valid menghasilkan estimasi 0–1. Input tidak valid ditolak (422) dengan pesan jelas. Tanpa API key ditolak (401). | Krisna / DS | Aminadab | 10.1.1 |
| Generate caption dan gambar | Tekan tombol pada event tersimpan. Coba juga pada event yang belum disimpan. | Caption memuat judul, jadwal, lokasi, dan kolaborator sesuai data. Gambar 4:5 dan 9:16 dengan teks terbaca. Event yang belum disimpan tidak dapat di-generate. | Zaky / DS (UI), Krisna / DS (endpoint) | Naufal, Farrel | 10.1.1, 10.1.2 |
| Fallback layanan GenAI | Simulasikan kegagalan model utama (key tidak valid, timeout, kuota habis) untuk caption, gambar, dan chatbot. | Sistem beralih ke cadangan, lalu ke template atau background default. Pesan ke pengguna jelas dan model yang terpakai tercatat. | Krisna / DS | Naufal, Aminadab | 10.3.2 |
| Tinjau, sunting, buat ulang, salin, unduh | Sunting caption, tekan generate ulang, salin caption, dan unduh gambar. | Suntingan tersimpan; draft baru muncul dan versi lama tetap di riwayat; caption tersalin; file PNG terunduh. | Zaky / DS | Farrel, Bardana | 10.1.2 |
| Penyimpanan gambar dan signed URL | Unduh lewat signed URL, buka ulang URL setelah lebih dari 15 menit, dan simulasikan upload gagal. | URL kedaluwarsa ditolak. Saat upload gagal, caption tetap tersimpan dan gambar berstatus "gagal" serta dapat diulang. | Krisna / DS | Bardana | 10.1.4 |
| Evaluasi kualitas draft | 10 event uji dinilai 2 penilai dengan rubrik 4 kriteria (ketepatan, kelengkapan, keterbacaan, layout & rasio), skala 1–5. | Rata-rata setiap kriteria ≥4,0 dan tidak ada skor ketepatan informasi di bawah 4. *(Usulan ambang; difinalkan di 8.4.1.)* | Aminadab / AE | Naufal | 8.4.2 |
| *(Tambahan)* Pengingat Telegram | Tautkan akun lewat *deep link*, buat event untuk besok, jalankan job reminder dua kali, kirim `/stop`, dan blokir bot dari akun uji. | Pengingat terkirim satu kali ke akun yang tertaut. `/stop` menghentikan pengingat. Kegagalan kirim tercatat di log tanpa menghentikan pengiriman ke peserta lain. | Krisna / DS | Bardana | 10.1.3 |
| *(Tambahan)* Chatbot Telegram | Uji model intent pada data uji tersisih; ajukan 15 pertanyaan RAG dengan jawaban acuan dan 10 pertanyaan di luar konteks; uji permintaan hubungi admin. | F1-macro dan *confusion matrix* tercatat. Jawaban RAG tepat tanpa halusinasi. Pertanyaan di luar konteks ditolak dengan sopan (target: seluruhnya). Permintaan hubungi admin masuk ke grup admin. | Aminadab / AE (intent), Zaky / DS (RAG & di luar konteks) | Aminadab, Naufal, Bardana | 7.5.1–7.5.3, 10.2.3 |
| Akses HP dan browser | Buka aplikasi online di HP (Android/iOS) dan minimal 2 browser desktop. | Tampilan responsif dan fitur utama dapat dijalankan tanpa instalasi. | Zaky / DS | Farrel, Naufal | 9.2.6, 10.3.2 |
| Kemudahan penggunaan | 2–3 orang di luar tim menjalankan tugas peserta (mendaftar) dan admin (membuat event hingga membaca dashboard) dengan bantuan halaman `/bantuan`. | Keberhasilan, waktu, dan kendala tiap tugas tercatat dan menjadi daftar perbaikan. | Zaky / DS | Farrel | 10.3.3 |
| Alur *end-to-end* | Jalankan satu event di versi online: pembuatan → generate caption & gambar → pendaftaran → pencatatan kehadiran → dashboard. | Seluruh alur berjalan tanpa error dan angka dashboard berubah sesuai data. | Semua anggota (koordinator Aminadab / AE) | Pembuat fitur terkait | 9.1.3, 10.3.1 |

---

## Pencatatan hasil uji

Tim mencatat hasil pengujian di **Google Sheets** pada tab **Test Cases** dengan kolom: ID uji, **ID WBS**, fitur, skenario, langkah, hasil yang diharapkan, hasil aktual, status (lulus/gagal), penguji, dan tanggal. Spreadsheet ini juga memuat tab khusus untuk hasil evaluasi kualitas draft promosi, perbandingan metrik model prediksi, dan hasil uji chatbot.

PJ setiap fitur menyiapkan daftar kasus uji sebelum pengujian. Pengujian black-box dilakukan tim DS agar fitur tidak diuji oleh pembuatnya sendiri.

Setiap uji yang gagal dicatat sebagai **GitHub Issue** di repository terkait, berisi deskripsi masalah, langkah reproduksi, tangkapan layar, label prioritas, dan penanggung jawab perbaikan (pembuat kode). Setelah diperbaiki, fitur diuji ulang oleh penguji yang sama. Hasilnya diperbarui di Test Cases, dan nomor issue ditautkan agar riwayat perbaikan dapat dilacak. Setelah **code freeze 17 Desember**, hanya bug yang menghalangi alur utama yang boleh diperbaiki.
