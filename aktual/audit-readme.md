# Laporan Kualitas Dokumentasi (README) — Javara Events

> Tanggal audit: **2 Desember 2026**. A3 dan A5 (`api`) diperbarui **3 Desember 2026** dari audit tooling di `origin/main` `7bb03ed`. Semua bagian `ai` diperbarui **5 Desember 2026** dari `origin/main` `8c81580`. Semua bagian `web` diperbarui **14 Desember 2026** dari `origin/main` `38779dc`. Jadwal penulisan README final ada di WBS 12.1.2–12.1.5: **14–17 Desember (M4)**.
> Jadi laporan ini adalah **pemeriksaan tengah jalan**. Bagian yang kosong karena fiturnya belum selesai (misalnya hasil model) wajar. Yang perlu dibereskan sekarang adalah **kerangka, konsistensi, dan hal yang salah atau usang**.
> Laporan pendamping: [audit-repo.md](audit-repo.md) (tooling dan CI).

## Metode

README dinilai pada **`main`** (yang dilihat penilai) dan pada **versi terbaru di branch PR**, karena beberapa README sedang diperbarui di PR yang belum di-merge.

| Repo   | Versi di `main`                        | Versi terbaru                                                                 |
| ------ | -------------------------------------- | ----------------------------------------------------------------------------- |
| `web`  | 129 baris (+ `API.md`, `ARCHITECTURE.md`, `ASET.md`, `QA-CHECKLIST.md`) | sama dengan main (tidak ada PR terbuka)                 |
| `api`  | 25 baris                               | 185 baris, **hanya di laptop** (belum di-commit, tidak ikut di PR #16)         |
| `ai`   | 256 baris (PR #14 dan #15 sudah masuk) | PR #13 menambah bagian Chat & SLM (±50 baris), tapi **konflik dengan main** di README |
| `data` | **1 baris** (judul saja)               | 214 baris di PR #2 (approved, belum di-merge)                                 |

Acuan penilaian:

1. **Guidebook — Peraturan Umum D.2–D.3:** README wajib memuat cara instalasi dan penyiapan, petunjuk penggunaan, dan informasi penting lain. README tidak boleh memuat credential atau password.
2. **WBS 12.1.2–12.1.5:** isi minimum README per repo. Untuk `ai`, ada 9 butir isi minimum.
3. **Tech Stack Checklist:** butir yang mewajibkan isi README (MQ-AI-01/04/06, SQ-AI-01/02/03/08).
4. **Project Plan 04:** lisensi library open-source dan model dicantumkan di README.

Skala skor: **1** (sangat kurang) sampai **5** (sangat baik).

---

## Ringkasan

| Repo   | Kelengkapan | Akurasi & kemutakhiran | Keterbacaan | **Skor main** | **Skor versi terbaru** |
| ------ | :---------: | :--------------------: | :---------: | :-----------: | :--------------------: |
| `web`  | 4           | 3                      | 5           | **4**         | 4                      |
| `api`  | 1           | 4                      | 4           | **1,5**       | 3 (jika versi laptop di-push) |
| `ai`   | 3           | 3                      | 4           | **3,5**       | 3,5 (+ PR #13)         |
| `data` | 0 (main) / 4 (PR) | 4                | 3           | **0,5**       | 4                      |

**Kesimpulan**

- **Konsistensi antar-repo: belum ada.** Keempat README memakai urutan bagian, nama bagian, dan **bahasa** yang berbeda.
  `web` dan `data` berbahasa Indonesia, sedangkan `api` dan `ai` berbahasa Inggris. Belum ada satu pun elemen pembuka yang sama di keempatnya.
- **Kualitas isi bervariasi tajam:**
  - `web` rapi dan enak dibaca.
  - `data` (PR) sangat lengkap, tapi padat dan berat dibaca.
  - `ai` sangat detail secara teknis, tapi belum menjelaskan **masalah yang diselesaikan** (wajib MQ-AI-01).
  - `api` di main praktis belum punya README.
- **Risiko terbesar saat ini bukan isi yang kurang, tapi isi yang tidak sampai ke `main`.**
  README terbaik untuk `data` dan `api` belum ada di `main`. Untuk `ai`, #14 dan #15 sudah masuk, tapi PR #13 sekarang konflik di README dan hasil model intent (PR #18) baru ada di laporan terpisah, belum di README.
- **Hal penting yang hilang di semua repo:**
  - tautan ke aplikasi atau service yang sudah live
  - tautan ke 3 repo lainnya
  - bagian keterbatasan yang menyebut data synthetic (WBS 12.2.3). Bagian ini baru ada di `web` dan `data`.

---

## 1. Konsistensi

### 1.1 Urutan bagian saat ini

| Urutan | `web`                         | `api` (main)  | `ai` (main)                 | `data` (PR #2)                          |
| :----: | ----------------------------- | ------------- | --------------------------- | --------------------------------------- |
| 1      | Deskripsi                     | Development   | Deskripsi                   | Deskripsi + PIC + disclaimer synthetic  |
| 2      | Teknologi                     | Code quality  | Quickstart                  | 1. Peran, sumber & asumsi data          |
| 3      | Instalasi & menjalankan (+ env, deploy) | — | Endpoints                   | 2. Struktur direktori                   |
| 4      | Akun admin (mode dummy)       | —             | Caption generator           | 3. Wrangling & 5 metrik                 |
| 5      | Halaman & fitur               | —             | Image generator             | 4. Katalog dataset + **instalasi** (§4.2) |
| 6      | Struktur kode                 | —             | RAG                         | 5. Pekerjaan lanjutan                   |
| 7      | Endpoint API                  | —             | Mock classifiers            | 6. Tautan dokumen                       |
| 8      | Alasan desain                 | —             | Intent & sentiment models   |                                         |
| 9      | Catatan & keterbatasan        | —             | Testing                     |                                         |
| 10     |                               |               | Project layout              |                                         |
| 11     |                               |               | Sources (lisensi)           |                                         |

Polanya: `web` dan `ai` menaruh instalasi di awal. `data` menaruhnya di bagian 4, setelah ±110 baris. Bagian yang setara pun diberi nama berbeda: "Instalasi & Menjalankan" / "Development" / "Quickstart" / "Instalasi".

### 1.2 Elemen yang hanya ada di sebagian repo

| Elemen                                        | web | api | ai  | data |
| --------------------------------------------- | :-: | :-: | :-: | :--: |
| Deskripsi singkat + konteks capstone          | ✅  | ❌  | ✅  | ✅   |
| Tech stack                                    | ✅  | ❌  | ⚠️ (di tabel lisensi) | ⚠️ |
| Prasyarat (versi runtime)                     | ✅  | ❌  | ❌  | ✅   |
| Instalasi & menjalankan lokal                 | ✅  | ⚠️ | ✅  | ✅   |
| Tabel variabel env                            | ✅  | ❌ (main) | ⚠️ | —    |
| Cara deploy                                   | ✅  | ✅ (laptop) | ❌ | —    |
| **URL live** (web / service)                  | ❌  | ❌  | ❌  | —    |
| Struktur folder                               | ✅  | ❌  | ✅  | ✅   |
| Cara menjalankan test / quality check         | ⚠️ | ✅  | ✅  | ❌   |
| Sumber data / aset + lisensi library          | ⚠️ (`ASET.md`, tidak ditautkan) | ❌  | ✅  | ⚠️   |
| Keterbatasan + pernyataan data synthetic      | ✅  | ❌  | ⚠️ (tersebar) | ✅ |
| Tautan ke 3 repo lain / arsitektur sistem     | ❌  | ❌  | ⚠️ | ⚠️   |
| PIC / kontributor                             | ❌  | ❌  | ❌  | ✅   |

### 1.3 Ketidaksesuaian antar-dokumen

| # | Temuan |
| - | ------ |
| K1 | Judul bagian endpoint di README `web` masih **"Kontrak BE v1.1-draft"**. Kodenya sudah diselaraskan ke v1.2 (PR #19), dan `API.md` di repo yang sama pun sudah menulis "kontrak BE v1.2 (8 Des 2026)". Jadi tinggal satu judul ini yang usang. |
| K2 | Alur data antar-repo belum didokumentasikan di sisi penerima. README `data` menulis knowledge base ada di `data/knowledge-base/`, sedangkan README `ai` membaca dari `data/kb/` dan hanya menyebut "pulled from `javara-events-data`" tanpa perintah. README `api` tidak menyebut bahwa CSV seed (`prisma/seed-data/`, di-gitignore) harus disalin dari `javara-events-data/data/clean/`. |
| K3 | WBS (Konfigurasi Layanan GenAI) menetapkan **Claude sebagai cadangan caption**. README `ai` menulis rantai Gemini → template. Kode hanya punya `anthropic_api_key` yang tidak dipakai. Perubahan dari Project Plan wajib dijelaskan (kriteria Penyelesaian Proyek 10%). |
| K4 | WBS 12.1.5 butir 7 meminta **tautan `/docs` online**, tapi `app/main.py` mematikan `/docs` **dan** `/openapi.json` saat `ENVIRONMENT=production`. Per 5 Des, service live memakai `ENVIRONMENT=staging`, jadi `/docs` di URL Cloud Run **bisa dibuka (HTTP 200)**. Namun README masih menulis "in production both are turned off", dan tautannya akan hilang jika env diubah ke `production`. |

---

## 2. Kelengkapan terhadap Ketentuan

### 2.1 Guidebook D.2–D.3 (semua repo)

| Ketentuan                         | web | api (main) | ai  | data (main / PR) |
| --------------------------------- | :-: | :--------: | :-: | :--------------: |
| Cara instalasi & penyiapan        | ✅  | ⚠️ tanpa langkah database (`docker compose up`, `prisma migrate dev`) | ✅ | ❌ / ✅ |
| Petunjuk penggunaan               | ✅  | ❌         | ✅  | ❌ / ✅ |
| Informasi penting lain            | ✅  | ❌         | ✅  | ❌ / ✅ |
| Tanpa credential / password       | ⚠️ (lihat W3) | ✅ | ✅ | ✅ |

### 2.2 `web` — WBS 12.1.2 (instalasi, penggunaan, alasan desain)

Ketiga butir ✅ terpenuhi. Bagian alasan desain termasuk yang paling kuat di antara keempat repo: palet dengan nama dan makna warna, alasan tipografi, kontras WCAG, dan breakpoint.

### 2.3 `api` — WBS 12.1.3

| Butir                          | main | Versi laptop |
| ------------------------------ | :--: | :----------: |
| Instalasi                      | ⚠️   | ⚠️ (+ deploy & seed produksi ✅) |
| Penggunaan (daftar endpoint)   | ❌   | ❌           |
| Tautan Swagger                 | ❌   | ❌ (PR #15 menambah `/api/v1/docs`, README belum) |
| Alur Telegram (reminder, feedback, chatbot) | ❌ | ❌ (fitur belum ada) |
| Storage (Cloud Storage, signed URL) | ❌ | ❌ (fitur belum ada) |

### 2.4 `data` — WBS 12.1.4

| Butir                                               | PR #2 |
| --------------------------------------------------- | :---: |
| Peran data, sumber, asumsi                          | ✅    |
| Preprocessing (cleaning)                            | ✅    |
| Metrik (5 metrik + formula + nilai aktual)          | ✅    |
| Analisis (EDA, temuan, rekomendasi)                 | ❌ placeholder Sprint 2 |
| Dataset intent                                      | ✅    |
| Dataset feedback sentimen                           | ❌ placeholder Sprint 2 |
| Knowledge base                                      | ❌ placeholder Sprint 2 |
| Cara memakai dataset (lokasi, format, kolom, pemakai, contoh kode) | ✅ sangat baik |

### 2.5 `ai` — 9 butir isi minimum WBS 12.1.5

| # | Butir                                  | main | PR terbuka | Catatan |
| - | -------------------------------------- | :--: | :--------: | ------- |
| 1 | **Masalah yang diselesaikan** (pengguna, kondisi sebelum solusi) | ❌ | ❌ | Wajib **MQ-AI-01**. Saat ini hanya ada 1 kalimat deskripsi teknis. |
| 2 | Data & sumber + preprocessing          | ⚠️   | ⚠️         | Sumber sudah ada. Preprocessing masih *TBD*. PR #18 punya modul `app/nlp/intent_preprocessing.py`, tapi langkahnya belum ditulis di README. |
| 3 | Model intent (balance, ≥2 model, F1-macro, tuning, confusion matrix, threshold) | ⚠️ template | ⚠️ (#18) | PR #18 membawa model `tfidf-logreg-v1` dan laporan `docs/reports/6.4.1-…md` (CV F1-macro 0,749; test sintetis 0,846; threshold 0,30). **Tabel di README belum diisi.** |
| 4 | Model sentimen                         | ⚠️ template | ⚠️ template | Model belum ada. |
| 5 | Generator konten (provider, prompt, routing, Pillow, 4:5 & 9:16) | ✅ | ✅ | Sangat detail. Perlu menjelaskan K3 (Claude). |
| 6 | Chatbot (kanal, routing, RAG, SLM, SLM vs Gemini, 10 pertanyaan di luar konteks) | ⚠️ | ⚠️ (#13) | PR #13 menambah tabel routing per intent, rantai SLM → Gemini → template, dan bagian SLM. Tabel perbandingan SLM vs Gemini dan uji 10 pertanyaan (**SQ-AI-08**) belum ada. |
| 7 | Dokumentasi API (`/docs` online, contoh, kode error, autentikasi) | ⚠️ | ⚠️ | Kode error dan autentikasi ✅. `/docs` online sudah bisa dibuka (lihat K4), tapi tautannya belum dicantumkan. |
| 8 | Hasil evaluasi draft promosi (7.4)     | ❌   | ❌         | Belum dikerjakan. |
| 9 | Keterbatasan                           | ⚠️   | ⚠️         | Tersebar di beberapa catatan. Belum ada bagian khusus. Pernyataan data synthetic baru ada di laporan PR #18, belum di README. |

---

## 3. Kualitas per Repository

### 3.1 `web` — skor 4

**Kekuatan:** ringkas, terstruktur, tabel env dan tabel halaman jelas, mengarah ke `ARCHITECTURE.md`, `API.md`, dan `QA-CHECKLIST.md`, dan alasan desain bisa dipertanggungjawabkan (relevan untuk SQ-FS-12).
Sejak 2 Des: semua script (`typecheck`, `lint`, `format`, `format:check`) sudah tercantum, dan bagian **Deploy** sudah menjelaskan bahwa build CI membaca env dari Secrets repo, bukan `.env`.

| # | Masalah |
| - | ------- |
| W1 | Tidak ada **URL live**, padahal `https://asah-a26-cs286.web.app` sudah aktif (HTTP 200) dan sekarang sudah tersambung ke API. Tautan ke 3 repo lain juga belum ada. |
| W2 | Judul "Kontrak BE v1.1-draft" usang (K1). Prasyarat "Node.js 20" terlalu longgar untuk Vite 8 (≥ 20.19). |
| W3 | Bagian **Akun Admin (Mode Dummy)** mencantumkan password (`javara2026`). Judulnya sudah menyebut mode dummy, tapi guidebook D.3 melarang password di README. Sekarang ini **lebih mendesak**: repo sudah public, dan situs live sudah mode API, sehingga penilai yang mencoba akun ini di situs live akan gagal login. Tulis tegas "hanya berlaku saat `VITE_USE_DUMMY=true`, tidak berlaku di situs live", dan berikan akun admin live lewat form pengumpulan, bukan README. |
| W4 | "Dokumen Alasan Desain (WBS 2.1.3)" dan "Figma tim" disebut tanpa tautan. |
| W5 | **`ASET.md` ada, tapi belum siap dibaca publik.** README belum menautkannya. Kesembilan aset pihak ketiga (8 logo mitra + foto hero) masih berstatus *Belum dicatat* / *Belum dikonfirmasi*, padahal logonya tampil di situs live sebagai "mitra kolaborasi". Berkas ini juga merujuk `SPRINT-2.md`, yang tidak ada di repo (hanya ada di `docs/` lokal yang belum di-track). Lisensi library juga belum dicantumkan (Project Plan 04). |
| W6 | **Bagian keterbatasan sudah usang.** Butir terakhir masih menulis uji end-to-end dengan API "dijadwalkan pada M3–M4", padahal situs live sudah mode API. Perbarui dengan status uji yang sebenarnya. Belum ada juga bagian **Pengujian**: `QA-CHECKLIST.md` hanya disebut sambil lalu di *Struktur Kode*. |

### 3.2 `api` — skor 1,5 (main)

**Kekuatan:** yang sudah ditulis akurat. Versi laptop memiliki bagian **deploy Cloud Run yang sangat baik**: alasan migrasi dipisah sebagai job, prinsip least-privilege service account, rotasi secret, dan rollback. Kualitasnya setara dokumentasi tim profesional.

| # | Masalah |
| - | ------- |
| A1 | README di main hanya berisi setup + script quality. Belum ada deskripsi, tech stack, endpoint, ataupun tabel env. |
| A2 | Langkah instalasi lokal tidak lengkap. Belum ada `docker compose up -d`, `npx prisma migrate dev`, dan `npm run db:seed`, serta asal file CSV seed (K2). Anggota baru tidak akan bisa menjalankan API hanya dari README. |
| A3 | Bagian deploy (±160 baris) **belum di-commit**, dan PR #16 (sudah di-merge) tidak menyertakannya. Padahal `infra-gcp.md` sudah merujuk ke "README bagian *Deployment*", jadi rujukan itu sekarang mengarah ke bagian yang tidak ada. |
| A4 | Proporsi tidak seimbang di versi laptop: ±85% isi README adalah ops/deploy, sementara penggunaan API (yang dicari penilai dan tim FE) belum ada. Pertimbangkan memindahkan detail deploy ke `docs/DEPLOYMENT.md` dan menyisakan ringkasannya di README. |
| A5 | **README di main sudah usang** karena oxlint dan CI sudah masuk (#17): tabel script tidak menyebut `lint`, `check` masih ditulis "format + typecheck", dan masih ada kalimat "ESLint is not set up yet". Versi laptop juga perlu dicek sebelum di-push, terutama kalimat "there is no CI/CD yet". README yang bertentangan dengan isi repo terlihat tidak terawat oleh penilai. |

### 3.3 `ai` — skor 3,5

**Kekuatan:** penjelasan teknis terbaik di antara keempat repo. Rantai fallback, anggaran waktu per langkah, kontrak error, dan alasan desain (mis. "v2 drops the fee... because the contract does not send them") tertulis jelas. README jujur soal status (mock, background-only, *TBD*). Tabel sumber dan lisensi sudah ada di main dan memenuhi Project Plan 04. Bagian *Testing* sudah sesuai dengan CI (ruff check, ruff format, pytest).

| # | Masalah |
| - | ------- |
| I1 | **Bagian "Masalah yang diselesaikan" belum ada** (MQ-AI-01, butir 1). Ini butir *Main Quest*, artinya berbobot di kriteria 40%. |
| I2 | README lebih mirip dokumen desain untuk developer: urutan bagiannya mengikuti endpoint, bukan cerita "masalah → data → model → hasil → keterbatasan" yang dipakai penilai. |
| I3 | K3 (Claude) dan K4 (`/docs` mati di produksi) bertentangan dengan WBS. |
| I4 | **PR #13 konflik di `README.md`** dengan main (#14 dan #15 masuk lebih dulu). Saat menyelesaikan konflik, gabungkan bagian *Chat* dan *SLM service* dari #13 ke struktur main, jangan menimpa salah satunya. |
| I5 | Belum ada bagian deploy dan **URL service**, padahal service sudah live di Cloud Run sejak 24 Nov (lihat `infra-gcp.md`). |
| I6 | Hasil model intent dari PR #18 baru ada di `docs/reports/6.4.1-…md` (Bahasa Indonesia), sedangkan tabel model di README masih *TBD* (Bahasa Inggris). Setelah #18 masuk, ringkas angkanya ke tabel README dan tautkan laporannya. |
| I7 | Badge CI dan jumlah test (188) belum tercantum di bagian *Testing*, padahal ini bukti pengujian yang paling mudah ditunjukkan. |

### 3.4 `data` — skor 0,5 (main) / 4 (PR #2)

**Kekuatan:** README paling lengkap. Disclaimer data synthetic ada di paling atas, tabel before/after cleaning, nilai aktual 5 metrik beserta formula dan *guard clause*, katalog file dengan kolom "Pemakai", contoh kode memuat data lengkap dengan `assert`, dan catatan seeding untuk BE. Bagian ini bisa dijadikan **contoh standar untuk repo lain**.

| # | Masalah |
| - | ------- |
| D1 | Belum ada di `main`. Merge PR #2 menyelesaikan 90% masalah repo ini. |
| D2 | Sulit dibaca: kalimat sangat panjang, terlalu banyak **tebal**/*miring*/`kode` dalam satu kalimat, dan istilah campur aduk (mis. paragraf §1.2 tentang tabel `feedbacks` panjangnya ±80 kata). Tidak perlu ditulis ulang. Cukup pecah kalimat panjang menjadi poin. |
| D3 | Instalasi baru muncul di §4.2. Tidak ada instruksi membuat virtualenv atau versi Python yang di-pin. |
| D4 | Dokumen `docs/data-science/business-questions-and-metrics.md` (sudah di main) tidak ditautkan di §6. |

---

## 4. Usulan Kerangka Standar README

Tujuannya **konsistensi urutan**, bukan menyeragamkan isi. Setiap repo mengisi bagian inti yang sama, lalu menambah bagian khusus di tengah.

```markdown
# javara-events-<x>

<1–2 kalimat: apa repo ini dan perannya di sistem>

> Bagian dari **Javara Events** (Capstone Asah 2026, Tim A26-CS286):
> [web](…) · [api](…) · [ai](…) · [data](…) · Live: <URL> · PIC: <nama>

## 1. Masalah & Solusi            ← wajib untuk ai (MQ-AI-01), 2–4 kalimat untuk repo lain
## 2. Tech Stack
## 3. Menjalankan Secara Lokal    ← prasyarat, install, env (tabel), run
## 4. Penggunaan                  ← web: halaman · api: endpoint + Swagger · ai: endpoint + /docs · data: katalog dataset
## 5. <Bagian khusus repo>        ← web: alasan desain · api: Telegram & storage · ai: model, generator, chatbot · data: wrangling & metrik
## 6. Pengujian                   ← perintah + ringkasan hasil (bukti pengujian)
## 7. Deploy                      ← ringkas, detail di docs/ jika panjang
## 8. Struktur Folder
## 9. Sumber Data, Aset & Lisensi
## 10. Keterbatasan               ← termasuk pernyataan data synthetic (WBS 12.2.3)
```

**Bahasa:** pakai **Bahasa Indonesia** untuk keempat repo. Guidebook, penilai, dan presentasinya berbahasa Indonesia, dan 2 dari 4 README sudah berbahasa Indonesia.
Jika waktu sempit, prioritaskan menerjemahkan bagian 1, 3, 4, dan 10. Istilah teknis (endpoint, fallback, dan sebagainya) tetap boleh dalam bahasa Inggris.

---

## 5. Rekomendasi Prioritas

PIC mengikuti WBS 12.1.x. Koordinator: Naufal.

### P0 — minggu ini (tanpa menunggu fitur selesai)

| # | Aksi | Repo | PIC |
| - | ---- | ---- | --- |
| 1 | Merge PR #2 → README lengkap masuk `main` | data | Krisna |
| 2 | Lewat satu PR baru: commit bagian deploy (A3) dan perbaiki bagian yang usang (A5: tambah `lint`, hapus kalimat ESLint) | api | Bardana |
| 3 | Sepakati **kerangka standar (§4) dan bahasa** dalam rapat tim (15 menit) | semua | Naufal |
| 4 | Putuskan K3 (Claude jadi dipakai atau tidak) dan K4 (`/docs` di produksi). Usulan untuk K4: aktifkan `/docs` di produksi. Endpoint tetap terlindungi API key, dan `/docs` hanya menampilkan skema. Sampai diputuskan, **jangan ubah env live ke `production`**, karena `/docs` yang sekarang terbuka akan hilang. | ai | Naufal, Aminadab |

### P1 — sebelum 10 Desember

| # | Aksi | Repo |
| - | ---- | ---- |
| 5 | Tambahkan blok pembuka (tautan 4 repo + URL live + PIC) di keempat README | semua |
| 6 | Tulis bagian **Masalah & Solusi** (MQ-AI-01). Bahannya sudah ada di `use-case/` dan WBS 12.1.5 butir 1. | ai |
| 7 | Lengkapi instalasi lokal (database, migrate, seed + asal CSV) dan tabel endpoint + tautan Swagger setelah PR #15 masuk | api |
| 8 | Dokumentasikan alur data antar-repo (K2): KB `data → ai`, CSV seed `data → api` | ai, api, data |
| 9 | Perbaiki W1–W4 (URL live, versi kontrak, label akun demo, tautan Figma). **Per 14 Des belum dikerjakan.** Karena repo dan situs sudah public, kerjakan juga W5 (status izin di `ASET.md`). Logo yang izinnya tidak bisa dikonfirmasi sebelum demo sebaiknya diturunkan. | web |
| 10 | Selesaikan konflik README PR #13 (I4). Setelah PR #18 masuk, isi tabel model intent dari laporannya (I6). Tambahkan URL Cloud Run + tautan `/docs` (I5, K4). | ai |

### P2 — 14–17 Desember (sesuai jadwal WBS)

- `ai`: isi tabel model sentimen (butir 4), SLM vs Gemini + 10 pertanyaan di luar konteks (butir 6), evaluasi draft promosi (butir 8), dan bagian keterbatasan (butir 9).
- `data`: isi bagian analisis, dataset sentimen, dan KB. Pecah kalimat panjang (D2).
- `api`: alur Telegram & storage setelah fiturnya jadi.
- Semua: bagian **Pengujian** berisi ringkasan hasil (jumlah test, badge CI) sebagai bukti pengujian.

### Tidak perlu

- Badge berlebihan, CONTRIBUTING.md, CHANGELOG, dan situs dokumentasi terpisah. Tidak dinilai, dan kurang bermanfaat untuk 18 hari tersisa.

---

## 6. Kaitan dengan Standar Penilaian

| Kriteria                                   | Bobot | Kaitan dengan README |
| ------------------------------------------ | :---: | -------------------- |
| Dokumentasi & Fungsionalitas Dokumen       | 20%   | "Dokumen serta tautan lengkap, dapat diakses, dan berfungsi". Butuh URL live, tautan antar-repo, dan `/docs` yang bisa dibuka (K4). |
| Pemenuhan Indikator Teknis                 | 40%   | Banyak butir MQ/SQ-AI **hanya bisa dibuktikan lewat README**: MQ-AI-01/04/06, SQ-AI-01/02/03/08. |
| Penyelesaian Proyek                        | 10%   | "Penjelasan perubahan dari Project Plan dan keterbatasan". Butuh bagian keterbatasan dan penjelasan deviasi seperti K3. |
