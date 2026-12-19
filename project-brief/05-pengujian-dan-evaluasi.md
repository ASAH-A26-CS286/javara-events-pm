# 5. Ringkasan Pengujian dan Evaluasi

<!-- Status per 16 Des 2026. Hasil "Lulus" hanya ditulis untuk uji yang sudah benar-benar dijalankan. Kolom bukti sengaja dikosongkan. -->

## Tabel pengujian

| Alur / aspek diuji | Skenario dan hasil diharapkan | Hasil aktual / bukti | Kendala / tindak lanjut |
|---|---|---|---|
| Alur utama end-to-end | Admin membuat event → generate caption dan gambar → peserta mendaftar → admin mencatat kehadiran → dashboard. Seharusnya setiap langkah berhasil di aplikasi online, dan pendaftar serta kehadiran baru ikut terhitung di dashboard. | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1SP58snh-bAp79FrgFFxc9b7Ilep5ji1F) | <mark>[Isi / Tidak ada]</mark> |
| Akses admin tanpa login | Panggil endpoint admin (dashboard, daftar pendaftar, buat event, generate promosi) tanpa token. Seharusnya ditolak dengan pesan jelas. | Lulus. Keempat endpoint di API online menolak dengan `401 UNAUTHORIZED` dan pesan "Token autentikasi wajib disertakan pada header Authorization (Bearer)".<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1fCqwqpuYxJYo3I43xUseA4B7NE5mtajR) | <mark>[isi: hasil uji membuka halaman `/admin/*` tanpa login di browser]</mark> |
| Validasi form pendaftaran dan chat | Kirim form pendaftaran tanpa nama dan kontak, dan pesan chat kosong. Seharusnya ditolak dengan pesan per kolom. | Lulus. Keduanya ditolak `422 VALIDATION_ERROR`, dengan pesan "Nama peserta wajib diisi", "Kontak peserta (email atau nomor HP) wajib diisi", dan "Pesan wajib diisi" (diuji di API online).<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/12wdCoVBTd79pwfkmGU1Y5TEYGEdTs-Uu) | Tidak ada. |
| Validasi form event | Simpan event dengan judul kosong atau target peserta tidak valid. Seharusnya ditolak `422 VALIDATION_ERROR` dengan pesan per kolom, dan event tidak tersimpan. | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1kAWeWLpQV7Ue7pKFa-e3BKMaVx9Rszq3) | <mark>[Isi / Tidak ada]</mark> |
| Pendaftaran ganda | Daftar dua kali ke event yang sama dengan kontak yang sama. Seharusnya pendaftaran kedua ditolak `409` dengan pesan "Kontak ini sudah terdaftar di event ini". | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1dzqlUQ23purQIoKWtDHq9K_H_rYG_C2I) | <mark>[Isi / Tidak ada]</mark> |
| Kehadiran melebihi pendaftar | Catat kehadiran dua kali untuk pendaftar yang sama, dan catat kehadiran pada event berstatus draft. Seharusnya hanya ada satu catatan kehadiran per pendaftar, dan pencatatan pada event draft ditolak dengan pesan "Kehadiran tidak dapat dicatat untuk event berstatus 'draft' atau 'cancelled'". | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1V6kTo_pt1fupccOdkDd1HgBRuBFva3JJ) | <mark>[Isi / Tidak ada]</mark> |
| Generate pada event belum disimpan | Buka generator promosi sebelum event disimpan, atau panggil generate dengan ID event yang tidak ada. Seharusnya tombol tidak bisa dipakai, atau permintaan ditolak `404` "Event tidak ditemukan". | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1lpU01XNEjOMBoCOWZiK1yEyFss0OE7Rl) | <mark>[Isi / Tidak ada]</mark> |
| Kegagalan layanan generatif (fallback) | Simulasikan Gemini gagal atau kuota habis. Seharusnya caption beralih ke template, gambar beralih ke model cadangan lalu background bawaan, dan `fallback_used` serta model yang terpakai tercatat. | <mark>[Lulus/Gagal; hasil]</mark>. Jalur fallback diuji otomatis di test AI service dengan provider tiruan.<br><br>Bukti:<br>- Test fallback `tests/test_fallback.py` (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/tests/test_fallback.py)<br>- Test caption `tests/test_caption.py` (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/tests/test_caption.py)<br>- Test gambar `tests/test_image.py` (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/tests/test_image.py)<br>- Run CI AI yang lulus (https://github.com/ASAH-A26-CS286/javara-events-ai/actions/runs/50454203773) | <mark>[isi: hasil uji di aplikasi online, bila ada]</mark> |
| Chat: kelima alur intent | Kirim satu pertanyaan untuk tiap intent lewat chat web. Seharusnya tiap pesan dijawab lewat alur yang sesuai (`event_context`, `template`, `rag`, `escalate`, `out_of_scope`). | Lulus. Kelima alur mengembalikan `200` dengan `route` yang sesuai lewat back-end online.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1HaNkSaqskJ0Yztthb2lJa7MugGllXEWK) | Tidak ada. |
| Chat di luar konteks / confidence rendah | Kirim 14 pertanyaan di luar konteks yang tidak ada di dataset (8 umum, 6 jebakan yang memakai kata dari domain Javara). Seharusnya ditolak sopan atau diminta menulis ulang. | Sebagian lulus. 7 ditolak, 2 diminta menulis ulang (confidence < 0,30), dan 5 masuk alur lain (mis. "cara daftar CPNS" dijawab langkah pendaftaran event). Tidak ada pertanyaan yang dijawab dengan informasi karangan.<br><br>Bukti:<br>- README.md AI bagian Pertanyaan di Luar Cakupan (https://github.com/ASAH-A26-CS286/javara-events-ai#pertanyaan-di-luar-cakupan)<br>- Skrip & daftar pertanyaan `eval/` (https://github.com/ASAH-A26-CS286/javara-events-ai/tree/main/eval)<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1J3UPGvOenZJ2q-ljz4CzyEKbzItg7z_I) | Perlu tambahan contoh `di_luar_konteks` berupa kalimat permintaan di dataset, latih ulang, lalu uji dengan pertanyaan baru. <mark>[isi: dikerjakan atau dicatat sebagai keterbatasan]</mark> |
| Akses di HP / browser | Buka aplikasi di browser HP dan desktop (360px, 768px, 1280px), lalu jalankan alur peserta dan admin. Seharusnya tampilan dan fungsi berjalan. | <mark>[Lulus/Gagal; hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1LZLkvIeDhvIJgUqkycNJdMYhVs1710aY) | <mark>[Isi / Tidak ada]</mark> |
| Kemudahan penggunaan | <mark>[Siapa]</mark> mengikuti panduan peserta dan panduan admin untuk <mark>[tugas]</mark>. Seharusnya tugas selesai tanpa bantuan dan pesan dipahami. | <mark>[Hasil]</mark>.<br><br>Bukti:<br>- Screenshot hasil uji (Google Drive) (https://drive.google.com/drive/folders/1_YjSXZI4MmnxtTfUoczaG77Q8nqg_4I_) | <mark>[Isi / Tidak ada]</mark> |
| Uji otomatis dan CI | Jalankan test otomatis di setiap repo. Seharusnya semua test lulus. | Lulus. Total 511 test: back-end 135 test (6 test integrasi butuh Postgres sehingga dilewati di CI, dan lulus saat dijalankan dengan database lokal), AI service 346 test (1 dilewati karena butuh berkas data uji), dan data 30 test, ditambah validasi kontrak data dan cek reproducibility dataset di CI.<br><br>Bukti:<br>- Run CI web (https://github.com/ASAH-A26-CS286/javara-events-web/actions/runs/50443266625)<br>- Run CI API (https://github.com/ASAH-A26-CS286/javara-events-api/actions/runs/50404761878)<br>- Run CI AI (https://github.com/ASAH-A26-CS286/javara-events-ai/actions/runs/50454203773)<br>- Run CI data (https://github.com/ASAH-A26-CS286/javara-events-data/actions/runs/49954803398) | Tidak ada. |

## Evaluasi AI

### Model klasifikasi intent (Main Quest)

Tim membandingkan dua model utama, TF-IDF + Logistic Regression dan TF-IDF + LinearSVC, ditambah MultinomialNB dan baseline kelas terbanyak sebagai pembanding. Semua model memakai preprocessing, fitur TF-IDF, dan fold yang sama: 5-fold `StratifiedGroupKFold` per `cluster_id` pada 450 data latih, dengan metrik F1-macro. Logistic Regression memperoleh F1-macro cross-validation 0,749 ± 0,035, sedikit di atas LinearSVC (0,745 ± 0,046) dan jauh di atas MultinomialNB (0,670). Pada 150 data uji yang disisihkan, F1-macro Logistic Regression 0,846, sedangkan LinearSVC 0,833. Tim memilih Logistic Regression karena skornya tertinggi, lebih stabil antar-fold, dan menghasilkan probabilitas yang dipakai untuk ambang confidence 0,30 di chatbot.

Keterbatasan: dataset intent sintetis, sehingga performa pada pesan peserta nyata belum diketahui. Kelas terlemah adalah `tanya_event` (F1 0,712), dan sebagian besar kesalahannya terbaca sebagai `info_javara`.

Detail: README.md AI bagian Perbandingan Model (https://github.com/ASAH-A26-CS286/javara-events-ai#perbandingan-model) dan confusion matrix di `docs/intent-model.md` (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/docs/intent-model.md#analisis-error-data-test-n--150)

### Generator caption & gambar promosi

Caption dibuat dengan Gemini `gemini-3.5-flash-lite` memakai template prompt, contoh few-shot, dan profil gaya bahasa Javara. Caption hanya diterima bila memuat judul, tanggal dan jam WIB, lokasi, dan tautan pendaftaran; jika gagal, sistem memakai template. Gambar 4:5 dan 9:16 dibuat dengan `gemini-3.1-flash-image`, dengan `gemini-2.5-flash-image` dan background bawaan sebagai cadangan. Teks event (logo, tema, judul, tanggal dan jam WIB, lokasi, kolaborator) lalu ditempel dengan Pillow di zona teks sesuai arketipe layout, bukan digambar model, sehingga tidak bisa salah eja. Judul panjang mengecil otomatis dan tidak pernah dipotong.

**Hasil evaluasi rubrik.** Generator online membuat caption dan poster 4:5 dan 9:16 untuk 10 event uji sintetis. Event dipilih agar mencakup kelima kode tema, keempat layout poster, serta lokasi Javara Store Kemang dan lokasi mitra. Semua keluaran berasal dari Gemini, tanpa fallback. Dua penilai mengisi skor 1–5 secara terpisah. Hasilnya **lulus ambang**.

| Kriteria | Rata-rata | Ambang | Hasil |
|---|---|---|---|
| Ketepatan informasi | 4,95 | ≥ 4,0 | Lulus |
| Kelengkapan informasi | 5,00 | ≥ 4,0 | Lulus |
| Keterbacaan teks | 4,45 | ≥ 4,0 | Lulus |
| Layout & rasio | 4,45 | ≥ 4,0 | Lulus |
| Skor ketepatan terendah | 4 | ≥ 4 | Lulus |

Catatan perbaikan dari penilai:

- Background kadang tidak menggambarkan kegiatan. Event 10 (tenun ikat dan anyaman bambu) mendapat background memasak/rempah, dan Event 8 (jamuan long table) mendapat background hutan tanpa jamuan. Keduanya mendapat skor layout terendah (2 dan 3). Perbaikannya: deskripsi visual kegiatan di prompt gambar perlu dibuat lebih spesifik.
- Pada layout botanical, teks jadwal sedikit menimpa ilustrasi. Poster story 9:16 sering menyisakan area kosong di bagian bawah.
- Caption sekali menulis "sore ini" untuk event yang belum berlangsung (Event 3), dan ada satu typo "Dibalik" (Event 9).

Keterbatasan: data event sintetis, kedua penilai berasal dari tim sendiri (bukan admin Javara), dan rata-rata layout & rasio dari salah satu penilai tepat di ambang (4,00). Ada satu selisih skor antarpenilai lebih dari 1 poin, yaitu layout & rasio Event 10 (5 vs 2).

Detail: lembar penilaian & rekap 10 event uji (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/eval/penilaian-event-uji.md)

### Fitur tambahan

**Model sentimen.** Tim membandingkan 4 konfigurasi TF-IDF + Logistic Regression dengan F1-macro. Model terpilih memakai gabungan n-gram kata dan karakter, `min_df=2`, dan `C=0.5`. Tuning menaikkan F1-macro dari 0,679 ke 0,714 pada cross-validation, dan dari 0,687 ke 0,725 pada 80 data uji. Benchmark tim Data Science menunjukkan model transformer (IndoBERT, Nuansa) mencapai F1-macro cross-validation 0,88–0,93, tetapi butuh RAM 2–4 GiB, sehingga belum dipakai di layanan online. Akurasi terendah ada pada feedback implisit dan typo/slang.

**RAG.** Pertanyaan `info_javara` dijawab dari 53 chunk knowledge base dan dijawab dalam 1–3,5 detik di aplikasi online. SLM `gemma4:e2b` yang di-host sendiri butuh ±75 detik per jawaban di CPU, sehingga dinonaktifkan. <mark>[isi: perbandingan SLM vs Gemini pada 15 pertanyaan (ketepatan, halusinasi, latensi), atau tulis bahwa perbandingan tidak dilakukan beserta alasannya.]</mark> Hasil 14 pertanyaan di luar konteks ada di tabel pengujian di atas.

Detail: dokumen model sentimen (https://github.com/ASAH-A26-CS286/javara-events-ai/blob/main/docs/sentiment-model.md), benchmark model sentimen DS (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/docs/reports/sentiment-bert-benchmark-report.md), dan README.md AI bagian 5.3 RAG untuk `info_javara` (https://github.com/ASAH-A26-CS286/javara-events-ai#53-rag-untuk-info_javara)

## Hasil Data Science

| Pertanyaan bisnis | Temuan utama | Rekomendasi | Cara cek ketepatan |
|---|---|---|---|
| Bagaimana keterisian, kehadiran, dan pencapaian target event? | Dari 320 event sintetis: fill rate 91,86% (11.042/12.020), attendance rate 80,86%, achievement rate 73,40%, dan no-show rate 19,14%. 115 event melebihi kapasitas (`fill_rate > 1`), tetapi hanya 19 yang mencapai target hadir. | Saat data nyata tersedia, ukur alur pendaftaran → hadir per status event dan alasan tidak hadir. Uji pengingat H-1 sebagai hipotesis dengan pembanding. Validasi aturan kapasitas dan pertimbangkan daftar tunggu bersama pemilik event. | Metrik dihitung pooled (jumlah pembilang dibagi jumlah penyebut). Paritas 5 metrik dicek otomatis oleh validator kontrak data dan test di CI. <mark>[isi: hasil pencocokan dengan dashboard online]</mark> |
| Bagaimana performa Javara Store Kemang dibanding lokasi mitra? | 214 event di Kemang dan 106 di lokasi mitra. Attendance rate Kemang 79,50% dan lokasi mitra 83,64%; no-show masing-masing 20,50% dan 16,36%. Kemang unggul tipis pada fill rate (92,39% vs 90,79%). | Dengan data nyata, bandingkan lokasi pada definisi status dan periode yang sama, laporkan ukuran sampel, dan perhitungkan faktor lain sebelum mengambil keputusan lokasi. | Angka berasal dari tabel `location_comparison.csv` di notebook EDA (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/outputs/eda/tables/location_comparison.csv). |
| Tema mana yang memperoleh tanggapan peserta lebih baik? | `workshop_tasting` memiliki fill rate tertinggi (95,13%) dan achievement rate tertinggi (79,68%), tetapi feedback positif tertinggi ada di `shop` (84,23% vs 81,58%). Keterisian tinggi tidak otomatis disertai feedback paling positif. | Tampilkan performa dan feedback berdampingan di dashboard. Kumpulkan feedback nyata sebelum mengubah materi atau penyelenggaraan event. | Angka berasal dari tabel `feedback_by_theme.csv` di notebook EDA (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/outputs/eda/tables/feedback_by_theme.csv). |

Semua temuan berasal dari data sintetis dan bersifat deskriptif, tanpa uji signifikansi. Perbedaan antar-kelompok tidak dapat dibaca sebagai kondisi nyata Javara, dan feedback sintetis berasal dari 18 teks yang dipakai berulang. Rekomendasi di atas adalah langkah validasi saat data nyata tersedia, bukan keputusan bisnis. <mark>[cek: definisi `positive_feedback_rate` (82,84% dari feedback terklasifikasi atau 79,95% dari seluruh feedback) perlu diputuskan, lalu dipakai sama di dashboard, README, dan brief.]</mark>

Bukti analisis dan pemeriksaan: notebook EDA (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/notebooks/eda-business-analysis.ipynb), laporan EDA (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/docs/reports/eda-business-analysis.md), tabel ringkasan metrik (https://github.com/ASAH-A26-CS286/javara-events-data/blob/main/outputs/eda/tables/overall_metrics_summary.csv), serta semua grafik dan tabel EDA (https://github.com/ASAH-A26-CS286/javara-events-data/tree/main/outputs/eda)

## Catatan pengujian lengkap

- Spreadsheet Test Cases: https://docs.google.com/spreadsheets/d/1b9MVqahWnrUfnUxIDUeOkimH67SAZI-Z/edit?usp=sharing, tab Test Cases
- GitHub Issues (bug & status perbaikan):
  - web: https://github.com/ASAH-A26-CS286/javara-events-web/issues?q=is%3Aissue+state%3Aclosed
  - API: https://github.com/ASAH-A26-CS286/javara-events-api/issues?q=is%3Aissue+state%3Aclosed
- Hasil CI dan test otomatis tiap repo:
  - web: https://github.com/ASAH-A26-CS286/javara-events-web/actions/workflows/ci.yml
  - API: https://github.com/ASAH-A26-CS286/javara-events-api/actions/workflows/ci.yml
  - AI: https://github.com/ASAH-A26-CS286/javara-events-ai/actions/workflows/ci.yml
  - data: https://github.com/ASAH-A26-CS286/javara-events-data/actions/workflows/ci.yml
- Uji pertanyaan di luar konteks (skrip dan daftar pertanyaan): https://github.com/ASAH-A26-CS286/javara-events-ai/tree/main/eval
- Folder bukti screenshot dan rekaman uji: https://drive.google.com/drive/folders/1dinv_y_zf7B96Jey4VWLBp1naMVO-5_M?usp=sharing
