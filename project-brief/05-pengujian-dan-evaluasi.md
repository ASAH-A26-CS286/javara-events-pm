# 5. Ringkasan Pengujian dan Evaluasi

## Tabel pengujian

| Alur / aspek diuji | Skenario dan hasil diharapkan | Hasil aktual / bukti | Kendala / tindak lanjut |
|---|---|---|---|
| Alur utama end-to-end | Buat event → generate draft → peserta daftar → catat kehadiran → dashboard. Seharusnya [isi]. | [Lulus/Gagal; hasil; tautan] | [Perbaikan dan uji ulang / Tidak ada] |
| Validasi form event | Simpan event dengan [field] kosong/tidak valid. Seharusnya ditolak dengan pesan jelas. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Pendaftaran ganda | Daftar dua kali dengan kontak yang sama. Seharusnya [isi]. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Akses admin tanpa login | Buka halaman/endpoint admin tanpa token. Seharusnya ditolak dengan pesan jelas. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Kehadiran melebihi pendaftar | [Skenario]. Seharusnya ditolak. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Generate pada event belum disimpan | [Skenario]. Seharusnya tombol tidak bisa dipakai / ditolak dengan pesan. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Kegagalan layanan generatif (fallback) | Simulasikan API utama gagal/kuota habis. Seharusnya beralih ke cadangan/template dan model yang terpakai tercatat. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Chat di luar konteks / confidence rendah | Kirim pertanyaan di luar konteks dan pesan ambigu. Seharusnya ditolak sopan / diberi pertanyaan klarifikasi. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Akses di HP / browser | Buka dan jalankan alur utama di browser HP. Seharusnya tampilan dan fungsi berjalan. | [Lulus/Gagal; hasil; tautan] | [Isi / Tidak ada] |
| Kemudahan penggunaan | [Siapa] mengikuti panduan untuk [tugas]. Seharusnya tugas selesai tanpa bantuan dan pesan dipahami. | [Hasil; tautan] | [Isi / Tidak ada] |
| [Isi] | [Ringkas / rujuk catatan uji] | [Lulus/Gagal; hasil; tautan] | [Perbaikan dan uji ulang / Tidak ada] |

## Evaluasi AI

### Model klasifikasi intent (Main Quest)

[Model yang dibandingkan, F1-macro masing-masing pada data uji yang sama, model terpilih dan alasannya, ambang confidence, keterbatasan.]

Detail: [tautan README `javara-events-ai` bagian Evaluasi Model]

### Generator caption & gambar promosi

[Model/provider yang dipakai, rangkuman hasil rubrik (10 event × 4 kriteria × 2 penilai): rata-rata per kriteria vs ambang, catatan perbaikan, keterbatasan.]

Detail: [tautan tabel evaluasi draft promosi]

### Fitur tambahan (hapus jika tidak dikerjakan)

[Model sentimen: perbandingan 2 model dengan F1. RAG: SLM vs Gemini pada 15 pertanyaan (ketepatan, halusinasi, latensi) dan hasil 10 pertanyaan di luar konteks.]

Detail: [tautan]

## Hasil Data Science

| Pertanyaan bisnis | Temuan utama | Rekomendasi | Cara cek ketepatan |
|---|---|---|---|
| [Pertanyaan 1, mis. perbandingan Javara Store Kemang vs lokasi mitra] | [Isi] | [Isi] | [Isi] |
| [Pertanyaan 2] | [Isi] | [Isi] | [Isi] |

[Narasi singkat hasil analisis tim + pernyataan batasan data sintetis.]

Bukti analisis dan pemeriksaan: [tautan notebook bagian ...]

## Catatan pengujian lengkap

- Spreadsheet Test Cases: [tautan], tab [nama tab]
- GitHub Issues (bug & status perbaikan): [tautan]
- [Lainnya]
