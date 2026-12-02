# Laporan Kualitas Repository — Javara Events

> Terakhir diperbarui: **3 Desember 2026** (H-17 sebelum tenggat 20 Desember 2026). Tanggal audit tiap repo ada di tabel *Metode*.
> Cakupan: 4 repository di org `ASAH-A26-CS286` — `web`, `api`, `ai`, `data`.
> File ini hanya memuat kondisi terkini. Temuan yang sudah selesai dihapus, dan riwayatnya bisa dilihat di git log.
> Laporan pendamping: [audit-readme.md](audit-readme.md) (kualitas README). README tidak dibahas di file ini.

## Metode

- Yang diaudit adalah **`origin/main`** (kondisi yang akan dilihat penilai), bukan branch lokal.
  Untuk `data`, `main` hampir kosong, jadi branch PR #2 (`feat/wbs-1.1.4-data-contract`) juga diaudit.
- Semua tool **benar-benar dijalankan** pada snapshot tersebut, bukan hanya dicek konfigurasinya.

| Repo   | Commit yang diaudit                  | Tanggal audit |
| ------ | ------------------------------------ | ------------- |
| `web`  | `7db55e2`                            | 2 Des         |
| `api`  | `7bb03ed`                            | 3 Des         |
| `ai`   | `383f65c`                            | 2 Des         |
| `data` | `da21365` (main) + `a5e7074` (PR #2) | 2 Des         |

---

## Ringkasan

✅ sudah baik · ⚠️ ada tapi kurang / berisiko · ❌ belum ada · — tidak relevan

| Aspek                          | web                     | api                           | ai                          | data (PR #2)              |
| ------------------------------ | ----------------------- | ----------------------------- | --------------------------- | ------------------------- |
| Formatter                      | ✅ Prettier (lolos)      | ✅ Prettier + EditorConfig (lolos) | ✅ ruff format (lolos)  | ❌ (4 file belum rapi)     |
| Linter                         | ✅ oxlint (0 error, 4 warning) | ✅ oxlint type-aware, `--deny-warnings` (0 temuan) | ⚠️ ruff, rule default saja  | ❌ (13 temuan ruff)        |
| Typecheck                      | ✅ `strict` (lolos)      | ✅ `strict` (lolos)            | ❌ tidak ada mypy/pyright   | ❌                         |
| Pre-commit hook                | ✅ husky + lint-staged + typecheck | ✅ husky + lint-staged (oxlint + prettier) + typecheck | ✅ pre-commit: ruff + detect-secrets | ❌ |
| CI quality gate di PR          | ⚠️ hanya build          | ✅ format + lint + typecheck + build (hijau) | ❌                           | ❌                         |
| Deploy (CD)                    | ✅ Firebase (main + preview PR) | ⚠️ Dockerfile + Cloud Build di main, belum pernah deploy | ⚠️ Dockerfile saja   | —                         |
| Test otomatis                  | ❌                       | ❌                             | ✅ **153 test lolos (1,2 detik)** | ⚠️ skrip assess, bukan test |
| Secret hygiene                 | ✅                       | ✅                             | ✅ terbaik (detect-secrets, `SecretStr`) | ✅            |
| Validasi env saat startup      | ⚠️ default ke dummy     | ❌ fallback string kosong (fix ada di branch, belum PR) | ✅ pydantic-settings wajib   | —                         |
| Lockfile & pin versi runtime   | ⚠️ lock ada, Node tidak di-pin | ✅ lock + `engines: node >=24` + CI/Docker Node 24 | ✅ `uv.lock` + `.python-version` | ⚠️ `requirements.txt` tanpa pin |
| Konvensi commit                | ⚠️ campur               | ✅ Conventional + nomor WBS    | ✅ Conventional              | ✅                         |

**Kesimpulan singkat**

- **`ai`** paling matang: satu-satunya yang punya test, secret scanning, dan validasi config yang fail-fast.
- **`web`** tooling lokalnya lengkap, tapi CI belum menjalankan lint/format dan build produksi masih memakai data dummy.
- **`api`** sudah punya linter type-aware, CI quality gate, dan Dockerfile/Cloud Build. Gap yang tersisa: **test dan validasi env**. 5 PR fitur yang terbuka juga belum pernah dicek CI.
- **`data`** paling tertinggal: **semua pekerjaan masih di PR #2 yang belum di-merge**, dan belum ada tooling sama sekali.
- **Gap yang sama di `web`, `ai`, `data`: CI quality gate.** `api` sudah punya, jadi `ci.yml`-nya bisa jadi contoh. Pre-commit hook bisa dilewati (`--no-verify`, atau anggota yang belum `npm install`), jadi CI adalah satu-satunya penjaga yang pasti.

> Catatan: **branch protection tidak tersedia** (`HTTP 403`). Repo private di org Free memang tidak mendukungnya, dan guidebook mewajibkan repo private.
> Jadi CI tidak bisa *memblokir* merge. CI hanya memberi tanda ❌ di PR, dan tim perlu sepakat: **jangan merge PR yang CI-nya merah, dan jangan push langsung ke main.**

---

## Detail per Repository

### 1. `javara-events-web` (React 19 + Vite 8 + TS)

**Yang sudah baik**

- Prettier + `prettier-plugin-tailwindcss`. `format:check` lolos.
- oxlint (plugin react, typescript, oxc) dengan `rules-of-hooks: error`. Hasilnya **0 error, 4 warning**:
  - `react(set-state-in-effect)` di `src/components/Layout.tsx:36` dan `src/pages/admin/Pendaftar.tsx:30`
  - `react(only-export-components)` di `src/lib/auth.tsx:24` dan `:84` (hanya berpengaruh ke fast refresh)
- TypeScript `strict`, `noUnusedLocals`, `noUnusedParameters`. `tsc -b` lolos.
- Pre-commit menjalankan `lint-staged` (oxlint --fix + prettier), lalu `typecheck`.
- CD ke Firebase Hosting: deploy otomatis saat merge ke main, plus preview channel di setiap PR. Run terakhir sukses.
- `.env` di-ignore, `.env.example` ada.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| W1 | **Build produksi memakai data dummy.** `VITE_USE_DUMMY !== 'false'` berarti dummy menyala jika env tidak di-set. Workflow CI tidak men-set env apa pun, jadi `VITE_API_URL` juga jatuh ke `http://localhost:3000`. | Saat API sudah live, situs produksi tetap menampilkan dummy, atau memanggil localhost. |
| W2 | CI hanya `npm ci && npm run build`. Typecheck ikut lewat `tsc -b`, tapi `lint` dan `format:check` tidak dijalankan. | Kode yang lolos tanpa hook tidak tertangkap. |
| W3 | Workflow tidak memakai `actions/setup-node`, dan tidak ada `engines`/`.nvmrc`, padahal Vite 8 butuh Node ≥ 20.19 / 22.12. | Build bisa rusak saat image runner GitHub berganti. |
| W4 | Belum ada test dan belum ada React Error Boundary (`errorElement`). | Satu error render membuat seluruh halaman blank. Ini relevan untuk SQ-FS-10. |
| W5 | Commit di main campur gaya (`Implementasi front-end ...` vs `chore: ...`). | Kosmetik. |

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

**Catatan laptop lokal:** folder `docs/local-gcs-dev.md` di salinan lokal belum ter-track. Commit lewat PR jika memang ingin dibagikan ke tim.

### 3. `javara-events-ai` (FastAPI + Gemini + ChromaDB, Python 3.12, uv)

**Yang sudah baik**

- `ruff check` lolos, `ruff format` lolos (64 file).
- **`pytest`: 153 passed dalam 1,2 detik**, dan bisa jalan tanpa `.env` maupun API key asli.
- Pre-commit menjalankan ruff + ruff-format + **detect-secrets** dengan baseline. Ini satu-satunya repo yang punya secret scanning.
- Config memakai `pydantic-settings` dengan `SecretStr` wajib, jadi service gagal start jika key tidak ada (fail-fast). Verifikasi API key memakai `hmac.compare_digest`, sehingga aman dari timing attack.
- Error envelope standar sesuai kontrak, request logging middleware, dan `/docs` dimatikan di produksi.
- `uv.lock` + `.python-version` membuat dependency reproducible.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| I1 | **Tidak ada CI.** Ada 153 test, tapi tidak ada yang menjalankannya otomatis di PR. | Test hanya berguna jika diingat untuk dijalankan. Padahal ini aset terbesar repo ini. |
| I2 | Tidak ada `[tool.ruff]`, jadi hanya rule default (pyflakes + sebagian pycodestyle) yang aktif. | Import tidak terurut (`I`) dan bug umum (`B`) tidak terdeteksi. |
| I3 | Tidak ada type checker (mypy/pyright/ty), padahal kode sudah penuh type hint. | Opsional. Pydantic sudah menutup validasi di boundary. |
| I4 | Dockerfile: `uv:latest` tidak di-pin dan container berjalan sebagai **root**. | Build bisa berubah tanpa sengaja, dan praktik ini kurang aman. Perbaikannya 2 baris. |
| I5 | Branch lokal `feat/image-compose` punya 6 file yang belum di-commit. | Pastikan masuk PR. |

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
  Badge CI hijau + jumlah test yang lolos adalah bukti yang mudah ditunjukkan saat presentasi. `api` sudah punya badge CI hijau, tinggal test-nya (A1).
- **Dokumentasi (20%)** dan **Peraturan Umum D.2** (README): lihat [audit-readme.md](audit-readme.md).
- **Peraturan Umum D.3** (tidak ada credential di repo): sudah aman. `.env` tidak ter-track di keempat repo, dan `ai` punya detect-secrets.
- **SQ-FS-13** (Git + GitHub): sudah terpenuhi. Alur PR sudah dipakai di semua repo.
