# Panduan Pengisian Project Brief

> Sumber: Dokumen Project Brief Asah 2026 led by Dicoding supported by GoTo (template), ditambah catatan khusus tim Javara. File ini memuat seluruh panduan per bagian, sehingga file `01`–`07` hanya berisi isian yang akan disalin ke Google Docs.

Setiap bagian di bawah terdiri dari:

- **Panduan:** petunjuk dari template resmi.
- **Catatan tim:** hal khusus proyek Javara yang perlu dicek saat mengisi.
- **Contoh:** kasus fiktif Toko Maju dari template. Ilustratif saja, **bukan target penilaian**, dan tidak ikut disalin ke dokumen final.

---

## Petunjuk Umum

- Project Brief adalah **laporan hasil**, bukan rencana. Tulis kondisi **aktual saat pengumpulan**.
- Ganti semua teks dalam `[kurung siku]` dengan jawaban/tautan tim.
- **Judul bagian dan tabel tetap dipertahankan**; baris boleh ditambah/dikurangi.
- Penjelasan teknis yang sudah ada di README, notebook, atau catatan uji **tidak perlu ditulis ulang**. Tulis hasil utamanya, lalu beri **tautan langsung ke bagian bukti**.
- Satu bukti boleh dipakai di beberapa bagian, asal lokasi dan kaitannya dijelaskan.
- Laporkan hasil implementasi dan pengujian **internal tim** sampai waktu pengumpulan. Uji coba awal bersama UMKM (jika ada) boleh jadi bukti tambahan.

**Tenggat:** 20 Desember 2026, 23.59 WIB, bersama seluruh Final Deliverables ([guidebook/03-timeline.md](../guidebook/03-timeline.md)).

### Bobot penilaian Project Brief

Project Brief bernilai **45%** dari nilai tim. Rubrik lengkap ada di [guidebook/05-standar-penilaian.md](../guidebook/05-standar-penilaian.md).

| Kriteria | Bobot | Bagian yang paling berpengaruh |
|---|---|---|
| Pemenuhan Indikator Teknis (Main Quest) | 40% | 4, 5 |
| Ide dan Inovasi | 20% | 2, 3 |
| Dokumentasi dan Fungsionalitas Dokumen | 20% | Semua, terutama 7 (tautan bisa dibuka) |
| Desain dan Kemudahan Penggunaan | 10% | 5 (uji kemudahan), 7 (panduan) |
| Penyelesaian Proyek | 10% | 3, 5 |

---

## 1. Identitas Proyek

**Panduan**

- Sebagian besar sudah terisi dari template. Lengkapi **Advisor** dan cek ulang status keaktifan anggota.
- Pastikan tautan Use Case dan Project Plan bisa dibuka dari akun lain ("Anyone with the link" — Viewer).

**Catatan tim**

- ⚠️ **Cek ID Tim:** judul berkas template tertulis `A26-CS286`, tetapi isian di bagian ini `S26-CS286`. Samakan dengan ID resmi di dashboard program, lalu pakai ID yang sama untuk nama berkas PDF.

---

## 2. Ringkasan Hasil Proyek

**Panduan**

- **Maksimal 250 kata**, berbentuk narasi yang bisa dipahami tanpa membuka kode.
- Wajib menjawab 4 hal:
  1. **Masalah utama UMKM** dan **siapa penggunanya**.
  2. **Cara kerja sebelumnya** (sebelum ada solusi).
  3. **Solusi dan fitur utama yang benar-benar sudah dibuat**, termasuk peran **Full-stack, Gen AI, dan Data Science**.
  4. **Hasil utama dari pengujian** dan **manfaat yang diharapkan**.
- **Bedakan yang sudah terbukti dari yang masih harapan.** Contoh: "draft caption berhasil dibuat dari data event pada 10 event uji" = hasil. "Tim Javara menghemat waktu membuat konten" = harapan, kecuali ada pengukurannya.
- Sebutkan bahwa data yang dipakai adalah **data sintetis** (bila memang begitu).

**Catatan tim**

- Pakai tabel *Kerangka bantu* di file 02 untuk mengumpulkan poin dulu, lalu tulis narasinya. Hapus kerangka setelah narasi jadi.
- Hitung jumlah kata sebelum dikumpulkan.

**Contoh (Toko Maju)**

> Toko Maju mencatat penjualan di buku sehingga pemilik perlu menghitung ulang untuk mengetahui total penjualan dan produk terlaris. Pengguna utama solusi adalah pemilik dan petugas toko. Tim mengembangkan aplikasi pencatatan penjualan dengan dashboard serta chatbot informasi produk. Anggota Full-stack membangun formulir transaksi dan menghubungkan layanan, anggota Gen AI mengembangkan klasifikasi intent untuk mendukung chatbot, sedangkan anggota Data Science menyiapkan data dan analisis penjualan.
>
> Dalam contoh ini, pengujian internal menunjukkan transaksi valid tersimpan dan total pada dashboard sesuai hitungan manual. Input jumlah 0 ditolak dengan pesan yang jelas setelah perbaikan validasi. Pengujian dan analisis masih menggunakan data simulasi. Solusi diharapkan memudahkan pencatatan, tetapi penghematan waktu dan dampak bisnis belum diukur pada operasional toko.

---

## 3. Status Akhir dan Perubahan Proyek

**Panduan**

- Bandingkan hasil akhir dengan **Project Plan**. Tidak perlu menyalin jadwal atau tugas harian.
- **Fitur / hasil kerja:** nama fitur/hasil kerja utama.
- **Target awal / indikator selesai:** kondisi untuk menyatakan selesai (boleh merujuk indikator di Project Plan).
- **Status dan bukti:** pilih **Selesai / Sebagian Selesai / Belum Selesai**, lalu tautan hasil uji, fitur aplikasi, atau dokumentasi.
- **Perubahan / kendala:** apa yang berbeda dari rencana, alasannya, dan kendala yang tersisa. Jika perubahan memengaruhi kebutuhan/cakupan UMKM, tulis **apakah sudah dikonfirmasi ke PIC UMKM**. Jika tidak ada, tulis **"Tidak ada"**.
- **Semua fitur yang ditetapkan wajib di Project Plan tetap harus dilaporkan**, meskipun bukan Main Quest.

**Catatan tim**

- Baris di file 03 sudah diisi dari Project Plan bagian B ([project-plan/02-cakupan-proyek-dan-hasil-kerja.md](../project-plan/02-cakupan-proyek-dan-hasil-kerja.md)). Kolom target diringkas; sesuaikan bila Project Plan final berbeda.
- Untuk kolom Perubahan, bandingkan baseline dengan kondisi aktual di WBS Notion dan [aktual/](../aktual/).
- Jika aturan potong scope (10 Des) dipakai, laporkan di kolom Perubahan pada fitur tambahan terkait.
- Tabel **B. Dokumentasi** boleh diringkas menjadi lebih sedikit baris jika buktinya berada di README yang sama.

**Contoh (Toko Maju)**

| Fitur / hasil kerja | Target awal / indikator selesai | Status dan bukti | Perubahan / kendala |
|---|---|---|---|
| Pencatatan penjualan | Transaksi tersimpan dan total penjualan tampil di dashboard. | Selesai. Transaksi uji tersimpan dan total dashboard sesuai hitungan manual. Bukti: [tautan hasil uji]. | Tidak ada perubahan. Unduh laporan belum termasuk cakupan awal. |

---

## 4. Checklist Teknis dan Bukti

**Panduan**

- Tabel ini sekaligus **checklist** dan **daftar bukti**; tidak perlu dua daftar terpisah.
- **Semua item Main Quest** dari ketiga learning path wajib dicantumkan.
- **Side Quest:** cantumkan **hanya item yang dikerjakan**.
- **LP / jenis quest:** mis. "Gen AI / Main Quest".
- **List item tech stack:** tulis item yang bisa dicocokkan dengan dokumen acuan (Checklist Tech Stack).
- **Status:** **Terpenuhi** (seluruh ketentuan dilaksanakan), **Sebagian** (sebagian ketentuan), atau **Belum Terpenuhi**. Jelaskan kekurangannya di kolom lokasi bukti atau di bagian 3.
- **Lokasi bukti:** tautan **+ keterangan bagian** yang perlu diperiksa. Contoh: "README `javara-events-ai` bagian Evaluasi Model", "notebook bagian Cleaning Data", "aplikasi menu Dashboard".
- Gunakan bukti yang sudah ada (kode, README, notebook, hasil uji). **Tidak perlu membuat laporan bukti baru.**
- Jika memakai solusi cadangan/fallback, laporkan implementasi yang **benar-benar digunakan**.
- Main Quest = kewajiban teknis program; fitur wajib di bagian 3 = komitmen Project Plan. Keduanya bisa berkaitan, tetapi tidak selalu sama.

**Catatan tim**

- Main Quest di file 04 sudah terisi lengkap sesuai [guidebook/04-tech-stack-checklist.md](../guidebook/04-tech-stack-checklist.md). Main Quest bernilai **40%** dari penilaian Project Brief.
- Baris Side Quest di file 04 adalah **kandidat** yang relevan dengan Project Plan. **Hapus baris yang tidak dikerjakan**, dan tambahkan bila ada item lain dari dokumen acuan.
- Lengkapi tautan dokumen acuan di baris **Acuan** pada file 04.

**Cek tindakan yang dilarang sebelum mengumpulkan** (tidak perlu dimasukkan ke tabel):

- **FS:** tidak ada tombol/halaman "segera hadir"; tidak ada kredensial di berkas publik; tidak ada data pribadi nyata tanpa izin.
- **AI:** model utama bukan model siap pakai (TF Hub dsb.), bukan API ChatGPT/Gemini sebagai pengganti, bukan AutoML, bukan fork repo orang lain.
- **DS:** sumber data dijelaskan; data dummy tidak disajikan sebagai data nyata; tidak memanipulasi data; klaim didukung analisis; tidak memublikasikan data sensitif.

**Contoh (Toko Maju)**

| LP / jenis quest | List Tech Stack | Status | Lokasi bukti |
|---|---|---|---|
| Full-stack / Main Quest | Aplikasi memberi umpan balik atas aksi pengguna. | Terpenuhi. | Menu Penjualan: pesan berhasil muncul setelah transaksi disimpan; input tidak valid ditolak dengan pesan yang jelas. Bukti: [tautan aplikasi / hasil uji]. |

---

## 5. Ringkasan Pengujian dan Evaluasi

### Tabel pengujian

**Panduan**

- Isi dengan **hasil pengujian yang sudah dilakukan**, bukan rencana.
- Gunakan catatan uji yang sudah ada (tab Test Cases, GitHub Issues). **Tidak perlu** membuat survei, video, atau laporan uji baru.
- Pilih skenario yang mewakili: **alur utama end-to-end**, **input salah/kosong**, **kegagalan layanan yang relevan**, dan **kemudahan menjalankan fitur**.
- Uji kemudahan penggunaan boleh dilakukan anggota tim (mengikuti panduan, mencari menu, menyelesaikan tugas, memahami pesan). Responden luar tim **tidak wajib**.
- Cukup baris skenario utama; rincian lain ditautkan di subbagian *Catatan pengujian lengkap*.
- Cara mengisi kolom:
  - **Alur / aspek diuji:** fitur atau alur yang diperiksa.
  - **Skenario dan hasil diharapkan:** tindakan/data yang dicoba dan hasil yang seharusnya.
  - **Hasil aktual / bukti:** yang benar-benar terjadi, **Lulus/Gagal**, dan tautan bukti.
  - **Kendala / tindak lanjut:** perbaikan + hasil uji ulang; atau keterbatasan jika belum diperbaiki; atau **"Tidak ada"**.

**Catatan tim**

- Baris di file 05 adalah **usulan skenario** dari Project Plan bagian F ([project-plan/06-rencana-pengujian.md](../project-plan/06-rencana-pengujian.md)); sesuaikan dengan uji yang benar-benar dijalankan.

**Contoh (Toko Maju)**

| Alur / aspek diuji | Skenario dan hasil diharapkan | Hasil aktual / bukti | Kendala / tindak lanjut |
|---|---|---|---|
| Validasi jumlah barang | Isi jumlah barang dengan 0 lalu klik Simpan. Seharusnya transaksi ditolak dan muncul pesan agar jumlah diisi lebih dari 0. | Lulus. Pesan tampil dan transaksi tidak tersimpan. Bukti: [tautan catatan uji]. | Awalnya pesan tidak muncul. Validasi diperbaiki; uji ulang berhasil. |

### Evaluasi AI

**Panduan**

- Jelaskan **model/konfigurasi final**, **nilai metrik**, dan **alasan pemilihan**.
- Sertakan **keterbatasan** yang perlu diketahui asesor (mis. dataset sintetis).
- Perbandingan ≥2 model dengan metrik sama, pembagian data, dan detail evaluasi **cukup dirujuk** ke README/notebook; jangan salin seluruh tabel.

**Catatan tim**

- Subbagian *Fitur tambahan* di file 05 dihapus jika model sentimen dan RAG tidak dikerjakan.

**Contoh (angka ilustratif)**

> Tim membandingkan Naive Bayes dan SVM untuk mengklasifikasikan empat intent pertanyaan pelanggan. Pada data uji yang sama dan terpisah dari data latih, macro F1-score Naive Bayes adalah 0,82 dan SVM 0,88. Tim memilih SVM berdasarkan hasil tersebut. Dataset masih berupa kalimat sintetis, sehingga performa pada percakapan pelanggan nyata belum dapat disimpulkan. Dataset intent ini terpisah dari dataset transaksi untuk dashboard.
>
> Detail pembagian data dan perbandingan model: [tautan README/notebook bagian Evaluasi Model].

### Hasil Data Science

**Panduan**

- Jelaskan **pertanyaan bisnis**, **temuan utama**, dan **rekomendasi**.
- Jelaskan singkat **cara memeriksa ketepatan hasil** (mis. mencocokkan angka dashboard dengan hitungan dari data uji).
- Detail pengolahan cukup dirujuk ke notebook/dokumentasi.

**Catatan tim**

- Karena data sintetis, **jangan** menyajikan rekomendasi sebagai kondisi nyata Javara.

**Contoh (hasil ilustratif)**

> Pertanyaan bisnis yang dianalisis adalah "Produk apa yang paling banyak terjual selama periode data?". Pada 100 transaksi simulasi selama 30 hari, Produk A memiliki jumlah unit terjual tertinggi. Tim memeriksa hasil dengan mencocokkan penjumlahan jumlah barang per produk pada notebook dan dashboard; hasil keduanya sesuai. Temuan ini menunjukkan fitur analisis dapat digunakan untuk membaca pola pada data uji. Rekomendasi persediaan untuk toko belum dapat ditetapkan sebelum analisis memakai data transaksi nyata yang memadai.
>
> Bukti analisis dan pemeriksaan: [tautan notebook bagian Analisis Produk].

### Catatan pengujian lengkap

**Panduan**

- Cantumkan tautan rincian pengujian (README, Google Sheets, dll.). Jika semua sudah ditautkan di tabel atau bagian 4, cukup rujuk lokasi tersebut; **tidak perlu berkas terpisah**.

**Contoh**

> Catatan pengujian menggunakan sheet yang sama selama pengembangan: [tautan sheet pengujian], tab "Uji Fitur", skenario "Validasi jumlah barang". Bukti pesan aplikasi dan hasil uji ulang tersedia pada baris skenario tersebut.

---

## 6. Data yang Digunakan

**Panduan**

- Cantumkan dataset yang **benar-benar digunakan** untuk analisis, model, atau pengujian. Satu baris per dataset.
- Tujuannya menjelaskan **asal dan keterbatasan data**, agar hasil tidak disalahartikan sebagai kondisi operasional UMKM yang sebenarnya.
- **Dataset / sumber:** nama + tautan. Data UMKM yang tidak boleh publik: tulis asalnya dan tautkan dokumentasi yang aman. Data buatan tim: jelaskan bahwa dibuat sendiri.
- **Jenis data:** **Primer UMKM**, **Publik**, atau **Dummy/Sintetis**. Jika campuran, jelaskan pemisahannya.
- **Fungsi dalam proyek:** mis. melatih model intent, dashboard, menguji alur.
- **Izin / keterbatasan:** izin/ketentuan penggunaan dan batasan yang memengaruhi hasil.
- Langkah pengolahan cukup dirujuk ke README/notebook.
- **Jangan** mengunggah data pribadi pelanggan atau info usaha sensitif tanpa izin. Data dummy/publik **wajib berlabel jelas**.

**Catatan tim**

- Baris di file 06 adalah usulan dari Project Plan; sesuaikan jumlah, jenis, dan isinya dengan data final.

**Contoh (Toko Maju)**

| Dataset / sumber | Jenis data | Fungsi dalam proyek | Izin / keterbatasan |
|---|---|---|---|
| Data transaksi simulasi Toko Maju. Sumber: dibuat tim; [tautan dataset / dokumentasi]. | Dummy / sintetis. | Menguji pencatatan transaksi, perhitungan dashboard, dan analisis produk terlaris. | 100 transaksi simulasi selama 30 hari. Bukan data penjualan nyata; hasil analisis belum menggambarkan kondisi usaha. |

---

## 7. Tautan Deliverable dan Petunjuk Akses

### Tabel deliverable

**Panduan**

- Masukkan tautan hasil proyek agar asesor bisa membuka aplikasi dan dokumen pendukung.
- **Fungsi / petunjuk akses:** apa yang ada di tautan dan cara mencobanya, terutama bila ada beberapa layanan.
- Aplikasi web harus bisa dipakai **lewat browser tanpa menjalankan kode lokal**.
- Layanan pendukung terpisah: cantumkan tautan + fungsinya. Jika tidak ada, tulis **"Tidak ada"**.
- Tambah baris untuk setiap repositori/layanan.
- Jika perlu login: jelaskan cara memperoleh **akun demo melalui kanal terbatas**. **Jangan** tulis kata sandi, API key, atau kredensial.
- Sebelum mengumpulkan, cek semua tautan dari akun lain / jendela incognito.

**Catatan tim**

- ⚠️ Repositori tim privat: pastikan asesor punya akses (mis. undang akun reviewer atau ubah visibilitas sesuai ketentuan program).
- Alamat layanan yang ter-deploy bisa dicek di [aktual/infra-gcp.md](../aktual/infra-gcp.md).

### Tautan Penggunaan Produk (Video atau Dokumen)

**Panduan**

- Panduan membantu pembaca menjalankan fitur utama **dari membuka aplikasi sampai memperoleh hasil**, termasuk arti pesan/hasil yang muncul.
- **Pilih salah satu** (tidak perlu keduanya):
  - **Dokumen guideline:** langkah penggunaan fitur utama + tangkapan layar bila membantu. Boleh berupa bagian README dengan tautan langsung.
  - **Video demo:** rekaman dari input pengguna sampai hasil, dengan penjelasan lisan atau teks.
- Cantumkan **tautan langsung ke bagian panduan**.
- Screenshot cukup di README, slide, atau bukti uji; **tidak perlu bab screenshot tersendiri**.

### Video Pitching

**Panduan**

- Maksimal **10 menit**, diunggah ke YouTube **Unlisted** oleh satu anggota sebagai perwakilan. Pastikan bisa ditonton asesor.
- Isi: masalah prioritas UMKM & tujuan proyek → solusi → hasil implementasi & pengujian → kesimpulan.
- Tampilkan **rekaman aplikasi yang benar-benar digunakan**: input pengguna, proses fitur utama, dan hasil; kaitkan dengan kebutuhan UMKM.
- Atur waktu antara presentasi dan cuplikan aplikasi; pastikan teks terbaca dan suara jelas.
- **Semua anggota aktif hadir dan mempresentasikan bagiannya.**
- Video tidak harus mencapai 10 menit bila seluruh bagian penting sudah tersampaikan, dan demo tidak harus melibatkan UMKM.

**Catatan tim**

- Isi tabel segmen di file 07 untuk membagi pembicara dan durasi; pastikan total ≤ 10:00.

### Slide Presentasi

**Panduan**

- Slide mendukung penjelasan di video pitching.
- Alur: latar belakang & masalah UMKM → solusi, fitur utama & manfaat → hasil pengembangan + demo alur utama → hasil pengujian → keterbatasan → kesimpulan.
- Pakai screenshot/visual; gunakan ulang materi dari README/notebook (tidak perlu analisis baru).
- Cuplikan aplikasi boleh hanya di video; tidak setiap langkah harus jadi slide.
- Akses: **"Anyone with the link" — Viewer**.
