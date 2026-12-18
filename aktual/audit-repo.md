# Laporan Kualitas Repository — Javara Events

> Terakhir diperbarui: **19 Desember 2026** (uji job Telegram H-1/H+1 di live, A3). Sebelumnya 18 Desember 2026 (status Telegram, W6, dan A3 dicek ulang di live). Audit penuh: 16 Desember 2026 (H-4 sebelum tenggat 20 Desember 2026). Tanggal audit tiap repo ada di tabel *Metode*.
> Cakupan: 4 repository di org `ASAH-A26-CS286` — `web`, `api`, `ai`, `data`.
> File ini hanya memuat kondisi terkini. Temuan yang sudah selesai dihapus, dan riwayatnya bisa dilihat di git log.
> Laporan pendamping: [audit-readme.md](audit-readme.md) (kualitas README). README tidak dibahas di file ini.

## Metode

- Yang diaudit adalah **`origin/main`** (kondisi yang akan dilihat penilai), bukan branch lokal.
- Semua tool **benar-benar dijalankan** pada checkout bersih snapshot tersebut, bukan hanya dicek konfigurasinya.
- Kondisi live (Cloud Run, Firebase), status PR terbuka, dan riwayat run CI di `main` dicek ulang untuk keempat repo pada 16 Des.

| Repo   | Commit yang diaudit                      | Tanggal audit |
| ------ | ---------------------------------------- | ------------- |
| `web`  | `ceab8db` (setelah PR #32)               | 16 Des        |
| `api`  | `e9232b1` (setelah PR #29; PR #30 terbuka) | 16 Des      |
| `ai`   | `6dd7079` (setelah PR #27)               | 16 Des        |
| `data` | `107ac3d` (setelah PR #6 dan #7; PR #8 terbuka) | 16 Des |

---

## Ringkasan

✅ sudah baik · ⚠️ ada tapi kurang / berisiko · ❌ belum ada · — tidak relevan

| Aspek                          | web                     | api                           | ai                          | data                      |
| ------------------------------ | ----------------------- | ----------------------------- | --------------------------- | ------------------------- |
| Formatter                      | ✅ Prettier (lolos)      | ✅ Prettier + EditorConfig (lolos) | ✅ ruff format (lolos)  | ✅ ruff format (lolos)     |
| Linter                         | ✅ oxlint (0 error, 3 warning) | ✅ oxlint type-aware, `--deny-warnings` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) |
| Typecheck                      | ✅ `strict` (lolos)      | ✅ `strict` (lolos)            | ❌ tidak ada mypy/pyright   | ❌ (opsional)              |
| Pre-commit hook                | ✅ husky + lint-staged + typecheck | ✅ husky + lint-staged (oxlint + prettier) + typecheck | ✅ pre-commit: ruff + detect-secrets | ✅ pre-commit: ruff + hook kebersihan file |
| CI quality gate di PR          | ✅ format + lint + typecheck + build (hijau) | ⚠️ format + lint + typecheck + build (hijau), test belum ikut (ada di PR #30) | ✅ lint + format + pytest (hijau) | ✅ lint + format + pytest + validasi kontrak + cek reproducibility (hijau) |
| Deploy (CD)                    | ✅ Firebase (main + preview PR), env dari Secrets | ⚠️ live = `c739c5d` (17 Des), tertinggal 1 PR (#34) dari main; manual; Telegram aktif, 2 job Cloud Scheduler dibuat 18 Des | ✅ live = `802c05c` lewat `deploy.sh`, tertelusur ke commit (main hanya lebih maju di docs/eval) | — |
| Test otomatis                  | ❌                       | ⚠️ **124 test lolos**, belum dijalankan CI | ✅ **295 lolos, 1 skip (±9 detik)** | ✅ **30 test lolos** + validasi kontrak + re-run generator di CI |
| Secret hygiene                 | ✅                       | ✅                             | ✅ terbaik (detect-secrets, `SecretStr`) | ✅            |
| Validasi env saat startup      | ⚠️ env kosong tetap jatuh ke dummy | ⚠️ hanya `JWT_SECRET` yang fail-fast | ✅ pydantic-settings wajib   | —                         |
| Lockfile & pin versi runtime   | ✅ lock + `.nvmrc` (24) + `engines`, dipakai CI dan Firebase | ✅ lock + `engines: node >=24` + CI/Docker Node 24 | ✅ `uv.lock` + `.python-version` | ✅ pin `==` + `.python-version` (3.12), dipakai CI |
| Konvensi commit                | ✅ Conventional (sejak awal Des) | ✅ Conventional + nomor WBS    | ✅ Conventional              | ✅ Conventional + nomor WBS |

**Kesimpulan singkat**

- **Kemajuan besar sejak 15 Des: tumpukan PR sudah bersih.** `ai` #18–#27 dan `data` #5–#7 sudah masuk `main`, dan **semua run CI di `main` keempat repo sejak 14 Des hijau** (satu run `ai` dibatalkan oleh `concurrency`, itu normal). `data` sekarang punya formatter, linter, pre-commit, test, dan CI. **Gap CI quality gate tinggal satu: test `api` (A1), yang sudah disiapkan di PR #30.**
- **Risiko terbesar sekarang (H-2) ada di versi live, bukan di repo.** Update 18 Des: `api` live sudah `c739c5d` (paginasi dan filter kehadiran ikut live), bot Telegram aktif, dan tautan bot di situs sudah benar. Job Cloud Scheduler `reminder-h1` dan `feedback-h1` dibuat 18 Des (09.00 WIB harian). Update 19 Des: kedua job dipicu manual (`gcloud scheduler jobs run`) dengan 2 event uji "[UJI]" (20 Des dan 18 Des), dan pesan pengingat H-1 serta permintaan ulasan H+1 terbukti sampai di Telegram. Sisa: fix filter tema dashboard (#34) belum live, balasan ulasan → dashboard belum dicek, dan jalan otomatis pertama (19 Des 09.00 WIB) belum dicek tidak mengirim ulang.
- **`ai`** sekarang yang paling siap demo: versi live **tertelusur ke commit** (`/health` melaporkan `revision` dan `commit: 802c05c`), dan model intent, sentimen, serta indeks RAG semuanya `true`. Uji chat lewat `api` live: pertanyaan tentang Javara dijawab dari RAG.
- **`web`** tidak berubah dari sisi tooling. Sisa temuan: belum ada test dan error boundary (W4), dan sisa fallback nama bot lama di kode (W6, prioritas rendah).
- **`api` PR #30** (test di CI, nama bot, bersihkan folder skill agen) sudah **approved** dan bisa di-merge, tapi CI-nya terakhir jalan pada base lama (sebelum #28 dan #29, saat test masih 90). Sesuai pelajaran 5 Des: **update ke main dan tunggu CI hijau lagi sebelum merge**, supaya langkah `npm test` baru teruji terhadap 124 test.
- Pre-commit hook bisa dilewati (`--no-verify`, atau anggota yang belum `npm install`/`pre-commit install`), dan **branch protection masih belum dipasang di keempat repo** (dicek 16 Des: `Branch not protected`). CI tetap satu-satunya penjaga yang pasti, jadi kesepakatan tim tetap berlaku: **jangan merge PR yang CI-nya merah, dan jangan push langsung ke main.**

> Catatan: keempat repo **public** sejak 14 Des (disengaja, agar penilai bisa membuka repo).
> Riwayat git keempat repo (semua branch) dipindai ulang pada 16 Des untuk pola Google API key, private key, token bot Telegram, dan URL Neon berpassword: **0 temuan**. Tidak ada `.env` yang ter-track.

---

## Detail per Repository

### 1. `javara-events-web` (React 19 + Vite 8 + TS)

> Hasil di checkout bersih `ceab8db` (Node 24): `format:check` ✅ · `lint` ✅ (0 error, 3 warning) · `typecheck` ✅ · `build` ✅ · `npm audit --omit=dev` ✅ 0 kerentanan. Run CI dan Firebase di main ✅ (PR #30 dan #32, 15 Des).
> Live (`asah-a26-cs286.web.app`, dicek 16 Des): bundle memanggil `javara-events-api-…asia-southeast2.run.app`. Dicek ulang 18 Des: bundle sudah memuat `javara_events_a26_bot`, bukan `JavaraEventBot`.

**Yang sudah baik**

- Prettier + `prettier-plugin-tailwindcss`. `format:check` lolos.
- oxlint (plugin react, typescript, oxc) dengan `rules-of-hooks: error`. Hasilnya **0 error, 3 warning** (sama seperti 15 Des):
  - `react(set-state-in-effect)` di `src/components/Layout.tsx:44`
  - `react(only-export-components)` di `src/lib/auth.tsx:24` dan `:89` (hanya berpengaruh ke fast refresh)
- TypeScript `strict`, `noUnusedLocals`, `noUnusedParameters`. `tsc -b` lolos.
- Pre-commit menjalankan `lint-staged` (oxlint --fix + prettier), lalu `typecheck`.
- **CI quality gate** (`.github/workflows/ci.yml`): format → lint → typecheck → build, di setiap PR dan push ke main. Memakai `concurrency` cancel, `permissions: contents: read`, timeout 10 menit, `HUSKY: 0`, dan sengaja tanpa secret.
- **Versi Node di-pin**: `.nvmrc` (24) dipakai `setup-node` di CI dan kedua workflow Firebase (plus cache npm).
- CD ke Firebase Hosting: deploy otomatis saat merge ke main, plus preview channel di setiap PR. Build produksi memakai `VITE_API_URL` dan `VITE_USE_DUMMY` dari Secrets repo.
- **Paginasi yang tahan versi** (PR #28): `src/lib/kontrak.ts` membaca `data.items` + `pagination.total_pages` dari BE, dan respons lama berupa array tetap terbaca sebagai satu halaman. Karena itu web live tetap berfungsi walaupun `api` live belum punya paginasi (A3).
- Code splitting per rute, `lenis`/`axios` di-lazy-load, dan hero AVIF untuk mobile.
- Semua perubahan lewat PR (#6–#32) dengan Conventional Commits, dan CI hijau sebelum merge.
- `.env` dan folder skill agen (`.agents/`, `.claude/`) di-ignore, `.env.example` ada.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| W6 | **Fallback nama bot lama masih di kode.** Situs live sudah benar (`javara_events_a26_bot`, dicek 18 Des) karena Variable `VITE_TELEGRAM_BOT` terpasang. Fallback `JavaraEventBot` masih ada di `src/lib/chat.ts:23`, `src/pages/Sukses.tsx:24`, `src/pages/EventList.tsx:38`, dan `src/lib/registrasi.ts:51` (mode dummy). | Hanya berdampak bila Variable terhapus. Ganti fallback ke `javara_events_a26_bot` bila sempat. |
| W4 | Belum ada test dan belum ada React Error Boundary. Router memakai `<BrowserRouter>` + `lazy()`, jadi `errorElement` tidak tersedia dan perlu komponen error boundary sendiri di sekitar `<Suspense>`. | Satu error render membuat seluruh halaman blank. Tab yang dibuka sebelum deploy baru juga bisa blank saat gagal memuat chunk lama. Relevan untuk SQ-FS-10. |
| W7 | Default kode masih `VITE_USE_DUMMY !== 'false'` (8 file), jadi env yang kosong atau salah ketik diam-diam menyalakan dummy. | Risiko kecil selama Secret `VITE_USE_DUMMY` tidak diubah atau dihapus. Cukup diketahui saja. |

### 2. `javara-events-api` (Express 5 + Prisma 7 + Joi + TS 7)

> Hasil di checkout bersih `e9232b1`: `format:check` ✅ · `lint` ✅ (0 temuan) · `typecheck` ✅ · `build` ✅ · `npm test` ✅ **124 lolos** (45 suite, 11 file, ±4 detik, env dari `.env.example` dengan Postgres lokal aktif). Dengan env CI saja (tanpa database): 118 lolos, 6 di-skip. Run CI di main sejak 14 Des ✅ 3/3.
> Live di Cloud Run (dicek 18 Des): revisi `javara-events-api-00005-h7w` (17 Des, image `c739c5d` = PR #33), dengan env `TELEGRAM_*`. **Main 1 PR lebih maju** (#34 filter tema dashboard).
> Uji live: `/health`, `/docs/` 200 · `GET /events?page=1&limit=2` mengembalikan **320 event tanpa paginasi** (versi lama) · `POST /chat` 200 (±1,5 detik, lewat `ai`, route `rag`) · `POST /telegram/webhook` 503 (16 Des), **401 tanpa secret** (18 Des, artinya Telegram sudah dikonfigurasi).

**Yang sudah baik**

- Prettier + `.editorconfig`. `format:check` lolos.
- **oxlint type-aware** (`oxlint-tsgolint`) dengan kategori `correctness: error`, plugin `typescript, node, promise, import, unicorn`, plus `no-floating-promises` dan `no-misused-promises`. Dijalankan dengan `--deny-warnings`, hasilnya **0 temuan**.
- `tsconfig.typecheck.json` ikut mengecek `prisma/*.ts` dan `prisma.config.ts`. Typecheck lolos, dan tidak ada `any` di `src/` (±8.750 baris).
- **Test `node:test` + `tsx`**: naik dari 84 menjadi **124 test** di 11 file (tambahan: paginasi, daftar pendaftar + filter kehadiran, sinkronisasi seed). Script `npm test` sudah ada di main (PR #27). 118 di antaranya unit test dengan dependensi luar (Prisma, AI, GCS, Telegram) diganti fake. **6 test integrasi** di `tests/registration-list.test.ts` (#29) memakai Postgres sungguhan dan otomatis di-skip bila database tidak tersedia.
- Pengamanan di kode: rate limit di login, chat web, chat Telegram, generate AI, dan generate promo; webhook Telegram dan endpoint job *fail-closed* jika secret kosong; `JWT_SECRET` wajib saat startup; validasi `session_id` chat harus UUID v4.
- Pre-commit: lint-staged (oxlint `--fix` + prettier), lalu typecheck.
- **CI quality gate** (`.github/workflows/ci.yml`): format → lint → typecheck → build, Node 24 + cache npm, `concurrency` cancel, `permissions: contents: read`, timeout 10 menit.
- Arsitektur berlapis (routes → controllers → services → validators), katalog `AppError`, dan global error handler.
- **Dockerfile multi-stage** (target `runtime` + `migrate`, `USER node`, `--omit=dev`), `.dockerignore` ketat, dan `cloudbuild.yaml` men-tag image dengan SHA commit. Panduan deploy sekarang ada di `docs/deployment.md` (PR #27).
- Graceful shutdown untuk SIGTERM Cloud Run, Swagger UI + OpenAPI 3 di `/api/v1/docs`, migrasi Prisma ter-commit, `docker-compose.yml` untuk Postgres lokal.
- Semua perubahan lewat PR dengan Conventional Commits + nomor WBS, dan CI hijau sebelum merge.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| A3 | **Live hampir menyusul main (dicek 18 Des).** Sudah beres: live `c739c5d` memuat paginasi dan filter kehadiran, env `TELEGRAM_*` terpasang, bot aktif, dan 2 job Cloud Scheduler (`javara-reminder-h1`, `javara-feedback-h1`, 09.00 WIB) dibuat 18 Des. Update 19 Des: kedua job terbukti mengirim pesan (dipicu manual, event uji "[UJI]"); job H+1 sempat `0` terkirim karena pendaftar uji belum di-check-in hadir. Sisa: (1) cek jalan otomatis 19 Des 09.00 WIB tidak mengirim ulang, dan balasan ulasan masuk dashboard dengan label sentimen; setelah itu ubah 2 event "[UJI]" ke `completed`. (2) PR #34 (filter tema dashboard) belum live. (3) Belum terbukti ada akun admin di Neon. (4) Deploy masih manual. | Setelah 19 Des 09.00 WIB, cek `gcloud scheduler jobs describe` (status percobaan terakhir) dan log Cloud Run `[Jobs:`. Deploy ulang dari main untuk #34, dan kirim **semua** env/secret karena `--set-env-vars`/`--set-secrets` mengganti seluruh daftar. |
| A1 | **Test belum jadi bukti otomatis.** Script `npm test` sudah ada di main, tapi `ci.yml` belum menjalankannya. **Perbaikan sudah siap di PR #30** (`npm test` dengan `JWT_SECRET: ci-only` + badge CI), approved dan bisa di-merge. | Lihat A10 sebelum merge. Setelah masuk, badge CI hijau membuktikan 118 test. 6 test integrasi tetap di-skip karena CI belum punya service Postgres (dicek 16 Des pada hasil gabungan PR #30 + main). Jika ingin ke-124 test ikut CI, tambahkan `services: postgres` + `prisma migrate deploy` di `ci.yml` (opsional). |
| A10 | **PR #30 hijau di base lama.** CI PR #30 terakhir jalan 15 Des 08:36 (commit `010b51e`), sebelum #28 dan #29 masuk. Deskripsi PR juga masih menulis "90/90 tests pass", padahal main sekarang 124 test. | Klik *Update branch* (atau rebase ke main), tunggu CI hijau lagi (langkah `npm test` baru akan menjalankan 124 test: 118 lolos, 6 di-skip tanpa database), perbarui angka di deskripsi/README, baru merge. |
| A5 | Folder skill agen (`.agents/`, `.claude/`, `.cursor/`, `.devin/`, 8 file) masih ter-commit di main. | Ditutup oleh PR #30. |
| A9 | `.env.example` masih memakai `TELEGRAM_BOT_USERNAME="javara_events_bot"`, begitu juga contoh deep-link di `src/docs/openapi.ts:436` dan fallback di `tests/registration-telegram.test.ts:6`. Bot yang benar `javara_events_a26_bot` (README dan `docs/` sudah benar). | Ditutup oleh PR #30 untuk `.env.example` dan OpenAPI. Fallback di test tidak berdampak ke perilaku. |
| A2 | **Validasi env baru sebagian.** `JWT_SECRET` fail-fast, tapi `DATABASE_URL`, `AI_INTERNAL_API_KEY`, `GCS_BUCKET`, `TELEGRAM_*`, dan `INTERNAL_JOB_KEY` masih jatuh ke `""` tanpa peringatan saat startup. | Deploy dengan env kurang baru ketahuan saat fitur dipakai (contoh: Telegram di A3). Untuk tenggat ini cukup pakai checklist env di `docs/deployment.md`. Branch lama `feat/env-validation` bisa ditutup. |
| A4 | `cors()` masih membuka semua origin, dan belum ada `helmet`. | Masih wajar untuk capstone, tapi sebaiknya origin dibatasi ke domain Firebase sebelum demo. |
| A7 | `npm audit --omit=dev` (16 Des): masih 4 kerentanan (1 critical `cross-spawn`, 3 high `effect`), semuanya **transitif dari Prisma CLI**. `cross-spawn` hanya berdampak di Windows, `effect` adalah ReDoS di fitur yang tidak dipakai runtime API. | Risiko nyata rendah. `npm audit fix --force` akan downgrade ke Prisma 6, jadi **jangan dijalankan**. |
| A8 | Swagger UI di `/api/v1/docs` aktif di produksi (berbeda dengan `ai` yang mematikan `/docs` di produksi). | Berguna saat demo ke penilai. Cukup diketahui. |

### 3. `javara-events-ai` (FastAPI + Gemini + ChromaDB, Python 3.12, uv)

> Hasil di checkout bersih `6dd7079`: `ruff check` ✅ (0 temuan) · `ruff format --check` ✅ (87 file) · `pytest` ✅ **295 passed, 1 skipped** (±9 detik; yang di-skip adalah uji paritas 150 sampel yang butuh `INTENT_TEST_CSV`) · `detect-secrets` ✅ 0 temuan baru terhadap baseline. Run CI di main sejak 14 Des ✅ 9 sukses, 1 dibatalkan `concurrency`.
> Live (dicek 16 Des): revisi `javara-events-ai-00007-gh6` (15 Des), `/health` melaporkan `commit: 802c05c` dan `models_loaded` **intent, sentiment, rag_index semuanya `true`**.

**Yang sudah baik**

- **Semua PR model sudah di `main`**: model intent `tfidf-logreg-v1` (#18), routing `/chat` dengan model intent (#19), sentimen `tfidf-logreg-sentiment-v1` (#20), knowledge base format `javara-events-data` (#23), pipeline training intent + sentimen dengan perbandingan model dan catatan provenance dataset (#24), dan cek pertanyaan di luar cakupan untuk `/chat` (#26). Ini butir *Main Quest* AE yang sekarang terlihat oleh penilai.
- **Deploy tertelusur** (PR #22): `deploy.sh` hanya mau jalan dari `origin/main` yang bersih dan CI-nya hijau, meng-upload lewat `git archive` (tanpa file yang tidak di-track), men-tag image dengan SHA, lalu memastikan `/health` melaporkan commit yang sama. Indeks RAG dibangun di dalam image saat build (PR #25), jadi `rag/chroma/` tidak perlu di-commit.
- **CI quality gate**: `uv sync --frozen` → `ruff check` → `ruff format --check` → `pytest`, dengan `permissions: contents: read`, `timeout-minutes: 10`, dan `concurrency` cancel.
- ruff dengan rule `E, F, I, B, UP`. `E501` diabaikan dengan alasan tertulis di `pyproject.toml`.
- **`pytest`: 295 test**, bisa jalan tanpa `.env` maupun API key asli (provider Gemini dan SLM diganti fake). `tests/test_openapi.py` menjaga contoh di skema OpenAPI tetap valid.
- Pre-commit menjalankan ruff + ruff-format + **detect-secrets** dengan baseline (satu-satunya repo dengan secret scanning).
- Config memakai `pydantic-settings` dengan `SecretStr` wajib (fail-fast), dan verifikasi API key memakai `hmac.compare_digest`.
- Error envelope standar sesuai kontrak, request logging middleware, dan `/docs` dimatikan saat `ENVIRONMENT=production`.
- **Dockerfile**: `uv` di-pin, user non-root, `uv sync --frozen --no-dev`, layer dependency dipisah dari kode.
- Uji live lewat `api` (16 Des): pertanyaan "Javara itu apa?" dan "Di mana alamat Javara Store?" dijawab dari RAG dengan isi yang benar, dan pertanyaan cara daftar dijawab dari template.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| I6 | **Live 2 PR di belakang main**: #26 (skrip eval di luar cakupan) dan #27 (deskripsi skema OpenAPI). Perubahan di `app/` hanya teks dokumentasi skema, bukan logika. | Tidak berdampak ke demo. Jalankan `deploy.sh` sekali lagi sebelum demo supaya `/health` menunjuk ke commit `main` terbaru. |
| I7 | Tiga PR terakhir (#25–#27, 15 Des) di-merge tanpa approval. PR sebelumnya (#18–#24) semua di-review. | CI tetap hijau, jadi risikonya kecil. Untuk sisa waktu, usahakan tetap minta satu review, terutama untuk perubahan di `app/`. |
| I4 | Tidak ada type checker (mypy/pyright/ty), padahal kode sudah penuh type hint. | Opsional. Pydantic sudah menutup validasi di boundary. |

### 4. `javara-events-data` (skrip Python + CSV sintetis)

> Hasil di checkout bersih `107ac3d` (Python 3.12, dependensi dari `requirements*.txt`): `ruff check` ✅ (0 temuan) · `ruff format --check` ✅ (21 file) · `pytest` ✅ **30 passed** (±7 detik) · `validate_data_contract.py` ✅ 0 pelanggaran (320 event, 11.042 pendaftaran, 10.664 kehadiran, 5.162 feedback) · re-run 5 generator ✅ dan **`git diff -- data/` kosong** (identik dengan yang di-commit). Run CI di main ✅ 2/2.

**Kondisi main:** sejak audit sebelumnya masuk PR #5 (temuan WBS 5.3.3), #6 (pipeline sentimen WBS 9.1.1–9.1.3 di `scripts/sentiment/`), dan #7 (tooling + CI). Skrip sekarang ±8.500 baris. PR #8 (dokumentasi M4, benchmark 5 model sentimen, validasi manual WBS 9.1.1; 12 file) terbuka sejak 15 Des, CI hijau, belum di-review.

**Yang sudah baik**

- **CI quality gate paling ketat di antara keempat repo** (PR #7): ruff check → ruff format → pytest → validasi kontrak data → **cek reproducibility** (menjalankan ulang 5 generator lalu `git diff --exit-code -- data/`). Determinisme yang sebelumnya hanya dibuktikan manual sekarang dijaga otomatis di setiap PR.
- ruff dengan rule `E, F, I, B, UP` yang sama dengan `ai`, plus `.editorconfig`.
- **30 test** di 7 file: kontrak data (termasuk kolom hilang/berlebih dan FK yatim), determinisme `clean_data`, dataset intent dan feedback, knowledge base, metrik, dan pipeline sentimen.
- Pre-commit: ruff + ruff-format + hook kebersihan file (trailing whitespace, YAML/JSON valid, merge conflict, file besar).
- Dependensi di-pin `==` di `requirements.txt` dan `requirements-dev.txt`, plus `.python-version` (3.12) yang dipakai `setup-python` di CI.
- Struktur konsisten dengan kontrak data v1.2.0 yang dipakai `api` dan `web`, `cleaning_log.csv` sebagai audit trail, split intent anti-leakage berbasis cluster, dan notebook EDA tersimpan lengkap dengan output.
- Semua commit memakai Conventional Commits + nomor WBS, dan perubahan masuk lewat PR.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| D7 | PR #8 (dokumentasi M4 + benchmark + validasi manual) terbuka sejak 15 Des, belum di-review. Isinya termasuk `wbs-9-reconciliation-pr6-vs-pr20.md`, yang menjelaskan hubungan pipeline sentimen di `data` (#6) dengan model sentimen yang dipakai `ai` (#20). | Dokumen ini penting saat sidang agar tidak terlihat ada dua model sentimen yang bertentangan. Review dan merge sebelum tenggat. |
| D5 | Salinan lokal di laptop ini: `main` sudah sinkron, tapi branch lama `feat/wbs-1.1.4-data-contract` (*ahead 10, behind 8*, sudah di-merge lewat PR #2) dan `docs/business-questions-metrics` masih ada. | Risiko kecil. Hapus branch lokal yang sudah di-merge supaya tidak ter-push tanpa sengaja. |

---

## Kaitan dengan Standar Penilaian

Guidebook **tidak menilai** linter atau CI secara langsung. Namun:

- **Pemenuhan Indikator Teknis (40%)** dan **Penyelesaian Proyek (10%)** meminta *"bukti implementasi dan hasil pengujian"*.
  Badge CI hijau + jumlah test yang lolos adalah bukti yang mudah ditunjukkan saat presentasi. `ai` (295 test) dan `data` (30 test + validasi kontrak + cek reproducibility) sudah punya keduanya. `api` punya 124 test, tinggal memasukkannya ke CI lewat PR #30 (A1). `web` belum punya test (W4).
- **Demo ke penilai** memakai situs live. Chatbot web → `api` → `ai` sudah berjalan end-to-end dengan model dan RAG asli. Bot Telegram (penautan, chat, `/stop`) sudah bisa didemokan sejak 17 Des. Pengingat H-1 dan permintaan feedback H+1 dijadwalkan harian 09.00 WIB sejak 18 Des, dan jalan pertamanya belum diverifikasi (A3).
- **Dokumentasi (20%)** dan **Peraturan Umum D.2** (README): lihat [audit-readme.md](audit-readme.md).
- **Peraturan Umum D.3** (tidak ada credential di repo): aman. Riwayat git keempat repo bersih (dipindai 16 Des), `.env` tidak ter-track, dan `ai` punya detect-secrets. Ini penting karena keempat repo public.
- **SQ-FS-13** (Git + GitHub): terpenuhi. Alur PR dipakai di semua repo.
