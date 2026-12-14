# Laporan Kualitas Repository — Javara Events

> Terakhir diperbarui: **14 Desember 2026** (H-6 sebelum tenggat 20 Desember 2026). Tanggal audit tiap repo ada di tabel *Metode*.
> Cakupan: 4 repository di org `ASAH-A26-CS286` — `web`, `api`, `ai`, `data`.
> File ini hanya memuat kondisi terkini. Temuan yang sudah selesai dihapus, dan riwayatnya bisa dilihat di git log.
> Laporan pendamping: [audit-readme.md](audit-readme.md) (kualitas README). README tidak dibahas di file ini.

## Metode

- Yang diaudit adalah **`origin/main`** (kondisi yang akan dilihat penilai), bukan branch lokal.
  Untuk `data`, `main` hampir kosong, jadi branch PR #2 (`feat/wbs-1.1.4-data-contract`) juga diaudit.
- Semua tool **benar-benar dijalankan** pada snapshot tersebut, bukan hanya dicek konfigurasinya.

| Repo   | Commit yang diaudit                  | Tanggal audit |
| ------ | ------------------------------------ | ------------- |
| `web`  | `38779dc` (setelah PR #27)           | 14 Des        |
| `api`  | `7bb03ed`                            | 3 Des         |
| `ai`   | `c5750df` (+ PR #18 di branch-nya) | 5 Des           |
| `data` | `da21365` (main) + `a5e7074` (PR #2) | 2 Des         |

---

## Ringkasan

✅ sudah baik · ⚠️ ada tapi kurang / berisiko · ❌ belum ada · — tidak relevan

| Aspek                          | web                     | api                           | ai                          | data (PR #2)              |
| ------------------------------ | ----------------------- | ----------------------------- | --------------------------- | ------------------------- |
| Formatter                      | ✅ Prettier (lolos)      | ✅ Prettier + EditorConfig (lolos) | ✅ ruff format (lolos)  | ❌ (4 file belum rapi)     |
| Linter                         | ✅ oxlint (0 error, 3 warning) | ✅ oxlint type-aware, `--deny-warnings` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) | ❌ (13 temuan ruff)        |
| Typecheck                      | ✅ `strict` (lolos)      | ✅ `strict` (lolos)            | ❌ tidak ada mypy/pyright   | ❌                         |
| Pre-commit hook                | ✅ husky + lint-staged + typecheck | ✅ husky + lint-staged (oxlint + prettier) + typecheck | ✅ pre-commit: ruff + detect-secrets | ❌ |
| CI quality gate di PR          | ⚠️ hanya build          | ✅ format + lint + typecheck + build (hijau) | ✅ lint + format + pytest (hijau) | ❌                   |
| Deploy (CD)                    | ✅ Firebase (main + preview PR), env dari Secrets | ⚠️ Dockerfile + Cloud Build di main, belum pernah deploy | ⚠️ live di Cloud Run, tapi versi live belum tertelusur ke commit (`deploy.sh` siap, belum di-merge) | — |
| Test otomatis                  | ❌                       | ❌                             | ✅ **216 test lolos (±4 detik)** | ⚠️ skrip assess, bukan test |
| Secret hygiene                 | ✅                       | ✅                             | ✅ terbaik (detect-secrets, `SecretStr`) | ✅            |
| Validasi env saat startup      | ⚠️ live sudah mode API, tapi env kosong tetap jatuh ke dummy | ❌ fallback string kosong (fix ada di branch, belum PR) | ✅ pydantic-settings wajib   | —                         |
| Lockfile & pin versi runtime   | ⚠️ lock ada, Node tidak di-pin | ✅ lock + `engines: node >=24` + CI/Docker Node 24 | ✅ `uv.lock` + `.python-version` | ⚠️ `requirements.txt` tanpa pin |
| Konvensi commit                | ✅ Conventional (sejak awal Des) | ✅ Conventional + nomor WBS    | ✅ Conventional              | ✅                         |

**Kesimpulan singkat**

- **`ai`** paling matang: satu-satunya yang punya test **dan** CI yang menjalankannya, plus secret scanning dan validasi config yang fail-fast. PR #13 (RAG + SLM) sudah masuk. Yang tersisa: **PR #18 (model intent) masih tertahan** karena CI merah dan konflik, dan **versi yang live di Cloud Run belum bisa ditelusuri ke commit**. Script `deploy.sh` untuk menutup masalah kedua sudah siap di branch `chore/deploy-script`.
- **`web`** tooling lokalnya lengkap dan **situs live sudah memanggil API Cloud Run** (PR #27). Yang tersisa: CI belum menjalankan lint/format, belum ada test dan error boundary, dan **tautan bot Telegram di situs live kemungkinan salah nama** (W6).
- **`api`** sudah punya linter type-aware, CI quality gate, dan Dockerfile/Cloud Build. Gap yang tersisa: **test dan validasi env**. 5 PR fitur yang terbuka juga belum pernah dicek CI.
- **`data`** paling tertinggal: **semua pekerjaan masih di PR #2 yang belum di-merge**, dan belum ada tooling sama sekali.
- **Gap yang sama di `web` dan `data`: CI quality gate.** `api` dan `ai` sudah punya, jadi `ci.yml` keduanya bisa jadi contoh (`ai` untuk repo Python seperti `data`). Pre-commit hook bisa dilewati (`--no-verify`, atau anggota yang belum `npm install`/`pre-commit install`), jadi CI adalah satu-satunya penjaga yang pasti.
- **Pelajaran dari `ai` (5 Des):** main sempat merah ±1 jam karena PR lama di-merge dengan hasil CI dari base lama. Sebelum merge PR yang sudah berumur, **update/rebase ke main dan tunggu CI hijau lagi**.

> Catatan: per 14 Des **keempat repo sudah public**. Ini disengaja agar penilai capstone bisa membuka dan menilai repo.
> Dampaknya, **branch protection sekarang bisa diaktifkan** (API membalas `Branch not protected`, bukan lagi `HTTP 403` seperti saat repo private), tapi di keempat repo belum dipasang.
> Selama belum dipasang, CI tidak bisa *memblokir* merge, jadi tim tetap perlu sepakat: **jangan merge PR yang CI-nya merah, dan jangan push langsung ke main.**
> Karena repo terbuka untuk umum, credential di riwayat git juga ikut terlihat. Riwayat `web` sudah dipindai (14 Des) dan bersih.

---

## Detail per Repository

### 1. `javara-events-web` (React 19 + Vite 8 + TS)

> Hasil di checkout bersih `38779dc`: `format:check` ✅ · `lint` ✅ (0 error, 3 warning) · `typecheck` ✅ · `build` ✅ (±0,6 detik) · `npm audit --omit=dev` ✅ 0 kerentanan. Semua run Firebase sejak 11 Des ✅ (±35 detik).

**Yang sudah baik**

- Prettier + `prettier-plugin-tailwindcss`. `format:check` lolos.
- oxlint (plugin react, typescript, oxc) dengan `rules-of-hooks: error`. Hasilnya **0 error, 3 warning**:
  - `react(set-state-in-effect)` di `src/components/Layout.tsx:44` (warning di `Pendaftar.tsx` sudah hilang)
  - `react(only-export-components)` di `src/lib/auth.tsx:24` dan `:89` (hanya berpengaruh ke fast refresh)
- TypeScript `strict`, `noUnusedLocals`, `noUnusedParameters`. `tsc -b` lolos.
- Pre-commit menjalankan `lint-staged` (oxlint --fix + prettier), lalu `typecheck`.
- CD ke Firebase Hosting: deploy otomatis saat merge ke main, plus preview channel di setiap PR.
- **Build produksi sudah mode API** (PR #27). Workflow membaca `VITE_API_URL` dan `VITE_USE_DUMMY` dari Secrets repo. Bundle di `asah-a26-cs286.web.app` sudah memanggil `javara-events-api-…run.app/api/v1` (HTTP 200) dan tidak lagi memuat akun dummy. Fallback `??` diganti `||` supaya env kosong dari CI tidak menjadi string kosong.
- Code splitting per rute, `lenis`/`axios` di-lazy-load, dan hero AVIF untuk mobile (PR #20).
- Semua commit sejak awal Desember memakai Conventional Commits, dan semua perubahan lewat PR (#6–#27).
- `.env` dan folder skill agen (`.agents/`, `.claude/`) di-ignore, `.env.example` ada.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| W2 | CI hanya `npm ci && npm run build`. Typecheck ikut lewat `tsc -b`, tapi `lint` dan `format:check` tidak dijalankan. Workflow juga belum memakai `permissions`, `timeout-minutes`, dan `concurrency`. | Kode yang lolos tanpa hook tidak tertangkap. `ci.yml` milik `api` bisa disalin hampir apa adanya. |
| W3 | Workflow tidak memakai `actions/setup-node`, dan tidak ada `engines`/`.nvmrc`, padahal Vite 8 butuh Node ≥ 20.19 / 22.12. | Build bisa rusak saat image runner GitHub berganti. |
| W4 | Belum ada test dan belum ada React Error Boundary. Router memakai `<BrowserRouter>` + `lazy()`, jadi `errorElement` tidak tersedia dan perlu komponen error boundary sendiri di sekitar `<Suspense>`. | Satu error render membuat seluruh halaman blank. Risikonya bertambah sejak code splitting: tab yang dibuka sebelum deploy baru akan gagal memuat chunk lama dan langsung blank. Relevan untuk SQ-FS-10. |
| W6 | **Nama bot Telegram tidak cocok.** Workflow membaca `vars.VITE_TELEGRAM_BOT`, tapi nilainya disimpan sebagai **Secret**, dan tidak ada satu pun repo Variable. Akibatnya build memakai fallback `JavaraEventBot`. BE (`.env.example` dan contoh OpenAPI) memakai `javara_events_bot`. `src/lib/registrasi.ts:51` juga meng-hardcode `JavaraEventBot` (mode dummy). | Tombol *Tanya lewat Telegram* di Beranda dan halaman Sukses (situs live) kemungkinan membuka bot yang salah. Perbaikan: pastikan username bot dengan BE, buat **Variable** `VITE_TELEGRAM_BOT` (bukan Secret), hapus Secret-nya, lalu samakan fallback di kode. |
| W7 | Default kode masih `VITE_USE_DUMMY !== 'false'` (8 file), jadi env yang kosong atau salah ketik diam-diam menyalakan dummy. | Risiko kecil karena W1 sudah ditutup lewat Secrets. Cukup diketahui saja, terutama jika Secret `VITE_USE_DUMMY` diubah atau dihapus. |

### 2. `javara-events-api` (Express 5 + Prisma 7 + Joi + TS 7)

> Hasil menjalankan tool di checkout bersih: `format:check` ✅ · `lint` ✅ (0 temuan) · `typecheck` ✅ · `build` ✅. Run CI terakhir di main: ✅ 40 detik.

**Yang sudah baik**

- Prettier + `.editorconfig`. `format:check` lolos.
- **oxlint type-aware** (`oxlint-tsgolint`, jadi tidak terhalang TS 7) dengan kategori `correctness: error`, plugin `typescript, node, promise, import, unicorn`, plus `no-floating-promises` dan `no-misused-promises`. Dijalankan dengan `--deny-warnings`, hasilnya **0 temuan**.
- `tsconfig.typecheck.json` ikut mengecek `prisma/*.ts` dan `prisma.config.ts`. Typecheck lolos, dan tidak ada `any` di `src/` (±1.700 baris).
- Pre-commit: lint-staged (oxlint `--fix` + prettier), lalu typecheck.
- **CI quality gate** (`.github/workflows/ci.yml`): format → lint → typecheck → build, di setiap PR dan push ke main. Memakai `setup-node` Node 24 + cache npm, `concurrency` cancel, `permissions: contents: read`, dan timeout 10 menit.
- Node di-pin: `engines: node >=24`, sama dengan CI dan Dockerfile.
- Arsitektur berlapis yang rapi (routes → controllers → services → validators), dengan katalog `AppError` dan global error handler.
- **Dockerfile multi-stage**: target `runtime` + `migrate`, `USER node`, `--omit=dev`, `.dockerignore` yang ketat (tanpa `.env`, `.git`, docs). `cloudbuild.yaml` men-tag image dengan SHA commit agar bisa di-rollback.
- Graceful shutdown untuk SIGTERM Cloud Run (`server.close` + timeout 8 detik).
- Swagger UI + OpenAPI 3 di `/api/v1/docs`.
- Migrasi Prisma ter-commit, `docker-compose.yml` untuk Postgres lokal.
- Commit mengikuti Conventional Commits + nomor WBS, dan semua perubahan lewat PR.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| A1 | **Tidak ada test.** | Tidak ada "bukti pengujian" untuk backend. Bobot ini masuk ke kriteria 40% + 10% di standar penilaian. |
| A2 | **`src/config/env.ts` di main tidak memvalidasi env.** `JWT_SECRET`, `DATABASE_URL`, dan `AI_INTERNAL_API_KEY` jatuh ke `""`. Perbaikannya sudah di-push di branch `feat/env-validation` (`30a6a71`, Joi), tapi **belum dibuka PR-nya**. | Salah konfigurasi di Cloud Run baru ketahuan saat request pertama, bukan saat startup. Ini juga syarat aman sebelum deploy pertama. |
| A3 | Dockerfile + Cloud Build sudah di main, tapi image-nya **belum pernah dibangun/deploy** ke GCP (lihat `infra-gcp.md`). | Belum terbukti image-nya jalan di Cloud Run. |
| A4 | `cors()` membuka semua origin. Belum ada `helmet` dan rate limit, padahal `RATE_LIMIT_EXCEEDED` sudah ada di katalog error. | Masih wajar untuk capstone, tapi sebaiknya origin dibatasi ke domain Firebase sebelum demo. |
| A5 | Folder skill agen (`.agents/`, `.claude/`, `.cursor/`, `.devin/`, 8 file) masih ter-commit di main. | Repo terlihat kotor. Repo `web` sudah membersihkan hal yang sama. |
| A6 | **Kelima PR terbuka belum pernah dicek CI** (#11, #12, #13, #14, #18: "no checks reported"). Semuanya dibuat/di-push sebelum `ci.yml` masuk main, dan workflow hanya terpicu oleh push baru. | Review masih tanpa bukti otomatis. Saya simulasi merge tiap PR ke main lalu menjalankan semua cek: **#11, #12, #13, #18 lolos** format/lint/typecheck. **#14 konflik di `src/app.ts`**. |
| A7 | `npm audit --omit=dev`: 4 kerentanan (1 critical `cross-spawn`, 3 high `effect`). Semuanya **transitif dari Prisma CLI** (`prisma` → `@prisma/config`/`@prisma/dev`). `cross-spawn` hanya berdampak di Windows, `effect` adalah ReDoS di fitur yang tidak dipakai saat runtime API. | Risiko nyata rendah. `npm audit fix --force` akan downgrade ke Prisma 6, jadi **jangan dijalankan**. Tunggu rilis Prisma berikutnya. |
| A8 | Swagger UI di `/api/v1/docs` juga aktif di produksi (berbeda dengan `ai` yang mematikan `/docs` di produksi). | Untuk capstone ini justru berguna saat demo ke penilai. Cukup diketahui saja, tidak perlu diubah. |

### 3. `javara-events-ai` (FastAPI + Gemini + ChromaDB, Python 3.12, uv)

> Hasil di `c5750df`: `ruff check` ✅ (0 temuan) · `ruff format --check` ✅ · `pytest` ✅ **216 passed** · run CI di main ✅ 24 detik. `detect-secrets` ✅ (0 temuan, diperiksa di `8c81580`).

**Yang sudah baik**

- **CI quality gate** (`.github/workflows/ci.yml`, PR #16): `uv sync --frozen` → `ruff check` → `ruff format --check` → `pytest`, di setiap PR dan push ke main. Memakai `setup-uv` dengan cache dan `concurrency` cancel.
- ruff dengan rule `E, F, I, B, UP` (import order, bug umum, sintaks modern). `E501` diabaikan dengan alasan tertulis di `pyproject.toml`.
- **`pytest`: 216 test**, bisa jalan tanpa `.env` maupun API key asli (provider Gemini dan SLM diganti fake). `tests/test_openapi.py` ikut menjaga contoh di skema OpenAPI tetap valid terhadap kontrak.
- Pre-commit menjalankan ruff + ruff-format + **detect-secrets** dengan baseline. Ini satu-satunya repo yang punya secret scanning.
- Config memakai `pydantic-settings` dengan `SecretStr` wajib, jadi service gagal start jika key tidak ada (fail-fast). Verifikasi API key memakai `hmac.compare_digest`, sehingga aman dari timing attack.
- Error envelope standar sesuai kontrak, request logging middleware, dan `/docs` dimatikan saat `ENVIRONMENT=production`.
- **Dockerfile**: `uv` di-pin (`0.12.8`), container berjalan sebagai user non-root `app`, `uv sync --frozen --no-dev`, dan layer dependency dipisah dari kode.
- `uv.lock` + `.python-version` membuat dependency reproducible.
- Rantai jawaban `info_javara` (SLM → Gemini → template) dan script deploy SLM (`slm/deploy.sh`) sudah di main lewat PR #13.
- Service sudah **live** di Cloud Run (`/health` 200, lihat `infra-gcp.md`).

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| I1 | **PR #18 (model intent `tfidf-logreg-v1`, WBS 6.4.1) belum bisa di-merge.** CI merah karena `ruff format` (3 file belum rapi). PR ini juga **konflik dengan main** di `app/api/routes/intent.py`, `pyproject.toml`, dan `uv.lock`. Sembilan test OpenAPI yang gagal di PR ini berasal dari base-nya (`2130927`, main saat masih merah), dan sudah diperbaiki di main (`8c81580`). | Ini model pertama yang menggantikan mock (butir *Main Quest*). Perbaikan: rebase ke main, saat menyelesaikan konflik `intent.py` **pertahankan dokumentasi OpenAPI dari `8c81580`**, lalu `uv lock` dan `uv run ruff format .`. |
| I2 | **Versi live belum tertelusur.** Revisi `javara-events-ai-00004-bw8` di-deploy manual (`gcloud run deploy --source`) pada 1 Des, sebelum #13, #15, dan #16 masuk main, dan image-nya tidak di-tag SHA commit. Deploy `--source` dari laptop juga ikut meng-upload file yang tidak di-track. **Perbaikan sudah siap** di branch `chore/deploy-script` (belum di-commit/PR): `deploy.sh` hanya mau jalan dari `origin/main` yang bersih dan CI-nya hijau, hanya meng-upload file yang di-commit (`git archive`), men-tag image dengan SHA, lalu memastikan `/health` melaporkan `commit` yang sama. Dry run di `c5750df` lolos. | Sampai script ini di-merge dan dipakai, belum bisa dipastikan commit mana yang didemokan, dan isi #13 dan #15 belum live. |
| I3 | `/health` di live: `intent`, `sentiment`, dan `rag_index` semuanya `false`. Indeks `rag/chroma/` belum dibangun karena knowledge base dari `data` belum tersedia. | Wajar untuk sekarang, tapi `info_javara` akan selalu jatuh ke template. Indeks harus dibangun, **di-commit**, lalu ikut di-deploy sebelum demo (`deploy.sh` hanya membawa file yang di-commit). |
| I4 | Tidak ada type checker (mypy/pyright/ty), padahal kode sudah penuh type hint. | Opsional. Pydantic sudah menutup validasi di boundary. |
| I5 | Kecil: `ci.yml` di main belum memakai `permissions: contents: read` dan `timeout-minutes` (`api` sudah). **Perbaikan sudah siap** di branch `chore/deploy-script`, bersama `deploy.sh` (I2): `permissions: contents: read` + `timeout-minutes: 10`. | Hapus temuan ini setelah PR-nya di-merge. |

### 4. `javara-events-data` (skrip Python + CSV sintetis)

**Kondisi main:** hanya `README.md` (1 baris), `.gitignore`, dan 1 dokumen metrik.
**Seluruh pekerjaan (kontrak data, skrip, dataset, laporan) masih di PR #2** yang belum di-merge sejak 22 November.

**Yang sudah baik (di PR #2)**

- Struktur rapi (`contracts/`, `data/raw|clean|intent`, `docs/`, `scripts/`).
- Reproducible: `random.seed(42)`, deterministik, dan ada `cleaning_log.csv` sebagai audit trail.
- Split intent yang anti-leakage berbasis cluster. Ini relevan untuk SQ-DS-B04.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| D1 | **PR #2 belum di-merge**, padahal statusnya sudah **APPROVED** dan bisa di-merge. Akibatnya `main` praktis kosong. | Penilai melihat main. Repo `api` juga sudah mengambil CSV dari branch ini. |
| D2 | Tidak ada formatter, linter, atau pre-commit. `ruff` (rule default) menemukan **13 masalah**, dan **4 dari 4 skrip** belum terformat. | Kualitas skrip (2.807 baris) tidak terjaga. |
| D3 | `requirements.txt` memakai `>=` tanpa batas atas, tanpa `.python-version`. Skripnya sendiri hanya memakai stdlib. | Notebook EDA nanti bisa berbeda hasil antar-anggota. |
| D4 | Tidak ada CI atau validasi otomatis bahwa `data/clean/*` sesuai `data_contract.json`. | Opsional, tapi menjadi bukti pengujian yang kuat untuk DS. |
| D5 | Branch lokal di laptop ini *ahead 10, behind 8* dari remote, karena remote sudah di-rebase. | Jangan push dari salinan lokal ini. Lakukan `git reset --hard origin/feat/wbs-1.1.4-data-contract` dulu. |

---

## Kaitan dengan Standar Penilaian

Guidebook **tidak menilai** linter atau CI secara langsung. Namun:

- **Pemenuhan Indikator Teknis (40%)** dan **Penyelesaian Proyek (10%)** meminta *"bukti implementasi dan hasil pengujian"*.
  Badge CI hijau + jumlah test yang lolos adalah bukti yang mudah ditunjukkan saat presentasi. `ai` sudah punya keduanya (216 test di CI). `api` sudah punya badge CI hijau, tinggal test-nya (A1).
- **Dokumentasi (20%)** dan **Peraturan Umum D.2** (README): lihat [audit-readme.md](audit-readme.md).
- **Peraturan Umum D.3** (tidak ada credential di repo): sudah aman. `.env` tidak ter-track di keempat repo, dan `ai` punya detect-secrets. Ini makin penting karena keempat repo sekarang public.
- **SQ-FS-13** (Git + GitHub): sudah terpenuhi. Alur PR sudah dipakai di semua repo.
