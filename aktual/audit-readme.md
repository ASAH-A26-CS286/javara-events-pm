# Laporan Kualitas Dokumentasi (README) — Javara Events

> Terakhir diperbarui: **20 Desember 2026** (A21 selesai: eskalasi grup admin aktif di produksi; I14 selesai: angka test `ai` diperbarui). Audit penuh terakhir: 19 Desember 2026 di `main`; sebelumnya 16 Desember 2026 malam (menilai head PR).
> Fokus laporan ini: urutan section, penggunaan bahasa, isi yang salah atau usang, dan sisa pekerjaan sebelum README dikunci.
> Laporan pendamping: [audit-repo.md](audit-repo.md) (tooling, CI, dan deploy).

## Metode

**Semua PR README sudah di-merge.** Laporan ini sekarang menilai **README di `main`**, yaitu versi yang dilihat penilai, dan mencocokkannya dengan kondisi live per 19 Des.

| Repo   | Commit `main` | README terakhir diubah | PR README yang masuk sejak 16 Des |
| ------ | ------------- | ---------------------- | --------------------------------- |
| `web`  | `8f3b0f0`     | 19 Des (`07e801b`, PR #42) | #33, #41, #42 |
| `api`  | `55c7e37`     | 18 Des (PR #35 dan #36)    | #30, #33, #34, #35, #36 |
| `ai`   | `1e45dbb`     | 18 Des (`baf0000`, PR #31) | #28, #30, #31 |
| `data` | `e053260`     | 17 Des (`edeb9c5`, PR #10) | #8, #9, #10 |

**Acuan penilaian**

1. **Guidebook — Peraturan Umum D.2–D.3:** README wajib memuat cara instalasi dan penyiapan, petunjuk penggunaan, dan informasi penting lain. README tidak boleh memuat credential atau password.
2. **WBS 12.1.2–12.1.5:** isi minimum README per repo (untuk `ai`: 9 butir).
3. **Tech Stack Checklist:** butir yang mewajibkan isi README (MQ-AI-01/04/06, SQ-AI-01/02/03/08/12, MQ-DS-01–07, MQ-FS-05).
4. **Standar Penilaian:** Dokumentasi (20%) dan Penyelesaian Proyek (10%: perubahan dari Project Plan dan keterbatasan).

**Cara menghitung statistik (§1 dan §3)**

- **Baris dan kata** dihitung ulang dengan skrip pada 19 Des. Section dibatasi heading H1–H3 (H4 ikut ke H3 di atasnya). Kata = token yang memuat huruf atau angka, termasuk isi tabel, tanpa blok kode dan tanpa baris pemisah tabel. Angkanya ±10–15% lebih rendah daripada audit 16 Des karena simbol tabel tidak lagi ikut terhitung. Bandingkan antar-repo, bukan dengan laporan lama.
- **Bahasa**: keempat README utama berbahasa Indonesia di semua section, jadi kolom bahasa tidak ditampilkan lagi.
- **Kalimat terpanjang**: jumlah kata dalam satu kalimat atau butir di luar tabel. Di atas ±35 kata, kalimat mulai sulit dibaca.

Skala skor: **1** (sangat kurang) sampai **5** (sangat baik).

---

## Ringkasan

| Repo   | Kelengkapan | Akurasi & kemutakhiran | Keterbacaan | **Skor (`main`, 19 Des)** | Skor 16 Des (head PR) |
| ------ | :---------: | :--------------------: | :---------: | :-----------------------: | :-------------------: |
| `web`  | 5           | 4                      | 5           | **4,5**                   | 4,5                   |
| `api`  | 5           | 4                      | 4           | **4,5**                   | 4,5                   |
| `ai`   | 4           | 4                      | 4           | **4**                     | 4,5                   |
| `data` | 5           | 4                      | 4           | **4,5**                   | 4,5                   |

**Kesimpulan**

- **Risiko merge sudah hilang.** Keempat README versi baru sudah di `main`. Password dummy di README `web` sudah tidak ada (D.3 terpenuhi), dan semua rujukan WBS serta kode quest sudah dihapus dari keempat README.
- **Kerangka tetap seragam.** Keempatnya mengisi 11 dari 11 slot dengan nama heading yang sama persis (§2).
- **Semua tautan valid.** 116 tautan relatif (termasuk anchor) dan 65 URL eksternal di keempat README merespons dengan benar (dicek 19 Des).
- **Masalah baru: README tertinggal dari kondisi live.** Beberapa hal berubah setelah 16 Des, tapi README belum mengikuti:
  - Telegram sudah aktif dan terbukti, tapi `web` §10 dan `api` §10 masih menulisnya sebagai tahap yang belum selesai (W9, A20).
  - `ai` masih menggambarkan SLM sebagai langkah pertama chat, padahal SLM dinonaktifkan di live sejak 16 Des (I13). **Ini yang paling penting**, karena penilai bisa menanyakannya saat sidang.
  - `data` §10 masih menulis kontainer AI 512 MiB, padahal sudah 1 GiB (D14).
- **Sisa pekerjaan yang butuh input tim:**
  - skor evaluasi draft promosi (`ai`, I10; isinya sudah ada di PR #32/#33)
  - alasan perubahan dari Project Plan (`ai`, K3)
  - status izin aset pihak ketiga (`web`, W5)
  - ID peserta di README `data` (D12)

---

## 1. Susunan Section per Repository

Setiap tabel memuat semua heading level 1–3 **persis seperti tertulis**, beserta posisinya di dokumen.
Kolom **Slot** memetakan section ke kerangka standar di §8.1 (0 = blok pembuka, 1–10 = nomor section standar, ✱ = isi khusus repo di slot 5).

### 1.1 `web` — 216 baris, ±1.630 kata

Ciri umum: bernomor `## 1.`–`## 10.`, Title Case dengan `&`, garis `---` antar-section, H3 tanpa nomor. Sub-bagian *Panduan Pengguna* sudah dihapus (panduan dipindah ke dokumen terpisah, W10).

| #  | Heading (persis)                                | Lvl | Baris   | Kata | Isi                                                                                  | Slot |
| -- | ----------------------------------------------- | :-: | ------- | ---: | ------------------------------------------------------------------------------------ | :--: |
| —  | `# javara-events-web`                           | H1  | 1–12    | 89   | Badge CI, fungsi web + cakupan repo, penjelasan nama tampil *Javara Culture*, blok pembuka (4 repo, live, PIC Farrel) | 0 |
| 1  | `## 1. Masalah & Solusi`                        | H2  | 14–20   | 95   | Masalah pendaftaran manual → situs peserta + panel admin                             | 1    |
| 2  | `## 2. Tech Stack`                              | H2  | 22–31   | 104  | 6 butir: core, styling, visualisasi, tipografi, HTTP & kualitas kode, hosting        | 2    |
| 3  | `## 3. Menjalankan Secara Lokal`                | H2  | 33–48   | 16   | Prasyarat Node.js 20.19+/22.12+ (CI: 24 dari `.nvmrc`), perintah npm                 | 3    |
| 3a | `### Konfigurasi (`.env`)`                      | H3  | 50–58   | 69   | Tabel 3 variabel `VITE_*`, peringatan fallback `JavaraEventBot`                      | 3    |
| 3b | `### Mode dummy dan mode API`                   | H3  | 60–69   | 48   | Tabel 2 mode + sumber data                                                           | 3    |
| 4  | `## 4. Penggunaan`                              | H2  | 71      | 0    | —                                                                                    | 4    |
| 4a | `### Masuk ke Panel Admin`                      | H3  | 73–80   | 102  | Alur login (tanpa password), akun penilai lewat form pengumpulan                     | 4    |
| 4b | `### Halaman Peserta (Bilingual `ID \| EN`)`    | H3  | 82–90   | 116  | Tabel 5 rute peserta                                                                 | 4    |
| 4c | `### Panel Admin (Bahasa Indonesia)`            | H3  | 92–102  | 209  | Tabel 7 rute admin, termasuk **feedback per event** (baru, PR #41) dan `/admin/bantuan` | 4 |
| 4d | `### Endpoint API (Kontrak BE v1.2)`            | H3  | 104–120 | 79   | Tabel fitur → endpoint (termasuk `GET /events/:id/feedbacks`)                         | 4    |
| 5  | `## 5. Alasan Desain & Aksesibilitas`           | H2  | 122–132 | 220  | Palet, tipografi, bahasa UI, kontras, responsivitas + tautan Figma                   | ✱5   |
| 6  | `## 6. Pengujian & Kualitas Kode`               | H2  | 134–139 | 42   | CI (format, lint, typecheck, build) + uji manual di tab Test Cases spreadsheet       | 6    |
| 7  | `## 7. Deploy`                                  | H2  | 141–152 | 70   | Firebase Hosting lewat GitHub Actions, Secrets vs Variables                          | 7    |
| 8  | `## 8. Struktur Folder`                         | H2  | 154–179 | 73   | Pohon folder + tabel 3 dokumen pendamping                                            | 8    |
| 9  | `## 9. Sumber Data, Aset & Lisensi`             | H2  | 181–207 | 149  | Sumber data, aset pihak ketiga (`ASET.md`), tabel 15 library + lisensi               | 9    |
| 10 | `## 10. Keterbatasan`                           | H2  | 209–216 | 153  | 6 butir: data sintetis, draft AI wajib ditinjau, tanpa pembayaran, paginasi klien, Telegram, pembaca layar | 10 |

### 1.2 `api` — 258 baris, ±1.720 kata

Ciri umum: bernomor `## 1.`–`## 10.`, H3 bernomor hanya di slot 5 (`### 5.1`, `### 5.2`). Pola ini juga dipakai `ai` dan `data`.

| #  | Heading (persis)                                       | Lvl | Baris   | Kata | Isi                                                                              | Slot |
| -- | ------------------------------------------------------ | :-: | ------- | ---: | -------------------------------------------------------------------------------- | :--: |
| —  | `# javara-events-api`                                  | H1  | 1–10    | 46   | Badge CI, 1 kalimat fungsi, blok pembuka (4 repo, live, Swagger, PIC Bardana)    | 0    |
| 1  | `## 1. Masalah & Solusi`                               | H2  | 12–16   | 63   | 1 paragraf                                                                       | 1    |
| 2  | `## 2. Tech Stack`                                     | H2  | 18–28   | 75   | 5 butir + tautan `docs/architecture.md`                                          | 2    |
| 3  | `## 3. Menjalankan Secara Lokal`                       | H2  | 30      | 0    | —                                                                                | 3    |
| 3a | `### Prasyarat`                                        | H3  | 32–36   | 28   | Node ≥24, Docker, salinan repo `data`                                            | 3    |
| 3b | `### Instalasi, Database, & Seeding`                   | H3  | 38–63   | 48   | 6 langkah bernomor + alur seed antar-repo                                        | 3    |
| 3c | `### Variabel Environment`                             | H3  | 65–87   | 149  | Tabel variabel (wajib/opsional)                                                  | 3    |
| 4  | `## 4. Penggunaan (Endpoint & Swagger)`                | H2  | 89–94   | 31   | Tautan Swagger lokal + produksi                                                  | 4    |
| 4a | `### Ringkasan Endpoint API`                           | H3  | 96–121  | 259  | Tabel endpoint per grup + jenis akses                                            | 4    |
| 4b | `### Format Standar Respons`                           | H3  | 123–129 | 52   | Envelope sukses/error                                                            | 4    |
| 5  | `## 5. Alur Telegram & Penyimpanan Gambar (GCS)`       | H2  | 131     | 0    | —                                                                                | ✱5   |
| 5a | `### 5.1 Alur Bot Telegram (`@javara_events_a26_bot`)` | H3  | 133–140 | 217  | 4 alur: penautan, H-1, H+1, chatbot + eskalasi                                   | ✱5   |
| 5b | `### 5.2 Alur Penyimpanan Gambar GCS & Signed URL`     | H3  | 142–149 | 100  | Validasi PNG, path objek, signed URL, retry                                      | ✱5   |
| 6  | `## 6. Pengujian & Kualitas Kode`                      | H2  | 151–172 | 240  | Tabel skrip + **135 test** (129 unit + 6 integrasi DB) + CI yang menjalankan test | 6   |
| 7  | `## 7. Deploy`                                         | H2  | 174–193 | 142  | **`deploy.sh`** (baru, PR #35) + tautan `docs/deployment.md`                     | 7    |
| 8  | `## 8. Struktur Folder`                                | H2  | 195–230 | —    | Pohon folder                                                                     | 8    |
| 9  | `## 9. Sumber Data, Aset & Lisensi`                    | H2  | 232     | 0    | —                                                                                | 9    |
| 9a | `### Sumber Data Seed`                                 | H3  | 234–236 | 18   | Asal CSV dari `data`                                                             | 9    |
| 9b | `### Lisensi Library Open-Source Utama`                | H3  | 238–250 | 57   | Tabel paket + lisensi                                                            | 9    |
| 10 | `## 10. Keterbatasan`                                  | H2  | 252–258 | 195  | 5 butir: data sintetis, sentimen seed `null`, rate limiter, Telegram, deploy manual | 10 |

### 1.3 `ai` — 445 baris, ±4.060 kata

Ciri umum: tidak berubah dari 16 Des, kecuali §5.6 yang bertambah (teks poster dengan Pillow, PR #31) dan tautan confusion matrix di §5.1 (PR #30).

| #   | Heading (persis)                              | Lvl | Baris   | Kata  | Isi                                                                                    | Slot |
| --- | --------------------------------------------- | :-: | ------- | ----: | -------------------------------------------------------------------------------------- | :--: |
| —   | `# javara-events-ai`                          | H1  | 1–12    | 81    | Badge CI, fungsi service, blok pembuka (4 repo, `/health`, `/docs`, PIC Naufal & Aminadab), catatan bahasa sub-README | 0 |
| 1   | `## 1. Masalah & Solusi`                      | H2  | 14–33   | 275   | Konteks, pengguna, kondisi sebelum prototype, asumsi tim, tabel 4 model → masalah → hasil | 1  |
| 2   | `## 2. Tech Stack`                            | H2  | 35–43   | 67    | 5 butir: runtime, ML, GenAI & RAG, cloud, kualitas kode                                | 2    |
| 3   | `## 3. Menjalankan Secara Lokal`              | H2  | 45      | 0     | —                                                                                      | 3    |
| 3a  | `### Prasyarat`                               | H3  | 47–50   | 17    | Python 3.12, `uv`, API key Gemini (wajib)                                              | 3    |
| 3b  | `### Instalasi & Menjalankan`                 | H3  | 52–65   | 34    | 3 langkah + catatan `/docs` online di staging                                          | 3    |
| 3c  | `### Variabel Environment`                    | H3  | 67–87   | 123   | Tabel variabel + default                                                               | 3    |
| 4   | `## 4. Penggunaan (Endpoint & Swagger)`       | H2  | 89–107  | 145   | Tabel 7 endpoint, daftar intent, kode error, perilaku `503`                            | 4    |
| 5   | `## 5. Model AI, Chat & Generator Konten`     | H2  | 109     | 0     | —                                                                                      | ✱5   |
| 5.1 | `### 5.1 Model Intent & Sentimen`             | H3  | 111–194 | 881   | H4: Data, Preprocessing, Perbandingan Model, Model Terpilih, Efek Tuning; tautan confusion matrix | ✱5 |
| 5.2 | `### 5.2 Asisten Chat (`/chat`)`              | H3  | 196–268 | 867   | Tabel routing, *event guard*, rantai `info_javara` (SLM → Gemini → template), H4 Pertanyaan di Luar Cakupan | ✱5 |
| 5.3 | `### 5.3 RAG untuk `info_javara``             | H3  | 270–280 | 69    | Sumber KB, perintah build index, tautan `rag/README.md`                                | ✱5   |
| 5.4 | `### 5.4 Layanan SLM (`slm/`)`                | H3  | 282–289 | 83    | Ollama privat di Cloud Run, sumber nama model (tanpa status live, I13)                 | ✱5   |
| 5.5 | `### 5.5 Generator Caption`                   | H3  | 291–298 | 108   | Rantai Gemini → template, pemeriksaan isi, prompt                                      | ✱5   |
| 5.6 | `### 5.6 Generator Gambar`                    | H3  | 300–323 | 437   | Arketipe, background Gemini, **teks event ditempel Pillow**, aturan error              | ✱5   |
| 6   | `## 6. Pengujian & Kualitas Kode`             | H2  | 325–340 | 168   | Tabel 4 perintah, 346 lulus / 1 skip, CI, pre-commit, lembar evaluasi | 6    |
| 7   | `## 7. Deploy`                                | H2  | 342–358 | 109   | `deploy.sh` + syarat                                                                   | 7    |
| 8   | `## 8. Struktur Folder`                       | H2  | 360–388 | —     | Pohon folder                                                                           | 8    |
| 9   | `## 9. Sumber Data, Aset & Lisensi`           | H2  | 390     | 0     | —                                                                                      | 9    |
| 9a  | `### API & Model`                             | H3  | 392–400 | 50    | Tabel API/model + lisensi                                                              | 9    |
| 9b  | `### Data & Aset`                             | H3  | 402–409 | 122   | Sumber data dan aset                                                                   | 9    |
| 9c  | `### Lisensi Library Open-Source Utama`       | H3  | 411–432 | 112   | Tabel library + lisensi                                                                | 9    |
| 10  | `## 10. Keterbatasan`                         | H2  | 434–445 | 312   | 10 butir                                                                               | 10   |

### 1.4 `data` — 277 baris, ±2.030 kata

Ciri umum: susunan "laporan analisis" dipertahankan di slot 5 (5.1–5.5). Sejak PR #10 tidak ada lagi rujukan WBS di isi (sebelumnya 22).

| #   | Heading (persis)                                        | Lvl | Baris   | Kata | Isi                                                                              | Slot |
| --- | ------------------------------------------------------- | :-: | ------- | ---: | -------------------------------------------------------------------------------- | :--: |
| —   | `# javara-events-data`                                  | H1  | 1–15    | 166  | Badge CI, konteks, blok pembuka (4 repo, live, PIC + ID peserta), kontrak acuan v1.2, callout data sintetis | 0 |
| 1   | `## 1. Masalah & Solusi`                                | H2  | 17–27   | 161  | 4 kendala Javara + 4 pilar peran DS                                              | 1    |
| 2   | `## 2. Tech Stack`                                      | H2  | 29–37   | 72   | 5 butir: Python 3.12, analisis, pemodelan, prototipe dashboard, kualitas kode    | 2    |
| 3   | `## 3. Menjalankan Secara Lokal`                        | H2  | 39      | 0    | —                                                                                | 3    |
| 3a  | `### Prasyarat`                                         | H3  | 41–44   | 16   | Python 3.12, tanpa database/API key                                              | 3    |
| 3b  | `### Instalasi`                                         | H3  | 46–52   | 0    | venv + aktivasi (+ Windows) + `pip install`                                      | 3    |
| 3c  | `### Meregenerasi Data & Artefak`                       | H3  | 54–66   | 28   | 7 skrip berurutan                                                                | 3    |
| 3d  | `### Membuka Prototipe Dashboard`                       | H3  | 68–72   | 14   | Buka `index.html` lewat `file://`                                                | 3    |
| 4   | `## 4. Penggunaan (Katalog Dataset)`                    | H2  | 74–96   | 124  | Tabel 4 dataset → lokasi, isi, pemakai, dokumentasi + contoh kode `assert`       | 4    |
| 5   | `## 5. Analisis Data, Dashboard & Model Sentimen`       | H2  | 98      | 0    | —                                                                                | ✱5   |
| 5.1 | `### 5.1 Pertanyaan Bisnis & Definisi Metrik`           | H3  | 100–119 | 152  | 7 pertanyaan bisnis + tabel 5 metrik                                             | ✱5   |
| 5.2 | `### 5.2 Data Wrangling & Jaminan Kualitas Data`        | H3  | 121–127 | 124  | Pembangkitan, audit, cleaning                                                    | ✱5   |
| 5.3 | `### 5.3 Hasil EDA & Prototipe Dashboard`               | H3  | 129–135 | 168  | 4 temuan EDA + prototipe dashboard                                               | ✱5   |
| 5.4 | `### 5.4 Benchmark Model Sentimen`                      | H3  | 137–160 | 360  | Tabel 5 model, catatan selisih CV dengan `ai`, status integrasi, validasi manual | ✱5   |
| 5.5 | `### 5.5 Rekomendasi`                                   | H3  | 162–170 | 112  | 3 rekomendasi                                                                    | ✱5   |
| 6   | `## 6. Pengujian & Kualitas Kode`                       | H2  | 172–185 | 138  | Tabel 3 perintah, **30 test**, CI + cek reproducibility, pre-commit              | 6    |
| 7   | `## 7. Deploy`                                          | H2  | 187–196 | 68   | Tidak di-deploy; cara `api` dan `ai` memakai data ini                            | 7    |
| 8   | `## 8. Struktur Folder`                                 | H2  | 198–224 | —    | Pohon folder                                                                     | 8    |
| 8a  | `### Dokumen Utama`                                     | H3  | 226–239 | 57   | Tabel topik → dokumen                                                            | 8    |
| 9   | `## 9. Sumber Data, Aset & Lisensi`                     | H2  | 241     | 0    | —                                                                                | 9    |
| 9a  | `### Sumber Data`                                       | H3  | 243–247 | 74   | Data sintetis, KB dari sumber resmi Javara, FAQ simulasi                         | 9    |
| 9b  | `### Lisensi Library Open-Source Utama`                 | H3  | 249–257 | 41   | Tabel paket + lisensi                                                            | 9    |
| 9c  | `### Lisensi Model Pembanding (Benchmark §5.4)`         | H3  | 259–266 | 23   | IndoBERT (MIT), Nuansa (CC-BY-SA-4.0)                                            | 9    |
| 10  | `## 10. Keterbatasan`                                   | H2  | 268–277 | 127  | 6 butir                                                                          | 10   |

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

**Pola yang berlaku**

- **Nama heading slot 1–4 dan 6–10 sama persis.** Tambahan dalam kurung hanya di slot 4, sebagai penanda isi.
- **Slot 5 berbeda sesuai repo**, sesuai aturan. Sub-section bernomor `### 5.x` dipakai di `api`, `ai`, dan `data`. `web` tidak punya sub-section di slot 5.
- **H3 di luar slot 5 tidak bernomor** di keempat repo.
- `ai` 5.1 dan 5.2 tetap yang terpanjang (±870 kata masing-masing). Ini wajar karena keduanya membuktikan butir MQ-AI dan SQ-AI.

---

## 3. Perbandingan Bahasa & Gaya Penulisan

### 3.1 Ringkasan per repo

| Aspek | `web` | `api` | `ai` | `data` |
| ----- | ----- | ----- | ---- | ------ |
| Bahasa isi | Indonesia | Indonesia | Indonesia (sub-README tetap Inggris) | Indonesia |
| Bahasa heading | Indonesia (+ *Tech Stack*, *Deploy*) | sama | sama | sama |
| Panjang | 216 baris · ±1.630 kata | 258 baris · ±1.720 kata | 445 baris · ±4.060 kata | 277 baris · ±2.030 kata |
| Kalimat terpanjang | ±40 kata (§5, palet warna) | ±37 kata (§1 dan §6) | ±44 kata (§5.2) | ±43 kata (pembuka dan §5.2) |
| Penomoran | `## 1.`, H3 tanpa nomor | `## 1.`, `### 5.x` | `## 1.`, `### 5.x`, H4 tanpa nomor | `## 1.`, `### 5.x` |
| Kata sambung di heading | `&` | `&` | `&` | `&` |
| Nomor WBS / kode quest di isi | 0 | 0 | 0 | 0 (sebelumnya 22) |
| Garis `---` antar-section | ya | ya | ya | ya |
| Pemisah desimal di teks | koma | koma | koma (skor di tabel: titik) | koma (rasio di tabel: titik) |
| Istilah "data sintetis" | ✅ | ✅ (A19 selesai) | ✅ | ✅ "data sintetis (*synthetic*)" |

**Catatan per repo**

- **`web`**: tetap paling enak dibaca. Kalimat terpanjang ada di butir palet warna (7 kode warna dalam satu butir), dan ini wajar sebagai daftar.
- **`api`**: rapi. Kalimat 37 kata di §1 dan §6 masih bisa dibaca karena berbentuk daftar.
- **`ai`**: volume tetap yang terbesar, tapi section model muncul di baris 111. Kalimat terpanjang ada di penjelasan *event guard*.
- **`data`**: masih yang paling padat. Kalimat 41–43 kata ada di pembuka, §1, dan §5.2, masing-masing memuat banyak angka dan tautan (D2).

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
| Bot Telegram | `javara_events_a26_bot` (+ peringatan fallback) | `@javara_events_a26_bot` | — | — |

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
| Cara deploy                                   | ✅  | ✅ (`deploy.sh`) | ✅ | — (dijelaskan tidak berlaku) |
| URL live                                      | ✅  | ✅  | ✅  | ✅   |
| Struktur folder                               | ✅  | ✅  | ✅  | ✅   |
| Cara menjalankan test + hasil berupa angka    | ⚠️ (tanpa test runner; uji manual di spreadsheet) | ✅ (135) | ✅ (346) | ✅ (30) |
| Sumber data / aset + lisensi library          | ✅ (izin aset belum dikonfirmasi, W5) | ✅ | ✅ | ✅ |
| Keterbatasan + pernyataan data sintetis       | ✅  | ✅  | ✅  | ✅   |
| Perubahan dari Project Plan                   | —   | —   | ❌ (K3) | —  |
| Tautan ke 3 repo lain                         | ✅  | ✅  | ✅  | ✅   |
| PIC / kontributor                             | ✅  | ✅  | ✅  | ✅   |

---

## 5. Ketidaksesuaian Antar-Dokumen

| #  | Temuan | Status |
| -- | ------ | ------ |
| K1, K4–K8 | Kontrak v1.1-draft, `/docs` mati, nama bot, skor CV sentimen, nama produk, "v1.2-draft" di `data`. | ✅ Semua selesai di `main` |
| K3 | Project Plan dan kontrak API menetapkan **Claude sebagai cadangan caption**. Kode: Gemini → template. Teks poster sudah sesuai rencana (Pillow, §5.6). Perubahan lain yang belum dijelaskan: **SLM dinonaktifkan di live** (I13). | ⏳ Butuh alasan dari tim, lalu tulis sub-bagian "Perubahan dari Project Plan" di README `ai` §10 (kriteria Penyelesaian Proyek 10%). |
| K9 | **Baru.** Project brief (`04-checklist-teknis-dan-bukti.md`, butir panduan pengguna) menautkan `https://asah-a26-cs286.web.app/bantuan` dan `src/pages/Bantuan.tsx` sebagai halaman panduan. Di kode, `/bantuan` dialihkan ke FAQ beranda (`/#faq`). Panduan admin ada di `/admin/bantuan` dan perlu login. | ⏳ Perbaiki tautan di project brief (repo `pm`), mis. sebut FAQ `/#faq` untuk peserta dan `/admin/bantuan` untuk admin. |

---

## 6. Kelengkapan terhadap Ketentuan

### 6.1 Guidebook D.2–D.3

| Ketentuan                         | web | api | ai  | data |
| --------------------------------- | :-: | :-: | :-: | :--: |
| Cara instalasi & penyiapan        | ✅  | ✅  | ✅  | ✅   |
| Petunjuk penggunaan               | ✅  | ✅  | ✅  | ✅   |
| Informasi penting lain            | ✅  | ✅  | ✅  | ✅   |
| Tanpa credential / password       | ✅  | ✅  | ✅  | ✅   |

**D.1** (repo GitHub "dengan pengaturan private") tidak terkait isi README, tapi keempat repo masih public. Ini keputusan tim atau fasilitator.

### 6.2 Quest yang dibuktikan lewat README

| Quest | Repo | Status | Lokasi |
| ----- | ---- | :----: | ------ |
| MQ-AI-01 (masalah & pengguna) | ai | ✅ | §1 |
| MQ-AI-04 (sumber data/API/library) | ai | ✅ | §9 |
| MQ-AI-06 (≥2 model + alasan) | ai | ✅ | §5.1 Perbandingan Model, Model Terpilih |
| SQ-AI-01 (keseimbangan kelas) | ai | ✅ | §5.1 Data, Preprocessing |
| SQ-AI-02 (efek tuning) | ai | ✅ | §5.1 Efek Tuning |
| SQ-AI-03 (F1 pada data uji) | ai | ✅ | §5.1 tabel perbandingan + confusion matrix di `docs/intent-model.md` |
| SQ-AI-08 (pertanyaan di luar konteks) | ai | ✅ | §5.2 Pertanyaan di Luar Cakupan |
| SQ-AI-12 (Swagger online) | ai, api | ✅ | blok pembuka + §3 / §4 |
| MQ-DS-01–07 | data | ✅ | §1, §4, §5.1–5.5 |
| MQ-FS-05 (panduan pengguna) | web | ✅ | §4 rute `/admin/bantuan` + FAQ peserta. Panduan lengkap menjadi dokumen terpisah (W10) |
| SQ-FS-12 (alasan desain) | web | ⚠️ | §5 ada, tapi "Dokumen Alasan Desain Javara" tanpa tautan (W4) |

### 6.3 `ai` — 9 butir isi minimum WBS 12.1.5

| # | Butir                                  | Status | Catatan |
| - | -------------------------------------- | :----: | ------- |
| 1 | Masalah yang diselesaikan              | ✅     | §1 |
| 2 | Data & sumber + preprocessing          | ✅     | §5.1 |
| 3 | Model intent (balance, ≥2 model, F1-macro, tuning, confusion matrix, threshold) | ✅ | Confusion matrix dan skor per kelas di `docs/intent-model.md`, ditautkan dari §5.1 (PR #30). |
| 4 | Model sentimen                         | ✅     | §5.1 |
| 5 | Generator konten                       | ⚠️     | Lengkap, termasuk teks poster dengan Pillow. Tinggal alasan perubahan Claude (K3). |
| 6 | Chatbot (kanal, routing, RAG, SLM, SLM vs Gemini, pertanyaan di luar konteks) | ⚠️ | Perbandingan SLM vs Gemini belum ada, dan status SLM di live tidak ditulis (I11, I13). |
| 7 | Dokumentasi API                        | ✅     | `/docs` live ditautkan. |
| 8 | Hasil evaluasi draft promosi           | ⚠️     | Lembar penilaian ditautkan di §6, tapi **skornya masih kosong** di `main` (I10). |
| 9 | Keterbatasan                           | ✅     | §10, 10 butir |

### 6.4 `data` — WBS 12.1.4

Semua butir ✅: peran data, preprocessing, metrik, analisis (EDA, temuan, rekomendasi), dataset intent, dataset sentimen, knowledge base, dan cara memakai dataset.

### 6.5 `web` — WBS 12.1.2 dan `api` — WBS 12.1.3

Semua butir ✅. Catatan `web`: tautan dokumen alasan desain (W4).

---

## 7. Masalah per Repository

Status per butir audit sebelumnya. Butir yang sudah selesai ditulis singkat agar riwayatnya tetap terlihat.

### 7.1 `web` — skor 4,5

| # | Masalah | Status |
| - | ------- | ------ |
| W1, W2, W6, W7 | Blok pembuka, kontrak v1.1-draft, keterbatasan usang, nama bot | ✅ Selesai |
| W3 | Password dummy di README (D.3) | ✅ Selesai, sudah di `main` sejak #33 (16 Des) |
| W4 | "Dokumen Alasan Desain Javara" disebut tanpa tautan (§5). Figma sudah ditautkan. | ⏳ Terbuka. Tautkan dokumennya, atau hapus penyebutannya. |
| W5 | Status izin 9 aset pihak ketiga di `ASET.md` masih *belum dikonfirmasi*. README menulis statusnya dengan jujur. | ⏳ Terbuka (keputusan tim: konfirmasi izin atau turunkan logo sebelum demo) |
| W8 | Tidak ada bukti pengujian berupa angka | ✅ Ditutup 19 Des (#42): `QA-CHECKLIST.md` dihapus, §6 merujuk tab Test Cases di spreadsheet catatan pengujian (tautan bisa dibuka publik) |
| W9 | **Baru.** §10 butir Telegram: "fitur ini baru berfungsi setelah bot diaktifkan di back-end". Bot sudah aktif sejak 17 Des, dan pengingat H-1 serta permintaan ulasan H+1 sudah terbukti di produksi. Butir paginasi klien juga perlu pengecualian: feedback dashboard sudah dipaginasi di server (#40). | ⏳ Ganti jadi fakta terkini, mis. "Pengingat dan feedback Telegram berjalan lewat bot dan Cloud Scheduler di `javara-events-api`; web hanya membuka deep-link ke bot." |
| W10 | **Baru, keputusan tim.** Sub-bagian *Panduan Pengguna* dan `docs/panduan-*.md` dihapus 17 Des (`bbccae7`). Panduan sekarang satu dokumen terpisah yang dikumpulkan sebagai PDF. | ✅ Tidak perlu diubah. Opsional: tautkan PDF di §4 setelah tautannya final. |

### 7.2 `api` — skor 4,5

| # | Masalah | Status |
| - | ------- | ------ |
| A15–A19 | Jumlah test, format URL, penomoran H3, kalimat panjang, "data synthetic" | ✅ Selesai (jumlah test sekarang 135 = 129 unit + 6 integrasi, sesuai hasil uji 19 Des) |
| A20 | **Baru.** §10 butir *Status Aktivasi Telegram & Cloud Scheduler* masih menulis aktivasi sebagai tahap yang mengikuti `docs/deployment.md`. Faktanya semua sudah aktif dan terbukti (jalan otomatis 19 Des 09.00 WIB `200`). Butir *Deploy Manual Terkendali* juga masih merujuk `gcloud` manual, padahal §7 sudah memakai `deploy.sh`. | ⏳ Ringkas jadi: Telegram dan scheduler aktif di produksi; CD belum otomatis, deploy lewat `deploy.sh` dari `main`. |
| A21 | §5.1 butir 4 menjelaskan eskalasi ke `TELEGRAM_ADMIN_GROUP_CHAT_ID`, padahal env itu dulu tidak terpasang di produksi. | ✅ Selesai 20 Des: env dipasang di Cloud Run dan eskalasi diuji berhasil, jadi §5.1 butir 4 sekarang sesuai produksi. README tidak perlu diubah. |

### 7.3 `ai` — skor 4

**Kekuatan:** isi teknis terbaik. Hasil model ada di awal slot 5, confusion matrix sekarang tersedia, dan keterbatasan ditulis lengkap dan jujur. Skor turun dari 4,5 karena status SLM di README belum sesuai kondisi live (I13). Angka test (I14) sudah diperbaiki 20 Des.

| # | Masalah | Status |
| - | ------- | ------ |
| I1, I2, I5, I9, I12 | Bahasa, keterbatasan, blok pembuka, `training/` di struktur folder, spasi akhir baris | ✅ Selesai |
| I3 | K3 dan K4 | K4 ✅. K3 ⏳ (alasan dari tim) |
| I8 | Section *Mock* usang | ✅ Dihapus dari README. Berkas `app/services/mock_classifier.py` masih ada tapi tidak dipakai (boleh dihapus di PR terpisah). |
| I10 | Skor evaluasi draft promosi kosong | ⏳ Isian skor ada di PR #32 dan #33 (CI hijau, belum di-review). Pilih satu, merge, lalu tulis rata-ratanya di §6. |
| I11 | Confusion matrix intent dan perbandingan SLM vs Gemini | Confusion matrix ✅ (#30). SLM vs Gemini ⏳, dan bisa ditulis singkat dari data 16 Des: SLM butuh ±75 detik per jawaban RAG di CPU, Gemini ±1–3,5 detik lewat BE. |
| I13 | **Baru, prioritas tertinggi di `ai`.** §5.2 menggambarkan rantai `info_javara` sebagai SLM → Gemini → template, dan §10 menyarankan "panaskan service sebelum demo". Di live, `SLM_URL` kosong sejak 16 Des, jadi SLM tidak pernah dipanggil dan Gemini langsung menjawab. §5.4 tidak menyebut status ini. | ⏳ Tambahkan di §5.4 dan §10: SLM dinonaktifkan di produksi beserta alasannya (angka di I11). Ganti butir "Latensi SLM" di §10. Ini sekaligus menjawab I11 dan sebagian K3. |
| I14 | §6 menulis **315 test lulus, 1 di-skip**, padahal hasil uji di `main` **346 lulus, 1 di-skip** (21 file). | ✅ Selesai 20 Des (PR #34): §6 sekarang menulis 346. |

### 7.4 `data` — skor 4,5

**Kekuatan:** disclaimer data sintetis paling menonjol, metrik lengkap dengan formula dan nilai aktual, benchmark 5 model, validasi manual 2 penilai, rekomendasi tertulis, dan sekarang bebas rujukan WBS.

| # | Masalah | Status |
| - | ------- | ------ |
| D1, D7–D11, D13 | README `main` usang, rujukan commit, venv, CI reproducibility, K6, contoh kode, "v1.2-draft" | ✅ Selesai |
| D2 | Kalimat sangat panjang | ⚠️ Tersisa kalimat 41–43 kata di pembuka, §1, dan §5.2. |
| D12 | ID peserta Asah di repo public | ⏳ Keputusan Krisna dan Zaky |
| D14 | **Baru**, kecil. §10 *Model Transformer Belum Live*: "kontainer AI saat ini `512 MiB`". Sejak 18 Des kontainer `ai` 1 GiB. Kesimpulannya tetap benar, karena IndoBERT/Nuansa butuh 2–4 GiB. | ⏳ Ganti jadi `1 GiB`. |
| D15 | **Baru.** §10 *Dashboard Live Belum Dicocokkan*: masih "menunggu kredensial admin dari tim BE/FE". Login admin di produksi sudah berfungsi. | ⏳ Minta kredensial dan lakukan uji pencocokan, atau biarkan sebagai keterbatasan yang jujur. |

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

## 9. Rekomendasi Prioritas (H-1)

PIC mengikuti WBS 12.1.x. Koordinator: Naufal. Semua perbaikan di bawah adalah perubahan teks kecil, jadi satu PR per repo cukup.

### P0 — sebelum 20 Desember

| # | Aksi | Repo | Perkiraan |
| - | ---- | ---- | --------- |
| 1 | Tulis status SLM di §5.4 dan §10 (nonaktif di produksi + alasan dan angka latensi), ganti butir "Latensi SLM" (I13, I11). | ai | 20 menit |
| 2 | Pilih PR #32 atau #33, merge, lalu tulis rata-rata skor evaluasi draft promosi di §6 (I10). | ai | 30 menit |
| 3 | Tulis sub-bagian "Perubahan dari Project Plan" di §10: Claude → template, SLM → Gemini, beserta alasannya (K3). | ai | 20 menit |
| 4 | Perbarui §10 butir Telegram dan deploy (A20). | api | 5 menit |
| 5 | Perbarui §10 butir Telegram dan paginasi (W9). | web | 5 menit |
| 6 | Ganti `512 MiB` → `1 GiB` di §10 (D14). | data | 5 menit |
| 7 | Perbaiki tautan panduan di project brief: `/bantuan` → `/admin/bantuan` dan FAQ `/#faq` (K9). | pm | 5 menit |

### P1 — jika sempat sebelum demo

| # | Aksi | Repo |
| - | ---- | ---- |
| 8 | Tautkan "Dokumen Alasan Desain Javara" atau hapus penyebutannya (W4). Putuskan status 9 aset pihak ketiga (W5). | web |
| 9 | Putuskan ID peserta Asah di README `data` (D12) dan uji pencocokan dashboard live (D15). | data |

### P2 — jika masih ada waktu

- `ai`: hapus `app/services/mock_classifier.py`.
- `data`: pecah 3 kalimat di atas 40 kata (D2).
- `web`: tautkan PDF panduan pengguna di §4 setelah tautannya final (W10).

### Tidak perlu

- Menerjemahkan sub-README `ai` (`rag/`, `slm/`, `training/`), CONTRIBUTING.md, CHANGELOG, atau situs dokumentasi terpisah. Tidak dinilai, dan tidak sebanding dengan sisa waktu.

---

## 10. Kaitan dengan Standar Penilaian

| Kriteria                                   | Bobot | Kaitan dengan README |
| ------------------------------------------ | :---: | -------------------- |
| Dokumentasi & Fungsionalitas Dokumen       | 20%   | "Dokumen serta tautan lengkap, dapat diakses, dan berfungsi". Di `main`, 116 tautan relatif dan 65 URL eksternal di keempat README valid (dicek 19 Des). Kerangka dan bahasa seragam. Yang kurang: beberapa kalimat tidak lagi sesuai kondisi live (W9, A20, I13, D14). |
| Pemenuhan Indikator Teknis                 | 40%   | Butir MQ/SQ yang dibuktikan lewat README sudah tertulis semua (§6.2), termasuk confusion matrix intent. Yang belum: skor evaluasi draft promosi (I10) dan SLM vs Gemini (I11). |
| Penyelesaian Proyek                        | 10%   | "Penjelasan perubahan dari Project Plan dan keterbatasan". Keterbatasan ✅ di keempat repo. Perubahan dari Project Plan ⏳ menunggu alasan dari tim (K3). |
| Peraturan Umum D.2–D.3                     | wajib | ✅ Terpenuhi di keempat repo di `main`. |
