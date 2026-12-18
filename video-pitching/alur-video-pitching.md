# Alur Video Pitching Tim (maks. 10 menit)

> Disusun 17 Desember 2026 dari use case, rubrik video (`guidebook/05-standar-penilaian.md` bagian C), dan status di `project-brief/03` dan `05`.
> **Diperbarui 19 Desember 2026:** bot Telegram aktif sejak 17 Des, dan 2 job Cloud Scheduler (pengingat H-1, permintaan ulasan H+1) terbukti mengirim pesan pada uji 19 Des (`aktual/infra-gcp.md`, `aktual/audit-repo.md` A3). Telegram sekarang masuk demo.
> Pembagian pembicara masih usulan. Silakan tukar, asalkan tiap orang berbicara tentang bagian yang dia kerjakan.
> Naskah lengkap per pembicara: [naskah-video-pitching.md](naskah-video-pitching.md).

## Prinsip

- **Tulang punggung video = alur end-to-end di use case:** buat event → generate caption & gambar → peserta mendaftar → catat kehadiran → dashboard. Bagian lain hanya pengantar dan penutup alur ini.
- **Telegram tidak menjadi langkah baru.** Telegram dimasukkan ke langkah yang sudah ada, sesuai urutan waktunya: ③ tautkan Telegram + pengingat H-1, ④ check-in + ulasan H+1. Dengan begitu diagram 5 langkah di slide 4 tetap dipakai.
- **Setiap langkah demo dikaitkan dengan masalah Javara** (rubrik: "hubungan fitur utama dengan masalah yang diselesaikan").
- **Target durasi 9:30.** Sisakan 30 detik cadangan. Rubrik tidak mewajibkan video sampai 10 menit.
- **Porsi waktu:** pengantar ±2 menit, demo 5 menit, hasil & penutup ±2,5 menit.

## Ringkasan alur

| # | Segmen | Waktu | Durasi | Pembicara (usulan) | Visual |
|---|---|---|---|---|---|
| 1 | Pembuka | 0:00–0:20 | 20 dtk | Naufal (AE) | Slide 1 |
| 2 | Masalah Javara & tujuan | 0:20–1:15 | 55 dtk | Krisna (DS) | Slide 2–3 |
| 3 | Solusi: satu alur + arsitektur | 1:15–2:00 | 45 dtk | Bardana (FS) | Slide 4–5 |
| 4 | Demo end-to-end | 2:00–7:00 | 5 mnt | FS, AE, DS bergantian | Rekaman layar |
| 5 | Hasil pengujian & evaluasi | 7:00–8:40 | 1 mnt 40 dtk | Aminadab (AE), Zaky (DS), Farrel (FS) | Slide 6–8 |
| 6 | Keterbatasan & perubahan | 8:40–9:05 | 25 dtk | Zaky (DS) | Slide 9 |
| 7 | Kesimpulan & langkah lanjut | 9:05–9:30 | 25 dtk | Naufal (AE) | Slide 10 |

**Perubahan dari versi 17 Des:** demo naik dari 4:30 ke 5:00 karena Telegram masuk demo. Tambahan 30 detik diambil dari segmen 2, 5, 6, dan 7.

---

## Detail per segmen

### 1. Pembuka (20 dtk) — Slide 1

- ID tim A26-CS286, judul use case, nama produk **Javara Events**.
- Foto/nama 6 anggota beserta peran (2 FS, 2 DS, 2 AE).
- Satu kalimat janji video: "Kami akan menunjukkan satu alur lengkap, dari membuat event sampai melihat performanya."

### 2. Masalah Javara & tujuan (55 dtk) — Slide 2–3

**Slide 2: Masalah**
- Javara ingin menambah kunjungan ke **Javara Store Kemang** lewat event dan kolaborasi (chef, restoran, komunitas).
- Masalah 1: info event, target, pendaftaran, kehadiran, dan hasil **tidak tercatat dalam satu alur** → performa antarevent sulit dibandingkan.
- Masalah 2: **materi promosi Instagram dibuat manual** untuk setiap event.
- Sumber: interview Javara × Dicoding, 20 Oktober 2026.

**Slide 3: Tujuan & pengguna**
- Prototype web untuk 2 pengguna: **admin Javara** dan **calon peserta**.
- Batasan: tanpa tiket/pembayaran, tidak posting otomatis ke Instagram, data sintetis.

### 3. Solusi (45 dtk) — Slide 4–5

**Slide 4: Satu alur, 5 langkah** (diagram yang sama dipakai lagi sebagai penanda di demo)

```text
① Buat event → ② Generate caption & gambar → ③ Peserta mendaftar → ④ Catat kehadiran → ⑤ Dashboard
                                              + tautkan Telegram,     + ulasan H+1
                                                pengingat H-1           via Telegram
```

- Tandai tiap langkah dengan peran yang membangunnya: FS (①③④ + integrasi + Telegram), AE (② + Tanya Javara + model sentimen), DS (⑤ + data & metrik).

**Slide 5: Arsitektur singkat** (satu diagram, jangan lebih dari 15 detik)
- Front-end Firebase Hosting → Back-end Express di Cloud Run → AI service FastAPI di Cloud Run → Gemini.
- Database Neon PostgreSQL, gambar di Cloud Storage.
- **Baru:** bot Telegram (webhook) dan Cloud Scheduler (job harian 09.00 WIB) terhubung ke back-end.

### 4. Demo end-to-end (5 mnt) — rekaman layar

Tampilkan penanda langkah (①–⑤) di pojok layar saat rekaman berjalan. Pakai **satu event demo yang sama** untuk ①–④ supaya alurnya terasa nyambung.

| Langkah | Durasi | Pembicara | Yang ditampilkan | Kalimat penghubung ke masalah |
|---|---|---|---|---|
| ① Login & buat event | 40 dtk | Farrel (FS) | Login admin → Kelola Event → Buat Event Baru: judul, tema, jadwal **besok**, lokasi Javara Store Kemang, kolaborator, target peserta, status Draft → simpan. Tunjukkan sekilas 1 pesan validasi (mis. target kosong). | "Semua informasi event sekarang tercatat di satu tempat." |
| ② Generate caption & gambar | 70 dtk | Naufal (AE) | Generator Promosi → pilih event → **Generate Caption dan Gambar** → hasil caption + poster 4:5 dan 9:16 → label **"Draft AI — wajib ditinjau"** → sunting caption → generate ulang (riwayat) → salin caption → unduh PNG. Lalu ubah status event ke Dipublikasikan. | "Draft promosi dibuat dari data event, tetapi keputusan publikasi tetap di tangan tim Javara." |
| ③a Cari event & Tanya Javara | 25 dtk | Aminadab (AE) | Tampilan **HP** (360px): daftar event → detail → tanya 1 pertanyaan di **Tanya Javara** (mis. "Event ini jam berapa?"). | "Pertanyaan umum dijawab asisten kapan saja." |
| ③b Daftar + Telegram + pengingat H-1 | 50 dtk | Bardana (FS) | Isi nama & kontak → centang **Kirim pengingat via Telegram** → halaman sukses dengan kode pendaftaran → **Aktifkan pengingat Telegram** → Start di bot → pesan "berhasil terhubung" → pesan **pengingat H-1** masuk (job dipicu manual, beri teks di layar). | "Peserta bisa mendaftar sendiri dan diingatkan otomatis, tanpa admin menghubungi satu per satu." |
| ④ Check-in + ulasan H+1 | 45 dtk | Farrel (FS) | Pendaftar & Hadir → pilih event → peserta demo muncul → check-in → status hadir. Lalu di Telegram: bot minta ulasan → peserta membalas → bot berterima kasih (pakai event yang sudah lewat, beri teks di layar). | "Kehadiran aktual dan ulasan peserta tercatat, bukan hanya jumlah RSVP." |
| ⑤ Dashboard | 55 dtk | Krisna (DS) | Dashboard → target vs pendaftar vs hadir, tren, filter lokasi/periode/tema, tooltip metrik, label **Synthetic**, feedback dengan label sentimen. Sebut 1 temuan (mis. no-show 19%). | "Sekarang performa antarevent bisa dibandingkan dengan metrik yang sama." |

Sisa 15 detik dipakai untuk transisi antarlangkah.

**Kenapa ④ memakai event lain:** ulasan H+1 hanya dikirim sehari setelah event, ke peserta yang hadir. Event demo dijadwalkan besok (supaya pengingat H-1 bisa tampil), jadi belum bisa meminta ulasan. Untuk bagian ulasan, pakai event uji yang tanggalnya sudah lewat dan beri teks "Event lain yang sudah berlangsung".

### 5. Hasil pengujian & evaluasi (1 mnt 40 dtk) — Slide 6–8

**Slide 6: AI (Aminadab, 35 dtk)**
- Model intent buatan tim (TF-IDF + Logistic Regression, 5 intent): **F1-macro 0,846** pada 150 data uji terpisah.
- 14 pertanyaan di luar konteks: **0 jawaban karangan** (7 ditolak, 2 diminta mengulang, 5 salah alur → dicatat sebagai keterbatasan).
- **Baru:** model sentimen untuk ulasan Telegram: **F1-macro 0,725** pada 80 data uji.
- Skor evaluasi draft promosi: <mark>[isi setelah 10 event × 2 penilai selesai dinilai]</mark>

**Slide 7: Data (Zaky, 35 dtk)**
- 320 event sintetis, pembersihan 28.188 → 27.188 baris dengan log tindakan.
- 5 metrik performa: fill rate 91,86%, attendance 80,86%, achievement 73,40%, no-show 19,14%, positive feedback <mark>[angka sesuai keputusan definisi]</mark>.
- 1 temuan Kemang vs lokasi mitra (attendance 79,50% vs 83,64%), ditutup dengan "deskriptif, data sintetis".

**Slide 8: Aplikasi (Farrel, 30 dtk)**
- 469 test otomatis lulus (back-end 124, AI 315, data 30).
- Uji di aplikasi online: akses tanpa login ditolak, pendaftaran ganda ditolak, input kosong ditolak dengan pesan per kolom.
- **Baru:** pengingat H-1 dan permintaan ulasan H+1 terbukti terkirim ke Telegram pada event uji.
- Online dan bisa dibuka di HP tanpa instalasi.

### 6. Keterbatasan & perubahan (25 dtk) — Slide 9

Sampaikan dengan jujur, ini dinilai di rubrik ("dilaporkan secara jujur"):
- Semua data sintetis. Belum diuji di operasional Javara.
- **Diubah:** Telegram baru aktif menjelang pengumpulan, sehingga pengingat dan ulasan baru diuji dengan event uji, belum dengan peserta nyata. Feedback di dashboard masih dominan data sintetis.
- SLM self-host dinonaktifkan karena butuh ±75 detik per jawaban di CPU.

<mark>[Sesuaikan slide ini dengan status terakhir sebelum rekaman.]</mark>

### 7. Kesimpulan & langkah lanjut (25 dtk) — Slide 10

- Kembali ke 2 masalah di slide 2, centang keduanya: alur event (dari buat event sampai ulasan) sudah satu tempat, draft promosi bisa dibuat dari data event.
- Manfaat masih berupa harapan: penghematan waktu belum diukur.
- **Diubah:** rekomendasi: uji dengan data dan admin Javara asli, pakai aset logo resmi di poster, ukur apakah pengingat H-1 menurunkan no-show. ("Aktifkan Telegram" dihapus karena sudah aktif.)
- Penutup dan terima kasih.

---

## Slide yang perlu diubah

Slide sudah dibuat dari versi 17 Des. Perubahan karena Telegram aktif:

| Slide | Perubahan |
|---|---|
| 4 | Tambahkan keterangan kecil di bawah ③ ("+ Telegram, pengingat H-1") dan ④ ("+ ulasan H+1"). Diagram 5 langkah tetap. |
| 5 | Tambahkan kotak bot Telegram dan Cloud Scheduler yang terhubung ke back-end. |
| 6 | Tambahkan baris model sentimen (F1-macro 0,725). |
| 8 | Tambahkan baris pengingat H-1 dan ulasan H+1 terbukti terkirim. |
| 9 | Ganti "Telegram belum aktif di server online" dengan "Telegram baru diuji dengan event uji, belum dengan peserta nyata". |
| 10 | Ganti rekomendasi "aktifkan Telegram" dengan "ukur dampak pengingat H-1 terhadap no-show". |

## Yang tidak perlu ditampilkan

- Swagger dan `/docs` cukup disebut, tidak perlu didemokan.
- Konsol GCP / perintah `gcloud` untuk memicu job. Cukup beri teks di layar bahwa job dipicu manual untuk rekaman.
- Kode program, notebook, dan detail training model. Video fokus ke use case, detail teknis ada di Project Brief.
- Kredensial admin, API key, isi `.env`, token bot, atau URL yang memuat token.
- Nomor HP / username Telegram pribadi. Pakai akun Telegram uji, atau sensor nama akun saat editing.

## Persiapan rekaman

**Data demo**
- Event demo fiktif, mis. "Workshop Fermentasi Tempe bersama Chef Demo" di Javara Store Kemang, target 30 peserta, **jadwal besok** (dihitung dari hari rekaman) supaya masuk job pengingat H-1.
- Peserta demo dengan nama dan kontak dummy (`demo01@example.com`). Dilarang memakai data pribadi nyata.
- Buat event ini dari awal saat merekam, jangan pakai event lama.
- Untuk ulasan H+1 di langkah ④: pakai event uji yang tanggalnya kemarin, dengan peserta yang sudah tertaut Telegram dan sudah di-check-in hadir. Event "[UJI]" tanggal 18 Des dari uji 19 Des bisa dipakai bila masih ada.

**Memicu job Telegram untuk rekaman**
- Job berjalan otomatis pukul 09.00 WIB. Agar tidak menunggu besok pagi, minta PIC infrastruktur memicu job manual (`javara-reminder-h1`, lalu `javara-feedback-h1`) saat HP sedang direkam.
- Job H+1 hanya mengirim ke peserta yang **sudah check-in hadir**. Pada uji 19 Des, job sempat mengirim 0 pesan karena peserta uji belum di-check-in.

**Cek sebelum rekam**
- [ ] Generate promosi berjalan di aplikasi online. Jika Gemini lambat, potong waktu tunggu saat editing (beri teks "dipercepat").
- [ ] Pendaftar & check-in baru ikut terhitung di dashboard. Jika tidak, jelaskan bahwa dashboard menampilkan dataset sintetis + data baru, atau sesuaikan narasi langkah ⑤.
- [ ] Balasan ulasan dari Telegram masuk ke dashboard dengan label sentimen. Ini **belum dicek** per 19 Des (`aktual/audit-repo.md` A3). Jika belum masuk, hapus kalimat "ulasan masuk dashboard" dari naskah ⑤.
- [ ] Persentase feedback positif di dashboard sama dengan angka di slide 7. Hati-hati: label sentimen di DB production hasil model (±50,9% positif), sedangkan angka di notebook 82,84% / 79,95%. Jika berbeda, Krisna jangan menyebut angka feedback positif saat demo.
- [ ] Skor evaluasi draft promosi dan definisi `positive_feedback_rate` sudah diputuskan (slide 6–7).

**Teknis**
- Rekam 1080p, zoom browser 110–125%, sembunyikan bookmark dan notifikasi.
- Telegram direkam dari HP (screen record bawaan) atau Telegram Desktop dengan jendela sempit. Matikan notifikasi aplikasi lain.
- Rekam layar per langkah, lalu isi suara (voice-over) belakangan. Lebih mudah diulang daripada rekaman sekali jalan.
- Pakai mikrofon yang sama atau rekam di ruangan tenang. Rubrik menilai kejelasan audio.
- Tambahkan teks/subtitle singkat untuk angka penting.

## Pembagian kerja produksi (usulan)

| Tugas | PIC |
|---|---|
| Revisi slide 4, 5, 6, 8, 9, 10 (lihat tabel di atas) | <mark>[isi]</mark> |
| Rekaman layar demo ①–⑤ (web + HP + Telegram) | <mark>[isi]</mark> |
| Memicu job H-1/H+1 saat rekaman | <mark>[isi]</mark> |
| Take video wajah + suara per pembicara (lihat naskah), batas 19 Des 21.00 WIB | Masing-masing |
| Editing & cek durasi | <mark>[isi]</mark> |
| Review akhir terhadap rubrik | Semua |
