# Laporan Kualitas Dokumentasi (README) — Javara Events

> Terakhir diperbarui: **16 Desember 2026** (H-4 sebelum tenggat 20 Desember 2026). Keempat README diaudit ulang dari `origin/main` pada tanggal yang sama.
> Jadwal README final di WBS 12.1.2–12.1.5 adalah **14–17 Desember (M4)**, jadi ini **pemeriksaan akhir sebelum dikunci**. Fokusnya: urutan section, penggunaan bahasa, dan isi yang salah atau usang.
> Laporan pendamping: [audit-repo.md](audit-repo.md) (tooling, CI, dan deploy).

## Metode

README dinilai pada **`main`** (yang dilihat penilai). Untuk repo yang README-nya sedang diubah di PR terbuka, versi PR juga dinilai.

| Repo   | Versi di `main`                                                   | PR terbuka yang mengubah README                                       |
| ------ | ----------------------------------------------------------------- | --------------------------------------------------------------------- |
| `web`  | `ceab8db`: 129 baris, terakhir diubah 13 Des (+ `API.md`, `ARCHITECTURE.md`, `ASET.md`, `QA-CHECKLIST.md`) | tidak ada                                    |
| `api`  | `e9232b1`: 251 baris (PR #27 masuk 15 Des) + `docs/architecture.md` + `docs/deployment.md` | **PR #30** (approved, CI hijau di base lama): isi diperbaiki, **susunan section tidak berubah** |
| `ai`   | `6dd7079`: 541 baris (PR #18–#27 masuk 15 Des)                     | tidak ada                                                             |
| `data` | `107ac3d`: 214 baris, **isinya masih versi PR #2 (5 Des)**        | **PR #8** (CI hijau, belum di-review): README ditulis ulang, 161 baris, **susunan section berubah total** |

**Acuan penilaian**

1. **Guidebook — Peraturan Umum D.2–D.3:** README wajib memuat cara instalasi dan penyiapan, petunjuk penggunaan, dan informasi penting lain. README tidak boleh memuat credential atau password.
2. **WBS 12.1.2–12.1.5:** isi minimum README per repo (untuk `ai`: 9 butir).
3. **Tech Stack Checklist:** butir yang mewajibkan isi README (MQ-AI-01/04/06, SQ-AI-01/02/03/08).
4. **Project Plan 04:** lisensi library open-source dan model dicantumkan di README.

**Cara menghitung statistik bahasa (§1 dan §3)**

- **Kata**: jumlah kata di section, termasuk tabel, tanpa isi blok kode.
- **Bahasa**: diukur dari kata fungsi yang khas tiap bahasa (mis. *yang, dan, untuk, dengan* vs *the, and, of, to*). Hasilnya cukup untuk membedakan section berbahasa Indonesia, Inggris, atau campuran. Ini **bukan** hitungan istilah teknis asing seperti *endpoint* atau *deploy*.
- **Kalimat terpanjang**: perkiraan jumlah kata dalam satu kalimat/butir di luar tabel. Di atas ±35 kata, kalimat mulai sulit dibaca.

Skala skor: **1** (sangat kurang) sampai **5** (sangat baik).

---

## Ringkasan

| Repo   | Kelengkapan | Akurasi & kemutakhiran | Keterbacaan | **Skor main** | **Skor setelah PR** |
| ------ | :---------: | :--------------------: | :---------: | :-----------: | :-----------------: |
| `web`  | 4           | 3                      | 5           | **4**         | — (tidak ada PR)    |
| `api`  | 5           | 4                      | 4           | **4,5**       | 4,5 (PR #30)        |
| `ai`   | 4           | 3                      | 3           | **3,5**       | — (tidak ada PR)    |
| `data` | 3           | 2                      | 3           | **2,5**       | **3,5** (PR #8)     |

**Kesimpulan**

- **Keempat README sekarang sudah substansial di `main`.** README `api` (PR #27) sudah masuk, dan `ai` sudah punya bagian masalah dan pengguna (MQ-AI-01) serta hasil kedua model.
- **Risiko terbesar: README `data` di `main` usang.** README ini masih menulis bahwa EDA, dataset sentimen, dan knowledge base adalah *"Placeholder Sprint 2"*, padahal semuanya sudah ada di `main` sejak 5–15 Des. README juga belum menyebut test, CI, dan 4 skrip baru. Perbaikannya sudah ada di **PR #8**, tapi PR itu belum di-review dan masih punya 3 kesalahan kecil (D7–D9).
- **Susunan section belum seragam.** Hanya `api` yang mengikuti kerangka standar (§8) secara utuh. `data` PR #8 sudah bercerita dengan urutan yang mirip (masalah → metrik → data → hasil → keterbatasan), tapi tanpa section tech stack dan pengujian. `web` dan `ai` memakai urutan sendiri, dan **`ai` tidak punya section keterbatasan sama sekali**. Lihat §2.
- **Bahasa belum seragam: 3 berbahasa Indonesia, 1 berbahasa Inggris.** README `ai` sepenuhnya berbahasa Inggris dan merupakan README terpanjang (541 baris, ±4.300 kata, ±41% dari total kata keempat README). Menerjemahkan semuanya dalam H-4 tidak realistis. Usulan jalan tengahnya ada di §8.2.
- **Nama produk berbeda di keempat README** (K7): *Javara Event Hub*, *Javara Events*, dan *Javara Event Management & AI-Powered Promotional Content*.
- **Ada angka yang bertentangan antar-repo** (K6): F1-macro CV model sentimen yang sama ditulis 0,714 di `ai` dan 0,6865 di `data` PR #8, tanpa penjelasan di README.
- **Yang masih kurang di hampir semua repo:**
  - blok pembuka dengan tautan ke 4 repo dan URL live (baru ada di `api`)
  - bukti pengujian berupa angka dan badge CI (baru ada di `api`, dengan angka yang sudah usang: 90, padahal main 124)

---

## 1. Susunan Section per Repository

Setiap tabel memuat semua heading level 1–3 **persis seperti tertulis**, beserta posisinya di dokumen.
Kolom **Slot** memetakan section ke kerangka standar di §8.1 (0 = blok pembuka, 1–10 = nomor section standar, ✱ = section khusus repo, — = tidak ada padanan).

### 1.1 `web` — 129 baris, ±1.400 kata

Ciri umum: **tanpa penomoran**, heading **Title Case** dengan `&`, nomor WBS ikut di 2 heading, tanpa garis pemisah `---`, H3 dipakai untuk sub-bagian instalasi dan halaman.

| #  | Heading (persis)                                     | Lvl | Baris   | Kata | Bahasa | Isi                                                                                   | Slot |
| -- | ---------------------------------------------------- | :-: | ------- | ---: | ------ | ------------------------------------------------------------------------------------- | :--: |
| —  | `# Javara Events Web`                                | H1  | 1–4     | 68   | ID     | 1 paragraf: fungsi web, konteks capstone, cakupan WBS (2, 3, 10.1.1/10.1.3, 12.1.2)  | 0    |
| 1  | `## Teknologi`                                       | H2  | 5–12    | 104  | ID     | 5 butir: core, styling & UI, visualisasi, tipografi, HTTP & kualitas kode             | 2    |
| 2  | `## Instalasi & Menjalankan`                         | H2  | 13–29   | 158* | ID     | Prasyarat (Node.js 20), 9 perintah npm dengan komentar                                | 3    |
| 2a | `### Konfigurasi (`.env`)`                           | H3  | 30–39   |      | ID     | Tabel 3 variabel `VITE_*`                                                             | 3    |
| 2b | `### Deploy (Firebase Hosting)`                      | H3  | 40–50   |      | ID     | Perintah deploy manual + penjelasan GitHub Actions, Secrets, dan Variables           | 7    |
| 3  | `## Akun Admin (Mode Dummy)`                         | H2  | 51–59   | 67   | ID     | Email + **password** akun dummy, alur token di mode API                               | 4    |
| 4  | `## Halaman & Fitur Utama`                           | H2  | 60–61   | 350* | ID (+EN) | —                                                                                   | 4    |
| 4a | `### Halaman Peserta (Bilingual `ID \| EN`)`         | H3  | 62–71   |      | ID (+EN) | Tabel 5 rute peserta                                                                | 4    |
| 4b | `### Panel Admin (Bahasa Indonesia sesuai WBS)`      | H3  | 72–82   |      | ID (+EN) | Tabel 6 rute admin                                                                  | 4    |
| 5  | `## Struktur Kode`                                   | H2  | 83–98   | 40   | ID     | Pohon folder `public/` dan `src/`, tautan ke `ARCHITECTURE.md`, `API.md`, `QA-CHECKLIST.md` | 8 |
| 6  | `## Endpoint API (Kontrak BE v1.1-draft)`            | H2  | 99–113  | 89   | ID     | Tabel 8 fitur → endpoint                                                              | 4    |
| 7  | `## Alasan Desain & Aksesibilitas (WBS 2.1.3 & 12.1.2)` | H2 | 114–123 | 226 | ID     | 5 butir: palet, tipografi, bahasa UI, kontras, responsivitas                          | ✱5   |
| 8  | `## Catatan & Keterbatasan (WBS 12.2.3)`             | H2  | 124–129 | 87   | ID     | 4 butir: data synthetic, AI wajib ditinjau, tanpa pembayaran, uji yang dijadwalkan   | 10   |

\* Jumlah kata termasuk sub-section H3 di bawahnya. "ID (+EN)" = kalimat Indonesia dengan banyak istilah UI Inggris (*floating navbar*, *scroll-spy*, *slide-over*, *deep-link*).

**Yang tidak ada:** Masalah & Solusi (1), Pengujian (6), Sumber/Aset & Lisensi (9). `ASET.md` sebenarnya ada, tapi tidak ditautkan.

### 1.2 `api` — 251 baris, ±2.400 kata

Ciri umum: **bernomor `## 1.`–`## 10.`**, heading **Title Case** dengan `&`, **tanpa nomor WBS** (sengaja dihapus di `25e59b3`), garis `---` di antara section. Penomoran H3 hanya ada di section 5 (`### 5.1`, tanpa titik di belakang). Section lain memakai H3 tanpa nomor.

| #  | Heading (persis)                                   | Lvl | Baris   | Kata | Bahasa | Isi                                                                                   | Slot |
| -- | -------------------------------------------------- | :-: | ------- | ---: | ------ | ------------------------------------------------------------------------------------- | :--: |
| —  | `# javara-events-api`                              | H1  | 1–9     | 55   | ID     | 1 kalimat fungsi + **blok pembuka** (tautan 4 repo, URL live, Swagger, PIC)           | 0    |
| 1  | `## 1. Masalah & Solusi`                           | H2  | 10–15   | 64   | ID     | 1 paragraf: masalah manual → API terpusat                                             | 1    |
| 2  | `## 2. Tech Stack`                                 | H2  | 16–27   | 92   | ID     | 5 butir + tautan `docs/architecture.md`                                               | 2    |
| 3  | `## 3. Menjalankan Secara Lokal`                   | H2  | 28–29   | 316* | ID     | —                                                                                     | 3    |
| 3a | `### Prasyarat`                                    | H3  | 30–35   |      | ID     | Node ≥24, Docker, salinan repo `data`                                                 | 3    |
| 3b | `### Instalasi, Database, & Seeding`               | H3  | 36–62   |      | ID     | 6 langkah bernomor + catatan alur seed antar-repo                                     | 3    |
| 3c | `### Variabel Environment`                         | H3  | 63–86   |      | ID     | Tabel 15 baris variabel dengan kolom wajib/opsional                                         | 3    |
| 4  | `## 4. Penggunaan (Endpoint & Swagger)`            | H2  | 87–93   | 506* | ID     | Tautan Swagger lokal + produksi                                                       | 4    |
| 4a | `### Ringkasan Endpoint API`                       | H3  | 94–120  |      | ID     | Tabel 22 baris endpoint per grup + jenis akses                                                    | 4    |
| 4b | `### Format Standar Respons`                       | H3  | 121–128 |      | ID     | Envelope sukses/error + catatan rumus dashboard                                       | 4    |
| 5  | `## 5. Alur Telegram & Penyimpanan Gambar (GCS)`   | H2  | 129–130 | 331* | ID     | —                                                                                     | ✱5   |
| 5a | `### 5.1 Alur Bot Telegram (`@javara_events_a26_bot`)` | H3 | 131–139 |   | ID     | 4 alur bernomor: penautan, H-1, H+1, chatbot + eskalasi                               | ✱5   |
| 5b | `### 5.2 Alur Penyimpanan Gambar GCS & Signed URL` | H3  | 140–148 |      | ID     | 4 butir: validasi PNG, path objek, signed URL, kuota & retry                          | ✱5   |
| 6  | `## 6. Pengujian & Kualitas Kode`                  | H2  | 149–168 | 232  | ID     | Tabel 10 script + ringkasan test (**"90 / 90"**, usang) + penjelasan CI               | 6    |
| 7  | `## 7. Deploy`                                     | H2  | 169–188 | 84   | ID     | 2 image, 3 perintah ringkas, tautan `docs/deployment.md`                              | 7    |
| 8  | `## 8. Struktur Folder`                            | H2  | 189–225 | —    | ID     | Pohon folder dengan komentar per baris                                                | 8    |
| 9  | `## 9. Sumber Data, Aset & Lisensi`                | H2  | 226–227 | 129* | ID     | —                                                                                     | 9    |
| 9a | `### Sumber Data Seed`                             | H3  | 228–231 |      | ID     | Asal CSV dari `data`                                                                  | 9    |
| 9b | `### Lisensi Library Open-Source Utama`            | H3  | 232–245 |      | ID     | Tabel 7 baris paket + lisensi                                                         | 9    |
| 10 | `## 10. Keterbatasan`                              | H2  | 246–251 | 142  | ID     | 4 butir: data sintetis, sentimen seed `null`, rate limiter in-memory, deploy manual  | 10   |

**PR #30** tidak menambah atau memindah section. Perubahannya: badge CI di bawah judul, URL Cloud Run format `-ks6ykc5vqa-et`, CI kini menjalankan `npm test`, `csv-parse` dihapus dari tabel lisensi, dan butir baru di §10 tentang status Telegram & Scheduler di produksi.

**Yang tidak ada:** — (satu-satunya README yang mengisi semua slot 0–10).

### 1.3 `ai` — 541 baris, ±4.300 kata

Ciri umum: **tanpa penomoran**, heading **sentence case berbahasa Inggris** dengan `and`, sering memuat kode di heading (`` `info_javara` ``, `` `/chat` ``, `` `slm/` ``), tanpa nomor WBS, tanpa garis `---`. Teks dibungkus manual ±78 karakter per baris (gaya dokumen teknis), sehingga jumlah barisnya terlihat lebih banyak daripada isinya.

| #   | Heading (persis)                     | Lvl | Baris   | Kata  | Bahasa | Isi                                                                                    | Slot |
| --- | ------------------------------------ | :-: | ------- | ----: | ------ | -------------------------------------------------------------------------------------- | :--: |
| —   | `# javara-events-ai`                 | H1  | 1–9     | 37    | EN     | 2 paragraf: fungsi service, dipanggil oleh BE. **Tanpa** tautan repo, URL live, atau PIC | 0  |
| 1   | `## Problem and users`               | H2  | 10–38   | 352   | EN     | Konteks Javara, pengguna, kondisi sebelum prototipe, asumsi tim, tabel 4 model → masalah → output | 1 |
| 2   | `## Quickstart`                      | H2  | 39–61   | 36    | EN     | `uv sync`, salin `.env`, jalankan uvicorn, catatan `/docs` mati di produksi (**tidak akurat**, K4) | 3 |
| 3   | `## Endpoints`                       | H2  | 62–85   | 186   | EN     | Tabel 7 endpoint + kode error + daftar intent                                          | 4    |
| 4   | `## Caption generator`               | H2  | 86–100  | 121   | EN     | Rantai Gemini → template, aturan validasi caption, versi prompt                        | ✱5   |
| 5   | `## Image generator`                 | H2  | 101–135 | 259   | EN     | 3 langkah (archetype, background, compositing), aturan error, catatan *background only* | ✱5  |
| 6   | `## RAG for `info_javara``           | H2  | 136–154 | 81    | EN     | Sumber KB, perintah build index & uji, tautan `rag/README.md`                          | ✱5   |
| 7   | `## Chat (`/chat`)`                  | H2  | 155–207 | 1.161* | EN (+ID kutipan) | Tabel routing 6 baris, *event guard*, rantai jawaban `info_javara`, tabel 6 env | ✱5 |
| 7a  | `### Out-of-scope questions`         | H3  | 208–275 |       | EN (+ID kutipan) | Uji 14 pertanyaan (SQ-AI-08): tabel hasil, ringkasan, analisis penyebab        | ✱5   |
| 8   | `## SLM service (`slm/`)`            | H2  | 276–287 | 92    | EN     | Ollama di Cloud Run privat, sumber nama model, tautan `slm/README.md`                  | ✱5   |
| 9   | `## Mock classifiers (temporary)`    | H2  | 288–293 | 19    | EN     | 1 kalimat: tidak ada endpoint yang memakai mock lagi (**judulnya usang**, I8)          | —    |
| 10  | `## Intent and sentiment models`     | H2  | 294–310 | 1.119* | EN    | Pengantar + catatan data sintetis + tautan `docs/intent-model.md` & `docs/sentiment-model.md` | ✱5 |
| 10a | `### Data`                           | H3  | 311–320 |       | EN     | Tabel sumber, jumlah baris, kelas, balance, split                                      | ✱5   |
| 10b | `### Preprocessing`                  | H3  | 321–341 |       | EN     | 5 langkah intent + fitur sentimen                                                      | ✱5   |
| 10c | `### Model comparison`               | H3  | 342–378 |       | EN     | 2 tabel × 5 kandidat (CV & test F1-macro)                                              | ✱5   |
| 10d | `### Chosen models`                  | H3  | 379–402 |       | EN     | Alasan pemilihan + threshold 0,30 + titik lemah                                        | ✱5   |
| 10e | `### Effect of tuning`               | H3  | 403–433 |       | EN     | Tabel sebelum/sesudah tuning + lokasi artefak model                                    | ✱5   |
| 11  | `## Testing`                         | H2  | 434–447 | 36    | EN     | 3 perintah + penjelasan fake provider. **Tanpa** jumlah test atau badge CI            | 6    |
| 12  | `## Deploy`                          | H2  | 448–468 | 115   | EN     | `deploy.sh` + syarat yang dicek. **Tanpa** URL service                                | 7    |
| 13  | `## Project layout`                  | H2  | 469–489 | 163   | EN     | 12 butir folder (**`training/` tidak ada**, I9)                                        | 8    |
| 14  | `## Sources`                         | H2  | 490–491 | 379*  | EN     | —                                                                                      | 9    |
| 14a | `### APIs and models`                | H3  | 492–501 |       | EN     | Tabel 5 model/API + lisensi                                                            | 9    |
| 14b | `### Data and assets`                | H3  | 502–521 |       | EN     | 5 butir sumber data & aset                                                             | 9    |
| 14c | `### Libraries`                      | H3  | 522–541 |       | EN     | Tabel 16 library + lisensi                                                             | 9    |

**Yang tidak ada:** blok pembuka (0), Tech Stack tersendiri (2, hanya tersirat di tabel *Libraries*), **Keterbatasan (10)**. Isi keterbatasan tersebar di 3 tempat: catatan data sintetis (baris 307), poster tanpa teks event (baris 129), dan hasil uji di luar cakupan (baris 268).

### 1.4 `data` — `main` (214 baris) dan PR #8 (161 baris)

#### `main` (`107ac3d`, isi versi 5 Des)

Ciri umum: **bernomor `## 1.` dan `### 1.1.`** (dengan titik di belakang), heading **Title Case** dengan `&`, judul H1 berbahasa Inggris, nomor WBS ikut di 2 heading, garis `---` di antara section, istilah asing dimiringkan (`*synthetic*`, `*Flagship Store*`).

| #  | Heading (persis)                                                               | Lvl | Baris   | Kata | Bahasa | Isi                                                                     | Slot |
| -- | ------------------------------------------------------------------------------ | :-: | ------- | ---: | ------ | ----------------------------------------------------------------------- | :--: |
| —  | `# Javara Event Management & AI-Powered Promotional Content — Data Science Repository` | H1 | 1–14 | 161 | ID (judul EN) | Konteks, 2 PIC + ID peserta, versi kontrak, callout data sintetis | 0, 10 |
| 1  | `## 1. Peran Data, Sumber & Asumsi Pembangkitan`                               | H2  | 15–16   | 402* | ID     | —                                                                       | ✱5   |
| 1a | `### 1.1. Peran Lintas Divisi Tim A26-CS286`                                   | H3  | 17–22   |      | ID     | 4 butir pemakai data per tim                                            | ✱5   |
| 1b | `### 1.2. Sumber & Asumsi Pembangkitan Data Sintetis`                          | H3  | 23–34   |      | ID     | Seed, rentang waktu, skema 4 entitas, dataset intent                    | ✱5   |
| 2  | `## 2. Struktur Direktori Repositori`                                          | H2  | 35–82   | —    | ID     | Pohon folder (masih menulis 4 skrip dan 4 folder *Placeholder Sprint 2*) | 8   |
| 3  | `## 3. Ringkasan Data Wrangling & 5 Metrik Bisnis`                             | H2  | 83–84   | 388* | ID     | —                                                                       | ✱5   |
| 3a | `### 3.1. Perbandingan Volume Mentah (`data/raw/`) vs Bersih (`data/clean/`)`  | H3  | 85–97   |      | ID     | Paragraf anomali + tabel before/after                                   | ✱5   |
| 3b | `### 3.2. Definisi & Nilai Aktual 5 Metrik Bisnis (Skala Rasio `0–1`, 4 Desimal)` | H3 | 98–110 |   | ID     | Tabel 5 metrik + formula + nilai                                        | ✱5   |
| 4  | `## 4. Katalog & Cara Memakai Dataset dan File Output (WBS 12.1.4)`            | H2  | 111–112 | 665* | ID (+EN kode) | —                                                                | 4    |
| 4a | `### 4.1. Daftar File, Lokasi, Format, Kolom Penting & Pemakai`                | H3  | 113–134 |      | ID     | Tabel 17 artefak (3 berstatus *Direncanakan — Sprint 2*, **usang**)     | 4    |
| 4b | `### 4.2. Instalasi & Menjalankan Pipeline Secara Berurutan`                   | H3  | 135–150 |      | ID     | `pip install` + 4 skrip                                                 | 3    |
| 4c | `### 4.3. Contoh Kode Memuat Dataset (Siap Jalankan — Read-Only)`              | H3  | 151–189 |      | ID     | Contoh Python dengan `assert`                                           | 4    |
| 4d | `### 4.4. Catatan Integrasi Seeding Database (Back-End — Prisma ORM & PostgreSQL)` | H3 | 190–196 |  | ID     | 3 aturan seeding                                                        | 4    |
| 5  | `## 5. Peta Pekerjaan Lanjutan (Sprint 2 — Belum Tersedia Saat Ini)`           | H2  | 197–205 | 120  | ID     | 3 paket kerja yang **sebenarnya sudah selesai**                         | —    |
| 6  | `## 6. Tautan Dokumen Teknis Utama`                                            | H2  | 206–214 | 74   | ID     | 7 tautan dokumen                                                        | —    |

**Yang tidak ada:** Masalah (1), Tech Stack (2), Pengujian (6), Lisensi (9), section Keterbatasan (10, hanya callout di pembuka).

#### PR #8 (`docs/wbs9-m4-documentation`)

Ciri umum: tetap bernomor `## 1.`–`## 8.`, tapi **H3 bernomor dihapus**, kata sambung di heading berganti dari `&` ke **`dan`**, nomor WBS tinggal di 1 heading, garis `---` dipertahankan.

| # | Heading (persis)                                    | Lvl | Baris   | Kata | Bahasa | Isi                                                                                  | Slot |
| - | --------------------------------------------------- | :-: | ------- | ---: | ------ | ------------------------------------------------------------------------------------ | :--: |
| — | `# Javara Event Management & AI-Powered Promotional Content — Data Science Repository` | H1 | 1–13 | 135 | ID (judul EN) | Sama seperti main; callout sintetis kini menyebut dataset sentimen       | 0, 10 |
| 1 | `## 1. Masalah UMKM dan Peran Data`                 | H2  | 14–25   | 173  | ID     | 4 kendala Javara + 4 pilar peran DS                                                  | 1    |
| 2 | `## 2. Pertanyaan Bisnis dan Definisi Metrik`       | H2  | 26–48   | 203  | ID     | 7 pertanyaan bisnis + tabel 5 metrik                                                 | ✱5   |
| 3 | `## 3. Data Wrangling dan Jaminan Kualitas Data`    | H2  | 49–57   | 171  | ID     | 4 tahap: pembangkitan, audit, cleaning, penjagaan otomatis (ruff, 30 test, CI)       | ✱5, 6 |
| 4 | `## 4. Hasil Analisis EDA dan Prototipe Dashboard`  | H2  | 58–67   | 183  | ID     | 4 temuan EDA + prototipe dashboard                                                   | ✱5   |
| 5 | `## 5. Penyediaan Dataset untuk Tim Gen AI`         | H2  | 68–75   | 122  | ID     | Dataset intent, sentimen, knowledge base                                             | 4    |
| 6 | `## 6. Pemodelan dan Benchmark Sentimen (WBS 9)`    | H2  | 76–93   | 405  | ID     | Tabel benchmark 5 model + status integrasi + validasi manual                         | ✱5   |
| 7 | `## 7. Struktur Direktori dan Panduan Penggunaan`   | H2  | 94–121  | —    | ID     | Pohon folder (ringkas, per folder)                                                   | 8    |
| 7a | `### Menjalankan Pipeline & Pengujian Lokal`       | H3  | 122–146 |      | ID     | Perintah venv, lint, test, lalu 7 skrip regenerasi                                   | 3, 6 |
| 8 | `## 8. Keterbatasan dan Tautan Dokumen Utama`       | H2  | 147–161 | 174  | ID     | 1 paragraf keterbatasan + tabel 9 topik → dokumen                                    | 10   |

**Yang tidak ada:** Tech Stack (2), Lisensi library (9, lisensi hanya untuk 5 model di tabel benchmark). Instalasi dan pengujian digabung di satu H3 di bagian bawah (posisi ke-7 dari 8).

---

## 2. Perbandingan Urutan Section

Tabel di bawah menyusun keempat README berdampingan menurut slot kerangka standar (§8.1). Isi sel: **posisi section di README tersebut** dan nama heading-nya. `—` berarti tidak ada.

| Slot standar                    | `web`                                   | `api`                                | `ai`                                         | `data` main                                   | `data` PR #8                                |
| ------------------------------- | --------------------------------------- | ------------------------------------ | -------------------------------------------- | --------------------------------------------- | ------------------------------------------- |
| 0. Blok pembuka                 | H1: 1 paragraf, tanpa tautan            | H1 + blok tautan 4 repo, live, PIC ✅ | H1: 2 paragraf, tanpa tautan                 | H1 + PIC + callout sintetis                   | H1 + PIC + callout sintetis                 |
| 1. Masalah & Solusi             | —                                       | **1.** Masalah & Solusi              | **1.** Problem and users                     | —                                             | **1.** Masalah UMKM dan Peran Data          |
| 2. Tech Stack                   | **1.** Teknologi                        | **2.** Tech Stack                    | —                                            | —                                             | —                                           |
| 3. Menjalankan Secara Lokal     | **2.** Instalasi & Menjalankan          | **3.** Menjalankan Secara Lokal      | **2.** Quickstart                            | **4.2** (H3) Instalasi & Menjalankan Pipeline… | **7a** (H3) Menjalankan Pipeline & Pengujian Lokal |
| 4. Penggunaan                   | **3.** Akun Admin · **4.** Halaman & Fitur · **6.** Endpoint API | **4.** Penggunaan (Endpoint & Swagger) | **3.** Endpoints                    | **4.** Katalog & Cara Memakai Dataset…        | **5.** Penyediaan Dataset untuk Tim Gen AI  |
| 5. Section khusus repo          | **7.** Alasan Desain & Aksesibilitas    | **5.** Alur Telegram & Penyimpanan Gambar | **4–8, 10** Caption · Image · RAG · Chat · SLM · Models | **1.** Peran Data… · **3.** Wrangling & Metrik | **2.** Pertanyaan Bisnis · **3.** Wrangling · **4.** EDA · **6.** Benchmark |
| 6. Pengujian                    | —                                       | **6.** Pengujian & Kualitas Kode     | **11.** Testing                              | —                                             | di dalam **3** dan **7a**                   |
| 7. Deploy                       | **2b** (H3) Deploy (Firebase Hosting)   | **7.** Deploy                        | **12.** Deploy                               | tidak relevan                                 | tidak relevan                               |
| 8. Struktur Folder              | **5.** Struktur Kode                    | **8.** Struktur Folder               | **13.** Project layout                       | **2.** Struktur Direktori Repositori          | **7.** Struktur Direktori dan Panduan Penggunaan |
| 9. Sumber, Aset & Lisensi       | — (`ASET.md` tidak ditautkan)           | **9.** Sumber Data, Aset & Lisensi   | **14.** Sources                              | —                                             | — (hanya tabel dokumen di **8**)            |
| 10. Keterbatasan                | **8.** Catatan & Keterbatasan           | **10.** Keterbatasan                 | — (tersebar)                                 | callout di H1                                 | **8.** Keterbatasan dan Tautan Dokumen Utama |
| Di luar kerangka                | —                                       | —                                    | **9.** Mock classifiers (temporary)          | **5.** Peta Pekerjaan Lanjutan · **6.** Tautan Dokumen | —                                   |
| **Slot terisi (dari 0–10)**     | 8 dari 11 (tanpa 1, 6, 9)               | **11 dari 11**                       | 9 dari 11 (tanpa 2, 10)                      | 6 dari 10 (tanpa 1, 2, 6, 9)                  | 8 dari 10 (tanpa 2, 9)                      |

**Pola urutan yang terlihat**

- **`api`: urutan "pembaca baru"** (apa → teknologi → cara jalan → cara pakai → detail → bukti → deploy → referensi). Satu-satunya yang mengikuti kerangka standar slot demi slot.
- **`ai`: urutan "developer"**. Masalah ada di depan, tapi sesudah itu section disusun per endpoint (caption → image → RAG → chat → SLM), dan hasil model baru muncul di section ke-10 (baris 294 dari 541). Penilai yang mencari hasil model harus melewati ±1.700 kata detail teknis dulu.
- **`data` PR #8: urutan "laporan analisis"** (masalah → pertanyaan → data → hasil → model → keterbatasan). Cocok untuk DS, tapi **cara menjalankan baru muncul di posisi ke-7**, setelah ±1.250 kata. `main` lebih buruk lagi: instalasi ada di H3 nomor 4.2.
- **`web`: urutan "produk"** (teknologi → instalasi → akun → halaman → struktur → endpoint → desain → keterbatasan). Wajar untuk front-end, tapi endpoint API (posisi 6) terpisah jauh dari section penggunaan lain (posisi 3–4).
- **Instalasi:** `web`, `api`, dan `ai` menaruhnya di posisi 2–3. `data` menaruhnya di belakang (main: §4.2, PR #8: §7).
- **Keterbatasan:** `web`, `api`, dan `data` PR #8 menaruhnya di section terakhir. `ai` tidak punya, dan `data` main hanya punya callout di pembuka.

---

## 3. Perbandingan Bahasa & Gaya Penulisan

### 3.1 Ringkasan per repo

| Aspek                           | `web`                       | `api`                        | `ai`                              | `data` main                   | `data` PR #8                   |
| ------------------------------- | --------------------------- | ---------------------------- | --------------------------------- | ----------------------------- | ------------------------------ |
| Bahasa isi                      | Indonesia                   | Indonesia                    | **Inggris** (kutipan balasan bot dalam bahasa Indonesia) | Indonesia      | Indonesia                      |
| Bahasa heading                  | Indonesia                   | Indonesia (+ *Tech Stack*, *Deploy*) | **Inggris**               | Indonesia (H1 Inggris)        | Indonesia (H1 Inggris)         |
| Panjang                         | 129 baris · ±1.400 kata     | 251 baris · ±2.400 kata      | 541 baris · **±4.300 kata**       | 214 baris · ±2.400 kata       | 161 baris · ±1.900 kata        |
| Kalimat terpanjang (perkiraan)  | ±42 kata (§Alasan Desain)   | ±51 kata (§6, ringkasan test) | ±45 kata (§Chat, §Deploy)        | **±61 kata** (§3.1)           | **±58 kata** (§6, status)      |
| Tebal per 100 kata              | 2,7                         | 2,6                          | 0,9                               | 2,3 (+18 miring)              | 2,2 (+8 miring)                |
| Penomoran section               | tidak                       | `## 1.` · H3 hanya di §5 (`5.1`) | tidak                         | `## 1.` dan `### 1.1.`        | `## 1.`, H3 tanpa nomor        |
| Kata sambung di heading         | `&`                         | `&`                          | `and`                             | `&`                           | **`dan`**                      |
| Kapitalisasi heading            | Title Case                  | Title Case                   | Sentence case                     | Title Case                    | Title Case                     |
| Nomor WBS di heading            | ya (2)                      | **tidak** (sengaja dihapus)  | tidak                             | ya (2)                        | ya (1)                         |
| Garis `---` antar-section       | tidak                       | ya                           | tidak                             | ya                            | ya                             |
| Istilah asing dimiringkan       | sebagian (`_micro 3D tilt_`, tapi *floating navbar* tidak) | jarang (`_scale-out_`) | — (seluruhnya Inggris) | sering (`*synthetic*`, `*Flagship Store*`) | sering (`*workshop*`, `*overbooking*`) |
| Pemisah desimal                 | koma (`4,5:1`)              | —                            | titik (`0.749`)                   | koma di persen (`91,86%`)     | **campur**: `91.86%` di tabel, `35,9%` di teks |
| Pemisah ribuan                  | —                           | —                            | —                                 | titik (`11.042`)              | titik (`28.188`)               |
| Penulisan "front-end"           | *Front-end*                 | *Front-End*, *Back-End*      | *front-end*, *back-end*           | *Front-End*, *Back-End*       | *Front-End*, *Back-End*        |

**Catatan per repo**

- **`web`**: bahasanya paling enak dibaca. Kalimat pendek, dan tabel halaman memakai frasa (bukan kalimat). Kekurangannya: istilah UI Inggris dipakai tanpa aturan miring yang konsisten.
- **`api`**: bahasa Indonesia baku dan konsisten. Ada satu kalimat sangat panjang di §6 (daftar 9 cakupan test dalam satu kalimat) yang lebih baik dipecah menjadi poin.
- **`ai`**: bahasa Inggris yang jelas dan ringkas per kalimat. Masalahnya ada di volume (±4.300 kata) dan bahasanya yang berbeda dari 3 repo lain. Section *Chat* sendirian ±1.160 kata, hampir sama dengan seluruh README `web`.
- **`data`**: paling padat. Banyak kalimat berisi 3–5 angka, kode, dan tebal sekaligus, misalnya baris 53 PR #8: satu kalimat memuat 10 angka dan 2 tautan. PR #8 sudah lebih ringkas dari main (±1.900 vs ±2.400 kata), tapi kalimat di atas 40 kata masih ada di §1, §3, §5, dan §6.

### 3.2 Judul, nama produk, dan blok pembuka

| Aspek                  | `web`                                     | `api`                                    | `ai`                                  | `data`                                                         |
| ---------------------- | ----------------------------------------- | ---------------------------------------- | ------------------------------------- | -------------------------------------------------------------- |
| Judul H1               | `Javara Events Web` (nama tampilan)       | `javara-events-api` (nama repo)          | `javara-events-ai` (nama repo)        | `Javara Event Management & AI-Powered Promotional Content — Data Science Repository` (judul use case, bahasa Inggris) |
| Nama produk di teks    | **Javara Event Hub**                      | **Javara Events**                        | **Javara Events**                     | tidak menyebut nama produk                                     |
| Penyebutan program     | "capstone Asah 2026 (Dicoding × GoTo, Tim A26-CS286)" | "Capstone Asah 2026, Tim A26-CS286" | "Capstone A26-CS286"           | "Tim A26-CS286, Program Asah 2026 led by Dicoding supported by GoTo" |
| Tautan ke 4 repo       | ❌                                        | ✅                                       | ⚠️ hanya ke `data` (di *Sources*)     | ⚠️ tidak ada blok tautan                                        |
| URL live               | ❌                                        | ✅ API + Swagger                         | ❌                                    | — (tidak ada service)                                          |
| PIC                    | ❌                                        | ✅ Bardana                               | ❌                                    | ✅ Krisna, Zaky (+ ID peserta Asah)                             |
| Badge CI               | ❌                                        | ❌ (✅ di PR #30)                        | ❌                                    | ❌                                                              |

### 3.3 Konsep yang sama, nama berbeda

| Konsep                     | `web`                                 | `api`                              | `ai`                         | `data` main                                    | `data` PR #8                                  |
| -------------------------- | ------------------------------------- | ---------------------------------- | ---------------------------- | ---------------------------------------------- | --------------------------------------------- |
| Section masalah            | —                                     | Masalah & Solusi                   | Problem and users            | —                                              | Masalah UMKM dan Peran Data                   |
| Section teknologi          | Teknologi                             | Tech Stack                         | —                            | —                                              | —                                             |
| Section instalasi          | Instalasi & Menjalankan               | Menjalankan Secara Lokal           | Quickstart                   | Instalasi & Menjalankan Pipeline Secara Berurutan | Menjalankan Pipeline & Pengujian Lokal     |
| Section penggunaan         | Halaman & Fitur Utama / Endpoint API  | Penggunaan (Endpoint & Swagger)    | Endpoints                    | Katalog & Cara Memakai Dataset…                | Penyediaan Dataset untuk Tim Gen AI           |
| Section pengujian          | —                                     | Pengujian & Kualitas Kode          | Testing                      | —                                              | (H3) …& Pengujian Lokal                       |
| Section struktur           | Struktur Kode                         | Struktur Folder                    | Project layout               | Struktur Direktori Repositori                  | Struktur Direktori dan Panduan Penggunaan     |
| Section sumber & lisensi   | —                                     | Sumber Data, Aset & Lisensi        | Sources                      | —                                              | —                                             |
| Section keterbatasan       | Catatan & Keterbatasan (WBS 12.2.3)   | Keterbatasan                       | —                            | —                                              | Keterbatasan dan Tautan Dokumen Utama         |
| Data buatan                | "data synthetic"                      | "Data Sintetis" (label) + "data synthetic" (isi, **di butir yang sama**) | "synthetic" | "data sintetis (*synthetic*)"           | "data sintetis (*synthetic*)"                 |
| Bot Telegram               | `JavaraEventBot` (fallback)           | `@javara_events_a26_bot`           | "the Telegram bot"           | —                                              | —                                             |

### 3.4 Rujukan WBS dan rencana di dalam README

- `web` dan `data` mencantumkan nomor WBS di heading dan isi (mis. *Alasan Desain & Aksesibilitas (WBS 2.1.3 & 12.1.2)*, *`WBS 5.5.1`*). `data` main juga masih memakai istilah *Sprint 1/Sprint 2*.
- `api` sengaja menghapus semua rujukan rencana dari kode, test, dan dokumen (`25e59b3`). `ai` tidak memakainya sejak awal.
- Penilai tidak selalu membuka WBS, jadi nomor WBS di heading hanya menambah panjang judul. Saran: hapus dari heading. Jika ingin tetap menunjukkan cakupan WBS, kumpulkan dalam satu kalimat di blok pembuka (seperti `web` baris 3).

---

## 4. Elemen yang Ada di Setiap README

| Elemen                                        | web | api | ai  | data main | data PR #8 |
| --------------------------------------------- | :-: | :-: | :-: | :-------: | :--------: |
| Deskripsi singkat + konteks capstone          | ✅  | ✅  | ✅  | ✅        | ✅         |
| Masalah & solusi                              | ❌  | ✅  | ✅  | ❌        | ✅         |
| Tech stack                                    | ✅  | ✅  | ⚠️ (di tabel lisensi) | ❌ | ❌   |
| Prasyarat (versi runtime)                     | ⚠️ (Node 20, padahal `.nvmrc` 24) | ✅ | ⚠️ (tidak menyebut Python 3.12) | ⚠️ (3.10+) | ⚠️ (3.12 hanya di komentar pohon folder) |
| Instalasi & menjalankan lokal                 | ✅  | ✅  | ✅  | ✅        | ⚠️ (venv tidak diaktifkan, D8) |
| Tabel variabel env                            | ✅  | ✅  | ⚠️ (hanya env chat) | — | —     |
| Cara deploy                                   | ✅  | ✅  | ✅ (baru) | —   | —          |
| URL live                                      | ❌  | ✅  | ❌  | —         | —          |
| Struktur folder                               | ✅  | ✅  | ⚠️ (`training/` tidak ada) | ⚠️ (usang) | ✅ |
| Cara menjalankan test + hasil                 | ❌  | ⚠️ (angka usang 90) | ⚠️ (tanpa angka) | ❌ | ✅ (30 test) |
| Sumber data / aset + lisensi library          | ❌  | ✅  | ✅  | ❌        | ⚠️ (lisensi model saja) |
| Keterbatasan + pernyataan data sintetis       | ✅  | ✅  | ⚠️ (tersebar) | ⚠️ (callout) | ✅ |
| Tautan ke 3 repo lain                         | ❌  | ✅  | ⚠️  | ⚠️        | ⚠️         |
| PIC / kontributor                             | ❌  | ✅  | ❌  | ✅        | ✅         |

---

## 5. Ketidaksesuaian Antar-Dokumen

| #  | Temuan | Status |
| -- | ------ | ------ |
| K1 | Judul section endpoint di README `web` masih **"Kontrak BE v1.1-draft"**, padahal kode dan `API.md` di repo yang sama sudah v1.2. | Belum diperbaiki |
| K3 | WBS (Konfigurasi Layanan GenAI) menetapkan **Claude sebagai cadangan caption**. README `ai` menulis rantai Gemini → template, dan kata "Claude" tidak muncul sama sekali. Perubahan dari Project Plan wajib dijelaskan (kriteria Penyelesaian Proyek 10%). | Belum diperbaiki |
| K4 | README `ai` (baris 59–60) menulis `/docs` dan `/openapi.json` **dimatikan di produksi**. Di live (dicek 16 Des), keduanya **HTTP 200** karena service berjalan dengan `ENVIRONMENT=staging`. WBS 12.1.5 butir 7 justru meminta tautan `/docs` online. | Belum diperbaiki. Pilih satu: cantumkan URL `/docs` live dan ubah kalimatnya, atau matikan `/docs` dan hapus butir itu dari klaim. |
| K5 | **Nama bot Telegram**: README `api` benar (`@javara_events_a26_bot`). README `web` baris 49 menyebut fallback `JavaraEventBot`, yang tidak ada di Telegram (dan situs live masih memakainya, lihat W6 di audit-repo). `.env.example` `api` masih `javara_events_bot` (diperbaiki di PR #30). | Sebagian (PR #30) |
| K6 | **Skor model sentimen yang sama ditulis berbeda.** README `ai`: `tfidf-logreg-sentiment-v1` (FeatureUnion + LogReg `C=0.5`) CV F1-macro **0,714 ± 0,063**. README `data` PR #8 §6: model yang sama ("Varian PR #20") **0,6865 ± 0,0518**. Kemungkinan besar karena pembagian fold CV-nya berbeda (`data` memakai `shuffle=True, random_state=42`), dan sudah dibahas di `wbs-9-reconciliation-pr6-vs-pr20.md`. Namun README tidak menjelaskannya. | **Baru.** Tambahkan satu kalimat di README `data` §6, mis. "angka berbeda dari README `ai` karena pembagian fold berbeda; lihat dokumen rekonsiliasi". |
| K7 | **Nama produk berbeda**: *Javara Event Hub* (`web`), *Javara Events* (`api`, `ai`), dan judul use case *Javara Event Management & AI-Powered Promotional Content* (`data`). | **Baru.** Sepakati satu nama (usul: **Javara Events**, sesuai nama repo dan org) dan pakai di keempat README. |

K2 (alur data antar-repo) **sudah selesai**: README `ai` menautkan `javara-events-data/data/knowledge-base/` dan `deploy.sh` membangun indeks dari sana, dan README `api` menjelaskan `db:seed:sync`.

---

## 6. Kelengkapan terhadap Ketentuan

### 6.1 Guidebook D.2–D.3

| Ketentuan                         | web | api | ai  | data main | data PR #8 |
| --------------------------------- | :-: | :-: | :-: | :-------: | :--------: |
| Cara instalasi & penyiapan        | ✅  | ✅  | ✅  | ✅        | ✅         |
| Petunjuk penggunaan               | ✅  | ✅  | ✅  | ✅        | ✅         |
| Informasi penting lain            | ✅  | ✅  | ✅  | ⚠️ (usang) | ✅        |
| Tanpa credential / password       | ⚠️ (W3) | ✅ | ✅ | ✅       | ✅         |

### 6.2 `web` — WBS 12.1.2 (instalasi, penggunaan, alasan desain)

Ketiga butir ✅ terpenuhi. Bagian alasan desain masih termasuk yang paling kuat di antara keempat repo.

### 6.3 `api` — WBS 12.1.3

| Butir                                        | Status |
| -------------------------------------------- | :----: |
| Instalasi                                    | ✅     |
| Penggunaan (daftar endpoint)                 | ✅ (parameter `page`/`limit`/`is_attended` dari #28 dan #29 dirujuk ke Swagger lewat PR #30) |
| Tautan Swagger                               | ✅ (HTTP 200) |
| Alur Telegram (reminder, feedback, chatbot)  | ✅ (status belum aktif di produksi dijelaskan di PR #30) |
| Storage (Cloud Storage, signed URL)          | ✅     |

### 6.4 `data` — WBS 12.1.4

| Butir                                               | main | PR #8 |
| --------------------------------------------------- | :--: | :---: |
| Peran data, sumber, asumsi                          | ✅   | ✅    |
| Preprocessing (cleaning)                            | ✅   | ✅    |
| Metrik (5 metrik + formula + nilai aktual)          | ✅   | ✅    |
| Analisis (EDA, temuan, rekomendasi)                 | ❌ ditulis *placeholder* | ✅ |
| Dataset intent                                      | ✅   | ✅    |
| Dataset feedback sentimen                           | ❌ ditulis *placeholder* | ✅ |
| Knowledge base                                      | ❌ ditulis *placeholder* | ✅ |
| Cara memakai dataset                                | ✅ (contoh kode + `assert`) | ⚠️ (contoh kode dihapus, diganti tautan kamus data) |

### 6.5 `ai` — 9 butir isi minimum WBS 12.1.5

| # | Butir                                  | Status | Catatan |
| - | -------------------------------------- | :----: | ------- |
| 1 | Masalah yang diselesaikan (MQ-AI-01)   | ✅     | Section *Problem and users*, termasuk asumsi tim yang ditulis jujur. |
| 2 | Data & sumber + preprocessing          | ✅     | Tabel data + 5 langkah preprocessing. |
| 3 | Model intent (balance, ≥2 model, F1-macro, tuning, confusion matrix, threshold) | ⚠️ | Semua ada **kecuali confusion matrix**: tidak ada di README maupun `docs/intent-model.md` (hanya kesalahan `tanya_event` → `info_javara` yang dijelaskan). `docs/sentiment-model.md` sudah punya. |
| 4 | Model sentimen                         | ✅     | 5 kandidat, alasan pemilihan, efek tuning. |
| 5 | Generator konten (provider, prompt, routing, Pillow, 4:5 & 9:16) | ⚠️ | Sangat detail, tapi deviasi Claude (K3) belum dijelaskan. |
| 6 | Chatbot (kanal, routing, RAG, SLM, SLM vs Gemini, 10 pertanyaan di luar konteks) | ⚠️ | Uji di luar cakupan ✅ (14 pertanyaan, **SQ-AI-08**, hasilnya dilaporkan jujur: 6 salah rute). **Perbandingan SLM vs Gemini belum ada**, padahal `slm/README.md` sendiri meminta hasilnya dicatat di README utama. |
| 7 | Dokumentasi API (`/docs` online, contoh, kode error, autentikasi) | ⚠️ | Kode error dan autentikasi ✅. `/docs` online bisa dibuka, tapi README menulis sebaliknya dan tidak mencantumkan URL (K4). |
| 8 | Hasil evaluasi draft promosi           | ❌     | Lembar `eval/penilaian-event-uji.md` (10 event, 4 kriteria, 2 penilai) **sudah ada, tapi semua skornya kosong** dan belum ditautkan dari README. |
| 9 | Keterbatasan                           | ❌     | Tidak ada section. Isinya tersebar di 3 tempat (lihat §1.3). |

---

## 7. Masalah per Repository

### 7.1 `web` — skor 4

**Kekuatan:** ringkas, kalimat pendek, tabel halaman yang jelas, dan alasan desain yang bisa dipertanggungjawabkan (relevan untuk SQ-FS-12). Tidak ada tautan relatif yang rusak.
README terakhir diubah 13 Des, jadi fitur setelahnya (paginasi #28, pencarian pemilih event #30) belum tercatat. Ini tidak wajib, karena tabel halaman sudah cukup umum.

| # | Masalah |
| - | ------- |
| W1 | Tidak ada **blok pembuka**: URL live `https://asah-a26-cs286.web.app`, tautan ke 3 repo lain, dan PIC. |
| W2 | Judul "Kontrak BE v1.1-draft" usang (K1). Prasyarat "Node.js 20 atau lebih baru" tidak sesuai `.nvmrc` (24) yang dipakai CI dan Firebase. |
| W3 | Section **Akun Admin (Mode Dummy)** mencantumkan password (`javara2026`), padahal guidebook D.3 melarangnya. Repo sudah public, dan situs live sudah mode API, sehingga penilai yang mencoba akun ini di situs live akan gagal login. Tulis tegas "hanya berlaku saat `VITE_USE_DUMMY=true`" dan berikan akun live lewat form pengumpulan. |
| W4 | "Dokumen Alasan Desain (WBS 2.1.3)" dan "Figma tim" disebut tanpa tautan. |
| W5 | `ASET.md` belum ditautkan, dan statusnya tidak berubah sejak 4 Des: kesembilan aset pihak ketiga (8 logo mitra + foto hero) masih *Belum dicatat* / *Belum dikonfirmasi*, dan masih merujuk `SPRINT-2.md` yang tidak ada di repo. Lisensi library juga belum ada (Project Plan 04). |
| W6 | Butir terakhir **Keterbatasan** masih menulis uji end-to-end dengan API "dijadwalkan pada M3–M4", padahal situs live sudah mode API. Belum ada section **Pengujian**: `QA-CHECKLIST.md` hanya disebut sambil lalu di *Struktur Kode*. |
| W7 | Baris 49 menjelaskan fallback `JavaraEventBot` dengan benar, tapi bot itu tidak ada (K5). Setelah Variable `VITE_TELEGRAM_BOT` dibuat (audit-repo W6), tulis nama bot yang benar di README. |

### 7.2 `api` — skor 4,5

**Kekuatan:** satu-satunya README yang mengisi semua slot kerangka standar, berbahasa Indonesia yang konsisten, dan memisahkan detail ke `docs/architecture.md` dan `docs/deployment.md`. PR #30 menutup temuan lama A7, A10–A14 (dicek 16 Des: `docs/deployment.md` di PR #30 sudah menandai secret Telegram sebagai opsional, menambah langkah `secretAccessor`, `--max-instances=2`, cara seeding produksi dari laptop, dan impersonation SA dev).

| # | Masalah |
| - | ------- |
| A15 | **Jumlah test usang.** README §6 dan komentar `tests/` di §8 menulis **90 test (36 suite)**, padahal `main` sekarang **124 test (45 suite)** setelah #28 dan #29. PR #30 juga masih menulis 90. Perbarui angkanya saat PR #30 di-update ke main. |
| A16 | Tautan live di `main` memakai format URL `-625892590530.asia-southeast2`, sedangkan `docs/` dan `ai` memakai `-ks6ykc5vqa-et`. Keduanya berfungsi. Diseragamkan di PR #30. |
| A17 | Kecil: penomoran H3 hanya ada di §5 (`### 5.1`, `### 5.2`). Section lain memakai H3 tanpa nomor. Pilih salah satu. |
| A18 | Kecil: §6 memuat kalimat ±51 kata yang mendaftar 9 cakupan test. Lebih mudah dibaca sebagai poin atau tabel per file test. |

### 7.3 `ai` — skor 3,5

**Kekuatan:** isi teknis terbaik di antara keempat repo, dan sekarang juga yang paling jujur soal hasil:
- bagian masalah dan pengguna lengkap dengan asumsi tim
- tabel perbandingan 5 model untuk intent dan sentimen, termasuk baseline dan efek tuning yang dilaporkan apa adanya ("tuning made almost no difference")
- uji 14 pertanyaan di luar cakupan dengan 6 rute salah dan analisis penyebabnya
- tabel sumber dan lisensi yang lengkap

Skor keterbacaan turun dari 4 ke 3 karena panjangnya (541 baris, ±4.300 kata) dan karena hasil model baru muncul di section ke-10.

| # | Masalah |
| - | ------- |
| I1 | **Bahasa Inggris**, sendirian di antara 4 repo (lihat §8.2 untuk usulan jalan tengah). |
| I2 | **Tidak ada section Keterbatasan** (butir 9 WBS 12.1.5, dan kriteria Penyelesaian Proyek 10%). Bahannya sudah ada: data sintetis (baris 307), poster tanpa teks event (baris 129), 6 rute salah pada pertanyaan di luar cakupan (baris 268), dan model sentimen yang lemah pada feedback implisit/slang (baris 399). |
| I3 | K3 (Claude tidak dipakai, belum dijelaskan) dan K4 (`/docs` ditulis mati, padahal hidup). |
| I5 | Tidak ada **blok pembuka**: URL service, tautan 3 repo lain, PIC, badge CI. Section *Deploy* sudah ada, tapi tanpa URL. |
| I7 | Section *Testing* tidak menyebut jumlah test (**295 lolos**, 1 skip) atau badge CI, padahal ini bukti pengujian yang paling mudah ditunjukkan. |
| I8 | **Section *Mock classifiers (temporary)* usang dan bertentangan.** Isinya: tidak ada endpoint yang memakai mock lagi. Tapi *Project layout* (baris 473) masih menulis "the keyword mock still used by the intent step of `/chat`". File `app/services/mock_classifier.py` masih ada, tapi tidak diimpor oleh kode `app/` mana pun. Hapus section dan file-nya, lalu perbaiki baris 473. |
| I9 | *Project layout* tidak menyebut folder `training/` (pipeline training, PR #24) dan `deploy.sh`, padahal keduanya dirujuk di section lain. |
| I10 | Butir 8 (evaluasi draft promosi) belum ada. Lembar penilaian `eval/penilaian-event-uji.md` sudah disiapkan untuk 10 event, tapi skornya kosong. Isi skor dari 2 penilai, ringkas rata-ratanya di README, lalu tautkan lembarnya. |
| I11 | Butir 3 dan 6: confusion matrix intent dan perbandingan SLM vs Gemini belum ada (lihat §6.5). |
| I12 | Kecil: baris 442–444 punya spasi di akhir baris dan spasi sebelum titik (`` `tests/test_slm.py`) . ``). |

### 7.4 `data` — skor 2,5 (main) / 3,5 (PR #8)

**Kekuatan:** disclaimer data sintetis paling menonjol (callout di paling atas), metrik lengkap dengan formula dan nilai aktual, dan PR #8 menambah cerita yang kuat untuk penilai: 7 pertanyaan bisnis, temuan EDA berangka, benchmark 5 model sentimen, dan validasi manual oleh 2 penilai (κ = 1,0) yang dilaporkan beserta keterbatasannya.

| # | Masalah |
| - | ------- |
| D1 | **README di `main` usang.** README menulis EDA, dataset sentimen, dan knowledge base sebagai *"Placeholder Sprint 2"* dan *"Direncanakan — Sprint 2"*, dan §5 *Peta Pekerjaan Lanjutan* mendaftar pekerjaan yang sudah selesai. Pohon folder hanya menyebut 4 dari 8 skrip, dan tidak ada sebutan test, ruff, atau CI. Semua ini diperbaiki oleh **PR #8**. |
| D2 | Kalimat sangat panjang (main hingga ±61 kata, PR #8 hingga ±58 kata) dengan banyak angka, kode, dan tebal dalam satu kalimat. PR #8 sudah lebih ringkas, tapi §6 *Status Operasional* masih layak dipecah menjadi poin. |
| D7 | PR #8 §6 menulis status `javara-events-ai` di commit **`9df17aa`**, padahal `main` `ai` sekarang `6dd7079`. Rujukan commit di README cepat usang. Cukup tulis "sudah di `main` `javara-events-ai`". Spesifikasi Cloud Run yang disebut (1 vCPU, 512 MiB, concurrency 80, timeout 300 detik) **cocok** dengan live (dicek 16 Des). |
| D8 | PR #8 §7: `python -m venv .venv` dijalankan, tapi **venv tidak diaktifkan** sebelum `pip install`, sehingga paket terpasang ke Python global. Tambahkan `source .venv/bin/activate` (dan versi Windows). Sebutkan juga prasyarat Python 3.12 (`.python-version`). |
| D9 | PR #8: komentar CI di pohon folder (baris 98) tidak menyebut cek reproducibility, padahal itu langkah CI paling kuat. Pemisah desimal campur (`91.86%` di tabel §2, `35,9%` di teks §4). |
| D10 | K6: skor CV model sentimen berbeda dengan README `ai`, tanpa penjelasan di README. |
| D11 | PR #8 menghapus contoh kode memuat dataset (`assert`) yang ada di main §4.3. Contoh ini berguna untuk butir "cara memakai dataset" WBS 12.1.4. Pertimbangkan mengembalikannya dalam bentuk ringkas. |
| D12 | README mencantumkan ID peserta Asah (`DS002B6Y1898`, `DS355B6Y0109`) di repo public. Pastikan memang disengaja. Repo lain hanya mencantumkan nama. |

---

## 8. Kerangka Standar & Aturan Bahasa

### 8.1 Kerangka section

Tujuannya **konsistensi urutan**, bukan menyeragamkan isi. Setiap repo mengisi section inti yang sama, lalu menambah section khusus di slot 5. `api` sudah memakai kerangka ini, jadi bisa dijadikan contoh.

```markdown
# javara-events-<x>

[![CI](…/actions/workflows/ci.yml/badge.svg)](…)

<1–2 kalimat: apa repo ini dan perannya di sistem>

> Bagian dari **Javara Events** (Capstone Asah 2026, Tim A26-CS286):
> [web](…) · [api](…) · [ai](…) · [data](…) · Live: <URL> · PIC: <nama>

## 1. Masalah & Solusi            ← wajib untuk ai (MQ-AI-01), 2–4 kalimat untuk repo lain
## 2. Tech Stack
## 3. Menjalankan Secara Lokal    ← prasyarat, instalasi, env (tabel), menjalankan
## 4. Penggunaan                  ← web: halaman · api: endpoint + Swagger · ai: endpoint + /docs · data: katalog dataset
## 5. <Section khusus repo>       ← web: alasan desain · api: Telegram & storage · ai: model, generator, chatbot · data: metrik, EDA, benchmark
## 6. Pengujian                   ← perintah + hasil (jumlah test, badge CI)
## 7. Deploy                      ← ringkas, detail di docs/ jika panjang (data: tidak perlu)
## 8. Struktur Folder
## 9. Sumber Data, Aset & Lisensi
## 10. Keterbatasan               ← termasuk pernyataan data sintetis (WBS 12.2.3)
```

**Pemetaan cepat untuk tiap repo**

- **`web`**: tambah blok pembuka dan §1 (2–3 kalimat). Pindahkan *Endpoint API* ke dalam §4. Tambah §6 (tautkan `QA-CHECKLIST.md`) dan §9 (tautkan `ASET.md` + lisensi library utama).
- **`ai`**: tambah blok pembuka. Pindahkan *Intent and sentiment models* tepat setelah §1, karena ini butir *Main Quest* yang paling dicari penilai. Hapus *Mock classifiers*. Tambah §10.
- **`data`**: pakai susunan PR #8, tambah §2 *Tech Stack* singkat (Python 3.12, pandas, scikit-learn, ruff, pytest), dan pindahkan *Menjalankan Pipeline & Pengujian Lokal* menjadi §3 tersendiri.

### 8.2 Aturan bahasa

1. **Bahasa Indonesia** untuk keempat README. Guidebook, penilai, dan presentasinya berbahasa Indonesia, dan 3 dari 4 README sudah berbahasa Indonesia.
   **Jalan tengah untuk `ai` (H-4):** menerjemahkan 541 baris tidak realistis. Prioritaskan:
   1. tambahkan section **"Ringkasan (Bahasa Indonesia)"** di bawah judul (±150 kata: masalah, model yang dipakai, hasil utama, tautan ke section detail)
   2. tulis section **Keterbatasan** baru dalam bahasa Indonesia

   Section detail teknis (caption, image, chat, model) boleh tetap berbahasa Inggris. Sebutkan hal ini di blok pembuka agar terlihat disengaja.
2. **Heading**: Title Case, pakai `&` (gaya mayoritas: `web`, `api`, `data` main), bernomor `## 1.`, dan **tanpa** nomor WBS.
3. **Istilah tetap**: *data sintetis* (bukan *data synthetic*), *Pengujian* (bukan *Testing*), *Struktur Folder*, *Keterbatasan*, *front-end*/*back-end* huruf kecil di tengah kalimat. Istilah teknis yang lazim (endpoint, deploy, fallback, webhook) boleh dalam bahasa Inggris tanpa dimiringkan. Pilih satu aturan dan pakai di keempat repo.
4. **Angka**: pemisah ribuan titik (`11.042`), desimal koma di teks dan persen (`91,86%`). Nilai rasio dan skor model di dalam `kode` atau tabel teknis boleh memakai titik (`0.9186`).
5. **Kalimat**: maksimal ±30 kata. Jika satu kalimat memuat lebih dari 3 angka atau kode, ubah menjadi poin atau tabel.
6. **Nama**: produk *Javara Events*, bot `@javara_events_a26_bot`, program "Capstone Asah 2026 (Dicoding × GoTo), Tim A26-CS286".

---

## 9. Rekomendasi Prioritas (H-4)

PIC mengikuti WBS 12.1.x. Koordinator: Naufal. Jadwal WBS untuk README berakhir **17 Desember**.

### P0 — hari ini sampai 17 Desember

| # | Aksi | Repo | Perkiraan |
| - | ---- | ---- | --------- |
| 1 | Perbaiki D7–D9 dan K6 di PR #8, review, lalu merge. Ini sekaligus menutup D1 (README `main` yang usang). | data | 30 menit |
| 2 | Update PR #30 ke main, ubah angka test menjadi 124 (A15), tunggu CI hijau, lalu merge. | api | 15 menit |
| 3 | Tambah section **Keterbatasan** (I2), perbaiki kalimat `/docs` + cantumkan URL (K4), hapus section *Mock* dan perbaiki *Project layout* (I8, I9), tambah jumlah test (I7). | ai | 1 jam |
| 4 | Perbaiki W2, W3, W6, W7 (versi kontrak dan Node, label akun dummy, keterbatasan yang usang, nama bot). | web | 30 menit |
| 5 | Sepakati **nama produk** (K7) dan **aturan bahasa §8.2** di grup tim (10 menit), lalu terapkan saat mengerjakan P0 #1–#4. | semua | 10 menit |

### P1 — sebelum 19 Desember

| # | Aksi | Repo |
| - | ---- | ---- |
| 6 | Tambahkan blok pembuka standar (tautan 4 repo, URL live, PIC, badge CI) di `web`, `ai`, dan `data`. | web, ai, data |
| 7 | Tambahkan "Ringkasan (Bahasa Indonesia)" di README `ai` (§8.2). | ai |
| 8 | Isi skor lembar evaluasi draft promosi dan ringkas di README (I10). Jelaskan deviasi Claude (K3) dalam satu paragraf. | ai |
| 9 | Tambah §6 Pengujian dan §9 Lisensi di `web`, tautkan `ASET.md`, dan putuskan status 9 aset pihak ketiga (W5). Logo mitra yang izinnya tidak bisa dikonfirmasi sebaiknya diturunkan sebelum demo. | web |

### P2 — jika masih ada waktu

- `ai`: confusion matrix intent dan perbandingan SLM vs Gemini (I11). Pindahkan section model ke setelah §1.
- `web` dan `data`: hapus nomor WBS dari heading (§3.4).
- `data`: kembalikan contoh kode memuat dataset (D11) dan pecah kalimat di atas 40 kata (D2).

### Tidak perlu

- Menerjemahkan seluruh README `ai`, CONTRIBUTING.md, CHANGELOG, atau situs dokumentasi terpisah. Tidak dinilai, dan tidak sebanding dengan sisa waktu 4 hari.

---

## 10. Kaitan dengan Standar Penilaian

| Kriteria                                   | Bobot | Kaitan dengan README |
| ------------------------------------------ | :---: | -------------------- |
| Dokumentasi & Fungsionalitas Dokumen       | 20%   | "Dokumen serta tautan lengkap, dapat diakses, dan berfungsi". Semua tautan relatif di keempat README valid (dicek 16 Des). Yang masih kurang: URL live dan tautan antar-repo di `web`, `ai`, `data` (P1 #6), dan klaim `/docs` di `ai` yang tidak sesuai kenyataan (K4). |
| Pemenuhan Indikator Teknis                 | 40%   | Banyak butir MQ/SQ-AI **hanya bisa dibuktikan lewat README**: MQ-AI-01 ✅, perbandingan dan tuning model ✅, SQ-AI-08 (uji di luar cakupan) ✅. Yang belum: evaluasi draft promosi (I10), SLM vs Gemini, dan confusion matrix intent (I11). |
| Penyelesaian Proyek                        | 10%   | "Penjelasan perubahan dari Project Plan dan keterbatasan". Butuh section Keterbatasan di `ai` (I2) dan penjelasan deviasi Claude (K3). |
| Peraturan Umum D.2–D.3                     | wajib | Instalasi dan penggunaan ada di keempat repo. Password dummy di README `web` (W3) masih melanggar D.3. |
