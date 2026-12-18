# Laporan Kualitas Dokumentasi (README) — Javara Events

> Terakhir diperbarui: **19 Desember 2026** (W8: `QA-CHECKLIST.md` dihapus). Sebelumnya 18 Desember 2026 (K3: teks poster dengan Pillow). Audit penuh terakhir: 16 Desember 2026, malam (H-4 sebelum tenggat 20 Desember 2026). Audit ulang setelah keempat README disusun ulang ke **kerangka standar** (§8).
> Jadwal README final di WBS 12.1.2–12.1.5 adalah **14–17 Desember (M4)**. Fokus laporan ini: urutan section, penggunaan bahasa, isi yang salah atau usang, dan sisa pekerjaan sebelum README dikunci.
> Laporan pendamping: [audit-repo.md](audit-repo.md) (tooling, CI, dan deploy).

## Metode

**Belum ada PR README yang di-merge.** Penilai melihat `main`, dan di `main` keempat README masih versi lama (mis. README `web` masih memuat password dummy). Karena semua perbaikan sudah ada di PR dengan CI hijau, laporan ini menilai **README di head PR**, yaitu versi yang akan masuk `main` setelah merge.

| Repo   | PR yang dinilai | Head | Status PR (16 Des) | `main` saat ini |
| ------ | --------------- | ---- | ------------------ | --------------- |
| `web`  | **#33** `docs/panduan-pengguna` | `f8d39e2` | CI hijau, belum di-review | `ceab8db` (README 13 Des) |
| `api`  | **#30** `chore/audit-ci-tests-docs` | `df823fc` | **Approved**, CI hijau | `e9232b1` |
| `ai`   | **#28** `docs/readme-limitations` | `fb3597a` | CI hijau, belum di-review | `6dd7079` |
| `data` | **#8** `docs/wbs9-m4-documentation` → **#9** `docs/readme-project-name` (base: branch #8) | `12f33d5` | #8 **approved**, CI #8 dan #9 hijau | `107ac3d` (README 5 Des) |

**Acuan penilaian**

1. **Guidebook — Peraturan Umum D.2–D.3:** README wajib memuat cara instalasi dan penyiapan, petunjuk penggunaan, dan informasi penting lain. README tidak boleh memuat credential atau password.
2. **WBS 12.1.2–12.1.5:** isi minimum README per repo (untuk `ai`: 9 butir).
3. **Tech Stack Checklist:** butir yang mewajibkan isi README (MQ-AI-01/04/06, SQ-AI-01/02/03/08/12, MQ-DS-01–07, MQ-FS-05).
4. **Standar Penilaian:** Dokumentasi (20%) dan Penyelesaian Proyek (10%: perubahan dari Project Plan dan keterbatasan).

**Cara menghitung statistik (§1 dan §3)**

- **Kata**: jumlah token di section, termasuk isi tabel, tanpa isi blok kode. Angkanya sedikit lebih tinggi daripada audit sebelumnya karena tabel ikut dihitung per sel. Bandingkan antar-repo, bukan dengan laporan lama.
- **Bahasa**: diukur dari kata fungsi yang khas tiap bahasa (mis. *yang, dan, untuk* vs *the, and, of*). `—` berarti section terlalu pendek atau hanya berisi tabel kode, jadi tidak bisa diukur. Ini **bukan** hitungan istilah teknis asing seperti *endpoint* atau *deploy*.
- **Kalimat terpanjang**: jumlah kata dalam satu kalimat atau butir di luar tabel. Di atas ±35 kata, kalimat mulai sulit dibaca.

Skala skor: **1** (sangat kurang) sampai **5** (sangat baik).

---

## Ringkasan

| Repo   | Kelengkapan | Akurasi & kemutakhiran | Keterbacaan | **Skor setelah PR** | Skor audit sebelumnya |
| ------ | :---------: | :--------------------: | :---------: | :-----------------: | :-------------------: |
| `web`  | 5           | 4                      | 5           | **4,5**             | 4                     |
| `api`  | 5           | 4                      | 4           | **4,5**             | 4,5                   |
| `ai`   | 4           | 5                      | 4           | **4,5**             | 3,5                   |
| `data` | 5           | 4                      | 4           | **4,5**             | 2,5 (main) / 3,5 (#8) |

**Kesimpulan**

- **Keempat README sekarang memakai kerangka yang sama.** Semuanya mengisi slot 0–10. Nama heading slot tetap (1–4, 6–10) sama persis di keempat repo (§2). Acuannya README `api`.
- **Keempatnya berbahasa Indonesia.** README utama `ai` sudah diterjemahkan. Tiga sub-README `ai` (`rag/`, `slm/`, `training/`) sengaja tetap berbahasa Inggris, dan hal ini disebut di blok pembuka.
- **Nama sudah seragam (K7 selesai).** Judul H1 = nama repo, nama sistem = *Javara Events*, dan situs peserta tetap tampil sebagai *Javara Culture* (dijelaskan di README `web`).
- **Semua tautan valid.** Ada 74 tautan relatif dan semua anchor internal di keempat README, semuanya valid, dan semua URL live merespons (dicek 16 Des malam).
- **Risiko terbesar sekarang bukan isi, tapi merge.** Sebelum kelima PR masuk `main`, penilai tetap melihat README lama, termasuk password dummy di `web` (pelanggaran D.3).
- **Sisa pekerjaan yang butuh input tim, bukan penulisan ulang:**
  - skor lembar evaluasi draft promosi (`ai`, I10)
  - alasan 2 perubahan dari Project Plan (`ai`, K3)
  - status izin aset pihak ketiga (`web`, W5)
  - ID peserta di README `data` (D12)

---

## 1. Susunan Section per Repository

Setiap tabel memuat semua heading level 1–3 **persis seperti tertulis**, beserta posisinya di dokumen.
Kolom **Slot** memetakan section ke kerangka standar di §8.1 (0 = blok pembuka, 1–10 = nomor section standar, ✱ = isi khusus repo di slot 5).

### 1.1 `web` (PR #33) — 222 baris, ±1.900 kata

Ciri umum: bernomor `## 1.`–`## 10.`, Title Case dengan `&`, tanpa nomor WBS di heading, garis `---` antar-section, H3 tanpa nomor. Satu-satunya README yang punya sub-bagian *Panduan Pengguna* (MQ-FS-05).

| #  | Heading (persis)                                | Lvl | Baris   | Kata | Bahasa | Isi                                                                                  | Slot |
| -- | ----------------------------------------------- | :-: | ------- | ---: | ------ | ------------------------------------------------------------------------------------ | :--: |
| —  | `# javara-events-web`                           | H1  | 1–13    | 107  | ID     | Badge CI, fungsi web + cakupan WBS, penjelasan nama tampil *Javara Culture*, blok pembuka (4 repo, live, PIC Farrel) | 0 |
| 1  | `## 1. Masalah & Solusi`                        | H2  | 14–21   | 95   | ID     | Masalah pendaftaran manual → situs peserta + panel admin                             | 1    |
| 2  | `## 2. Tech Stack`                              | H2  | 22–32   | 116  | ID     | 6 butir: core, styling, visualisasi, tipografi, HTTP, kualitas kode                  | 2    |
| 3  | `## 3. Menjalankan Secara Lokal`                | H2  | 33–49   | 16   | —      | Prasyarat Node.js 20.19+/22.12+ (CI: 24 dari `.nvmrc`), perintah npm                 | 3    |
| 3a | `### Konfigurasi (`.env`)`                      | H3  | 50–59   | 85   | ID     | Tabel 3 variabel `VITE_*`, termasuk bot `javara_events_a26_bot`                      | 3    |
| 3b | `### Mode dummy dan mode API`                   | H3  | 60–70   | 68   | ID     | Tabel 2 mode + sumber data                                                           | 3    |
| 4  | `## 4. Penggunaan`                              | H2  | 71–72   | 0    | —      | —                                                                                    | 4    |
| 4a | `### Panduan Pengguna`                          | H3  | 73–77   | 28   | —      | Tautan panduan peserta dan admin                                                     | 4    |
| 4b | `### Masuk ke Panel Admin`                      | H3  | 78–86   | 104  | ID     | Alur login (tanpa password)                                                          | 4    |
| 4c | `### Halaman Peserta (Bilingual `ID \| EN`)`    | H3  | 87–96   | 145  | ID (+EN istilah UI) | Tabel rute peserta                                                      | 4    |
| 4d | `### Panel Admin (Bahasa Indonesia)`            | H3  | 97–107  | 214  | ID     | Tabel rute admin, termasuk pencarian event dan validasi caption                      | 4    |
| 4e | `### Endpoint API (Kontrak BE v1.2)`            | H3  | 108–124 | 106  | —      | Tabel fitur → endpoint                                                               | 4    |
| 5  | `## 5. Alasan Desain & Aksesibilitas`           | H2  | 125–136 | 230  | ID     | Palet, tipografi, bahasa UI, kontras, responsivitas + tautan Figma                   | ✱5   |
| 6  | `## 6. Pengujian & Kualitas Kode`               | H2  | 137–143 | 57   | ID     | CI (format, lint, typecheck, build) + uji manual di tab Test Cases spreadsheet       | 6    |
| 7  | `## 7. Deploy`                                  | H2  | 144–156 | 74   | ID     | Firebase Hosting lewat GitHub Actions, Secrets vs Variables                          | 7    |
| 8  | `## 8. Struktur Folder`                         | H2  | 157–185 | 100  | ID (+EN komentar) | Pohon folder + tabel dokumen pendamping                                   | 8    |
| 9  | `## 9. Sumber Data, Aset & Lisensi`             | H2  | 186–213 | 217  | ID     | Sumber data, aset pihak ketiga (`ASET.md`), tabel lisensi library                    | 9    |
| 10 | `## 10. Keterbatasan`                           | H2  | 214–222 | 160  | ID     | Data sintetis, draft AI wajib ditinjau, tanpa pembayaran, dll.                       | 10   |

### 1.2 `api` (PR #30) — 258 baris, ±2.000 kata

Ciri umum: tidak berubah dari audit sebelumnya. Bernomor `## 1.`–`## 10.`, H3 bernomor hanya di slot 5 (`### 5.1`, `### 5.2`). Pola ini sekarang juga dipakai `ai` dan `data`.

| #  | Heading (persis)                                       | Lvl | Baris   | Kata | Bahasa | Isi                                                                              | Slot |
| -- | ------------------------------------------------------ | :-: | ------- | ---: | ------ | -------------------------------------------------------------------------------- | :--: |
| —  | `# javara-events-api`                                  | H1  | 1–11    | 55   | ID     | Badge CI, 1 kalimat fungsi, blok pembuka (4 repo, live, Swagger, PIC Bardana)    | 0    |
| 1  | `## 1. Masalah & Solusi`                               | H2  | 12–17   | 63   | ID     | 1 paragraf                                                                       | 1    |
| 2  | `## 2. Tech Stack`                                     | H2  | 18–29   | 91   | ID     | 5 butir + tautan `docs/architecture.md`                                          | 2    |
| 3  | `## 3. Menjalankan Secara Lokal`                       | H2  | 30–31   | 0    | —      | —                                                                                | 3    |
| 3a | `### Prasyarat`                                        | H3  | 32–37   | 32   | ID     | Node ≥24, Docker, salinan repo `data`                                            | 3    |
| 3b | `### Instalasi, Database, & Seeding`                   | H3  | 38–64   | 49   | ID     | 6 langkah bernomor + alur seed antar-repo                                        | 3    |
| 3c | `### Variabel Environment`                             | H3  | 65–88   | 221  | ID     | Tabel variabel (wajib/opsional)                                                  | 3    |
| 4  | `## 4. Penggunaan (Endpoint & Swagger)`                | H2  | 89–95   | 35   | ID     | Tautan Swagger lokal + produksi                                                  | 4    |
| 4a | `### Ringkasan Endpoint API`                           | H3  | 96–122  | 405  | ID     | Tabel endpoint per grup + jenis akses                                            | 4    |
| 4b | `### Format Standar Respons`                           | H3  | 123–130 | 68   | ID     | Envelope sukses/error                                                            | 4    |
| 5  | `## 5. Alur Telegram & Penyimpanan Gambar (GCS)`       | H2  | 131–132 | 0    | —      | —                                                                                | ✱5   |
| 5a | `### 5.1 Alur Bot Telegram (`@javara_events_a26_bot`)` | H3  | 133–141 | 229  | ID     | 4 alur: penautan, H-1, H+1, chatbot + eskalasi                                   | ✱5   |
| 5b | `### 5.2 Alur Penyimpanan Gambar GCS & Signed URL`     | H3  | 142–150 | 105  | ID     | Validasi PNG, path objek, signed URL, retry                                      | ✱5   |
| 6  | `## 6. Pengujian & Kualitas Kode`                      | H2  | 151–173 | 291  | ID     | Tabel skrip + **124 test** (118 unit + 6 integrasi DB) + CI                      | 6    |
| 7  | `## 7. Deploy`                                         | H2  | 174–193 | 83   | ID     | Perintah ringkas + tautan `docs/deployment.md`                                   | 7    |
| 8  | `## 8. Struktur Folder`                                | H2  | 194–230 | —    | —      | Pohon folder                                                                     | 8    |
| 9  | `## 9. Sumber Data, Aset & Lisensi`                    | H2  | 231–232 | 0    | —      | —                                                                                | 9    |
| 9a | `### Sumber Data Seed`                                 | H3  | 233–236 | 18   | ID     | Asal CSV dari `data`                                                             | 9    |
| 9b | `### Lisensi Library Open-Source Utama`                | H3  | 237–250 | 96   | ID     | Tabel paket + lisensi                                                            | 9    |
| 10 | `## 10. Keterbatasan`                                  | H2  | 251–258 | 201  | ID     | 5 butir: data sintetis, sentimen seed `null`, rate limiter, Telegram, deploy manual | 10 |

### 1.3 `ai` (PR #28) — 437 baris, ±4.500 kata

Ciri umum: **diterjemahkan ke bahasa Indonesia** dan disusun ulang mengikuti `api`. Teks tidak lagi dibungkus manual per ±78 karakter, sehingga jumlah baris turun dari 583 ke 437, sementara isinya tetap. Section model (Main Quest) dipindah ke awal slot 5. Section *Mock classifiers* dihapus.

| #   | Heading (persis)                              | Lvl | Baris   | Kata  | Bahasa | Isi                                                                                    | Slot |
| --- | --------------------------------------------- | :-: | ------- | ----: | ------ | -------------------------------------------------------------------------------------- | :--: |
| —   | `# javara-events-ai`                          | H1  | 1–13    | 90    | ID     | Badge CI, fungsi service, blok pembuka (4 repo, `/health`, `/docs`, PIC Naufal & Aminadab), catatan bahasa sub-README | 0 |
| 1   | `## 1. Masalah & Solusi`                      | H2  | 14–34   | 301   | ID     | Konteks, pengguna, kondisi sebelum prototype, asumsi tim, tabel 4 model → masalah → hasil | 1  |
| 2   | `## 2. Tech Stack`                            | H2  | 35–44   | 80    | ID     | 5 butir: runtime, ML, GenAI & RAG, cloud, kualitas kode                                | 2    |
| 3   | `## 3. Menjalankan Secara Lokal`              | H2  | 45–46   | 0     | —      | —                                                                                      | 3    |
| 3a  | `### Prasyarat`                               | H3  | 47–51   | 19    | ID     | Python 3.12, `uv`, API key Gemini (wajib)                                              | 3    |
| 3b  | `### Instalasi & Menjalankan`                 | H3  | 52–66   | 34    | ID     | 3 langkah + catatan `/docs` online di staging                                          | 3    |
| 3c  | `### Variabel Environment`                    | H3  | 67–88   | 184   | ID     | Tabel 13 baris (14 variabel) + default (dicek dari `config.py`)                        | 3    |
| 4   | `## 4. Penggunaan (Endpoint & Swagger)`       | H2  | 89–108  | 183   | ID     | Tabel 7 endpoint, daftar intent, kode error, perilaku `503`                            | 4    |
| 5   | `## 5. Model AI, Chat & Generator Konten`     | H2  | 109–110 | 0     | —      | —                                                                                      | ✱5   |
| 5.1 | `### 5.1 Model Intent & Sentimen`             | H3  | 111–195 | 1.082 | ID     | H4: Data, Preprocessing, Perbandingan Model (2 × 5 kandidat), Model Terpilih, Efek Tuning, artefak | ✱5 |
| 5.2 | `### 5.2 Asisten Chat (`/chat`)`              | H3  | 196–269 | 1.064 | ID (+ID kutipan) | Tabel routing, *event guard*, rantai `info_javara`, H4 Pertanyaan di Luar Cakupan (14 pertanyaan, SQ-AI-08) | ✱5 |
| 5.3 | `### 5.3 RAG untuk `info_javara``             | H3  | 270–281 | 70    | ID     | Sumber KB, perintah build index, tautan `rag/README.md`                                | ✱5   |
| 5.4 | `### 5.4 Layanan SLM (`slm/`)`                | H3  | 282–290 | 86    | ID     | Ollama privat di Cloud Run, sumber nama model                                          | ✱5   |
| 5.5 | `### 5.5 Generator Caption`                   | H3  | 291–299 | 115   | ID     | Rantai Gemini → template, pemeriksaan isi, prompt                                      | ✱5   |
| 5.6 | `### 5.6 Generator Gambar`                    | H3  | 300–317 | 240   | ID     | 3 langkah (arketipe, background, komposisi), aturan error, catatan *background only*   | ✱5   |
| 6   | `## 6. Pengujian & Kualitas Kode`             | H2  | 318–334 | 195   | ID     | Tabel 4 perintah, **295 lulus / 1 skip**, CI, pre-commit, lembar evaluasi draft promosi | 6   |
| 7   | `## 7. Deploy`                                | H2  | 335–352 | 114   | ID     | `deploy.sh` + 5 butir syarat                                                           | 7    |
| 8   | `## 8. Struktur Folder`                       | H2  | 353–381 | —     | —      | Pohon folder (kini termasuk `training/`, `eval/`, `deploy.sh`)                         | 8    |
| 9   | `## 9. Sumber Data, Aset & Lisensi`           | H2  | 382–383 | 0     | —      | —                                                                                      | 9    |
| 9a  | `### API & Model`                             | H3  | 384–393 | 78    | ID     | Tabel 5 API/model + lisensi                                                            | 9    |
| 9b  | `### Data & Aset`                             | H3  | 394–401 | 101   | ID     | 5 butir sumber data dan aset                                                           | 9    |
| 9c  | `### Lisensi Library Open-Source Utama`       | H3  | 402–424 | 183   | ID     | Tabel 16 library + lisensi                                                             | 9    |
| 10  | `## 10. Keterbatasan`                         | H2  | 425–437 | 298   | ID     | 10 butir                                                                               | 10   |

### 1.4 `data` (PR #8 + #9) — 279 baris, ±2.400 kata

Ciri umum: susunan "laporan analisis" PR #8 dipertahankan di dalam slot 5 (5.1–5.5). Cara menjalankan pindah dari posisi ke-7 ke §3. Nomor WBS tidak lagi di heading, tetapi masih banyak di isi (22 rujukan, mis. `WBS 5.5.1`).

| #   | Heading (persis)                                        | Lvl | Baris   | Kata | Bahasa | Isi                                                                              | Slot |
| --- | ------------------------------------------------------- | :-: | ------- | ---: | ------ | -------------------------------------------------------------------------------- | :--: |
| —   | `# javara-events-data`                                  | H1  | 1–16    | 185  | ID     | Badge CI, konteks, blok pembuka (4 repo, live, PIC + ID peserta), kontrak acuan, callout data sintetis | 0 |
| 1   | `## 1. Masalah & Solusi`                                | H2  | 17–28   | 172  | ID     | 4 kendala Javara + 4 pilar peran DS                                              | 1    |
| 2   | `## 2. Tech Stack`                                      | H2  | 29–38   | 84   | ID     | 5 butir: Python 3.12, analisis, pemodelan, prototipe dashboard, kualitas kode    | 2    |
| 3   | `## 3. Menjalankan Secara Lokal`                        | H2  | 39–40   | 0    | —      | —                                                                                | 3    |
| 3a  | `### Prasyarat`                                         | H3  | 41–45   | 18   | ID     | Python 3.12, tanpa database/API key                                              | 3    |
| 3b  | `### Instalasi`                                         | H3  | 46–53   | 0    | —      | venv + aktivasi (+ Windows) + `pip install`                                      | 3    |
| 3c  | `### Meregenerasi Data & Artefak`                       | H3  | 54–67   | 28   | ID     | 7 skrip berurutan                                                                | 3    |
| 3d  | `### Membuka Prototipe Dashboard`                       | H3  | 68–73   | 14   | —      | Buka `index.html` lewat `file://`                                                | 3    |
| 4   | `## 4. Penggunaan (Katalog Dataset)`                    | H2  | 74–97   | 172  | ID     | Tabel 4 dataset → lokasi, isi, pemakai, dokumentasi + contoh kode `assert` (D11)  | 4    |
| 5   | `## 5. Analisis Data, Dashboard & Model Sentimen`       | H2  | 98–99   | 0    | —      | —                                                                                | ✱5   |
| 5.1 | `### 5.1 Pertanyaan Bisnis & Definisi Metrik`           | H3  | 100–120 | 198  | ID     | 7 pertanyaan bisnis + tabel 5 metrik                                             | ✱5   |
| 5.2 | `### 5.2 Data Wrangling & Jaminan Kualitas Data`        | H3  | 121–128 | 140  | ID     | Pembangkitan, audit, cleaning                                                    | ✱5   |
| 5.3 | `### 5.3 Hasil EDA & Prototipe Dashboard`               | H3  | 129–136 | 182  | ID     | 4 temuan EDA + prototipe dashboard                                               | ✱5   |
| 5.4 | `### 5.4 Benchmark Model Sentimen`                      | H3  | 137–161 | 452  | ID     | Tabel 5 model, catatan selisih CV dengan `ai` (K6), status integrasi, validasi manual | ✱5 |
| 5.5 | `### 5.5 Rekomendasi`                                   | H3  | 162–171 | 113  | ID     | 3 rekomendasi (MQ-DS-05)                                                         | ✱5   |
| 6   | `## 6. Pengujian & Kualitas Kode`                       | H2  | 172–186 | 160  | ID     | Tabel 3 perintah, **30 test**, CI + cek reproducibility, pre-commit              | 6    |
| 7   | `## 7. Deploy`                                          | H2  | 187–197 | 70   | ID     | Tidak di-deploy; cara `api` dan `ai` memakai data ini                            | 7    |
| 8   | `## 8. Struktur Folder`                                 | H2  | 198–225 | —    | —      | Pohon folder                                                                     | 8    |
| 8a  | `### Dokumen Utama`                                     | H3  | 226–241 | 124  | —      | Tabel 9 topik → dokumen                                                          | 8    |
| 9   | `## 9. Sumber Data, Aset & Lisensi`                     | H2  | 242–243 | 0    | —      | —                                                                                | 9    |
| 9a  | `### Sumber Data`                                       | H3  | 244–249 | 77   | ID     | Data sintetis, KB dari 24 sumber resmi Javara, FAQ simulasi                      | 9    |
| 9b  | `### Lisensi Library Open-Source Utama`                 | H3  | 250–259 | 70   | —      | Tabel 5 baris paket + lisensi (dicek dari metadata paket)                        | 9    |
| 9c  | `### Lisensi Model Pembanding (Benchmark §5.4)`         | H3  | 260–268 | 39   | —      | IndoBERT (MIT), Nuansa (CC-BY-SA-4.0)                                            | 9    |
| 10  | `## 10. Keterbatasan`                                   | H2  | 269–279 | 134  | ID     | 6 butir + tautan dokumen 12.2.3                                                  | 10   |

---

## 2. Perbandingan Urutan Section

Isi sel: **nomor dan nama heading persis** di README tersebut.

| Slot | `web` | `api` | `ai` | `data` |
| ---- | ----- | ----- | ---- | ------ |
| 0. Blok pembuka | ✅ badge, 4 repo, live, PIC | ✅ badge, 4 repo, live, Swagger, PIC | ✅ badge, 4 repo, `/health`, `/docs`, PIC | ✅ badge, 4 repo, live, PIC, callout sintetis |
| 1 | 1. Masalah & Solusi | 1. Masalah & Solusi | 1. Masalah & Solusi | 1. Masalah & Solusi |
| 2 | 2. Tech Stack | 2. Tech Stack | 2. Tech Stack | 2. Tech Stack |
| 3 | 3. Menjalankan Secara Lokal | 3. Menjalankan Secara Lokal | 3. Menjalankan Secara Lokal | 3. Menjalankan Secara Lokal |
| 4 | 4. Penggunaan | 4. Penggunaan (Endpoint & Swagger) | 4. Penggunaan (Endpoint & Swagger) | 4. Penggunaan (Katalog Dataset) |
| 5 (bebas) | 5. Alasan Desain & Aksesibilitas | 5. Alur Telegram & Penyimpanan Gambar (GCS) | 5. Model AI, Chat & Generator Konten | 5. Analisis Data, Dashboard & Model Sentimen |
| 6 | 6. Pengujian & Kualitas Kode | 6. Pengujian & Kualitas Kode | 6. Pengujian & Kualitas Kode | 6. Pengujian & Kualitas Kode |
| 7 | 7. Deploy | 7. Deploy | 7. Deploy | 7. Deploy (tidak berlaku, dijelaskan) |
| 8 | 8. Struktur Folder | 8. Struktur Folder | 8. Struktur Folder | 8. Struktur Folder |
| 9 | 9. Sumber Data, Aset & Lisensi | 9. Sumber Data, Aset & Lisensi | 9. Sumber Data, Aset & Lisensi | 9. Sumber Data, Aset & Lisensi |
| 10 | 10. Keterbatasan | 10. Keterbatasan | 10. Keterbatasan | 10. Keterbatasan |
| **Slot terisi** | **11 dari 11** | **11 dari 11** | **11 dari 11** | **11 dari 11** |

**Pola yang sekarang berlaku**

- **Nama heading slot 1–4 dan 6–10 sama persis.** Tambahan dalam kurung hanya di slot 4, sebagai penanda isi (`(Endpoint & Swagger)`, `(Katalog Dataset)`).
- **Slot 5 berbeda sesuai repo**, sesuai aturan. Sub-section bernomor `### 5.x` dipakai di `api`, `ai`, dan `data`. `web` tidak punya sub-section di slot 5.
- **H3 di luar slot 5 tidak bernomor** di keempat repo.
- **Ringkasan isi slot 5:** `ai` memuat 2 sub-section terpanjang (5.1 dan 5.2, masing-masing ±1.000 kata). Ini wajar karena keduanya membuktikan butir MQ-AI dan SQ-AI. `data` 5.4 (±450 kata) adalah yang terpanjang di repo itu.

---

## 3. Perbandingan Bahasa & Gaya Penulisan

### 3.1 Ringkasan per repo

| Aspek | `web` | `api` | `ai` | `data` |
| ----- | ----- | ----- | ---- | ------ |
| Bahasa isi | Indonesia | Indonesia | **Indonesia** (sub-README tetap Inggris) | Indonesia |
| Bahasa heading | Indonesia (+ *Tech Stack*, *Deploy*) | sama | sama | sama |
| Panjang | 222 baris · ±1.900 kata | 258 baris · ±2.000 kata | 437 baris · ±4.500 kata | 279 baris · ±2.400 kata |
| Kalimat terpanjang | ±42 kata (§5, palet warna) | ±38 kata (§6, cakupan test) | ±46 kata (§5.2, event guard) | ±49 kata (§5.2, cleaning) |
| Penomoran | `## 1.`, H3 tanpa nomor | `## 1.`, `### 5.x` | `## 1.`, `### 5.x`, H4 tanpa nomor | `## 1.`, `### 5.x` |
| Kata sambung di heading | `&` | `&` | `&` | `&` |
| Nomor WBS di heading | tidak | tidak | tidak | tidak |
| Nomor WBS di isi | 1 (cakupan di blok pembuka) | tidak | tidak | **22** |
| Garis `---` antar-section | ya | ya | ya | ya |
| Pemisah desimal di teks | koma | koma | koma (skor di tabel: titik) | koma (rasio di tabel: titik) |
| Istilah "data sintetis" | ✅ | ⚠️ "data synthetic" di §10 (A19) | ✅ | ✅ "data sintetis (*synthetic*)" |

**Catatan per repo**

- **`web`**: tetap paling enak dibaca. Kalimat terpanjang ada di butir palet warna (7 kode warna dalam satu butir). Butir ini wajar sebagai daftar.
- **`api`**: kalimat panjang di §6 yang dulu ±51 kata sudah dipecah jadi butir. Tersisa satu istilah yang tidak konsisten (A19).
- **`ai`**: terjemahan mempertahankan semua angka dan istilah teknis. Paragraf panjang dipecah menjadi butir (event guard, model terpilih, deploy, hasil gambar). Volume tetap yang terbesar (±4.500 kata), tapi section model sekarang muncul di baris 111, bukan 294.
- **`data`**: masih yang paling padat. Kalimat 41–49 kata ada di pembuka, §1, dan §5.2, dan masing-masing memuat banyak angka dan tautan. Rujukan WBS di isi (22 kali) membantu tim DS, tapi tidak dibutuhkan penilai.

### 3.2 Judul, nama, dan blok pembuka

| Aspek | `web` | `api` | `ai` | `data` |
| ----- | ----- | ----- | ---- | ------ |
| Judul H1 | `javara-events-web` | `javara-events-api` | `javara-events-ai` | `javara-events-data` |
| Nama sistem | Javara Events (+ penjelasan nama tampil *Javara Culture*) | Javara Events | Javara Events | Javara Events |
| Penyebutan program | Capstone Asah 2026, Dicoding × GoTo, Tim A26-CS286 | Capstone Asah 2026, Tim A26-CS286 | Capstone Asah 2026, Tim A26-CS286 | Capstone Asah 2026, Tim A26-CS286 (+ nama program lengkap di intro) |
| Tautan ke 4 repo | ✅ | ✅ | ✅ | ✅ |
| URL live | ✅ situs | ✅ API + Swagger | ✅ `/health` + `/docs` | ✅ situs (dashboard perlu login) |
| PIC | ✅ Farrel | ✅ Bardana | ✅ Naufal, Aminadab | ✅ Krisna, Zaky (+ ID peserta, D12) |
| Badge CI | ✅ | ✅ | ✅ | ✅ |
| Bot Telegram | `javara_events_a26_bot` (+ peringatan fallback `JavaraEventBot`) | `@javara_events_a26_bot` | — | — |

---

## 4. Elemen yang Ada di Setiap README

| Elemen                                        | web | api | ai  | data |
| --------------------------------------------- | :-: | :-: | :-: | :--: |
| Deskripsi singkat + konteks capstone          | ✅  | ✅  | ✅  | ✅   |
| Masalah & solusi                              | ✅  | ✅  | ✅  | ✅   |
| Tech stack                                    | ✅  | ✅  | ✅  | ✅   |
| Prasyarat (versi runtime)                     | ✅  | ✅  | ✅  | ✅   |
| Instalasi & menjalankan lokal                 | ✅  | ✅  | ✅  | ✅   |
| Tabel variabel env                            | ✅  | ✅  | ✅  | — (tidak butuh env) |
| Cara deploy                                   | ✅  | ✅  | ✅  | — (dijelaskan tidak berlaku) |
| URL live                                      | ✅  | ✅  | ✅  | ✅   |
| Struktur folder                               | ✅  | ✅  | ✅  | ✅   |
| Cara menjalankan test + hasil berupa angka    | ⚠️ (tanpa test runner; uji manual di spreadsheet, W8) | ✅ (124) | ✅ (315 / 1 skip) | ✅ (30) |
| Sumber data / aset + lisensi library          | ✅ (izin aset belum dikonfirmasi, W5) | ✅ | ✅ | ✅ |
| Keterbatasan + pernyataan data sintetis       | ✅  | ✅  | ✅  | ✅   |
| Perubahan dari Project Plan                   | —   | —   | ❌ (K3) | —  |
| Tautan ke 3 repo lain                         | ✅  | ✅  | ✅  | ✅   |
| PIC / kontributor                             | ✅  | ✅  | ✅  | ✅   |

---

## 5. Ketidaksesuaian Antar-Dokumen

| #  | Temuan | Status |
| -- | ------ | ------ |
| K1 | Judul endpoint di README `web` "Kontrak BE v1.1-draft". | ✅ Selesai (#33: v1.2) |
| K3 | Project Plan dan kontrak API menetapkan **Claude sebagai cadangan caption** dan **teks event ditempel sistem pada poster**. Kode: Gemini → template. **Teks poster sudah sesuai rencana (18 Des):** Pillow menempel logo, tema, judul, tanggal dan jam WIB, lokasi, dan kolaborator (`app/services/image_compose.py`, README `ai` §5.6). Tinggal **alasan perubahan Claude** (kriteria Penyelesaian Proyek 10%). | ⏳ Teks poster selesai. Tinggal alasan Claude dari tim, lalu dipindah ke README `ai` §10 sebagai sub-bagian "Perubahan dari Project Plan". |
| K4 | README `ai` menulis `/docs` mati di produksi, padahal hidup. | ✅ Selesai (#28: URL `/docs` live dicantumkan) |
| K5 | Nama bot Telegram berbeda antar-repo. | ✅ Selesai di README. Variable `VITE_TELEGRAM_BOT` di repo `web` sudah benar (`javara_events_a26_bot`); situs live baru berubah setelah redeploy (audit-repo W6). |
| K6 | Skor CV model sentimen yang sama: 0,714 (`ai`) vs 0,6865 (`data`). | ✅ Selesai (#8: catatan perbedaan fold + tautan dokumen rekonsiliasi) |
| K7 | Nama produk berbeda di keempat README. | ✅ Selesai (judul = nama repo, nama sistem = Javara Events) |
| K8 | README `data` menulis "Kontrak API **v1.2-draft**", sedangkan `api-contract.md` adalah **v1.2** (baseline, dibekukan 26 Nov). | **Baru**, kecil. Ganti jadi "v1.2". |

---

## 6. Kelengkapan terhadap Ketentuan

### 6.1 Guidebook D.2–D.3

| Ketentuan                         | web | api | ai  | data |
| --------------------------------- | :-: | :-: | :-: | :--: |
| Cara instalasi & penyiapan        | ✅  | ✅  | ✅  | ✅   |
| Petunjuk penggunaan               | ✅  | ✅  | ✅  | ✅   |
| Informasi penting lain            | ✅  | ✅  | ✅  | ✅   |
| Tanpa credential / password       | ✅ (setelah #33 di-merge) | ✅ | ✅ | ✅ |

**D.1** (repo GitHub "dengan pengaturan private") tidak terkait isi README, tapi keempat repo masih public. Ini keputusan tim atau fasilitator.

### 6.2 Quest yang dibuktikan lewat README

| Quest | Repo | Status | Lokasi |
| ----- | ---- | :----: | ------ |
| MQ-AI-01 (masalah & pengguna) | ai | ✅ | §1 |
| MQ-AI-04 (sumber data/API/library) | ai | ✅ | §9 |
| MQ-AI-06 (≥2 model + alasan) | ai | ✅ | §5.1 Perbandingan Model, Model Terpilih |
| SQ-AI-01 (keseimbangan kelas) | ai | ✅ | §5.1 Data, Preprocessing |
| SQ-AI-02 (efek tuning) | ai | ✅ | §5.1 Efek Tuning |
| SQ-AI-03 (F1 pada data uji) | ai | ✅ | §5.1 tabel perbandingan |
| SQ-AI-08 (pertanyaan di luar konteks) | ai | ✅ | §5.2 Pertanyaan di Luar Cakupan |
| SQ-AI-12 (Swagger online) | ai, api | ✅ | blok pembuka + §3 / §4 |
| MQ-DS-01–07 | data | ✅ | §1, §4, §5.1–5.5 |
| MQ-DS-05 (temuan **dan rekomendasi**) | data | ✅ | §5.3 + §5.5 (baru) |
| MQ-FS-05 (panduan pengguna) | web | ✅ | §4 Panduan Pengguna |
| SQ-FS-12 (alasan desain) | web | ⚠️ | §5 ada, tapi "Dokumen Alasan Desain Javara" tanpa tautan (W4) |

### 6.3 `ai` — 9 butir isi minimum WBS 12.1.5

| # | Butir                                  | Status | Catatan |
| - | -------------------------------------- | :----: | ------- |
| 1 | Masalah yang diselesaikan              | ✅     | §1 |
| 2 | Data & sumber + preprocessing          | ✅     | §5.1 |
| 3 | Model intent (balance, ≥2 model, F1-macro, tuning, confusion matrix, threshold) | ⚠️ | Semua ada **kecuali confusion matrix** intent (I11). |
| 4 | Model sentimen                         | ✅     | §5.1 |
| 5 | Generator konten                       | ⚠️     | Lengkap, termasuk penempelan teks poster dengan Pillow. Tinggal alasan perubahan Claude (K3). |
| 6 | Chatbot (kanal, routing, RAG, SLM, SLM vs Gemini, pertanyaan di luar konteks) | ⚠️ | Semua ada **kecuali perbandingan SLM vs Gemini** (I11). |
| 7 | Dokumentasi API                        | ✅     | `/docs` live ditautkan (K4 selesai). |
| 8 | Hasil evaluasi draft promosi           | ⚠️     | Lembar penilaian kini ditautkan di §6, tapi **skornya masih kosong** (I10). |
| 9 | Keterbatasan                           | ✅     | §10, 10 butir |

### 6.4 `data` — WBS 12.1.4

Semua butir ✅: peran data, preprocessing, metrik, analisis (EDA, temuan, rekomendasi), dataset intent, dataset sentimen, knowledge base, dan cara memakai dataset (contoh kode dikembalikan, D11).

### 6.5 `web` — WBS 12.1.2 dan `api` — WBS 12.1.3

Semua butir ✅. Catatan `web`: tautan dokumen alasan desain (W4).

---

## 7. Masalah per Repository

Status per butir audit sebelumnya. Butir yang sudah selesai ditulis singkat agar riwayatnya tetap terlihat.

### 7.1 `web` — skor 4,5

| # | Masalah | Status |
| - | ------- | ------ |
| W1 | Tidak ada blok pembuka | ✅ Selesai (#33) |
| W2 | Kontrak v1.1-draft dan prasyarat Node | ✅ Selesai (#33) |
| W3 | Password dummy di README (D.3) | ✅ Selesai di #33. **Masih ada di `main` sampai #33 di-merge.** |
| W4 | "Dokumen Alasan Desain Javara" disebut tanpa tautan (§5). Figma sudah ditautkan. | ⏳ Terbuka. Tautkan dokumennya, atau hapus penyebutannya. |
| W5 | Status izin 9 aset pihak ketiga di `ASET.md` masih *belum dikonfirmasi*. README sudah menautkan `ASET.md` dan menulis statusnya dengan jujur. | ⏳ Terbuka (keputusan tim: konfirmasi izin atau turunkan logo sebelum demo) |
| W6 | Keterbatasan usang; tidak ada section Pengujian | ✅ Selesai (#33) |
| W7 | Nama bot salah | ✅ Selesai (README menulis bot tim + peringatan fallback) |
| W8 | **Baru.** §6 menulis hasil 54 kasus QA manual "belum dicatat di berkas itu". Ini satu-satunya repo tanpa bukti pengujian berupa angka. | ✅ Ditutup 19 Des: tim memutuskan tidak mengerjakan `QA-CHECKLIST.md` karena redundan dengan tab Test Cases di spreadsheet catatan pengujian. File dihapus dan §6 merujuk spreadsheet di branch `docs/hapus-qa-checklist` repo `web` (belum di-commit) |

### 7.2 `api` — skor 4,5

| # | Masalah | Status |
| - | ------- | ------ |
| A15 | Jumlah test usang (90) | ✅ Selesai di README (124 = 118 unit + 6 integrasi). **Deskripsi PR #30 masih menulis 90**: perbarui sebelum merge. |
| A16 | Format URL Cloud Run berbeda | ✅ Selesai |
| A17 | Penomoran H3 hanya di §5 | ✅ Bukan masalah lagi: pola ini sekarang dipakai `api`, `ai`, dan `data` (§2) |
| A18 | Kalimat ±51 kata di §6 | ✅ Dipecah jadi butir (tersisa butir cakupan ±38 kata, wajar sebagai daftar) |
| A19 | **Baru**, kecil. §10 butir pertama: label "Data Sintetis" tapi isinya "**data synthetic**". | ⏳ Ganti jadi "data sintetis" (aturan §8.2) |

### 7.3 `ai` — skor 4,5

**Kekuatan:** isi teknis terbaik, dan sekarang juga mudah diikuti: urutannya sama dengan repo lain, hasil model ada di awal slot 5, dan keterbatasan ditulis lengkap dan jujur (6 rute salah, kelas terlemah, kuota Gemini, logo poster masih wordmark).

| # | Masalah | Status |
| - | ------- | ------ |
| I1 | Bahasa Inggris | ✅ Selesai (README utama berbahasa Indonesia; sub-README sengaja Inggris) |
| I2 | Tidak ada Keterbatasan | ✅ Selesai (§10) |
| I3 | K3 dan K4 | K4 ✅. K3 ⏳ (alasan dari tim) |
| I5 | Tidak ada blok pembuka | ✅ Selesai |
| I7 | Jumlah test tidak disebut | ✅ Selesai (295 lulus / 1 skip, beserta alasan skip) |
| I8 | Section *Mock* usang | ✅ Dihapus dari README. Berkas `app/services/mock_classifier.py` masih ada tapi tidak dipakai (boleh dihapus di PR terpisah). |
| I9 | `training/` tidak ada di struktur folder | ✅ Selesai |
| I10 | Skor evaluasi draft promosi kosong | ⏳ Lembar sudah ditautkan di §6. Skor dari 2 penilai belum diisi. |
| I11 | Confusion matrix intent dan perbandingan SLM vs Gemini belum ada | ⏳ Terbuka (P2) |
| I12 | Spasi di akhir baris | ✅ Selesai |

### 7.4 `data` — skor 4,5

**Kekuatan:** disclaimer data sintetis paling menonjol, metrik lengkap dengan formula dan nilai aktual, benchmark 5 model, validasi manual 2 penilai, dan sekarang rekomendasi tertulis langsung di README (MQ-DS-05).

| # | Masalah | Status |
| - | ------- | ------ |
| D1 | README `main` usang | ✅ Selesai setelah #8 dan #9 di-merge |
| D2 | Kalimat sangat panjang | ⚠️ Sebagian. Status validasi manual sudah jadi butir. Tersisa kalimat 41–49 kata di pembuka, §1, dan §5.2. |
| D7 | Rujukan commit `9df17aa` | ✅ Selesai |
| D8 | venv tidak diaktifkan | ✅ Selesai |
| D9 | CI reproducibility dan desimal campur | ✅ Selesai |
| D10 | K6 | ✅ Selesai |
| D11 | Contoh kode dataset dihapus | ✅ Dikembalikan (§4) |
| D12 | ID peserta Asah di repo public | ⏳ Keputusan Krisna dan Zaky |
| D13 | **Baru**, kecil. K8: "Kontrak API v1.2-draft" | ⏳ Ganti jadi "v1.2" |

---

## 8. Kerangka Standar & Aturan Bahasa

### 8.1 Kerangka section (disepakati 16 Des, acuan: README `api`)

Keempat README sudah memakai kerangka ini (§2). Aturannya:

- **Slot 1–4 dan 6–10:** nama heading **sama persis** di keempat repo. Tambahan dalam kurung boleh, sebagai penanda isi (mis. `4. Penggunaan (Endpoint & Swagger)`).
- **Slot tanpa isi** (mis. Deploy di `data`): tetap ditulis, dengan 1–2 kalimat yang menjelaskan alasannya, agar nomor section sama di keempat repo.
- **Slot 5:** nama bebas sesuai repo. Sub-section memakai `### 5.1`, `### 5.2`, dst.
- **H3 di luar slot 5:** tanpa nomor.

```markdown
# javara-events-<x>

[![CI](…/actions/workflows/ci.yml/badge.svg)](…)

<1–2 kalimat: apa repo ini dan perannya di sistem>

> Bagian dari **Javara Events** (Capstone Asah 2026, Tim **A26-CS286**):
> [web](…) · [api](…) · [ai](…) · [data](…) · Live: <URL> · PIC: <nama (peran)>

## 1. Masalah & Solusi
## 2. Tech Stack
## 3. Menjalankan Secara Lokal
## 4. Penggunaan
## 5. <Section khusus repo>        ← ### 5.1, ### 5.2, ...
## 6. Pengujian & Kualitas Kode     ← perintah + hasil berupa angka
## 7. Deploy
## 8. Struktur Folder
## 9. Sumber Data, Aset & Lisensi
## 10. Keterbatasan                ← termasuk pernyataan data sintetis
```

### 8.2 Aturan bahasa

1. **Bahasa Indonesia** untuk README utama keempat repo. Sub-README dan dokumen teknis per modul boleh berbahasa Inggris, asalkan disebut di blok pembuka (seperti `ai`).
2. **Heading**: Title Case, pakai `&`, bernomor `## 1.`, dan **tanpa** nomor WBS.
3. **Istilah tetap**: *data sintetis* (bukan *data synthetic*), *Pengujian & Kualitas Kode*, *Struktur Folder*, *Keterbatasan*. Istilah teknis yang lazim (endpoint, deploy, fallback, webhook) boleh dalam bahasa Inggris tanpa dimiringkan.
4. **Angka**: pemisah ribuan titik (`11.042`), desimal koma di teks dan persen (`91,86%`). Skor model dan rasio di tabel teknis atau `kode` boleh memakai titik (`0.749`).
5. **Kalimat**: maksimal ±30 kata. Jika satu kalimat memuat lebih dari 3 angka atau kode, ubah menjadi poin atau tabel.
6. **Nama**: judul H1 = nama repo; sistem *Javara Events*; situs peserta tampil sebagai *Javara Culture*; bot `@javara_events_a26_bot`; program "Capstone Asah 2026, Tim A26-CS286".

---

## 9. Rekomendasi Prioritas (H-4)

PIC mengikuti WBS 12.1.x. Koordinator: Naufal. Jadwal WBS untuk README berakhir **17 Desember**.

### P0 — 17 Desember

| # | Aksi | Repo | Perkiraan |
| - | ---- | ---- | --------- |
| 1 | Perbarui deskripsi PR #30 (90 → 124 = 118 unit + 6 integrasi, 6 di-skip di CI), lalu merge. Sekalian ganti "data synthetic" (A19). | api | 10 menit |
| 2 | Review dan merge #33. Ini menutup password dummy di `main` (D.3) dan memicu deploy `web` (nama bot ikut benar di live). | web | 15 menit |
| 3 | Review dan merge #28. | ai | 10 menit |
| 4 | Merge #8 dengan **"Create a merge commit"** (jangan squash), lalu #9 (base otomatis pindah ke `main` bila branch #8 dihapus; jika tidak, `gh pr edit 9 --base main`). Sekalian ganti "v1.2-draft" (D13). | data | 10 menit |
| 5 | Isi skor lembar evaluasi draft promosi oleh 2 penilai, lalu tulis rata-ratanya di README `ai` §6 (I10). | ai | 1–2 jam |
| 6 | Kumpulkan alasan 2 perubahan dari Project Plan (K3), lalu tulis sub-bagian "Perubahan dari Project Plan" di README `ai` §10. | ai | 20 menit |

### P1 — sebelum 19 Desember

| # | Aksi | Repo |
| - | ---- | ---- |
| 7 | ~~Isi hasil 54 kasus `QA-CHECKLIST.md`~~ Dibatalkan: file dihapus, uji manual di spreadsheet (W8). | web |
| 8 | Tautkan "Dokumen Alasan Desain Javara" atau hapus penyebutannya (W4). Putuskan status 9 aset pihak ketiga (W5). | web |
| 9 | Putuskan ID peserta Asah di README `data` (D12) dan status repo public vs private (D.1). | data, semua |

### P2 — jika masih ada waktu

- `ai`: confusion matrix intent dan perbandingan SLM vs Gemini (I11). Hapus `app/services/mock_classifier.py`.
- `data`: pecah 3 kalimat di atas 40 kata (D2), kurangi rujukan WBS di isi.

### Tidak perlu

- Menerjemahkan sub-README `ai` (`rag/`, `slm/`, `training/`), CONTRIBUTING.md, CHANGELOG, atau situs dokumentasi terpisah. Tidak dinilai, dan tidak sebanding dengan sisa waktu.

---

## 10. Kaitan dengan Standar Penilaian

| Kriteria                                   | Bobot | Kaitan dengan README |
| ------------------------------------------ | :---: | -------------------- |
| Dokumentasi & Fungsionalitas Dokumen       | 20%   | "Dokumen serta tautan lengkap, dapat diakses, dan berfungsi". Di head PR, ada 74 tautan relatif dan semua anchor internal di keempat README, semuanya valid, dan semua URL live merespons (dicek 16 Des malam). Kerangka dan bahasa sudah seragam. Yang kurang: hasil QA `web` (W8) dan skor evaluasi `ai` (I10). |
| Pemenuhan Indikator Teknis                 | 40%   | Butir MQ/SQ yang dibuktikan lewat README sudah tertulis semua (§6.2). Yang belum: skor evaluasi draft promosi (I10), confusion matrix intent dan SLM vs Gemini (I11). |
| Penyelesaian Proyek                        | 10%   | "Penjelasan perubahan dari Project Plan dan keterbatasan". Keterbatasan ✅ di keempat repo. Perubahan dari Project Plan ⏳ menunggu alasan dari tim (K3). |
| Peraturan Umum D.2–D.3                     | wajib | Terpenuhi di keempat repo **setelah PR di-merge**. Sebelum #33 masuk, password dummy di `main` `web` masih melanggar D.3. |
