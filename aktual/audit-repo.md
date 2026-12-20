# Laporan Kualitas Repository — Javara Events

> Terakhir diperbarui: **20 Desember 2026** (eskalasi Telegram ke grup admin diaktifkan, A13 selesai). Audit penuh terakhir: 19 Desember 2026 (keempat repo, H-1 sebelum tenggat); sebelumnya 16 Desember 2026.
> Cakupan: 4 repository di org `ASAH-A26-CS286` — `web`, `api`, `ai`, `data`.
> File ini hanya memuat kondisi terkini. Temuan yang sudah selesai dihapus, dan riwayatnya bisa dilihat di git log.
> Laporan pendamping: [audit-readme.md](audit-readme.md) (kualitas README). README tidak dibahas di file ini.

## Metode

- Yang diaudit adalah **`origin/main`** (kondisi yang akan dilihat penilai), bukan branch lokal. Snapshot diambil lewat `git archive origin/main`, lalu semua tool **benar-benar dijalankan** di snapshot itu dengan urutan yang sama seperti CI.
- Kondisi live (Cloud Run, Cloud Scheduler, log, Firebase), PR terbuka, riwayat run CI di `main`, visibilitas repo, dan ruleset dicek ulang untuk keempat repo pada 19 Des.

| Repo   | Commit yang diaudit             | Tanggal audit |
| ------ | ------------------------------- | ------------- |
| `web`  | `8f3b0f0` (setelah PR #42)      | 19 Des        |
| `api`  | `55c7e37` (setelah PR #36)      | 19 Des        |
| `ai`   | `1e45dbb` (setelah PR #31)      | 19 Des        |
| `data` | `e053260` (setelah PR #10)      | 19 Des        |

---

## Ringkasan

✅ sudah baik · ⚠️ ada tapi kurang / berisiko · ❌ belum ada · — tidak relevan

| Aspek                          | web                     | api                           | ai                          | data                      |
| ------------------------------ | ----------------------- | ----------------------------- | --------------------------- | ------------------------- |
| Formatter                      | ✅ Prettier (lolos)      | ✅ Prettier + EditorConfig (lolos) | ✅ ruff format (88 file lolos) | ✅ ruff format (22 file lolos) |
| Linter                         | ✅ oxlint (0 error, 3 warning) | ✅ oxlint type-aware, `--deny-warnings` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) |
| Typecheck                      | ✅ `strict` (lolos)      | ✅ `strict` (lolos)            | ❌ tidak ada mypy/pyright   | ❌ (opsional)              |
| Pre-commit hook                | ✅ husky + lint-staged + typecheck | ✅ husky + lint-staged + typecheck | ✅ pre-commit: ruff + detect-secrets | ✅ pre-commit: ruff + hook kebersihan file |
| CI quality gate di PR          | ✅ format + lint + typecheck + build | ✅ format + lint + typecheck + **test** + build | ✅ lint + format + pytest | ✅ lint + format + pytest + validasi kontrak + cek reproducibility |
| Run CI di `main` sejak 16 Des  | ✅ semua hijau           | ✅ semua hijau (1 dibatalkan `concurrency`) | ✅ semua hijau | ✅ semua hijau |
| Deploy (CD)                    | ✅ Firebase otomatis, live = `main` | ✅ live = `main` (`55c7e37`) lewat `deploy.sh`, manual tapi tertelusur | ✅ live = `main` (`1e45dbb`) lewat `deploy.sh` | — |
| Test otomatis                  | ❌                       | ✅ **135 test** (129 jalan di CI, 6 butuh Postgres) | ✅ **346 lolos, 1 skip (±13 detik)** | ✅ **30 test lolos** + validasi kontrak + re-run generator |
| Secret hygiene                 | ✅                       | ✅                             | ✅ terbaik (detect-secrets, `SecretStr`) | ✅            |
| Validasi env saat startup      | ⚠️ env kosong jatuh ke dummy | ⚠️ hanya `JWT_SECRET` yang fail-fast | ✅ pydantic-settings wajib   | —                         |
| Lockfile & pin versi runtime   | ✅ lock + `.nvmrc` (24) | ✅ lock + `engines: node >=24` | ✅ `uv.lock` + `.python-version` | ✅ pin `==` + `.python-version` (3.12) |
| Konvensi commit                | ✅ Conventional          | ✅ Conventional               | ✅ Conventional              | ✅ Conventional             |

**Kesimpulan singkat**

- **Semua kode sudah di `main`, dan versi live sama dengan `main` di ketiga layanan.** `web` (Firebase) di-deploy otomatis dari `8f3b0f0`. `api` live `55c7e37` dan `ai` live `1e45dbb`, keduanya lewat `deploy.sh` yang hanya mau jalan dari `main` dengan CI hijau. Gap "live tertinggal dari main" (A3, I6) sudah tertutup.
- **Gap CI quality gate sudah tidak ada.** `api` sekarang menjalankan `npm test` di CI (PR #30). Tinggal `web` yang belum punya test sama sekali (W4).
- **Alur Telegram terbukti end-to-end di produksi.** Jalan otomatis pertama Cloud Scheduler (19 Des 09.00 WIB) membalas `200` untuk kedua job tanpa log gagal kirim. Balasan ulasan lewat Telegram sampai ke klasifikasi sentimen (webhook `200` → `/predict-sentiment` `200`, 19 Des 04.49 WIB). Login admin di produksi juga berfungsi (35 respons `200` sejak 15 Des).
- **Risiko terbesar sekarang ada di isi database produksi, bukan di kode (A11).** Sejak PR #36, event mendatang tampil paling atas di halaman peserta. Tiga event teratas di situs live sekarang adalah event uji: dua event "[UJI]" dan satu event berjudul "Kelas MgB : Makan Geratis Baik". **Rapikan sebelum demo.**
- **8 PR sejak 16 Des di-merge tanpa approval**, termasuk 2 fitur (`web` #41, `api` #36). CI hijau di semuanya, jadi risikonya kecil. Untuk sisa waktu, minta satu review untuk perubahan kode.
- Branch protection belum aktif. Ruleset `main` sudah ada di keempat repo, tapi statusnya `disabled`. CI tetap satu-satunya penjaga, jadi kesepakatan tim tetap berlaku: **jangan merge PR yang CI-nya merah, dan jangan push langsung ke main.**

> Catatan: keempat repo **public** sejak 14 Des (disengaja, agar penilai bisa membuka repo).
> Commit di semua branch keempat repo sejak 15 Des dipindai untuk pola Google API key, private key, token bot Telegram, URL Neon berpassword, token Anthropic, dan token GitHub: **0 temuan**. Riwayat penuh dipindai 16 Des (0 temuan). Tidak ada `.env` yang ter-track.

---

## Detail per Repository

### 1. `javara-events-web` (React 19 + Vite 8 + TS)

> Hasil di snapshot `8f3b0f0` (Node 24): `format:check` ✅ · `lint` ✅ (0 error, 3 warning) · `typecheck` ✅ · `build` ✅ · `npm audit --omit=dev` ✅ 0 kerentanan. Run CI dan deploy Firebase di main ✅ (PR #33–#42).
> Live (`asah-a26-cs286.web.app`, dicek 19 Des): sudah memuat halaman feedback per event (PR #41). Bundle memanggil `javara-events-api-625892590530.asia-southeast2.run.app` (URL alias service yang sama) dan memuat `javara_events_a26_bot`.

**Yang sudah baik**

- Prettier + `prettier-plugin-tailwindcss`. `format:check` lolos.
- oxlint (plugin react, typescript, oxc) dengan `rules-of-hooks: error`. Hasilnya **0 error, 3 warning** (sama seperti 16 Des):
  - `react(set-state-in-effect)` di `src/components/Layout.tsx:44`
  - `react(only-export-components)` di `src/lib/auth.tsx:24` dan `:89` (hanya berpengaruh ke fast refresh)
- TypeScript `strict`, `noUnusedLocals`, `noUnusedParameters`. `tsc -b` lolos.
- Pre-commit menjalankan `lint-staged` (oxlint --fix + prettier), lalu `typecheck`.
- **CI quality gate** (`.github/workflows/ci.yml`): format → lint → typecheck → build, di setiap PR dan push ke main. Memakai `concurrency` cancel, `permissions: contents: read`, timeout 10 menit, `HUSKY: 0`, dan sengaja tanpa secret.
- CD ke Firebase Hosting: deploy otomatis saat merge ke main, plus preview channel di setiap PR. Build produksi membaca `VITE_API_URL` dan `VITE_USE_DUMMY` dari Secrets, dan `VITE_TELEGRAM_BOT` dari Variables repo.
- **Agregasi feedback dashboard dipindah ke server** (PR #40): dashboard tidak lagi mengambil semua feedback ke browser. Daftar event dan pendaftar masih diambil semua halaman lalu dipaginasi di klien (`ambilSemuaHalaman()`), dan itu cukup untuk ±320 event.
- Code splitting per rute, `lenis`/`axios` di-lazy-load, dan hero AVIF untuk mobile.
- Semua perubahan lewat PR (#6–#42) dengan Conventional Commits.
- `.env` dan folder skill agen di-ignore, `.env.example` ada.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| W4 | Belum ada test dan belum ada React Error Boundary. Router memakai `<BrowserRouter>` + `lazy()`, jadi `errorElement` tidak tersedia dan perlu komponen error boundary sendiri di sekitar `<Suspense>`. | Satu error render membuat seluruh halaman blank. Tab yang dibuka sebelum deploy baru juga bisa blank saat gagal memuat chunk lama. Uji manual dicatat di spreadsheet (lihat audit-readme). |
| W6 | **Fallback nama bot lama masih di kode.** Situs live benar karena Variable `VITE_TELEGRAM_BOT` terpasang. Fallback `JavaraEventBot` masih ada di `src/lib/chat.ts:23`, `src/pages/Sukses.tsx:24`, `src/pages/EventList.tsx:38`, dan `src/lib/registrasi.ts:51` (mode dummy). | Hanya berdampak bila Variable terhapus. Prioritas rendah. |
| W7 | Default kode masih `VITE_USE_DUMMY !== 'false'` (8 file), jadi env yang kosong atau salah ketik diam-diam menyalakan dummy. | Risiko kecil selama Secret `VITE_USE_DUMMY` tidak diubah atau dihapus. Cukup diketahui. |

### 2. `javara-events-api` (Express 5 + Prisma 7 + Joi + TS)

> Hasil di snapshot `55c7e37` (Node 24, urutan CI: `prisma generate` dulu): `format:check` ✅ · `lint` ✅ (0 temuan) · `typecheck` ✅ · `build` ✅ · `npm test` ✅ **135 lolos** (48 suite, 12 file, ±4 detik) dengan Postgres lokal. Dengan env CI saja (tanpa database): **129 lolos, 6 di-skip**, sama dengan yang dijalankan CI. Run CI di main sejak 16 Des ✅ 4 sukses, 1 dibatalkan `concurrency`.
> Live di Cloud Run (dicek 20 Des): revisi `javara-events-api-00007-4qg` (image `55c7e37` = **main**, sama dengan deploy 19 Des 05.52 WIB), env `TELEGRAM_*` lengkap termasuk grup admin.
> Uji live: `/health` dan `/docs/` 200 · `GET /events?page=1&limit=3` berpaginasi (324 event, event mendatang di depan) · `POST /telegram/webhook` tanpa secret 401 · `GET /dashboard/summary` tanpa token 401.

**Yang sudah baik**

- Prettier + `.editorconfig`. `format:check` lolos.
- **oxlint type-aware** (`oxlint-tsgolint`) dengan kategori `correctness: error`, plugin `typescript, node, promise, import, unicorn`, plus `no-floating-promises` dan `no-misused-promises`. Dijalankan dengan `--deny-warnings`, hasilnya **0 temuan**. Catatan: lint dan typecheck butuh `prisma generate` lebih dulu (CI sudah melakukannya). Tanpa langkah itu, muncul error tipe `Prisma` palsu.
- `tsconfig.typecheck.json` ikut mengecek `prisma/*.ts` dan `prisma.config.ts`.
- **Test `node:test` + `tsx`: 135 test** di 12 file. Tambahan sejak 16 Des: urutan daftar event (`event-list-ordering`), filter dashboard + jumlah feedback per event, dan filter tema persis. 129 di antaranya unit test dengan dependensi luar (Prisma, AI, GCS, Telegram) diganti fake. **6 test integrasi** di `tests/registration-list.test.ts` memakai Postgres sungguhan dan otomatis di-skip bila database tidak tersedia.
- **CI quality gate** (`.github/workflows/ci.yml`): `prisma generate` → format → lint → typecheck → **test** → build, Node 24 + cache npm, `concurrency` cancel, `permissions: contents: read`, timeout 10 menit.
- **Deploy tertelusur** (PR #35): `deploy.sh` hanya mau jalan dari `origin/main` yang bersih dan CI-nya hijau, meng-upload `git archive HEAD`, men-tag image API dan migrate dengan SHA, menjalankan job migrate, lalu mengganti **hanya image** service (env, secret, SA, dan resource tetap). Di akhir ada smoke test `/health` + `/events` dan perintah rollback. Deploy 19 Des memakai skrip ini.
- Pengamanan di kode: rate limit di login, chat web, chat Telegram, generate AI, dan generate promo; webhook Telegram dan endpoint job *fail-closed* jika secret kosong; `JWT_SECRET` wajib saat startup; validasi `session_id` chat harus UUID v4; pendaftaran ke event yang bukan `published` ditolak (`EVENT_NOT_OPEN`).
- Job H-1/H+1 idempoten: peserta yang sudah dikirimi ditandai `remindedAt` / `feedbackRequestedAt`, jadi jalan ulang tidak mengirim dua kali.
- Arsitektur berlapis (routes → controllers → services → validators), katalog `AppError`, dan global error handler.
- **Dockerfile multi-stage** (target `runtime` + `migrate`, `USER node`, `--omit=dev`), `.dockerignore` ketat, dan panduan operasional di `docs/deployment.md`.
- Graceful shutdown untuk SIGTERM Cloud Run, Swagger UI + OpenAPI 3 di `/api/v1/docs`, migrasi Prisma ter-commit, `docker-compose.yml` untuk Postgres lokal.
- Folder skill agen sudah tidak ter-commit, dan `.env.example` sudah memakai `javara_events_a26_bot`.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| A11 | **Event uji tampil paling atas di halaman peserta (dicek 19 Des).** Sejak PR #36 event mendatang diurutkan lebih dulu. Urutan 1–3 di `GET /events?status=published` sekarang: "[UJI] Pengingat H-1 Telegram" (20 Des), **"Kelas MgB : Makan Geratis Baik"** (30 Des, deskripsi "MgB eNaK paK AmiN maU 99", dibuat 16 Des, `is_synthetic: false`), dan "[UJI] Feedback H+1 Telegram" (18 Des). Ketiganya berstatus `published`. Ada juga draft "Makrab" (16 Des). | Penilai yang membuka situs langsung melihat event uji dan event candaan. **Sebelum demo:** lewat panel admin, ubah status ketiganya (mis. ke `cancelled` atau `completed`), atau hapus bila belum ada pendaftar. Situs hanya menampilkan `published`. |
| A12 | `GET /events` tanpa token juga mengembalikan event `draft` bila parameter `status` tidak dikirim (filter status opsional untuk semua pemanggil). Situs aman karena selalu mengirim `status=published`, dan pendaftaran ke draft ditolak. | Hanya judul dan detail draft yang bisa terbaca lewat API. Kontrak menulis "Publik / Admin" tanpa rincian. Cukup diketahui, atau batasi ke `published` bila tidak ada token. |
| A2 | **Validasi env baru sebagian.** `JWT_SECRET` fail-fast, tapi `DATABASE_URL`, `AI_INTERNAL_API_KEY`, `GCS_BUCKET`, `TELEGRAM_*`, dan `INTERNAL_JOB_KEY` masih jatuh ke `""` tanpa peringatan saat startup. | Risikonya turun karena `deploy.sh` tidak mengubah env. Tetap relevan saat membuat service dari nol. |
| A4 | `cors()` masih membuka semua origin, dan belum ada `helmet`. | Masih wajar untuk capstone. Cukup diketahui. |
| A7 | `npm audit --omit=dev` (19 Des): masih 4 kerentanan (1 critical `cross-spawn`, 3 high `effect`), semuanya **transitif dari Prisma CLI**. `cross-spawn` hanya berdampak di Windows, `effect` adalah ReDoS di fitur yang tidak dipakai runtime API. | Risiko nyata rendah. `npm audit fix --force` akan downgrade ke Prisma 6, jadi **jangan dijalankan**. |
| A8 | Swagger UI di `/api/v1/docs` aktif di produksi. | Berguna saat demo ke penilai. Cukup diketahui. |

### 3. `javara-events-ai` (FastAPI + Gemini + ChromaDB, Python 3.12, uv)

> Hasil di snapshot `1e45dbb`: `ruff check` ✅ (0 temuan) · `ruff format --check` ✅ (88 file) · `pytest` ✅ **346 passed, 1 skipped** (±13 detik, 21 file; yang di-skip adalah uji paritas 150 sampel yang butuh `INTENT_TEST_CSV`). Run CI di main sejak 16 Des ✅ 3/3.
> Live (dicek 19 Des): revisi `javara-events-ai-00010-p7s` (18 Des), `/health` melaporkan `commit: 1e45dbb` (= **main**) dan `models_loaded` **intent, sentiment, rag_index semuanya `true`**. `/docs` 200.

**Yang sudah baik**

- **Live sama dengan main dan tertelusur.** `deploy.sh` hanya mau jalan dari `origin/main` yang bersih dan CI-nya hijau, meng-upload lewat `git archive`, men-tag image dengan SHA, lalu memastikan `/health` melaporkan commit yang sama. Indeks RAG dibangun di dalam image saat build.
- **Tambahan sejak 16 Des:** confusion matrix dan skor per kelas model intent direkam di `metadata.json` dan `docs/intent-model.md` (PR #30), dan teks event ditempel ke poster dengan Pillow (PR #31). Test naik dari 295 ke 346.
- **CI quality gate**: `uv sync --frozen` → `ruff check` → `ruff format --check` → `pytest`, dengan `permissions: contents: read`, `timeout-minutes: 10`, dan `concurrency` cancel.
- ruff dengan rule `E, F, I, B, UP`. `E501` diabaikan dengan alasan tertulis di `pyproject.toml`.
- `pytest` bisa jalan tanpa `.env` maupun API key asli (provider Gemini, SLM, dan compositor diganti fake). `tests/test_image_compose.py` menjalankan compositor asli.
- Pre-commit menjalankan ruff + ruff-format + **detect-secrets** dengan baseline (satu-satunya repo dengan secret scanning).
- Config memakai `pydantic-settings` dengan `SecretStr` wajib (fail-fast), dan verifikasi API key memakai `hmac.compare_digest`.
- Error envelope standar sesuai kontrak, request logging middleware, dan `/docs` dimatikan saat `ENVIRONMENT=production`.
- **Dockerfile**: `uv` di-pin, user non-root, `uv sync --frozen --no-dev`, layer dependency dipisah dari kode.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| I8 | 3 PR terbuka dengan CI hijau, belum di-review: **#32** (lembar skor 10 event uji, 18 Des), **#33** (skor draft pada event yang mencakup semua tema dan layout, 19 Des), dan **#29** (model `nuansa-base` QUInt8 + Rust sidecar, 16 Des). | #32/#33 berisi skor evaluasi draft promosi yang masih kosong di README (I10 di audit-readme). Pilih salah satu, merge, lalu tutup yang lain. #29 menambah model transformer dan sidecar, terlalu berisiko di H-1. Biarkan terbuka sebagai rencana lanjutan, atau tutup dengan catatan. |
| I4 | Tidak ada type checker (mypy/pyright/ty), padahal kode sudah penuh type hint. | Opsional. Pydantic sudah menutup validasi di boundary. |

### 4. `javara-events-data` (skrip Python + CSV sintetis)

> Hasil di snapshot `e053260` (Python 3.12, dependensi dari `requirements*.txt`): `ruff check` ✅ (0 temuan) · `ruff format --check` ✅ (22 file) · `pytest` ✅ **30 passed** (±6 detik) · `validate_data_contract.py` ✅ 0 pelanggaran (320 event, 11.042 pendaftaran, 10.664 kehadiran, 5.162 feedback) · re-run 5 generator ✅ dan isi `data/` **identik** dengan yang di-commit. Run CI di main sejak 16 Des ✅ 3/3.

**Kondisi main:** sejak 16 Des masuk PR #8 (dokumentasi, benchmark 5 model sentimen, validasi manual), #9 (README kerangka standar), dan #10 (panduan admin dipindah, rujukan WBS dihapus dari dokumen, skrip, dan output). Tidak ada PR terbuka, dan salinan lokal hanya punya branch `main` yang sinkron.

**Yang sudah baik**

- **CI quality gate paling ketat di antara keempat repo**: ruff check → ruff format → pytest → validasi kontrak data → **cek reproducibility** (menjalankan ulang 5 generator lalu `git diff --exit-code -- data/`).
- ruff dengan rule `E, F, I, B, UP` yang sama dengan `ai`, plus `.editorconfig`.
- **30 test** di 7 file: kontrak data (termasuk kolom hilang/berlebih dan FK yatim), determinisme `clean_data`, dataset intent dan feedback, knowledge base, metrik, dan pipeline sentimen.
- Pre-commit: ruff + ruff-format + hook kebersihan file.
- Dependensi di-pin `==` di `requirements.txt` dan `requirements-dev.txt`, plus `.python-version` (3.12) yang dipakai `setup-python` di CI.
- Struktur konsisten dengan kontrak data v1.2.0 yang dipakai `api` dan `web`, `cleaning_log.csv` sebagai audit trail, split intent anti-leakage berbasis cluster, dan notebook EDA tersimpan lengkap dengan output.

**Masalah**

Tidak ada temuan terbuka dari sisi tooling, CI, atau secret.

---

## Lintas Repository

| # | Temuan | Dampak |
| - | ------ | ------ |
| X1 | **8 PR sejak 16 Des di-merge tanpa approval:** `web` #41 (fitur feedback per event), #42; `api` #35 (`deploy.sh`), #36 (urutan event); `ai` #28, #30, #31; `data` #10. PR lain di periode yang sama di-approve. | CI hijau di semuanya. Untuk sisa waktu, usahakan satu review untuk perubahan di `src/` atau `app/`, terutama yang mengubah perilaku di live. |
| X2 | **Branch protection belum aktif.** Ruleset `main` (larang hapus branch dan force push; di `ai` juga wajib 1 approval) sudah ada di keempat repo, tapi `enforcement: disabled`. Karena repo sekarang public, ruleset bisa diaktifkan di plan gratis. | Tidak wajib di H-1, karena wajib approval bisa menghambat merge mendadak. Mengaktifkan aturan larang force push dan hapus `main` aman dan tidak menghambat. |

---

## Kaitan dengan Standar Penilaian

Guidebook **tidak menilai** linter atau CI secara langsung. Namun:

- **Pemenuhan Indikator Teknis (40%)** dan **Penyelesaian Proyek (10%)** meminta *"bukti implementasi dan hasil pengujian"*.
  Badge CI hijau + jumlah test yang lolos adalah bukti yang mudah ditunjukkan saat presentasi. `api` (135 test, 129 di CI), `ai` (346 test), dan `data` (30 test + validasi kontrak + cek reproducibility) sudah punya keduanya. `web` belum punya test (W4) dan mengandalkan uji manual di spreadsheet.
- **Demo ke penilai** memakai situs live, dan ketiga layanan live sama dengan `main`. Chatbot web → `api` → `ai` berjalan end-to-end dengan model dan RAG asli. Bot Telegram (penautan, chat, `/stop`, pengingat H-1, permintaan ulasan H+1, dan klasifikasi balasan) sudah terbukti di produksi. Yang harus dibereskan sebelum demo: event uji di halaman peserta (A11).
- **Dokumentasi (20%)** dan **Peraturan Umum D.2** (README): lihat [audit-readme.md](audit-readme.md).
- **Peraturan Umum D.3** (tidak ada credential di repo): aman. Commit baru sejak 15 Des di semua branch bersih, `.env` tidak ter-track, dan `ai` punya detect-secrets. Ini penting karena keempat repo public.
- **SQ-FS-13** (Git + GitHub): terpenuhi. Alur PR dipakai di semua repo.
