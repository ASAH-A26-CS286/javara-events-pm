# Laporan Kualitas Repository — Javara Events

> Terakhir diperbarui: **15 Desember 2026** (H-5 sebelum tenggat 20 Desember 2026). Tanggal audit tiap repo ada di tabel *Metode*.
> Cakupan: 4 repository di org `ASAH-A26-CS286` — `web`, `api`, `ai`, `data`.
> File ini hanya memuat kondisi terkini. Temuan yang sudah selesai dihapus, dan riwayatnya bisa dilihat di git log.
> Laporan pendamping: [audit-readme.md](audit-readme.md) (kualitas README). README tidak dibahas di file ini.

## Metode

- Yang diaudit adalah **`origin/main`** (kondisi yang akan dilihat penilai), bukan branch lokal.
- Semua tool **benar-benar dijalankan** pada snapshot tersebut, bukan hanya dicek konfigurasinya.
- Kondisi live (Cloud Run) dan status PR terbuka dicek ulang untuk keempat repo pada 14 Des.

| Repo   | Commit yang diaudit                  | Tanggal audit |
| ------ | ------------------------------------ | ------------- |
| `web`  | `c934bd6` (setelah PR #28)           | 15 Des        |
| `api`  | `0990f3e` (+ PR #27 di branch-nya)   | 14 Des        |
| `ai`   | `c5750df` (status PR #18–#20 dicek 14 Des) | 5 Des   |
| `data` | `0e414f3` (main, setelah PR #4)      | 14 Des        |

---

## Ringkasan

✅ sudah baik · ⚠️ ada tapi kurang / berisiko · ❌ belum ada · — tidak relevan

| Aspek                          | web                     | api                           | ai                          | data                      |
| ------------------------------ | ----------------------- | ----------------------------- | --------------------------- | ------------------------- |
| Formatter                      | ✅ Prettier (lolos)      | ✅ Prettier + EditorConfig (lolos) | ✅ ruff format (lolos)  | ❌ (7 dari 7 skrip belum rapi; ada di PR #7) |
| Linter                         | ✅ oxlint (0 error, 3 warning) | ✅ oxlint type-aware, `--deny-warnings` (0 temuan) | ✅ ruff `E,F,I,B,UP` (0 temuan) | ❌ (24 temuan ruff di skrip + 4 di notebook; ada di PR #7) |
| Typecheck                      | ✅ `strict` (lolos)      | ✅ `strict` (lolos)            | ❌ tidak ada mypy/pyright   | ❌                         |
| Pre-commit hook                | ✅ husky + lint-staged + typecheck | ✅ husky + lint-staged (oxlint + prettier) + typecheck | ✅ pre-commit: ruff + detect-secrets | ❌ (ada di PR #7) |
| CI quality gate di PR          | ✅ format + lint + typecheck + build (hijau) | ⚠️ format + lint + typecheck + build (hijau), test belum ikut | ✅ lint + format + pytest (hijau) | ❌ (PR #7 menambahkan, CI-nya hijau) |
| Deploy (CD)                    | ✅ Firebase (main + preview PR), env dari Secrets | ⚠️ live = main `0990f3e` (deploy ulang 14 Des), tapi masih manual dan Telegram belum dikonfigurasi | ⚠️ live di Cloud Run, tapi versi live belum tertelusur ke commit (`deploy.sh` siap, belum di-merge) | — |
| Test otomatis                  | ❌                       | ⚠️ **84 test lolos** (90 di PR #27), belum ada script/CI | ✅ **216 test lolos (±4 detik)** | ⚠️ belum ada test, tapi pipeline terbukti deterministik (re-run identik) |
| Secret hygiene                 | ✅                       | ✅                             | ✅ terbaik (detect-secrets, `SecretStr`) | ✅            |
| Validasi env saat startup      | ⚠️ live sudah mode API, tapi env kosong tetap jatuh ke dummy | ⚠️ hanya `JWT_SECRET` yang fail-fast | ✅ pydantic-settings wajib   | —                         |
| Lockfile & pin versi runtime   | ✅ lock + `.nvmrc` (24) + `engines`, dipakai CI dan Firebase | ✅ lock + `engines: node >=24` + CI/Docker Node 24 | ✅ `uv.lock` + `.python-version` | ⚠️ `requirements.txt` tanpa batas atas, tanpa `.python-version` |
| Konvensi commit                | ✅ Conventional (sejak awal Des) | ✅ Conventional + nomor WBS    | ✅ Conventional              | ✅                         |

**Kesimpulan singkat**

- **Risiko terbesar sekarang: PR siap merge yang menumpuk menjelang tenggat (H-6).** Ada 7 PR terbuka dengan CI hijau dan belum di-review: `ai` #18–#20 (model intent, chat routing, sentimen), `data` #5–#7, dan `api` #27. Selama belum di-merge, isinya **tidak terlihat oleh penilai** yang membuka `main`, dan untuk `ai` juga belum bisa di-deploy.
- **`api`** sudah **live dari `main`** (revisi `00002-ttf`, image `0990f3e`, 14 Des). Endpoint admin sekarang menolak request tanpa token (401), login dan Swagger aktif, dan chat web berjalan end-to-end ke `ai`. Yang tersisa: Telegram belum dikonfigurasi di Cloud Run (webhook 503), akun admin di Neon belum diverifikasi lewat login dari situs, test belum dijalankan CI (A1), dan deploy masih manual.
- **`ai`** paling matang dari sisi tooling: satu-satunya yang punya test **dan** CI yang menjalankannya, plus secret scanning dan config yang fail-fast. Namun **versi yang live masih revisi 1 Des** dan belum bisa ditelusuri ke commit (I2). Akibatnya isi #13 (RAG + SLM) belum live, apalagi model intent dan sentimen di #18–#20. `deploy.sh` untuk masalah ini sudah siap tetapi belum di-merge.
- **`web`** tooling lokalnya lengkap, dan sejak API di-deploy ulang, login admin, chat, dan dashboard di situs live **tidak lagi terhalang API**. Sejak PR #29 (14 Des), CI sudah menjadi quality gate penuh dan versi Node di-pin. Yang tersisa: belum ada test dan error boundary, dan **tautan bot Telegram di situs live salah nama** (W6).
- **`data`** sudah jauh lebih baik: PR #2–#4 masuk `main` pada 5–6 Des (kontrak data, dataset bersih, intent, feedback, EDA, knowledge base). Pipeline-nya **terbukti deterministik**: menjalankan ulang kelima skrip menghasilkan CSV yang identik dengan yang di-commit. Yang tersisa adalah tooling: formatter, linter, test, dan CI belum ada di `main`, padahal semuanya sudah disiapkan di PR #7 yang CI-nya hijau.
- **Gap CI quality gate** sekarang tinggal di `data` (selesai begitu PR #7 di-merge) dan test `api` yang belum ikut CI (A1). `web` sudah tertutup lewat PR #29. Pre-commit hook bisa dilewati (`--no-verify`, atau anggota yang belum `npm install`/`pre-commit install`), jadi CI adalah satu-satunya penjaga yang pasti.
- **Pelajaran dari `ai` (5 Des):** main sempat merah ±1 jam karena PR lama di-merge dengan hasil CI dari base lama. Sebelum merge PR yang sudah berumur, **update/rebase ke main dan tunggu CI hijau lagi**. Ini berlaku untuk PR bertumpuk di `ai`: #19 dan #20 ber-base ke branch #18, jadi merge #18 dulu, ubah base #19 dan #20 ke `main`, lalu tunggu CI hijau sebelum merge keduanya.

> Catatan: per 14 Des **keempat repo sudah public**. Ini disengaja agar penilai capstone bisa membuka dan menilai repo.
> Dampaknya, **branch protection sekarang bisa diaktifkan** (API membalas `Branch not protected`, bukan lagi `HTTP 403` seperti saat repo private), tapi di keempat repo belum dipasang.
> Selama belum dipasang, CI tidak bisa *memblokir* merge, jadi tim tetap perlu sepakat: **jangan merge PR yang CI-nya merah, dan jangan push langsung ke main.**
> Karena repo terbuka untuk umum, credential di riwayat git juga ikut terlihat. Riwayat `web` dan `api` sudah dipindai (14 Des, termasuk token bot Telegram dan URL Neon) dan bersih.

---

## Detail per Repository

### 1. `javara-events-web` (React 19 + Vite 8 + TS)

> Hasil di checkout bersih `c934bd6` (Node 24): `format:check` ✅ · `lint` ✅ (0 error, 3 warning) · `typecheck` ✅ · `build` ✅ · `npm audit --omit=dev` ✅ 0 kerentanan. Run CI dan Firebase di main ✅ (±30 dan ±39 detik).

**Yang sudah baik**

- Prettier + `prettier-plugin-tailwindcss`. `format:check` lolos.
- oxlint (plugin react, typescript, oxc) dengan `rules-of-hooks: error`. Hasilnya **0 error, 3 warning**:
  - `react(set-state-in-effect)` di `src/components/Layout.tsx:44` (warning di `Pendaftar.tsx` sudah hilang)
  - `react(only-export-components)` di `src/lib/auth.tsx:24` dan `:89` (hanya berpengaruh ke fast refresh)
- TypeScript `strict`, `noUnusedLocals`, `noUnusedParameters`. `tsc -b` lolos.
- Pre-commit menjalankan `lint-staged` (oxlint --fix + prettier), lalu `typecheck`.
- **CI quality gate** (`.github/workflows/ci.yml`, PR #29): format → lint → typecheck → build, di setiap PR dan push ke main. Memakai `concurrency` cancel, `permissions: contents: read`, timeout 10 menit, `HUSKY: 0`, dan sengaja tanpa secret.
- **Versi Node di-pin**: `.nvmrc` (24) dipakai `setup-node` di CI dan kedua workflow Firebase (plus cache npm). `engines` di `package.json` (`^20.19.0 || >=22.12.0`) mengikuti syarat Vite 8.
- CD ke Firebase Hosting: deploy otomatis saat merge ke main, plus preview channel di setiap PR.
- **Build produksi sudah mode API** (PR #27). Workflow membaca `VITE_API_URL` dan `VITE_USE_DUMMY` dari Secrets repo. Bundle di `asah-a26-cs286.web.app` sudah memanggil `javara-events-api-…run.app/api/v1` dan tidak lagi memuat akun dummy. Fallback `??` diganti `||` supaya env kosong dari CI tidak menjadi string kosong. Sejak API di-deploy ulang (14 Des), endpoint login admin, chat, dan dashboard sudah tersedia. Alur login dari situs live belum diverifikasi.
- Code splitting per rute, `lenis`/`axios` di-lazy-load, dan hero AVIF untuk mobile (PR #20).
- Semua commit sejak awal Desember memakai Conventional Commits, dan semua perubahan lewat PR (#6–#29). PR #28 di-rebase ke main setelah #29 masuk, dan CI hijau di commit terakhirnya sebelum di-merge.
- `.env` dan folder skill agen (`.agents/`, `.claude/`) di-ignore, `.env.example` ada.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| W4 | Belum ada test dan belum ada React Error Boundary. Router memakai `<BrowserRouter>` + `lazy()`, jadi `errorElement` tidak tersedia dan perlu komponen error boundary sendiri di sekitar `<Suspense>`. | Satu error render membuat seluruh halaman blank. Risikonya bertambah sejak code splitting: tab yang dibuka sebelum deploy baru akan gagal memuat chunk lama dan langsung blank. Relevan untuk SQ-FS-10. |
| W6 | **Nama bot Telegram salah.** Workflow membaca `vars.VITE_TELEGRAM_BOT`, tapi nilainya disimpan sebagai **Secret**, dan tidak ada satu pun repo Variable. Akibatnya build memakai fallback `JavaraEventBot`. Bot yang benar-benar ada di Telegram adalah **`javara_events_a26_bot`** ("Javara Events Assistant", dicek 14 Des). `JavaraEventBot` tidak ada. `src/lib/registrasi.ts:51` juga meng-hardcode `JavaraEventBot` (mode dummy). | Tombol *Tanya lewat Telegram* di Beranda dan halaman Sukses (situs live) membuka bot yang tidak ada. Perbaikan: buat **Variable** `VITE_TELEGRAM_BOT=javara_events_a26_bot` (bukan Secret), hapus Secret-nya, lalu ganti fallback di 4 file kode. |
| W7 | Default kode masih `VITE_USE_DUMMY !== 'false'` (8 file), jadi env yang kosong atau salah ketik diam-diam menyalakan dummy. | Risiko kecil karena W1 sudah ditutup lewat Secrets. Cukup diketahui saja, terutama jika Secret `VITE_USE_DUMMY` diubah atau dihapus. |

### 2. `javara-events-api` (Express 5 + Prisma 7 + Joi + TS 7)

> Hasil di checkout bersih `0990f3e`: `format:check` ✅ · `lint` ✅ (0 temuan) · `typecheck` ✅ · `build` ✅ · test ✅ **84 lolos** (±1 detik, `npx tsx --test tests/*.test.ts` dengan env dari `.env.example`). Di branch PR #27: **90 lolos**. Semua run CI sejak 9 Des ✅ (±25 detik).
> Live di Cloud Run (14 Des): revisi `javara-events-api-00002-ttf`, dibuat **14 Des**, image tag `0990f3e` (= `main`). Revisi lama `00001-b69` (`35f6826`, 2 Des) disimpan untuk rollback.
> Uji live: `/health`, `/events`, `/docs/` 200 · `/auth/login` (kredensial salah) 401 · `/events/:id/registrations`, `POST /events`, `/dashboard/summary`, `/feedbacks` tanpa token 401 · `POST /chat` 200 (±4 detik, lewat `ai`) · `POST /telegram/webhook` 503.

**Yang sudah baik**

- Prettier + `.editorconfig`. `format:check` lolos.
- **oxlint type-aware** (`oxlint-tsgolint`, jadi tidak terhalang TS 7) dengan kategori `correctness: error`, plugin `typescript, node, promise, import, unicorn`, plus `no-floating-promises` dan `no-misused-promises`. Dijalankan dengan `--deny-warnings`, hasilnya **0 temuan**.
- `tsconfig.typecheck.json` ikut mengecek `prisma/*.ts` dan `prisma.config.ts`. Typecheck lolos, dan tidak ada `any` di `src/` (±8.400 baris).
- **Test unit `node:test` + `tsx`**: 84 test di 8 file (auth admin, serializer event, pendaftaran + Telegram, chat, promo draft + GCS, dashboard/feedback, sentimen, job Telegram). Semua dependensi luar (Prisma, AI, GCS, Telegram) diganti fake, jadi tidak butuh database.
- Pengamanan di kode sudah bertambah: rate limit di login, chat web (10/menit), chat Telegram, generate AI, dan generate promo; webhook Telegram dan endpoint job *fail-closed* jika secret kosong; `JWT_SECRET` wajib saat startup.
- Pre-commit: lint-staged (oxlint `--fix` + prettier), lalu typecheck.
- **CI quality gate** (`.github/workflows/ci.yml`): format → lint → typecheck → build, di setiap PR dan push ke main. Memakai `setup-node` Node 24 + cache npm, `concurrency` cancel, `permissions: contents: read`, dan timeout 10 menit.
- Node di-pin: `engines: node >=24`, sama dengan CI dan Dockerfile.
- Arsitektur berlapis yang rapi (routes → controllers → services → validators), dengan katalog `AppError` dan global error handler.
- **Dockerfile multi-stage**: target `runtime` + `migrate`, `USER node`, `--omit=dev`, `.dockerignore` yang ketat (tanpa `.env`, `.git`, docs). `cloudbuild.yaml` men-tag image dengan SHA commit agar bisa di-rollback.
- Graceful shutdown untuk SIGTERM Cloud Run (`server.close` + timeout 8 detik).
- Swagger UI + OpenAPI 3 di `/api/v1/docs`.
- Migrasi Prisma ter-commit, `docker-compose.yml` untuk Postgres lokal.
- Commit mengikuti Conventional Commits + nomor WBS, dan semua perubahan lewat PR. Ke-13 PR sejak 3 Des (#11–#26) di-merge setelah CI hijau.
- PR #27 (README, `docs/architecture.md`, `docs/deployment.md`, script `test` dan `db:seed:sync`): CI hijau, bisa di-merge tanpa konflik, **belum di-review**.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| A3 | **Live sudah sama dengan main, tapi belum lengkap.** Deploy ulang 14 Des (`0990f3e`) menutup masalah utama: endpoint admin terlindungi dan fitur #11–#26 sudah live. Yang belum: (1) env `TELEGRAM_*` belum dipasang, jadi webhook membalas 503 (*fail-closed*, sesuai desain) dan bot Telegram belum bisa didemokan; (2) belum terbukti ada akun admin di Neon (`npm run db:seed:admin`); (3) job migrate tidak dijalankan ulang (aman, karena tidak ada migrasi baru sejak `35f6826`); (4) CD belum ada, jadi setiap merge berikutnya perlu deploy manual. | Sebelum demo: login dari situs live, buat secret Telegram lalu deploy ulang dengan `TELEGRAM_*`, dan daftarkan webhook bot. Saat deploy ulang, kirim **semua** env/secret karena `--set-env-vars`/`--set-secrets` mengganti seluruh daftar. |
| A1 | **Test sudah ada, tapi belum jadi bukti otomatis.** Di main belum ada script `test` (baru ditambahkan di PR #27), dan `ci.yml` tidak menjalankan test. Test juga butuh env, karena `src/config/env.ts` langsung melempar error jika `JWT_SECRET` kosong saat di-import. | Klaim "90/90 lulus" di README hanya hasil lokal. Perbaikan: setelah PR #27 masuk, tambah langkah `npm test` di `ci.yml` dengan env `JWT_SECRET: ci-only` (CI `api` sudah punya `DATABASE_URL` dummy). Badge CI hijau lalu sekaligus membuktikan test. |
| A2 | **Validasi env baru sebagian.** `JWT_SECRET` fail-fast (sejak `a18ee27`), tapi `DATABASE_URL` dan `AI_INTERNAL_API_KEY` masih jatuh ke `""`, dan variabel baru (`GCS_BUCKET`, `TELEGRAM_*`, `INTERNAL_JOB_KEY`) juga tidak dicek saat startup. Branch `feat/env-validation` (`30a6a71`) masih belum di-PR dan sudah tertinggal dari main (belum mengenal variabel-variabel baru). | Deploy dengan env yang kurang baru ketahuan saat fitur dipakai, bukan saat startup (contoh: Telegram di A3). Untuk tenggat ini cukup pakai checklist env di `docs/deployment.md` (PR #27) saat deploy. Branch lama bisa ditutup. |
| A4 | `cors()` masih membuka semua origin, dan belum ada `helmet`. Rate limit sudah ada di endpoint yang rawan (lihat *Yang sudah baik*). | Masih wajar untuk capstone, tapi sebaiknya origin dibatasi ke domain Firebase sebelum demo. |
| A5 | Folder skill agen (`.agents/`, `.claude/`, `.cursor/`, `.devin/`, 8 file) masih ter-commit di main. | Repo yang sudah public terlihat kotor. Repo `web` sudah membersihkan hal yang sama. |
| A7 | `npm audit --omit=dev` (dicek ulang 14 Des): masih 4 kerentanan (1 critical `cross-spawn`, 3 high `effect`). Semuanya **transitif dari Prisma CLI** (`prisma` → `@prisma/config`/`@prisma/dev`). `cross-spawn` hanya berdampak di Windows, `effect` adalah ReDoS di fitur yang tidak dipakai saat runtime API. | Risiko nyata rendah. `npm audit fix --force` akan downgrade ke Prisma 6, jadi **jangan dijalankan**. Tunggu rilis Prisma berikutnya. |
| A8 | Swagger UI di `/api/v1/docs` aktif di produksi (berbeda dengan `ai` yang mematikan `/docs` di produksi). | Berguna saat demo ke penilai, dan sejak 14 Des sudah bisa dibuka di live. README PR #27 sudah menautkannya. |
| A9 | `.env.example` masih memakai `TELEGRAM_BOT_USERNAME="javara_events_bot"`, padahal bot yang ada adalah `javara_events_a26_bot` (README PR #27 sudah benar). Contoh deep-link di `src/docs/openapi.ts:343` juga memakai nama lama. | Anggota yang menyalin `.env.example` akan menghasilkan deep-link ke bot yang tidak ada. |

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
| I1 | **Tiga PR model siap, tapi belum di-merge (dicek 14 Des).** #18 (model intent `tfidf-logreg-v1`, WBS 6.4.1) sudah di-rebase ke main: CI hijau, tidak konflik, dan dokumentasi OpenAPI dari `8c81580` tetap utuh. #19 (chat routing, WBS 6.4.2) dan #20 (sentimen `tfidf-logreg-sentiment-v1`, WBS 9.2.1) juga hijau, tapi **ber-base ke branch #18**, bukan ke main. Ketiganya belum di-review. | Ini model yang menggantikan mock (butir *Main Quest*). Urutan merge: #18 → ubah base #19 dan #20 ke `main` → tunggu CI hijau → merge → deploy `ai` (I2). |
| I2 | **Versi live belum tertelusur.** Revisi `javara-events-ai-00004-bw8` di-deploy manual (`gcloud run deploy --source`) pada 1 Des, sebelum #13, #15, dan #16 masuk main, dan image-nya tidak di-tag SHA commit. Deploy `--source` dari laptop juga ikut meng-upload file yang tidak di-track. **Perbaikan sudah siap** di branch `chore/deploy-script` (belum di-commit/PR): `deploy.sh` hanya mau jalan dari `origin/main` yang bersih dan CI-nya hijau, hanya meng-upload file yang di-commit (`git archive`), men-tag image dengan SHA, lalu memastikan `/health` melaporkan `commit` yang sama. Dry run di `c5750df` lolos. | Sampai script ini di-merge dan dipakai, belum bisa dipastikan commit mana yang didemokan, dan isi #13 dan #15 belum live. |
| I3 | `/health` di live: `intent`, `sentiment`, dan `rag_index` semuanya `false`. Indeks `rag/chroma/` belum dibangun. Knowledge base-nya sekarang **sudah ada** di `data` (`data/knowledge-base/`, masuk main 5 Des). | Wajar untuk sekarang, tapi `info_javara` akan selalu jatuh ke template. Indeks harus dibangun, **di-commit**, lalu ikut di-deploy sebelum demo (`deploy.sh` hanya membawa file yang di-commit). |
| I4 | Tidak ada type checker (mypy/pyright/ty), padahal kode sudah penuh type hint. | Opsional. Pydantic sudah menutup validasi di boundary. |
| I5 | Kecil: `ci.yml` di main belum memakai `permissions: contents: read` dan `timeout-minutes` (`api` sudah). **Perbaikan sudah siap** di branch `chore/deploy-script`, bersama `deploy.sh` (I2): `permissions: contents: read` + `timeout-minutes: 10`. | Hapus temuan ini setelah PR-nya di-merge. |

### 4. `javara-events-data` (skrip Python + CSV sintetis)

> Hasil di checkout bersih `0e414f3` (Python 3.13, ruff 0.17.7): `ruff check` (rule default) ❌ **24 temuan** di `scripts/` + 4 di notebook · `ruff format --check` ❌ **7 dari 7 skrip** · re-run 5 skrip (`generate_synthetic_data`, `clean_data`, `generate_intent_dataset`, `generate_feedback_dataset`, `assess_data`) ✅ exit 0, dan **CSV hasilnya identik** dengan yang di-commit (beda hanya di line ending dan timestamp `cleaning_log.csv`) · scan credential ✅ bersih.

**Kondisi main:** PR #2 (kontrak data + dataset bersih + intent), #3 (EDA, prototipe dashboard, knowledge base), dan #4 (dataset feedback/sentimen) masuk pada 5–6 Des. Isi `main`: `contracts/`, `data/{raw,clean,intent,sentiment,knowledge-base}`, `docs/` (kamus data, laporan assessment/cleaning/EDA/feedback), 1 notebook EDA, `outputs/` (tabel dan figur EDA, data prototipe dashboard), dan 7 skrip (±4.600 baris).

**Yang sudah baik**

- Struktur rapi dan konsisten dengan kontrak data v1.2.0 yang dipakai `api` dan `web`.
- **Reproducible dan terbukti**: generator memakai `random.seed(42)`, dan hasil re-run identik dengan data di repo. `cleaning_log.csv` menjadi audit trail pembersihan.
- `assess_data.py` memeriksa aturan status, kronologi, dan konsistensi lokasi. Hasil pada data bersih: 0 pelanggaran.
- Split intent anti-leakage berbasis cluster (relevan untuk SQ-DS-B04), dan dataset sentimen dengan split 80:20.
- Notebook EDA tersimpan lengkap dengan output (7 dari 7 cell sudah dijalankan berurutan), jadi bisa dibaca penilai tanpa menjalankan ulang.
- README 214 baris dengan pernyataan bahwa data bersifat sintetis (WBS 12.2.3).
- Semua commit memakai Conventional Commits + nomor WBS, dan perubahan masuk lewat PR.

**Masalah**

| # | Temuan | Dampak |
| - | ------ | ------ |
| D2 | **Tooling belum ada di main.** Tidak ada formatter, linter, pre-commit, atau CI. ruff (rule default) menemukan **24 temuan** di skrip (8 urutan import, 4 komentar `noqa` tak terpakai, sisanya penyederhanaan kecil; 19 bisa diperbaiki otomatis) dan 4 di notebook (2 import tak terpakai). **7 dari 7 skrip** belum terformat. **Perbaikan sudah siap** di PR #7 (ruff, pytest, `validate_data_contract.py`, test determinisme, `.pre-commit-config.yaml`, `ci.yml`): CI hijau, belum di-review. | Merge PR #7 sekaligus menutup D3 dan D4. Satu-satunya repo yang belum punya CI selain `web`. |
| D3 | `requirements.txt` memakai `>=` tanpa batas atas, dan belum ada `.python-version` (PR #7 menambahkannya). | Hasil notebook EDA bisa berbeda antar-anggota jika versi pandas berbeda. |
| D4 | Belum ada test otomatis atau validasi bahwa `data/clean/*` sesuai `data_contract.json`. Determinisme baru terbukti lewat re-run manual (audit ini). | Ditutup oleh PR #7. Badge CI + test determinisme menjadi bukti pengujian yang kuat untuk DS. |
| D5 | Salinan lokal di laptop ini usang: `main` *behind 13*, dan branch `feat/wbs-1.1.4-data-contract` *ahead 10, behind 8* (branch ini sudah di-merge lewat PR #2). | Jangan push dari salinan lokal ini. Jalankan `git checkout main && git pull`, lalu hapus branch lokal yang sudah di-merge. |
| D6 | PR #5 (temuan WBS 5.3.3) dan #6 (pipeline sentimen WBS 9.1.1–9.1.3, 15 file) terbuka sejak 10–12 Des, belum di-review dan belum menjalankan CI (CI baru ada setelah PR #7 masuk). | Isinya bagian dari *Main Quest* DS. Merge PR #7 dulu, lalu update #5 dan #6 ke main supaya ikut dicek CI sebelum di-merge. |

---

## Kaitan dengan Standar Penilaian

Guidebook **tidak menilai** linter atau CI secara langsung. Namun:

- **Pemenuhan Indikator Teknis (40%)** dan **Penyelesaian Proyek (10%)** meminta *"bukti implementasi dan hasil pengujian"*.
  Badge CI hijau + jumlah test yang lolos adalah bukti yang mudah ditunjukkan saat presentasi. `ai` sudah punya keduanya (216 test di CI). `api` sudah punya badge CI hijau dan 84–90 test, tinggal memasukkan test ke CI (A1). `data` mendapatkan keduanya begitu PR #7 di-merge.
- **Demo ke penilai** memakai situs live. Sejak 14 Des API live sudah sama dengan `main`, jadi alur admin dan chatbot web bisa didemokan setelah login admin terverifikasi. Ada dua yang belum: bot Telegram (A3 `api`), dan model intent/sentimen yang baru di PR `ai` sementara versi `ai` yang live masih revisi 1 Des (I1, I2).
- **Dokumentasi (20%)** dan **Peraturan Umum D.2** (README): lihat [audit-readme.md](audit-readme.md).
- **Peraturan Umum D.3** (tidak ada credential di repo): sudah aman. `.env` tidak ter-track di keempat repo, dan `ai` punya detect-secrets. Ini makin penting karena keempat repo sekarang public.
- **SQ-FS-13** (Git + GitHub): sudah terpenuhi. Alur PR sudah dipakai di semua repo.
