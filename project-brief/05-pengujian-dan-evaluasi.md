# 5. Ringkasan Pengujian dan Evaluasi

<!-- Status per 16 Des 2026. Hasil "Lulus" hanya ditulis untuk uji yang sudah benar-benar dijalankan. Kolom bukti sengaja dikosongkan. -->

## Tabel pengujian

| Alur / aspek diuji | Skenario dan hasil diharapkan | Hasil aktual / bukti | Kendala / tindak lanjut |
|---|---|---|---|
| Alur utama end-to-end | Admin membuat event → generate caption dan gambar → peserta mendaftar → admin mencatat kehadiran → dashboard. Seharusnya setiap langkah berhasil di aplikasi online, dan pendaftar serta kehadiran baru ikut terhitung di dashboard. | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Akses admin tanpa login | Panggil endpoint admin (dashboard, daftar pendaftar, buat event, generate promosi) tanpa token. Seharusnya ditolak dengan pesan jelas. | Lulus. Keempat endpoint di API online menolak dengan `401 UNAUTHORIZED` dan pesan "Token autentikasi wajib disertakan pada header Authorization (Bearer)" (diuji 16 Des). Bukti: <mark>[tautan]</mark> | <mark>[isi: hasil uji membuka halaman `/admin/*` tanpa login di browser]</mark> |
| Validasi form pendaftaran dan chat | Kirim form pendaftaran tanpa nama dan kontak, dan pesan chat kosong. Seharusnya ditolak dengan pesan per kolom. | Lulus. Keduanya ditolak `422 VALIDATION_ERROR`, dengan pesan "Nama peserta wajib diisi", "Kontak peserta (email atau nomor HP) wajib diisi", dan "Pesan wajib diisi" (diuji di API online, 16 Des). Bukti: <mark>[tautan]</mark> | Tidak ada. |
| Validasi form event | Simpan event dengan judul kosong atau target peserta tidak valid. Seharusnya ditolak `422 VALIDATION_ERROR` dengan pesan per kolom, dan event tidak tersimpan. | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Pendaftaran ganda | Daftar dua kali ke event yang sama dengan kontak yang sama. Seharusnya pendaftaran kedua ditolak `409` dengan pesan "Kontak ini sudah terdaftar di event ini". | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Kehadiran melebihi pendaftar | Catat kehadiran dua kali untuk pendaftar yang sama, dan catat kehadiran pada event berstatus draft. Seharusnya hanya ada satu catatan kehadiran per pendaftar, dan pencatatan pada event draft ditolak dengan pesan "Kehadiran tidak dapat dicatat untuk event berstatus 'draft' atau 'cancelled'". | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Generate pada event belum disimpan | Buka generator promosi sebelum event disimpan, atau panggil generate dengan ID event yang tidak ada. Seharusnya tombol tidak bisa dipakai, atau permintaan ditolak `404` "Event tidak ditemukan". | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Kegagalan layanan generatif (fallback) | Simulasikan Gemini gagal atau kuota habis. Seharusnya caption beralih ke template, gambar beralih ke model cadangan lalu background bawaan, dan `fallback_used` serta model yang terpakai tercatat. | <mark>[Lulus/Gagal; hasil]</mark>. Jalur fallback diuji otomatis di test AI service dengan provider tiruan. Bukti: <mark>[tautan]</mark> | <mark>[isi: hasil uji di aplikasi online, bila ada]</mark> |
| Chat: kelima alur intent | Kirim satu pertanyaan untuk tiap intent lewat chat web. Seharusnya tiap pesan dijawab lewat alur yang sesuai (`event_context`, `template`, `rag`, `escalate`, `out_of_scope`). | Lulus. Kelima alur mengembalikan `200` dengan `route` yang sesuai lewat back-end online (diuji 16 Des). Bukti: <mark>[tautan]</mark> | Tidak ada. |
| Chat di luar konteks / confidence rendah | Kirim 14 pertanyaan di luar konteks yang tidak ada di dataset (8 umum, 6 jebakan yang memakai kata dari domain Javara). Seharusnya ditolak sopan atau diminta menulis ulang. | Sebagian lulus. 7 ditolak, 2 diminta menulis ulang (confidence < 0,30), dan 5 masuk alur lain (mis. "cara daftar CPNS" dijawab langkah pendaftaran event). Tidak ada pertanyaan yang dijawab dengan informasi karangan. Bukti: <mark>[tautan]</mark> | Perlu tambahan contoh `di_luar_konteks` berupa kalimat permintaan di dataset, latih ulang, lalu uji dengan pertanyaan baru. <mark>[isi: dikerjakan atau dicatat sebagai keterbatasan]</mark> |
| Akses di HP / browser | Buka aplikasi di browser HP dan desktop (360px, 768px, 1280px), lalu jalankan alur peserta dan admin. Seharusnya tampilan dan fungsi berjalan. | <mark>[Lulus/Gagal; hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Kemudahan penggunaan | <mark>[Siapa]</mark> mengikuti panduan peserta dan panduan admin untuk <mark>[tugas]</mark>. Seharusnya tugas selesai tanpa bantuan dan pesan dipahami. | <mark>[Hasil]</mark>. Bukti: <mark>[tautan]</mark> | <mark>[Isi / Tidak ada]</mark> |
| Uji otomatis dan CI | Jalankan test otomatis di setiap repo. Seharusnya semua test lulus. | Lulus. Back-end 124 test, AI service 315 test (1 dilewati karena butuh berkas data uji), dan data 30 test, ditambah validasi kontrak data dan cek reproducibility dataset di CI. Bukti: <mark>[tautan]</mark> | <mark>[cek: test back-end baru ikut CI setelah PR terkait di-merge]</mark> |

## Evaluasi AI

### Model klasifikasi intent (Main Quest)

Tim membandingkan dua model utama, TF-IDF + Logistic Regression dan TF-IDF + LinearSVC, ditambah MultinomialNB dan baseline kelas terbanyak sebagai pembanding. Semua model memakai preprocessing, fitur TF-IDF, dan fold yang sama: 5-fold `StratifiedGroupKFold` per `cluster_id` pada 450 data latih, dengan metrik F1-macro. Logistic Regression memperoleh F1-macro cross-validation 0,749 ± 0,035, sedikit di atas LinearSVC (0,745 ± 0,046) dan jauh di atas MultinomialNB (0,670). Pada 150 data uji yang disisihkan, F1-macro Logistic Regression 0,846, sedangkan LinearSVC 0,833. Tim memilih Logistic Regression karena skornya tertinggi, lebih stabil antar-fold, dan menghasilkan probabilitas yang dipakai untuk ambang confidence 0,30 di chatbot.

Keterbatasan: dataset intent sintetis, sehingga performa pada pesan peserta nyata belum diketahui. Kelas terlemah adalah `tanya_event` (F1 0,712), dan sebagian besar kesalahannya terbaca sebagai `info_javara`.

Detail: <mark>[tautan README `javara-events-ai` bagian perbandingan model]</mark>

### Generator caption & gambar promosi

Caption dibuat dengan Gemini `gemini-3.5-flash-lite` memakai template prompt, contoh few-shot, dan profil gaya bahasa Javara. Caption hanya diterima bila memuat judul, tanggal dan jam WIB, lokasi, dan tautan pendaftaran; jika gagal, sistem memakai template. Gambar 4:5 dan 9:16 dibuat dengan `gemini-3.1-flash-image`, dengan `gemini-2.5-flash-image` dan background bawaan sebagai cadangan. Teks event (logo, tema, judul, tanggal dan jam WIB, lokasi, kolaborator) lalu ditempel dengan Pillow di zona teks sesuai arketipe layout, bukan digambar model, sehingga tidak bisa salah eja. Judul panjang mengecil otomatis dan tidak pernah dipotong.

<mark>[Rangkuman hasil rubrik (10 event × 4 kriteria × 2 penilai): rata-rata per kriteria vs ambang, catatan perbaikan, keterbatasan.]</mark>

Detail: <mark>[tautan tabel evaluasi draft promosi]</mark>

### Fitur tambahan

**Model sentimen.** Tim membandingkan 4 konfigurasi TF-IDF + Logistic Regression dengan F1-macro. Model terpilih memakai gabungan n-gram kata dan karakter, `min_df=2`, dan `C=0.5`. Tuning menaikkan F1-macro dari 0,679 ke 0,714 pada cross-validation, dan dari 0,687 ke 0,725 pada 80 data uji. Benchmark tim Data Science menunjukkan model transformer (IndoBERT, Nuansa) mencapai F1-macro cross-validation 0,88–0,93, tetapi butuh RAM 2–4 GiB, sehingga belum dipakai di layanan online. Akurasi terendah ada pada feedback implisit dan typo/slang.

**RAG.** Pertanyaan `info_javara` dijawab dari 53 chunk knowledge base dan dijawab dalam 1–3,5 detik di aplikasi online. SLM `gemma4:e2b` yang di-host sendiri butuh ±75 detik per jawaban di CPU, sehingga dinonaktifkan. <mark>[isi: perbandingan SLM vs Gemini pada 15 pertanyaan (ketepatan, halusinasi, latensi), atau tulis bahwa perbandingan tidak dilakukan beserta alasannya.]</mark> Hasil 14 pertanyaan di luar konteks ada di tabel pengujian di atas.

Detail: <mark>[tautan]</mark>

## Hasil Data Science

| Pertanyaan bisnis | Temuan utama | Rekomendasi | Cara cek ketepatan |
|---|---|---|---|
| Bagaimana keterisian, kehadiran, dan pencapaian target event? | Dari 320 event sintetis: fill rate 91,86% (11.042/12.020), attendance rate 80,86%, achievement rate 73,40%, dan no-show rate 19,14%. 115 event melebihi kapasitas (`fill_rate > 1`), tetapi hanya 19 yang mencapai target hadir. | Saat data nyata tersedia, ukur alur pendaftaran → hadir per status event dan alasan tidak hadir. Uji pengingat H-1 sebagai hipotesis dengan pembanding. Validasi aturan kapasitas dan pertimbangkan daftar tunggu bersama pemilik event. | Metrik dihitung pooled (jumlah pembilang dibagi jumlah penyebut). Paritas 5 metrik dicek otomatis oleh validator kontrak data dan test di CI. <mark>[isi: hasil pencocokan dengan dashboard online]</mark> |
| Bagaimana performa Javara Store Kemang dibanding lokasi mitra? | 214 event di Kemang dan 106 di lokasi mitra. Attendance rate Kemang 79,50% dan lokasi mitra 83,64%; no-show masing-masing 20,50% dan 16,36%. Kemang unggul tipis pada fill rate (92,39% vs 90,79%). | Dengan data nyata, bandingkan lokasi pada definisi status dan periode yang sama, laporkan ukuran sampel, dan perhitungkan faktor lain sebelum mengambil keputusan lokasi. | Angka berasal dari tabel `location_comparison.csv` di notebook EDA. <mark>[isi]</mark> |
| Tema mana yang memperoleh tanggapan peserta lebih baik? | `workshop_tasting` memiliki fill rate tertinggi (95,13%) dan achievement rate tertinggi (79,68%), tetapi feedback positif tertinggi ada di `shop` (84,23% vs 81,58%). Keterisian tinggi tidak otomatis disertai feedback paling positif. | Tampilkan performa dan feedback berdampingan di dashboard. Kumpulkan feedback nyata sebelum mengubah materi atau penyelenggaraan event. | Angka berasal dari tabel `feedback_by_theme.csv` di notebook EDA. <mark>[isi]</mark> |

Semua temuan berasal dari data sintetis dan bersifat deskriptif, tanpa uji signifikansi. Perbedaan antar-kelompok tidak dapat dibaca sebagai kondisi nyata Javara, dan feedback sintetis berasal dari 18 teks yang dipakai berulang. Rekomendasi di atas adalah langkah validasi saat data nyata tersedia, bukan keputusan bisnis. <mark>[cek: definisi `positive_feedback_rate` (82,84% dari feedback terklasifikasi atau 79,95% dari seluruh feedback) perlu diputuskan, lalu dipakai sama di dashboard, README, dan brief.]</mark>

Bukti analisis dan pemeriksaan: <mark>[tautan notebook bagian ...]</mark>

## Catatan pengujian lengkap

- Spreadsheet Test Cases: <mark>[tautan]</mark>, tab <mark>[nama tab]</mark>
- GitHub Issues (bug & status perbaikan): <mark>[tautan]</mark>
- Checklist QA manual front-end (54 kasus): <mark>[tautan]</mark>
- Hasil CI dan test otomatis tiap repo: <mark>[tautan]</mark>
- Uji pertanyaan di luar konteks (skrip dan daftar pertanyaan): <mark>[tautan]</mark>
