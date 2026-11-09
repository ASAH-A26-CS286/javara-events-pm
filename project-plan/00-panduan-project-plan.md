# Panduan Pengisian Project Plan

> Sumber: Dokumen Project Plan Asah 2026 led by Dicoding supported by GoTo (template). File ini hanya memuat panduan per section, tanpa halaman instruksi umum.

---

## A. Ringkasan Eksekutif

Tuliskan gambaran singkat proyek (**maks. 2.000 karakter**). Jelaskan:

- Masalah utama UMKM
- Siapa yang akan menggunakan aplikasi
- Solusi yang akan dibuat
- Fitur utama
- Manfaat yang diharapkan

---

## B. Cakupan Proyek dan Hasil Kerja

Tuliskan fitur dan hasil kerja berdasarkan use case, termasuk **pengolahan data, model AI, integrasi aplikasi, pengujian, dan dokumentasi**.

- Dahulukan pekerjaan **wajib** sebelum fitur tambahan.
- Untuk setiap pekerjaan, jelaskan **tanda pekerjaan selesai** dan **penanggung jawabnya**.
- Pastikan **seluruh anggota memiliki tugas yang jelas**.
- Baris contoh dapat diganti sesuai proyek tim.

**Alur penggunaan utama:** Siapa penggunanya → langkah yang dilakukan → hasil yang diperoleh.
Contoh: pemilik memasukkan transaksi → menyimpan → melihat rekap bulanan.
Dapat menggunakan flowchart atau diagram sejenisnya (opsional).

| Fitur / hasil kerja | Wajib / tambahan | Indikator Keberhasilan | Penanggung jawab |
|---------------------|------------------|------------------------|------------------|
| Contoh: Pencatatan transaksi | Wajib | Transaksi dapat disimpan dan muncul di riwayat dengan nominal yang sesuai. | [Nama anggota / LP] |
| [Isi] | [Isi] | [Isi] | [Nama anggota / LP] |

Isian tambahan di bawah tabel:

- **Yang tidak dikerjakan:** fitur atau kebutuhan yang tidak termasuk dalam proyek ini.
- **Hasil akhir yang dikumpulkan:** contoh: aplikasi yang dapat digunakan, kode sumber, panduan penggunaan, dan catatan hasil pengujian.
- **Perubahan dari use case:** tuliskan perubahan dan alasannya. Jika tidak ada, tuliskan "Tidak ada perubahan".

---

## C. Jadwal Pengerjaan

Buat jadwal sesuai periode pengerjaan program.

- Pilih salah satu format: **tabel di bawah, Gantt chart, atau format jadwal lain** yang mudah dibaca.
- Jadwal harus memuat: **waktu pengerjaan, pekerjaan, hasil yang ditargetkan, dan penanggung jawab**.
- Jika memakai format lain, ganti tabel dengan **gambar jadwal yang terbaca** atau **tautan yang dapat diakses asesor**.
- Masukkan waktu untuk: membuat fitur, menghubungkan bagian-bagian aplikasi, menguji, memperbaiki masalah, dan menulis dokumentasi.
- **Mulai pengujian sejak fitur dikembangkan.**
- Targetkan **alur utama berjalan pada akhir minggu ketiga**; **minggu keempat** untuk pengujian menyeluruh, perbaikan, dan dokumentasi.

| Waktu | Pekerjaan | Hasil yang ditargetkan | Penanggung jawab |
|-------|-----------|------------------------|------------------|
| Minggu 1 [Tanggal] | [Isi] | [Isi] | [Isi] |
| Minggu 2 [Tanggal] | [Isi] | [Isi] | [Isi] |
| Minggu 3 [Tanggal] | [Isi] | [Isi] | [Isi] |
| Minggu 4 [Tanggal] | [Isi] | [Isi] | [Isi] |

---

## D. Sumber Daya Proyek

Tuliskan **teknologi, alat, layanan, dan data** yang akan digunakan beserta fungsinya.

- Jelaskan apakah **sudah tersedia atau masih perlu disiapkan**, termasuk **izin** jika diperlukan.
- Cantumkan **batas pemakaian** dan **pilihan pengganti** jika ada; jika tidak ada, tuliskan "Tidak ada" atau "Tidak diperlukan".
- Baris contoh dapat diganti sesuai kebutuhan tim.
- **Jangan mencantumkan kata sandi atau data pribadi pelanggan.**

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|----------------------|---------------------|-----------------|-------------------|
| Contoh: Data transaksi untuk analisis penjualan | Belum tersedia; akan meminta data yang diizinkan oleh UMKM. | Hanya data tanpa identitas pelanggan. | Data publik yang relevan atau data contoh buatan tim. |
| [Isi] | [Isi] | [Isi] | [Isi] |

**Alur kerja aplikasi:** jelaskan bagaimana website, server/API, database, serta model AI yang digunakan saling terhubung. Boleh menggunakan penjelasan singkat atau diagram sederhana/sequence diagram (opsional).

Contoh: pengguna memasukkan data melalui website → server memproses dan menyimpan data → hasil ditampilkan di website. Jika menggunakan model AI, jelaskan **pada tahap mana model digunakan**.

---

## E. Risiko dan Cara Mengatasinya

Tuliskan kendala yang **sudah terjadi atau mungkin menghambat** pengerjaan, beserta dampaknya.
Contoh: data belum tersedia, layanan AI tidak dapat diakses, atau anggota berhalangan.

Jelaskan:

- Cara mencegah atau mengatasinya
- Rencana cadangan jika cara pertama tidak berhasil
- Anggota yang bertanggung jawab

| Kendala dan dampak | Cara menangani | Rencana cadangan | Penanggung jawab |
|--------------------|----------------|------------------|------------------|
| Contoh: Data transaksi belum tersedia sehingga analisis tertunda. | Meminta data tanpa identitas pelanggan dan menyepakati format data. | Menggunakan data publik yang relevan atau data contoh untuk pengujian. | [Nama anggota / DS] |
| [Isi] | [Isi] | [Isi] | [Isi] |

---

## F. Rencana Pengujian

Tuliskan cara tim memastikan fitur utama berfungsi dengan baik.

- Isi: **fitur yang diuji, cara menguji, hasil yang diharapkan, dan penanggung jawab**.
- **Sertakan pengujian saat data yang dimasukkan salah atau tidak lengkap.**
- Ganti baris contoh sesuai proyek tim.

| Fitur yang diuji | Cara menguji | Hasil yang diharapkan | Penanggung jawab |
|------------------|--------------|-----------------------|------------------|
| Contoh: Pencatatan transaksi | Masukkan transaksi Rp20.000, lalu simpan. Ulangi dengan nominal kosong. | Transaksi Rp20.000 tersimpan sesuai input. Nominal kosong ditolak dan muncul pesan untuk mengisinya. | [Nama anggota] |
| [Isi] | [Isi] | [Isi] | [Isi] |

**Pencatatan hasil uji:** sebutkan tempat tim mencatat hasil pengujian dan masalah yang perlu diperbaiki, misalnya spreadsheet bersama atau papan tugas.

> Perbaiki masalah yang ditemukan, lalu uji kembali fitur tersebut.
