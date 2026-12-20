# Infrastruktur GCP — Javara Events

Peta resource Google Cloud yang dipakai capstone Javara. File ini diimpor ke `CLAUDE.md` setiap repo kode, jadi tulis **fakta infrastruktur yang menetap saja**, ringkas. Resource sementara (job sekali jalan, image lama, versi secret nonaktif) tidak dicatat di sini.

> **Snapshot, bukan sumber kebenaran.** Terakhir diverifikasi lewat `gcloud` pada **19 Des 2026** untuk ketiga service Cloud Run, Cloud Run job, Cloud Scheduler, daftar Secret Manager, Artifact Registry, bucket, daftar service account, API aktif, dan workflow Firebase. Label sentimen feedback di DB production dicek lewat `GET /api/v1/feedbacks` pada **17 Des 2026**. IAM level project dan grant per secret terakhir dicek **14–15 Des 2026**. Service `javara-events-api` (revisi dan env) dicek ulang pada **20 Des 2026** setelah env grup admin dipasang. Sebelum mengubah resource, cek kondisi live dengan perintah di bagian [Verifikasi kondisi live](#verifikasi-kondisi-live). Jika ada perubahan, perbarui file ini.
>
> **Jangan pernah menulis nilai secret di sini** (API key, password, token, isi `DATABASE_URL`). Cukup nama secret-nya.

## Identitas project

| Item | Nilai |
|---|---|
| Project ID | `asah-a26-cs286` |
| Project number | `625892590530` |
| Region default | `asia-southeast2` (Jakarta) |
| Firebase project | sama (`asah-a26-cs286`) |
| Org GitHub | `ASAH-A26-CS286` |

Selalu sertakan `--project=asah-a26-cs286 --region=asia-southeast2` di perintah `gcloud`. Mesin lain bisa punya project default yang berbeda.

## Peta layanan

```
Website (Firebase Hosting) ──REST /api/v1──▶ javara-events-api (Cloud Run)
                                               │  ├─▶ PostgreSQL (Neon, via secret database-url)
                                               │  ├─▶ Cloud Storage: javara-events-content
                                               │  └─X-API-Key─▶ javara-events-ai (Cloud Run)
                                                                  ├─▶ Gemini API (AI Studio key)
                                                                  └┄ID token┄▶ javara-events-slm (Cloud Run, privat; nonaktif sejak 16 Des)
```

| Komponen | Repo | Platform | Status | URL |
|---|---|---|---|---|
| Front-end | `javara-events-web` | Firebase Hosting | ✅ Live | https://asah-a26-cs286.web.app |
| Back-end | `javara-events-api` | Cloud Run service `javara-events-api` + job `javara-events-api-migrate` dan `javara-events-api-seed` | ✅ Live, publik (revisi `00007-4qg`, image `55c7e37` = `main`, 20 Des: hanya tambah env grup admin) | https://javara-events-api-ks6ykc5vqa-et.a.run.app |
| AI service | `javara-events-ai` | Cloud Run `javara-events-ai` | ✅ Live (`ENVIRONMENT=staging`, revisi `00010-p7s`, image `1e45dbb` = `main`, model intent & sentimen dan index RAG termuat, SLM nonaktif) | https://javara-events-ai-ks6ykc5vqa-et.a.run.app |
| SLM (Ollama) | `javara-events-ai` (subfolder) | Cloud Run `javara-events-slm` | ⏸️ Ada, privat, tapi tidak dipanggil (terlalu lambat di CPU, lihat di bawah) | https://javara-events-slm-ks6ykc5vqa-et.a.run.app |
| Database | `javara-events-api` | Neon PostgreSQL | ✅ Skema termigrasi lewat job migrate | — |
| Scheduler H-1/H+1 | `javara-events-api` | Cloud Scheduler | ✅ 2 job: `javara-reminder-h1` dan `javara-feedback-h1`, `0 9 * * *` Asia/Jakarta, region `asia-southeast2`, `POST` ke `/api/v1/internal/jobs/<job>`. Jalan otomatis pertama 19 Des 09.00 WIB: keduanya `200`, tanpa log gagal kirim | — |
| Bot Telegram | `javara-events-api` | Telegram Bot API → webhook `/api/v1/telegram/webhook` | ✅ Aktif sejak 17 Des. Balasan ulasan sampai ke klasifikasi sentimen (webhook `200` → `ai /predict-sentiment` `200`, 19 Des 04.49 WIB). Webhook menolak request tanpa secret dengan 401. Eskalasi `hubungi_admin` ke grup admin ✅ aktif sejak 20 Des (diuji: pesan peserta muncul di grup admin) | `@javara_events_a26_bot` |

Setiap service juga punya URL alias berformat `https://<service>-625892590530.asia-southeast2.run.app`. Dokumen dan konfigurasi tim memakai URL `-ks6ykc5vqa-et` di atas.

## Cloud Run

### `javara-events-ai`
- Image: `asia-southeast2-docker.pkg.dev/asah-a26-cs286/cloud-run-source-deploy/javara-events-ai:<commit>` (dibangun `deploy.sh` lewat `gcloud builds submit`; env `GIT_SHA` = commit). Live (dicek 19 Des): revisi `javara-events-ai-00010-p7s`, commit `1e45dbb` (= `main`, PR #31), 100% traffic, traffic mengikuti revisi terbaru.
- Resource: 1 vCPU, **1 GiB** (dinaikkan dari 512 MiB pada 18 Des), concurrency 80, timeout 300 dtk, startup CPU boost
- **Memori minimal 1 GiB.** Sejak compositing poster Pillow, 512 MiB habis saat `/generate-image` (log 18 Des: "Memory limit of 512 MiB exceeded" 2 kali dari ±11 panggilan, 1 berakhir `500`). `deploy.sh` mempertahankan setelan resource service, jadi jangan turunkan memori lewat `--memory`.
- **Request bersamaan:** compositing punya jatah 3 dtk (`IMAGE_COMPOSE_TIMEOUT_SECONDS`, default `3.0`). Uji 18 Des: 3 request `/generate-image` sekaligus (6 poster di 1 vCPU) melewati jatah itu, termasuk percobaan ulang dengan background bawaan, sehingga ketiganya `500`. Satu request per waktu berhasil (3/3, 10–16 dtk). Saat demo jangan generate di beberapa tab sekaligus, dan lakukan satu generate pemanasan. Jika perlu lebih tahan beban: `--cpu=2` atau naikkan env tersebut (total tetap di bawah `image_deadline_seconds` 42 dtk).
- **Deploy uji `--no-traffic` + tag mengunci traffic** ke revisi lama. Deploy `main` berikutnya hanya membuat revisi *Retired* tanpa traffic (terjadi 18 Des: `00009-78v` dari `main` tidak menerima traffic, produksi tetap di `00007-gh6`). Setelah uji lewat URL tag, jalankan `gcloud run services update-traffic javara-events-ai --project=$P --region=$R --to-latest`, lalu `--remove-tags <tag>`, dan cek bahwa `status.traffic` menunjukkan `latestRevision: true`.
- Service account runtime: `javara-events-ai@asah-a26-cs286.iam.gserviceaccount.com`
- Akses: ingress `all`, invoker `allUsers`. Endpoint dilindungi di level aplikasi oleh header `X-API-Key` (`INTERNAL_API_KEY`).
- Env var:

  | Nama | Sumber |
  |---|---|
  | `ENVIRONMENT` | plain: `staging` |
  | `LOG_LEVEL` | plain: `INFO` |
  | `GEMINI_API_KEY` | secret `gemini-api-key:latest` |
  | `INTERNAL_API_KEY` | secret `internal-api-key:latest` |
  | `SLM_USE_ID_TOKEN` | plain: `true` (memanggil SLM pakai ID token SA) |
  | `SLM_MODEL` | plain: `gemma4:e2b` |
  | `GIT_SHA` | plain: commit image (diisi `deploy.sh`), saat ini `1e45dbb` |

  `ANTHROPIC_API_KEY` hanya ada di `.env` lokal, tidak di Cloud Run (fitur Claude sedang ditahan).

### `javara-events-slm`
- Image: `.../cloud-run-source-deploy/javara-events-slm:gemma4-e2b-<sha>` (model Ollama ikut di dalam image, ±7,2 GB)
- Resource: 4 vCPU, 16 GiB (dinaikkan dari 8 GiB per 16 Des; `slm/deploy.sh` masih `8Gi`), concurrency 4, timeout 120 dtk, startup CPU boost, tanpa GPU, max instance 1
- Service account runtime: default compute SA `625892590530-compute@developer.gserviceaccount.com`
- Akses: invoker **hanya** `serviceAccount:javara-events-ai@...`. Tidak bisa dipanggil dari luar, termasuk dari laptop. Untuk uji lokal, pakai Ollama lokal.
- ⏸️ Per 16 Des **tidak dipakai**: env `SLM_URL` dihapus dari `javara-events-ai`, jadi `info_javara` langsung dijawab Gemini (±1–3,5 dtk lewat BE). Alasannya: di 8 GiB instance mati karena melebihi batas memori; setelah dinaikkan ke 16 GiB (revision `00002-686`), model termuat tapi satu jawaban RAG butuh ±75 dtk (prompt 1.358 token ±35 token/dtk, jawaban ±8,7 token/dtk), jauh di atas batas SLM 17 dtk. Untuk mengaktifkan lagi, set `SLM_URL` ke URL service ini.

### `javara-events-api`
Deploy rutin memakai `javara-events-api/deploy.sh` (PR #35): hanya dari `origin/main` yang bersih dan CI-nya hijau, build 2 image bertag SHA, jalankan job migrate, ganti **image saja** di service, lalu smoke test dan cetak perintah rollback. Membuat service dan job dari nol, seeding, webhook, dan rotasi secret ada di `javara-events-api/docs/deployment.md`. Bagian ini hanya mencatat **keadaan** resource dan catatan yang tidak ada di kedua berkas itu. Jangan salin ulang perintah deploy ke sini.

- **Artefak per deploy**: dua image dari satu `Dockerfile`, keduanya di-tag commit SHA agar bisa rollback ke image yang dikenal.

  | Image (di `cloud-run-source-deploy`) | Target Docker | Dijalankan sebagai | Fungsi |
  |---|---|---|---|
  | `javara-events-api` | `runtime` (default) | Cloud Run **service** `javara-events-api`, port 8080 | API `/api/v1/...` |
  | `javara-events-api-migrate` | `migrate` | Cloud Run **job** `javara-events-api-migrate` | `prisma migrate deploy` lalu selesai |
  | `javara-events-api-seed` | **tidak ada di `Dockerfile`** | Cloud Run **job** `javara-events-api-seed` | `npm run db:seed` (lihat butir *Seed data*) |

  Migrasi sengaja dipisah dari start container: beberapa instance yang start bersamaan tidak boleh berebut mengubah skema.
- **Resource**: 1 vCPU, 512 MiB, concurrency 80, timeout 300 dtk, startup CPU boost, `--max-instances=2` (batasi biaya dan koneksi DB; tiap instance membuka pool hingga 10).
- **Service account runtime** (service dan job): `javara-events-api@asah-a26-cs286.iam.gserviceaccount.com`. Selalu pakai `--service-account`; tanpa itu Cloud Run memakai default compute SA yang punya `roles/editor`.
- **Revisi live**: `javara-events-api-00007-4qg` (20 Des, `gcloud run services update --update-env-vars` untuk menambah `TELEGRAM_ADMIN_GROUP_CHAT_ID`), image `55c7e37` (= `main`, PR #36, di-deploy dengan `deploy.sh` 19 Des 05.52 WIB sebagai revisi `00006-fk5`; job migrate dengan image yang sama sukses). Image `c739c5d` (17 Des) dan `35f6826` (2 Des) disimpan untuk rollback.
- **Akses**: ingress `all`, invoker `allUsers` (publik). Endpoint admin terlindungi JWT (tanpa token membalas 401, dicek 19 Des). Swagger `/api/v1/docs` aktif di produksi (HTTP 200, dicek 19 Des).
- **Env var**:

  | Nama | Sumber | Terpasang di Cloud Run |
  |---|---|---|
  | `PORT` | diset Cloud Run (8080), jangan diisi manual | ✅ |
  | `NODE_ENV` | `production`, dari image | ✅ |
  | `AI_SERVICE_URL` | plain: URL `javara-events-ai` | ✅ |
  | `DATABASE_URL` | secret `database-url:latest` (service **dan** job) | ✅ |
  | `AI_INTERNAL_API_KEY` | secret `internal-api-key:latest` | ✅ |
  | `JWT_SECRET` | secret `jwt-secret:latest` | ✅ |
  | `GCS_BUCKET` | plain: `javara-events-content` (lokal: `javara-events-content-dev`) | ✅ |
  | `INTERNAL_JOB_KEY` | secret `internal-job-key:latest` (autentikasi endpoint job yang dipanggil Cloud Scheduler) | ✅ |
  | `TELEGRAM_BOT_TOKEN`, `TELEGRAM_WEBHOOK_SECRET` | secret `telegram-bot-token:latest`, `telegram-webhook-secret:latest` | ✅ (sejak 17 Des) |
  | `TELEGRAM_BOT_USERNAME` | plain: `javara_events_a26_bot` | ✅ |
  | `TELEGRAM_ADMIN_GROUP_CHAT_ID` | plain, opsional (eskalasi ke grup admin). Grup biasa, bukan supergroup: bila grup diubah jadi supergroup, `chat_id` berganti ke format `-100…` dan env ini harus diperbarui. Bot harus tetap jadi anggota grup | ✅ (sejak 20 Des) |
  | `WEB_BASE_URL` | plain, default kode `https://asah-a26-cs286.web.app` | — (pakai default) |

  `deploy.sh` tidak menyentuh env. Jika memakai `gcloud run deploy` dengan `--set-env-vars`/`--set-secrets` (mis. untuk menambah env), opsi itu mengganti seluruh daftar, jadi selalu kirim semuanya.
- **Deploy dan rollback**: `deploy.sh` mencetak perintah rollback ke revisi sebelumnya. Dua catatan yang belum ada di repo:
  - Revisi lama masih melayani traffic selama migrasi, jadi migrasi harus kompatibel dengan kode lama (hapus kolom di rilis berikutnya, bukan sekaligus).
  - Rollback revisi **tidak** memundurkan migrasi yang sudah jalan.
- **Membuat service dari nol**: perintah `gcloud run deploy` di `docs/deployment.md` tidak memuat `--max-instances=2` dan setelan resource. Tambahkan sendiri (lihat butir *Resource*).
- **Seed data**: Cloud Run job `javara-events-api-seed` (image `javara-events-api-seed:0990f3e`, perintah `npm run db:seed`, SA `javara-events-api`, secret `database-url`, `jwt-secret`, `internal-api-key`; terakhir dijalankan 14 Des). Image ini membawa CSV seed. `docs/deployment.md` menyatakan target seed **sengaja tidak dibangun** dari `Dockerfile`/`cloudbuild.yaml`, jadi seeding ulang dilakukan dari laptop: `npm run db:seed:sync` lalu `npm run db:seed`. Bukan bagian dari deploy rutin.
- **Akun admin**: dibuat dengan `npm run db:seed:admin` memakai `ADMIN_PASSWORD` sementara di shell, **tidak** disimpan di Secret Manager (sesuai `docs/deployment.md`). Login admin di produksi berfungsi (respons `200`, terakhir 19 Des).
- **Label sentimen feedback**: seluruh 5.318 feedback di DB production diklasifikasi `tfidf-logreg-sentiment-v1` lewat backfill ulang dari laptop pada 17 Des (`npm run db:backfill:sentiment -- --force`, env `DATABASE_URL`, `AI_SERVICE_URL`, `AI_INTERNAL_API_KEY` dari secret di atas). Hasilnya 50,9% positif. Sebelum itu semua label berasal dari mock classifier (`confidence` tepat 0.85/0.55, 100% positif), karena backfill pertama dijalankan sebelum model asli di-deploy. Tanpa `--force`, backfill hanya mengisi baris yang `sentiment`-nya kosong. Jadi jalankan ulang dengan `--force` setiap kali model sentimen diganti, lalu cek `modelUsed` di ringkasan output.

## Secret Manager

| Secret | Label `service` | Dipakai oleh | Env var | Accessor |
|---|---|---|---|---|
| `gemini-api-key` | `ai` | `javara-events-ai` | `GEMINI_API_KEY` | SA `javara-events-ai` |
| `internal-api-key` | `shared` | `javara-events-ai` (verifikasi), `javara-events-api` (kirim) | `INTERNAL_API_KEY` / `AI_INTERNAL_API_KEY` | SA `javara-events-ai`, SA `javara-events-api` |
| `database-url` | `api` | `javara-events-api` (service + job migrate) | `DATABASE_URL` | SA `javara-events-api` |
| `jwt-secret` | `api` | `javara-events-api` | `JWT_SECRET` | SA `javara-events-api` |
| `internal-job-key` | `api` | `javara-events-api` (verifikasi), Cloud Scheduler (kirim, nilainya disalin ke header job saat dibuat; rotasi secret = perbarui header kedua job) | `INTERNAL_JOB_KEY` | SA `javara-events-api` |
| `telegram-bot-token` | `api` | `javara-events-api` | `TELEGRAM_BOT_TOKEN` | SA `javara-events-api` |
| `telegram-webhook-secret` | `api` | `javara-events-api` | `TELEGRAM_WEBHOOK_SECRET` | SA `javara-events-api` |

- `database-url` berisi connection string Neon **direct** (host tanpa `-pooler`, tetap `sslmode=require`). `prisma migrate deploy` tidak andal lewat pooler, dan job migrate memakai URL yang sama dengan service.
- Mengganti nilai `jwt-secret` membuat semua token admin yang sudah terbit tidak berlaku.

Konvensi:
- Nama secret **kebab-case** dengan label `service=<ai|api|shared>`.
- `AI_INTERNAL_API_KEY` di api **harus** memakai secret yang sama, `internal-api-key`. Jangan buat secret kedua dengan nilai salinan.
- Beri `secretAccessor` per secret ke SA yang membutuhkan, bukan di level project.
- Ubah nilai dengan `gcloud secrets versions add <name> --data-file=-`, bukan hapus lalu buat ulang (menghapus secret juga menghapus grant aksesnya).
- Membaca nilai (`gcloud secrets versions access`) hanya jika benar-benar perlu. Jangan tampilkan di output, tulis ke file, atau commit.

## Cloud Storage

| Bucket | Lokasi | Kegunaan |
|---|---|---|
| `javara-events-content` | `ASIA` (multi-region) | Gambar promosi PNG (`drafts/<event_id>/...`). Privat: public access prevention `enforced`, uniform access. Soft delete 7 hari. SA `javara-events-api` punya `storage.objectAdmin` di bucket ini. |
| `javara-events-content-dev` | `asia-southeast2` | Uji lokal developer (upload + signed URL) lewat impersonation SA `javara-events-api-dev`. Panduan langkahnya **belum ada** di repo api (`docs/local-gcs-dev.md` yang dulu dirujuk tidak pernah dibuat). Privat (PAP `enforced`, uniform access), soft delete mati, label `service=api, env=dev`. Hanya SA `javara-events-api-dev` yang punya `objectAdmin`. Lifecycle: objek dihapus otomatis setelah 7 hari. |

Bucket lain (`run-sources-asah-a26-cs286-asia-southeast2`, `asah-a26-cs286_cloudbuild`, `625892590530-global-cloudbuild-logs`) dibuat otomatis oleh Cloud Run source deploy dan Cloud Build. Jangan dipakai untuk data aplikasi.

Akses gambar dari front-end memakai **signed URL berumur pendek (±15 menit)**, dibuat oleh `javara-events-api`. Di Cloud Run tidak ada file key, jadi SA runtime api butuh `roles/iam.serviceAccountTokenCreator` pada dirinya sendiri (untuk `signBlob`) dan `roles/storage.objectAdmin` pada bucket.

## Artifact Registry

| Repo | Format | Lokasi | Isi |
|---|---|---|---|
| `cloud-run-source-deploy` | Docker | asia-southeast2 | Total ±11 GB (dicek 19 Des). `javara-events-ai` (`1e45dbb`, `802c05c`, `9df17aa`, `latest`, tag uji `1e45dbb-poster-12182034`, 1 tanpa tag), `javara-events-slm` (`gemma4-e2b-2bce829`), `javara-events-api` dan `javara-events-api-migrate` (`55c7e37`, `c739c5d`, `0990f3e`, `35f6826`, 1 tanpa tag), `javara-events-api-seed` (`0990f3e`) |

- `javara-events-api/cloudbuild.yaml` mendorong ke repo ini (`_REPOSITORY: cloud-run-source-deploy`). Default `_TAG` masih `latest`. `deploy.sh` selalu mengirim `_TAG=<commit sha>`; jika build manual, kirim sendiri.
- Free tier Artifact Registry hanya 0,5 GB, sedangkan image SLM saja ±7,2 GB. Kelebihannya kena biaya kecil per bulan. Setelah demo, hapus image tanpa tag, tag `latest` lama, dan tag uji. Simpan minimal satu tag SHA sebelumnya untuk rollback.

## Service account

| SA | Kegunaan | Role penting |
|---|---|---|
| `javara-events-ai@asah-a26-cs286.iam.gserviceaccount.com` | Runtime `javara-events-ai` | secretAccessor (`gemini-api-key`, `internal-api-key`), invoker `javara-events-slm` |
| `javara-events-api@asah-a26-cs286.iam.gserviceaccount.com` | Runtime service + job `javara-events-api` | secretAccessor per secret (`database-url`, `jwt-secret`, `internal-api-key`, `internal-job-key`, `telegram-bot-token`, `telegram-webhook-secret`; 3 terakhir dicek 19 Des). Tanpa role level project. `storage.objectAdmin` di bucket `javara-events-content`, `serviceAccountTokenCreator` pada dirinya sendiri (signed URL) |
| `javara-events-api-dev@asah-a26-cs286.iam.gserviceaccount.com` | Dipakai developer lewat impersonation (ADC lokal) untuk menguji Cloud Storage | `storage.objectAdmin` hanya di bucket `javara-events-content-dev`. Tanpa role level project. `serviceAccountTokenCreator` di SA ini: Bardana |
| `625892590530-compute@developer.gserviceaccount.com` | Default compute; runtime `javara-events-slm` | `roles/editor` + secretAccessor level project (terlalu luas; idealnya SLM pakai SA sendiri tanpa role) |
| `github-action-1445854558@asah-a26-cs286.iam.gserviceaccount.com` | GitHub Actions `javara-events-web` → Firebase Hosting | firebasehosting.admin, run.viewer, dll. Key disimpan di GitHub secret `FIREBASE_SERVICE_ACCOUNT_ASAH_A26_CS286` |
| `firebase-adminsdk-fbsvc@...` | Firebase Admin SDK (otomatis) | — |
| `ais-gemini-key-...@625892590530.iam.gserviceaccount.com` | Dibuat AI Studio ("Caption Generator") untuk Gemini API key | — |

## Firebase Hosting (front-end)
- Site: `asah-a26-cs286` → https://asah-a26-cs286.web.app
- Config: `javara-events-web/firebase.json` (SPA rewrite `** → /index.html`, cache aset immutable).
- CI/CD: merge ke `main` → deploy `live`; setiap PR → preview channel (`.github/workflows/firebase-hosting-*.yml`).
- Env build dibaca workflow `firebase-hosting-merge.yml`: `VITE_API_URL` dan `VITE_USE_DUMMY` dari **Secrets** repo, `VITE_TELEGRAM_BOT` (`javara_events_a26_bot`) dari **Variables** repo. Bundle live (dicek 19 Des) memanggil `https://javara-events-api-625892590530.asia-southeast2.run.app/api/v1`, yaitu URL alias service yang sama.

## CI/CD back-end (`javara-events-api`)
- **CI** (`.github/workflows/ci.yml`): `prisma generate`, format, lint (oxlint), typecheck, test, build di setiap PR dan push ke `main`.
- **Branch protection belum aktif.** Ruleset `main` sudah ada di keempat repo, tapi `enforcement: disabled`. Karena repo public sejak 14 Des, ruleset bisa diaktifkan di plan gratis. Aturan tim tetap: jangan merge PR yang CI-nya merah.
- **CD belum ada**; deploy manual dari laptop, tapi tertelusur lewat `deploy.sh` (alurnya sama dengan rencana CD: build image tag SHA → job migrate → deploy service → smoke test). Rencana CD: jalankan alur yang sama dari GitHub Actions saat merge ke `main`.
- Login GitHub Actions ke GCP untuk CD memakai **Workload Identity Federation**, bukan JSON key (berbeda dengan workflow front-end). Butuh workload identity pool + provider untuk repo `ASAH-A26-CS286/javara-events-api`, SA deployer terpisah (`run.admin`, `artifactregistry.writer`, `cloudbuild.builds.editor`, `iam.serviceAccountUser` pada SA `javara-events-api`), dan API `sts.googleapis.com`. Belum ada satu pun.
- Syarat sebelum CD diaktifkan: file migrasi di setiap PR di-review karena migrasi berjalan otomatis dan tidak bisa dibatalkan.

## API yang aktif
Aktif: Cloud Run, Artifact Registry, Cloud Build, Secret Manager, Cloud Storage, Cloud Scheduler, Generative Language (Gemini), Firebase (Hosting, Auth/Identity Toolkit), IAM Credentials, Logging, Monitoring, Trace, Pub/Sub, BigQuery.

**Belum aktif** (perlu diaktifkan sebelum dipakai, dicek 19 Des): `sts.googleapis.com` (Workload Identity Federation untuk CD). `sqladmin.googleapis.com` hanya perlu jika pindah dari Neon ke Cloud SQL. Dua workload identity pool `*.system.id.goog` yang muncul di `gcloud iam workload-identity-pools list` adalah pool sistem bawaan Google, bukan pool untuk GitHub Actions.

## Aturan untuk agent
- Perintah baca (`list`, `describe`, `logs read`) boleh langsung dijalankan.
- **Minta konfirmasi dulu** sebelum aksi yang mengubah resource, menambah biaya, atau sulit dibatalkan: `deploy`, `delete`, membuat Cloud SQL, mengaktifkan API, mengubah IAM, membuat atau mengganti versi secret.
- Billing aktif dan semua tim berbagi kuota gratis Cloud Run. SLM (4 vCPU, 16 GiB) adalah konsumen terbesar, jadi jangan set `min-instances > 0` tanpa persetujuan.
- Setelah mengubah infrastruktur, perbarui file ini (bagian terkait + tanggal verifikasi). Resource sementara tidak perlu dicatat, tetapi hapus setelah tidak dipakai.

## Verifikasi kondisi live

```bash
P=asah-a26-cs286
R=asia-southeast2
AR=cloud-run-source-deploy
IMAGE=$R-docker.pkg.dev/$P/$AR

gcloud run services list --project=$P
gcloud run jobs list --project=$P --region=$R
gcloud scheduler jobs list --project=$P --location=$R                    # LAST_ATTEMPT_TIME + CODE kosong = sukses
gcloud secrets list --project=$P
gcloud storage buckets list --project=$P
gcloud artifacts repositories list --project=$P
gcloud iam service-accounts list --project=$P
gcloud services list --enabled --project=$P
gcloud run services describe javara-events-api --project=$P --region=$R  # env, secret, SA, image tag
gcloud run services describe javara-events-ai --project=$P --region=$R --format='yaml(status.traffic)'  # revisi mana yang menerima traffic
curl -s -o /dev/null -w '%{http_code}\n' -X POST https://javara-events-api-ks6ykc5vqa-et.a.run.app/api/v1/telegram/webhook  # 401 = Telegram aktif (secret terpasang), 503 = belum dikonfigurasi
gcloud secrets get-iam-policy database-url --project=$P                  # siapa yang boleh membaca
gcloud artifacts docker images list $IMAGE --include-tags                 # image + tag SHA
```
