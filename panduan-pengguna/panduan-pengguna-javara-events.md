# Panduan Pengguna Javara Events

**Platform Manajemen Event dan Konten Promosi Berbasis AI untuk Javara Culture**

| | |
| --- | --- |
| **Tim** | A26-CS286 |
| **Program** | Asah led by Dicoding, supported by GoTo (2026) |
| **Use case** | Event Management & AI-Powered Promotional Content |
| **Versi dokumen** | 1.0, Desember 2026 |
| **Alamat aplikasi** | https://asah-a26-cs286.web.app |

<div style="page-break-after: always;"></div>

## Daftar Isi

**Pendahuluan**

- Tentang dokumen ini
- Cara membaca panduan ini

**Bagian A. Panduan Peserta**

- A.1 Mencari event
- A.2 Melihat detail event
- A.3 Bertanya lewat Tanya Javara
- A.4 Mengisi form pendaftaran
- A.5 Menyimpan kode pendaftaran
- A.6 Menautkan Telegram (opsional)
- A.7 Check-in di lokasi
- A.8 Memberi feedback lewat Telegram
- A.9 Berhenti menerima notifikasi
- A.10 Pertanyaan umum

**Bagian B. Panduan Admin**

- B.1 Masuk ke panel admin
- B.2 Membuat dan mengelola event
- B.3 Membuat materi promosi dengan AI
- B.4 Mempublikasikan event
- B.5 Memantau pendaftar dan mencatat kehadiran
- B.6 Membaca Dashboard & Feedback
- B.7 Masalah yang sering terjadi

**Lampiran**

- Daftar Gambar

<div style="page-break-after: always;"></div>

## Pendahuluan

### Tentang dokumen ini

Javara Events adalah aplikasi web untuk mengelola event Javara Culture, mulai dari pendaftaran peserta sampai evaluasi setelah acara. Aplikasi ini memiliki dua sisi:

| Pengguna | Yang dilakukan | Alamat |
| --- | --- | --- |
| **Peserta** | Mencari event, bertanya ke asisten, mendaftar, menerima pengingat, dan memberi feedback | https://asah-a26-cs286.web.app |
| **Admin** (tim Javara) | Membuat event, membuat materi promosi dengan AI, mencatat kehadiran, dan membaca dashboard | https://asah-a26-cs286.web.app/admin/login |

Dokumen ini terdiri dari dua bagian. **Bagian A** untuk peserta dan **Bagian B** untuk admin. Setiap bagian dapat dibaca terpisah.

> **Catatan:** Aplikasi ini adalah **prototipe capstone**. Seluruh event, kuota, pendaftar, kehadiran, dan feedback yang tampil adalah **data synthetic** untuk demonstrasi, bukan jadwal atau catatan resmi Javara.

### Cara membaca panduan ini

- Teks **tebal** menunjukkan nama tombol, menu, kolom, atau label yang tertulis di layar.
- Teks _miring_ menunjukkan pesan yang ditampilkan aplikasi atau bot.
- Kotak **Catatan**, **Tips**, dan **Penting** berisi informasi tambahan yang perlu diperhatikan.
- Gambar diambil dari aplikasi online pada lebar layar 1280 px (desktop) atau 360 px (HP).

<div style="page-break-after: always;"></div>

# Bagian A. Panduan Peserta

Bagian ini menjelaskan cara mencari event Javara Culture, bertanya lewat **Tanya Javara**, mendaftar, menautkan Telegram, memberi feedback, dan berhenti menerima notifikasi.

- **Alamat situs:** https://asah-a26-cs286.web.app
- **Biaya:** gratis, tanpa membuat akun
- **Yang perlu disiapkan:** nama lengkap dan nomor HP atau email aktif. Akun Telegram hanya diperlukan jika ingin menerima pengingat.
- **Bantuan di dalam aplikasi:** bagian **FAQ** di beranda (https://asah-a26-cs286.web.app/#faq).

### Ringkasan alur peserta

| No | Langkah | Di mana | Wajib? |
| --- | --- | --- | --- |
| A.1 | Mencari event | Beranda, bagian **Event** | Ya |
| A.2 | Melihat detail event | Halaman detail event | Ya |
| A.3 | Bertanya lewat Tanya Javara | Tombol chat di pojok kanan bawah | Tidak |
| A.4 | Mengisi form pendaftaran | Halaman **Form Pendaftaran** | Ya |
| A.5 | Menyimpan kode pendaftaran | Halaman **Pendaftaran berhasil** | Ya |
| A.6 | Menautkan Telegram | Aplikasi Telegram | Tidak |
| A.7 | Check-in di lokasi | Lokasi event | Ya |
| A.8 | Memberi feedback | Telegram, sehari setelah event | Tidak |
| A.9 | Berhenti menerima notifikasi | Telegram | Tidak |

## A.1 Mencari event

1. Buka https://asah-a26-cs286.web.app.
2. Tekan **Jelajahi Event** di bagian atas, atau pilih menu **Event** di navbar.
3. Pilih chip tema untuk menyaring event: **Semua Event**, **Belanja**, **Kuliner**, **Kelas & Belajar**, **Kolaborasi Artisan**, atau **Workshop & Cicip**.
4. Tiap kartu event menampilkan judul, jadwal, lokasi, dan status kuota:
   - **Kuota Tersedia · X dari Y kursi**: pendaftaran masih dibuka.
   - **Hampir Penuh · X kursi**: kursi tinggal sedikit.
   - **Kuota Penuh**: pendaftaran ditutup.
5. Jika daftarnya panjang, tekan **Muat lebih banyak** di bawah daftar.
6. Tekan **Lihat Detail & Daftar** pada event yang diminati.

<!-- SCREENSHOT P01 | lebar 1280 | Beranda bagian Event: chip filter tema + kartu event dengan status kuota -->
![Gambar 1. Beranda, bagian Event dengan chip filter tema dan kartu event](img/peserta/01-beranda-event.png)

_Gambar 1. Beranda, bagian Event dengan chip filter tema dan kartu event_

> **Tips:** Ingin membaca dalam Bahasa Inggris? Gunakan pengalih **ID | EN** di navbar. Pilihan ini berlaku untuk semua halaman peserta.

## A.2 Melihat detail event

Halaman detail memuat:

- **Tanggal & Waktu**, **Lokasi** (Javara Store Kemang atau lokasi mitra), serta **Kuota & Peserta** (jumlah terdaftar dan sisa kursi).
- Tab **Tentang** (deskripsi), **Agenda** (susunan sesi), dan **Kolaborator** (chef, komunitas, atau kedai mitra).
- Tombol **Bagikan** atau **Salin Tautan** untuk mengirim event ke teman.

Jika masih ada kursi, tekan **Daftar Sekarang**. Di HP, tombol ini menempel di bagian bawah layar.

<!-- SCREENSHOT P02 | lebar 1280 | Detail event: tanggal, lokasi, kuota, tab Tentang/Agenda/Kolaborator, tombol Daftar Sekarang -->
![Gambar 2. Halaman detail event](img/peserta/02-detail-event.png)

_Gambar 2. Halaman detail event dengan informasi jadwal, lokasi, kuota, dan tombol Daftar Sekarang_

## A.3 Bertanya lewat Tanya Javara

**Tanya Javara** adalah asisten otomatis untuk pertanyaan seputar event, cara daftar, dan Javara Store Kemang. Tidak perlu login.

1. Tekan tombol chat **Tanya Javara** di pojok kanan bawah. Tombol ini ada di beranda dan halaman detail event.
2. Pilih pertanyaan cepat (**Cara daftar?**, **Lokasi Javara Kemang?**, **Event apa yang akan datang?**), atau ketik pertanyaan sendiri lalu kirim.
3. Jawaban diberi label **Asisten otomatis** beserta sumbernya.
4. Tekan **Ulangi obrolan** untuk memulai percakapan baru.

Jika chat dibuka dari halaman detail event, asisten tahu event mana yang sedang dilihat, jadi pertanyaan seperti "jam berapa mulainya?" bisa langsung dijawab.

<!-- SCREENSHOT P03 | lebar 360 | Widget Tanya Javara terbuka dengan satu pertanyaan dan jawabannya -->
![Gambar 3. Widget Tanya Javara di layar HP](img/peserta/03-tanya-javara.png)

_Gambar 3. Widget Tanya Javara di layar HP_

Hal yang perlu diketahui:

- Jawaban dibuat otomatis dan bisa kurang tepat. Selalu cek jam dan lokasi di halaman detail event.
- Satu pesan maksimal 500 karakter, dan maksimal 10 pesan per menit. Jika batas tercapai, tunggu sebentar lalu kirim lagi.
- Asisten hanya menjawab seputar Javara dan event-nya. Untuk bicara dengan admin, asisten akan mengarahkan ke bot Telegram Javara.

## A.4 Mengisi form pendaftaran

Di halaman **Form Pendaftaran**, isi kolom berikut:

| Kolom | Aturan | Contoh |
| --- | --- | --- |
| **Nama Lengkap** | Wajib, 3–80 karakter. Nama ini tampil di daftar hadir saat check-in. | Sari Wulandari |
| **No. HP atau Email** | Wajib. Nomor HP Indonesia atau alamat email yang valid. | 081234567890 atau sari@email.com |

1. Isi **Nama Lengkap** dan **No. HP atau Email**.
2. **Opsional:** centang **Kirim pengingat dan permintaan feedback via Telegram** jika ingin menerima pengingat H-1 dan permintaan ulasan setelah acara.
3. Tekan **Daftar Sekarang**. Kartu di sisi form menampilkan ringkasan event dan sisa kursi.

<!-- SCREENSHOT P04 | lebar 1280 | Form pendaftaran terisi data uji (nama "Uji QA 1", email uji1@example.com), kartu centang Telegram, kartu ringkasan event -->
![Gambar 4. Form pendaftaran peserta](img/peserta/04-form-pendaftaran.png)

_Gambar 4. Form pendaftaran dengan kartu ringkasan event_

Jika pendaftaran gagal, kolom yang bermasalah ditandai merah dan layar bergulir ke kolom tersebut:

| Pesan | Artinya | Yang dilakukan |
| --- | --- | --- |
| _Nama minimal 3 karakter._ | Nama terlalu pendek | Tulis nama lengkap |
| _Gunakan no. HP (contoh 081234567890) atau email yang valid._ | Format kontak salah | Periksa angka atau penulisan email |
| _Kontak ini sudah terdaftar di event ini_ | Kontak yang sama sudah dipakai untuk event ini | Tidak perlu mendaftar ulang. Satu kontak hanya bisa mendaftar sekali per event. |
| _Kuota event ini sudah penuh_ | Kursi sudah habis saat form dibuka | Pilih event atau sesi lain |

## A.5 Menyimpan kode pendaftaran

Setelah berhasil, muncul halaman **Pendaftaran berhasil** berisi tiket digital:

- **Kode pendaftaran**: tekan **Salin Kode**, atau ambil tangkapan layar halaman ini.
- **Nama Peserta**, **Jadwal**, dan **Lokasi**.

Kode ini adalah bukti pendaftaranmu. Saat check-in, admin mencari namamu atau kontak yang dipakai saat mendaftar.

<!-- SCREENSHOT P05 | lebar 1280 | Halaman Pendaftaran berhasil: kartu tiket dengan kode, tombol Salin Kode, kartu Aktifkan pengingat Telegram -->
![Gambar 5. Halaman Pendaftaran berhasil](img/peserta/05-sukses.png)

_Gambar 5. Halaman Pendaftaran berhasil dengan kode pendaftaran_

## A.6 Menautkan Telegram (opsional)

Langkah ini hanya muncul jika kamu mencentang opsi Telegram di langkah A.4.

1. Di halaman **Pendaftaran berhasil**, tekan **Aktifkan pengingat Telegram**.
2. Aplikasi Telegram terbuka di chat bot Javara Events. Tekan **Start** (atau **Mulai**).
3. Bot membalas: _"Akun Anda (nama) berhasil terhubung dengan pendaftaran event ..."_. Artinya pengingat sudah aktif.

Jika tidak mencentang opsi Telegram, halaman sukses menampilkan _Pengingat Telegram tidak diaktifkan_. Kamu tetap terdaftar, dan tetap bisa bertanya lewat tombol **Tanya lewat Telegram**.

Setelah tertaut:

- **H-1 (sehari sebelum event)**, bot mengirim pengingat berisi nama acara, waktu (WIB), dan lokasi.
- Pesan teks biasa ke bot dijawab oleh asisten Tanya Javara, sama seperti chat di situs.

<!-- SCREENSHOT T01 | lebar 360 atau HP asli | Chat bot Telegram: pesan konfirmasi berhasil terhubung setelah menekan Start -->
<p align="center"><img src="img/peserta/06-telegram-tertaut.png" alt="Gambar 6. Konfirmasi Telegram berhasil tertaut" width="300"></p>

_Gambar 6. Konfirmasi Telegram berhasil tertaut_

## A.7 Check-in di lokasi

1. Datang ke lokasi sesuai jadwal.
2. Sebutkan nama, atau no. HP/email yang dipakai saat mendaftar, kepada admin. Tunjukkan **kode pendaftaran** jika diminta sebagai bukti.
3. Admin menandai kehadiranmu di daftar hadir.

## A.8 Memberi feedback lewat Telegram

Hanya untuk peserta yang **menautkan Telegram** dan **tercatat hadir**.

1. Sehari setelah event, bot mengirim pesan: _"Terima kasih telah menghadiri event ... Bagaimana pengalaman Anda mengikuti acara ini?"_
2. **Balas pesan itu langsung dalam 48 jam** dengan ulasan atau saranmu, dalam kalimat biasa.
3. Bot membalas ucapan terima kasih. Ulasanmu tersimpan dan dibaca tim Javara.

> **Catatan:** Feedback dikelompokkan otomatis oleh model AI (positif atau negatif) untuk membantu tim Javara membaca masukan dengan cepat. Lewat 48 jam, balasan tidak lagi dicatat sebagai feedback.

<!-- SCREENSHOT (aktifkan setelah job feedback-h1 terbukti mengirim pesan, paling cepat 19 Des 09.00 WIB untuk event 18 Des) | Chat bot: permintaan feedback H+1, balasan peserta, dan ucapan terima kasih. Saat diaktifkan, beri nomor Gambar 7 dan geser nomor gambar admin
![Gambar T2. Permintaan dan balasan feedback di Telegram](img/peserta/08-telegram-feedback.png)

_Gambar T2. Permintaan dan balasan feedback di Telegram_
-->

## A.9 Berhenti menerima notifikasi

1. Buka chat bot Javara Events di Telegram.
2. Kirim **/stop**.
3. Bot mengonfirmasi bahwa notifikasi dihentikan dan tautan chat dihapus.

Pendaftaranmu **tidak** dibatalkan. Kamu tetap bisa hadir dan check-in seperti biasa.

## A.10 Pertanyaan umum

**Apakah harus membuat akun?**
Tidak. Cukup nama dan nomor HP atau email.

**Apakah Telegram wajib?**
Tidak. Telegram hanya untuk pengingat dan permintaan feedback.

**Kuota penuh, bagaimana?**
Pendaftaran ditutup otomatis saat kursi habis. Pantau bagian **Event** di beranda untuk sesi lain.

**Data saya dipakai untuk apa?**
Nama dan kontak hanya dipakai untuk pendaftaran, pengingat, dan menghubungimu terkait event yang diikuti.

**Saya lupa kode pendaftaran.**
Sebutkan nama dan kontak yang dipakai saat mendaftar kepada admin di lokasi. Admin bisa mencarinya di daftar pendaftar.

Ringkasan pertanyaan umum juga tersedia di situs, bagian **FAQ** di beranda.

<div style="page-break-after: always;"></div>

# Bagian B. Panduan Admin

Bagian ini untuk tim Javara yang mengelola event: masuk ke panel, membuat event, membuat materi promosi dengan AI, memantau pendaftar, mencatat kehadiran, dan membaca dashboard.

- **Alamat panel:** https://asah-a26-cs286.web.app/admin/login
- **Perangkat:** laptop untuk membuat event dan promosi. HP cukup untuk check-in di lokasi (tampilan menyesuaikan lebar 360 px).
- **Bantuan di dalam aplikasi:** menu **Bantuan & Panduan** di sidebar berisi ringkasan 5 langkah dan arti setiap metrik.

> **Catatan:** Panel admin tidak ditautkan dari halaman peserta. Buka alamat di atas secara langsung, lalu simpan sebagai bookmark.

### Alur kerja 5 langkah

```text
1. Kelola Event         → buat event, simpan sebagai Draft
2. Generator Promosi    → generate caption & poster, tinjau, sunting, salin, unduh
3. Kelola Event         → ubah status ke Dipublikasikan (Aktif)
4. Pendaftar & Hadir    → pantau pendaftar, tandai hadir saat acara
5. Dashboard & Feedback → evaluasi performa dan ulasan setelah acara
```

| Menu di sidebar | Alamat | Dipakai untuk |
| --- | --- | --- |
| **Kelola Event** | /admin | Membuat, mengubah, mempublikasikan, dan menghapus event |
| **Pendaftar & Hadir** | /admin/pendaftar | Melihat pendaftar, check-in, ekspor CSV |
| **Generator Promosi** | /admin/promosi | Caption dan poster Instagram dari data event |
| **Dashboard & Feedback** | /admin/dashboard | Metrik performa dan sentimen feedback |
| **Bantuan & Panduan** | /admin/bantuan | Ringkasan panduan dan definisi metrik |

## B.1 Masuk ke panel admin

1. Buka https://asah-a26-cs286.web.app/admin/login.
2. Isi email dan kata sandi admin, lalu tekan **Masuk ke Panel**.
   - Email harus berformat valid, dan kata sandi minimal 8 karakter.
   - Akun admin diberikan oleh tim pengembang. Kredensial **tidak** dicantumkan di dokumen ini.
3. Setelah berhasil, kamu masuk ke halaman **Kelola Event**.

<!-- SCREENSHOT A01 | lebar 1280 | Halaman Masuk ke Panel Admin, form kosong (jangan tampilkan kata sandi) -->
![Gambar 7. Halaman Masuk ke Panel Admin](img/admin/01-login.png)

_Gambar 7. Halaman Masuk ke Panel Admin_

Untuk keluar, tekan **Keluar** di sidebar. Sesi juga berakhir saat tab browser ditutup. Jika sesi kedaluwarsa, panel kembali ke halaman login dengan pesan _Sesi admin berakhir_. Masuk lagi untuk melanjutkan.

## B.2 Membuat dan mengelola event

### Membuat event baru

1. Di **Kelola Event**, tekan **Buat Event Baru**. Form terbuka di panel samping.
2. Isi kolom sesuai aturan pada tabel di bawah.
3. Biarkan status **Draft** dulu, lalu tekan **Simpan Event**.
4. Muncul pemberitahuan **Berhasil**, dan event masuk ke tabel **Daftar Event Terjadwal**.

| Kolom | Aturan |
| --- | --- |
| **Judul Event** | Wajib, minimal 5 karakter |
| **Tema Kegiatan** | Wajib: Belanja, Kuliner, Kelas & Belajar, Kolaborasi Artisan, atau Workshop & Cicip |
| **Deskripsi** | Wajib, minimal 20 karakter. Tampil di tab **Tentang** pada halaman peserta. |
| **Tanggal** dan **Jam Mulai (WIB)** | Wajib |
| **Lokasi** | **Javara Store Kemang** atau **Lokasi Mitra** |
| **Nama Tempat** | Wajib, contoh "Javara Store Kemang, Lt. 2" atau nama restoran mitra |
| **Kolaborator** | Opsional: chef, komunitas, atau kedai mitra |
| **Agenda** | Opsional, satu baris per sesi |
| **Target Peserta** | Wajib, angka bulat 1–500. Ini menjadi kuota kursi. |
| **Status Kegiatan** | **Draft** (tidak tampil ke peserta) atau **Dipublikasikan (Aktif)** |

<!-- SCREENSHOT A02 | lebar 1280 | Panel samping Buat Event Baru dengan semua kolom terisi -->
![Gambar 8. Panel Buat Event Baru](img/admin/02-form-event.png)

_Gambar 8. Panel Buat Event Baru dengan kolom terisi_

> **Tips:** Simpan sebagai Draft dulu agar materi promosi bisa disiapkan dan ditinjau sebelum event terlihat oleh peserta.

### Mencari dan mengubah event

- Ringkasan di atas tabel: **Total Event**, **Dipublikasikan**, **Total Pendaftar**, dan **Rata-rata Terisi**.
- Saring dengan tab **Semua / Aktif / Draft**, atau ketik di kolom **Cari judul, lokasi, atau kolaborator...**.
- Kolom **Okupansi** menampilkan jumlah terdaftar dibanding kuota beserta persentasenya.
- Tombol di kolom **Aksi**:
  - **Ubah** membuka form untuk mengubah detail event.
  - **Pendaftar** membuka daftar pendaftar event itu.
  - **Feedback** membuka halaman **Feedback Event** berisi semua ulasan peserta untuk event itu.
  - **Promosi AI** membuka Generator Promosi untuk event itu.
  - Di layar 1280 px, tombol **Pendaftar** dan **Feedback** tampil sebagai ikon saja. Arahkan kursor untuk melihat namanya.

<!-- SCREENSHOT A03 | lebar 1280 | Kelola Event: 4 KPI, tab Semua/Aktif/Draft, tabel event dengan tombol Ubah/Pendaftar/Promosi AI -->
![Gambar 9. Halaman Kelola Event](img/admin/03-kelola-event.png)

_Gambar 9. Halaman Kelola Event dengan ringkasan, filter, dan tabel event_

### Menghapus event

Buka **Ubah**, tekan **Hapus**, lalu konfirmasi dengan **Ya, Hapus**. Event yang **sudah punya pendaftar tidak bisa dihapus** agar data peserta tidak hilang. Untuk menyembunyikannya dari peserta, ubah statusnya ke **Draft**.

## B.3 Membuat materi promosi dengan AI

1. Buka **Generator Promosi**, atau tekan **Promosi AI** di baris event pada Kelola Event.
2. Pilih event di **Event Sumber Data**.
3. Tekan **Generate Caption & Gambar**. Tunggu beberapa saat hingga draft muncul.
4. Hasilnya terdiri dari:
   - **Pratinjau Poster** dalam dua rasio: **Feed 4:5** (feed Instagram) dan **Story 9:16** (Story & Reels). Tekan **Perbesar** untuk memeriksa poster dalam ukuran penuh.
   - **Caption Instagram** yang bisa disunting.

<!-- SCREENSHOT A04 | lebar 1280 | Generator Promosi setelah generate: alert Draft AI, pratinjau poster 4:5 dan 9:16, kolom caption -->
![Gambar 10. Hasil Generator Promosi](img/admin/04-promosi-hasil.png)

_Gambar 10. Hasil Generator Promosi: poster 4:5 dan 9:16 serta caption Instagram_

> **Penting: Draft AI wajib ditinjau.** Sebelum menyalin atau mengunduh, periksa tanggal, lokasi (Kemang atau mitra), nama kolaborator, dan kesesuaian dengan brand Javara. Konten **tidak** diposting otomatis ke Instagram.

### Meninjau, menyunting, dan mengambil hasil

| Tindakan | Tombol | Keterangan |
| --- | --- | --- |
| Menyunting caption | Ketik di kolom **Caption Instagram**, lalu **Simpan Suntingan** | Maksimal 2.200 karakter (batas Instagram). Bilah di bawah kolom menunjukkan sisa kapasitas. |
| Membatalkan suntingan | **Reset ke draf AI** | Muncul setelah caption diubah. Mengembalikan caption ke versi terakhir yang tersimpan. |
| Menyalin caption | **Salin Caption** | Caption masuk ke clipboard, siap ditempel di Instagram. |
| Mengunduh poster | **Unduh 4:5 (PNG)** / **Unduh 9:16 (PNG)** | Unggah file PNG ini secara manual ke Instagram. |
| Membuat versi baru | **Generate Ulang** | Membuat draft baru. Draft lama tetap tersimpan di sistem, tetapi panel hanya menampilkan draft terbaru. Maksimal 10 draft per event per hari. |
| Gambar gagal dibuat | **Ulangi Gambar** / **Ulangi Gambar yang Gagal** | Hanya gambar yang dibuat ulang. Caption tetap tersimpan. Maksimal 3 kali per draft. |

## B.4 Mempublikasikan event

1. Kembali ke **Kelola Event**, lalu tekan **Ubah** pada event tersebut.
2. Ubah **Status Kegiatan** menjadi **Dipublikasikan (Aktif)**.
3. Tekan **Simpan Event**.

Event kini tampil di beranda peserta dan bisa didaftari. Bagikan caption dan poster dari langkah B.3 ke Instagram Javara.

## B.5 Memantau pendaftar dan mencatat kehadiran

1. Buka **Pendaftar & Hadir**, atau tekan **Pendaftar** di baris event pada Kelola Event.
2. Pilih event di **Event Aktif**.
3. Ringkasan di atas menampilkan **Total Terdaftar**, **Sudah Hadir** (dengan persentase), **Belum Hadir**, dan **Telegram Tertaut**.

<!-- SCREENSHOT A05 | lebar 1280 | Pendaftar & Hadir: pemilih event, 4 KPI, tab filter, tabel dengan tombol Tandai Hadir (event berisi pendaftar uji) -->
![Gambar 11. Halaman Pendaftar & Hadir](img/admin/05-pendaftar.png)

_Gambar 11. Halaman Pendaftar & Hadir_

### Check-in saat acara berlangsung

1. Saat peserta datang, cari namanya di kolom **Cari nama, no. HP, atau email...**.
2. Pastikan nama dan kontak di daftar sesuai dengan peserta yang datang.
3. Tekan **Tandai Hadir**. Status berubah dari **Terdaftar** menjadi **Sudah Hadir**.
4. Jika salah tandai, tekan **Batalkan** (di HP: **Batalkan Hadir**).

Tips selama acara:

- Pilih tab **Belum Hadir** agar daftar hanya berisi peserta yang belum check-in. Tab **Sudah Hadir** dan **Semua** tersedia untuk pengecekan.
- Di HP, daftar berubah menjadi kartu dengan tombol besar yang mudah ditekan.
- Jika muncul _Perubahan belum tersimpan_, periksa koneksi lalu tekan tombolnya lagi.

<!-- SCREENSHOT A06 | lebar 360 | Check-in di HP: kartu peserta dengan tombol Tandai Hadir -->
<p align="center"><img src="img/admin/06-checkin-mobile.png" alt="Gambar 12. Check-in peserta di HP" width="300"></p>

_Gambar 12. Check-in peserta di layar HP_

### Kolom Telegram

| Status | Arti |
| --- | --- |
| **Tertaut** | Peserta sudah menautkan Telegram dan akan menerima pengingat H-1 serta permintaan feedback |
| **Menunggu** | Peserta memilih Telegram saat mendaftar tetapi belum menekan Start di bot |
| **Tidak opt-in** | Peserta tidak memilih pengingat Telegram |

Permintaan feedback hanya dikirim ke peserta yang **Tertaut** dan **Sudah Hadir**. Karena itu, pencatatan kehadiran yang lengkap juga menentukan siapa yang dimintai ulasan.

### Ekspor daftar hadir

Tekan **Unduh CSV** untuk mengunduh daftar pendaftar event terpilih. Kolomnya: No, Nama, Kontak, Status Telegram, dan Status Kehadiran. File ini bisa dibuka di Excel atau Google Sheets, misalnya sebagai daftar hadir cetak.

## B.6 Membaca Dashboard & Feedback

Buka **Dashboard & Feedback** setelah acara selesai. Dashboard membantu tim Javara memantau kondisi acara dalam satu layar tanpa mengolah file Excel secara manual:

- Mengetahui seberapa penuh pendaftaran dibanding target kursi.
- Memantau tingkat kehadiran dan jumlah pendaftar yang tidak datang (_no-show_).
- Membandingkan hasil di **Javara Store Kemang** dengan **Lokasi Mitra**, antar-tema, maupun antar-kolaborator.
- Melihat proporsi ulasan positif dan negatif sebagai bahan evaluasi cepat.

> **Catatan:** Selama label **Data synthetic** tampil di halaman ini, seluruh angka event, pendaftar, kehadiran, dan feedback berasal dari data simulasi tim, bukan catatan acara asli Javara.

### Filter data

Dashboard dapat disaring dengan empat filter di bagian atas:

| Filter | Pilihan | Contoh penggunaan |
| --- | --- | --- |
| **Lokasi** | Javara Store Kemang, Lokasi Mitra, atau keduanya | Bandingkan apakah _no-show_ lebih tinggi di Kemang atau di lokasi mitra sebelum menentukan tempat acara berikutnya. |
| **Periode** | Pilihan bulan atau rentang tanggal sendiri | Tinjau kinerja per bulan atau kuartal tertentu. |
| **Tema** | Belanja, Kuliner, Kelas & Belajar, Kolaborasi Artisan, Workshop & Cicip | Cari tema yang paling mudah menarik pendaftar dan tema yang paling banyak mendapat keluhan. |
| **Kolaborator** | Daftar mitra yang pernah terlibat | Periksa performa acara bersama mitra tertentu. |

Tekan **Reset filter** jika data kosong, rentang tanggal tidak valid, atau ingin kembali ke ringkasan keseluruhan.

> **Tips:** Jika filter hanya menyisakan sedikit feedback (misalnya kurang dari 30 ulasan), persentasenya mudah berubah drastis hanya karena beberapa komentar. Baca angkanya dengan hati-hati.

### Empat metrik utama

| Metrik | Rumus | Cara membaca |
| --- | --- | --- |
| **Fill Rate** | Pendaftar ÷ Target | Seberapa penuh kuota terisi oleh pendaftar. Rendah berarti promosi atau jadwal kurang menarik. |
| **Attendance Rate** | Hadir ÷ Pendaftar | Dari yang mendaftar, berapa yang benar-benar datang. Kebalikannya adalah _no-show_. |
| **Achievement Rate** | Hadir ÷ Target | Seberapa dekat jumlah yang hadir dengan target awal. |
| **Positive Feedback** | Feedback positif ÷ Total feedback | Porsi ulasan yang diklasifikasikan positif oleh model AI. |

Arahkan kursor ke ikon info di tiap kartu untuk melihat definisinya. Di bawah persentase, kartu juga menampilkan angka aslinya, misalnya _45 dari 50 kursi terisi_. Jika pembaginya nol (belum ada target, pendaftar, atau feedback pada filter yang dipilih), kartu menampilkan tanda **–**, bukan 0%, agar tidak disalahartikan.

> **Penting:** Kartu **Attendance Rate** dan **Achievement Rate** ikut menghitung event yang belum berlangsung, karena event itu sudah punya pendaftar tetapi belum ada yang hadir. Akibatnya angkanya terlihat lebih rendah. Untuk menilai event yang sudah selesai, pilih **Periode** yang sudah lewat.

**No-Show Rate** tidak tampil sebagai kartu, tetapi bisa dihitung sendiri: **100% − Attendance Rate**. Contohnya, Attendance Rate 81% berarti sekitar 19% pendaftar tidak datang.

<!-- SCREENSHOT A07 | lebar 1280 | Dashboard tanpa filter: filter di atas, 4 kartu metrik, grafik Target vs Pendaftar vs Hadir, Tren Bulanan, label Data synthetic terlihat -->
![Gambar 13. Dashboard & Feedback](img/admin/07-dashboard.png)

_Gambar 13. Dashboard dengan filter, empat kartu metrik, dan grafik performa_

### Kapan perlu tindakan

Ambang berikut adalah rekomendasi awal tim untuk membantu admin memutuskan tindak lanjut. Sesuaikan dengan target Javara.

| Metrik | Perlu perhatian jika | Tindak lanjut yang disarankan |
| --- | --- | --- |
| **Fill Rate** | Di bawah 70% | Tingkatkan promosi atau tinjau ulang target kuota. |
| **Fill Rate** | Di atas 100% (_overbooking_) | Siapkan daftar tunggu atau pastikan kapasitas ruangan cukup. |
| **Attendance Rate** | Di bawah 75% (_no-show_ di atas 25%) | Periksa kecocokan jadwal dan pastikan pengingat H-1 terkirim. Pertimbangkan konfirmasi ulang H-2. |
| **Achievement Rate** | Jauh di bawah 80% padahal Fill Rate tinggi | Masalah utamanya ada pada pendaftar yang tidak datang, bukan pada promosi. |
| **Positive Feedback** | Di bawah 80% | Buka daftar ulasan negatif pada event tersebut untuk melihat keluhan spesifik. |

### Grafik

- **Target vs Pendaftar vs Hadir** membandingkan performa Javara Store Kemang dengan Lokasi Mitra.
- **Tren Bulanan** menunjukkan pergerakan Fill Rate dan Attendance Rate per bulan. Buka akordeon di bawah grafik untuk melihat angkanya dalam tabel.

### Panel Feedback Peserta

- Bagian **% Feedback Positif per Event** menampilkan persentase ulasan positif tiap event.
- Daftar ulasan terbaru bisa disaring dengan tab **Negatif** dan **Positif**.

<!-- SCREENSHOT A08 | lebar 1280 | Panel Feedback Peserta: persentase positif per event + tab Negatif/Positif dengan beberapa ulasan -->
![Gambar 14. Panel Feedback Peserta](img/admin/08-feedback.png)

_Gambar 14. Panel Feedback Peserta dengan tab Negatif dan Positif_

### Batasan klasifikasi sentimen

Label positif dan negatif dibuat otomatis oleh model AI untuk membantu memilah ulasan dengan cepat ketika jumlah komentar banyak. Label ini **alat bantu penyaringan, bukan pengganti membaca ulasan**. Model masih bisa keliru pada:

- **Kalimat implisit**, misalnya peserta menceritakan pengalaman positif tanpa kata seperti "bagus" atau "puas".
- **Kalimat campuran atau netral**, misalnya memuji materi acara tetapi mengeluhkan parkir. Model hanya memakai dua label (positif dan negatif), sehingga ulasan seperti ini dipaksa masuk ke salah satunya.

Sebelum mengubah vendor, materi, atau lokasi karena Positive Feedback menurun, **baca teks asli ulasannya**, terutama yang berlabel negatif.

## B.7 Masalah yang sering terjadi

| Masalah | Penyebab | Solusi |
| --- | --- | --- |
| Kembali ke halaman login | Sesi berakhir atau tab ditutup | Masuk lagi |
| _Event belum bisa disimpan_ | Ada kolom wajib yang kosong atau tidak sesuai aturan | Periksa kolom yang ditandai merah |
| Event tidak bisa dihapus | Event sudah punya pendaftar | Ubah status ke **Draft** |
| Event tidak muncul di halaman peserta | Status masih **Draft** | Ubah ke **Dipublikasikan (Aktif)** |
| _Gambar gagal dibuat_ | Layanan gambar AI sedang gagal atau kuotanya habis | Tekan **Ulangi Gambar**. Caption tidak hilang. |
| _Batas maksimal 10 draft promosi per event per hari (WIB) telah tercapai_ | Generate sudah 10 kali hari ini untuk event itu | Sunting draft terakhir, atau coba lagi besok |
| _Batas maksimal 3 kali percobaan ulang gambar untuk draft ini telah tercapai._ | Gambar sudah dicoba ulang 3 kali | Tekan **Generate Ulang** untuk membuat draft baru |
| Caption gagal disalin | Browser memblokir akses clipboard | Blok teks di kolom caption lalu salin manual |
| _Belum ada pendaftar untuk event ini_ | Event baru atau belum dipromosikan | Bagikan materi promosi. Ada tombol pintas **Buka Generator Promosi**. |
| Dashboard kosong | Kombinasi filter tidak menyisakan data | Tekan **Reset filter** |
| Data gagal dimuat | Koneksi atau server sedang bermasalah | Tekan **Coba lagi** |

<div style="page-break-after: always;"></div>

# Lampiran

## Daftar Gambar

| No | Judul | Bagian |
| --- | --- | --- |
| 1 | Beranda, bagian Event dengan chip filter tema dan kartu event | A.1 |
| 2 | Halaman detail event | A.2 |
| 3 | Widget Tanya Javara di layar HP | A.3 |
| 4 | Form pendaftaran dengan kartu ringkasan event | A.4 |
| 5 | Halaman Pendaftaran berhasil dengan kode pendaftaran | A.5 |
| 6 | Konfirmasi Telegram berhasil tertaut | A.6 |
| 7 | Halaman Masuk ke Panel Admin | B.1 |
| 8 | Panel Buat Event Baru dengan kolom terisi | B.2 |
| 9 | Halaman Kelola Event | B.2 |
| 10 | Hasil Generator Promosi | B.3 |
| 11 | Halaman Pendaftar & Hadir | B.5 |
| 12 | Check-in peserta di layar HP | B.5 |
| 13 | Dashboard & Feedback | B.6 |
| 14 | Panel Feedback Peserta | B.6 |
