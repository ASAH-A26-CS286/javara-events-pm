# Infrastruktur GCP — Javara Events

Peta resource Google Cloud yang dipakai capstone Javara. File ini diimpor ke `CLAUDE.md` setiap repo kode, jadi tulis **fakta infrastruktur saja**, ringkas.

> **Snapshot, bukan sumber kebenaran.** Terakhir diverifikasi lewat `gcloud` pada **3 Des 2026**. Sebelum mengubah resource, cek kondisi live dengan perintah di bagian [Verifikasi kondisi live](#verifikasi-kondisi-live). Jika ada perubahan, perbarui file ini.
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
Website (Firebase Hosting) ──REST /api/v1──▶ javara-events-api (Cloud Run, BELUM DEPLOY)
                                               │  ├─▶ PostgreSQL (Neon, via secret database-url)
                                               │  ├─▶ Cloud Storage: javara-events-content
                                               │  └─X-API-Key─▶ javara-events-ai (Cloud Run)
                                                                  ├─▶ Gemini API (AI Studio key)
                                                                  └─ID token─▶ javara-events-slm (Cloud Run, privat)
```

| Komponen | Repo | Platform | Status | URL |
|---|---|---|---|---|
| Front-end | `javara-events-web` | Firebase Hosting | ✅ Live | https://asah-a26-cs286.web.app |
| Back-end | `javara-events-api` | Cloud Run service + job migrate | 🟡 SA + secret siap, service/job/image belum ada | — |
| AI service | `javara-events-ai` | Cloud Run `javara-events-ai` | ✅ Live (`ENVIRONMENT=staging`) | https://javara-events-ai-ks6ykc5vqa-et.a.run.app |
| SLM (Ollama) | `javara-events-ai` (subfolder) | Cloud Run `javara-events-slm` | ✅ Live, privat | https://javara-events-slm-ks6ykc5vqa-et.a.run.app |
| Database | `javara-events-api` | Neon PostgreSQL | 🟡 Connection string di secret `database-url`; migrasi belum pernah dijalankan | — |
| Scheduler H-1/H+1 | `javara-events-api` | Cloud Scheduler | ❌ Belum ada (API belum aktif) | — |

## Cloud Run

### `javara-events-ai`
- Image: `asia-southeast2-docker.pkg.dev/asah-a26-cs286/cloud-run-source-deploy/javara-events-ai`
- Resource: 1 vCPU, 512 MiB, concurrency 80, timeout 300 dtk, startup CPU boost
- Service account runtime: `javara-events-ai@asah-a26-cs286.iam.gserviceaccount.com`
- Akses: ingress `all`, invoker `allUsers`. Endpoint dilindungi di level aplikasi oleh header `X-API-Key` (`INTERNAL_API_KEY`).
- Env var:

  | Nama | Sumber |
  |---|---|
  | `ENVIRONMENT` | plain: `staging` |
  | `LOG_LEVEL` | plain: `INFO` |
  | `GEMINI_API_KEY` | secret `gemini-api-key:latest` |
  | `INTERNAL_API_KEY` | secret `internal-api-key:latest` |
  | `SLM_URL` | plain: URL `javara-events-slm` |
  | `SLM_USE_ID_TOKEN` | plain: `true` (memanggil SLM pakai ID token SA) |
  | `SLM_MODEL` | plain: `gemma4:e2b` |

  `ANTHROPIC_API_KEY` hanya ada di `.env` lokal, tidak di Cloud Run (fitur Claude sedang ditahan).

### `javara-events-slm`
- Image: `.../cloud-run-source-deploy/javara-events-slm:gemma4-e2b-<sha>` (model Ollama ikut di dalam image)
- Resource: 4 vCPU, 8 GiB, concurrency 4, timeout 120 dtk, startup CPU boost, tanpa GPU
- Service account runtime: default compute SA `625892590530-compute@developer.gserviceaccount.com`
- Akses: invoker **hanya** `serviceAccount:javara-events-ai@...`. Tidak bisa dipanggil dari luar, termasuk dari laptop. Untuk uji lokal, pakai Ollama lokal.

### `javara-events-api` (siap deploy, belum ada di GCP)
Perintah lengkap ada di `javara-events-api/README.md` bagian *Deployment*. Ringkasnya:

- **Artefak per deploy**: dua image dari satu `Dockerfile`, keduanya di-tag commit SHA (`_TAG=$(git rev-parse --short HEAD)`) agar bisa rollback ke image yang dikenal.

  | Image (di `cloud-run-source-deploy`) | Target Docker | Dijalankan sebagai | Fungsi |
  |---|---|---|---|
  | `javara-events-api` | `runtime` (default) | Cloud Run **service** `javara-events-api`, port 8080 | API `/api/v1/...` |
  | `javara-events-api-migrate` | `migrate` | Cloud Run **job** `javara-events-api-migrate` | `prisma migrate deploy` lalu selesai |

  Migrasi sengaja dipisah dari start container: beberapa instance yang start bersamaan tidak boleh berebut mengubah skema.
- **Urutan deploy**: (1) `gcloud builds submit --config cloudbuild.yaml --substitutions=_TAG=<sha>` dari checkout yang bersih → (2) `gcloud run jobs deploy` + `jobs execute --wait` untuk migrasi → (3) `gcloud run deploy` service → (4) `curl <url>/api/v1/health`. Revisi lama masih melayani traffic selama migrasi, jadi migrasi harus kompatibel dengan kode lama (hapus kolom di rilis berikutnya, bukan sekaligus).
- **Service account runtime**: `javara-events-api@asah-a26-cs286.iam.gserviceaccount.com` (sudah dibuat). Selalu pakai `--service-account`; tanpa itu Cloud Run memakai default compute SA yang punya `roles/editor`.
- **Env var**:

  | Nama | Sumber |
  |---|---|
  | `PORT` | diset Cloud Run (8080), jangan diisi manual |
  | `NODE_ENV` | `production`, dari image |
  | `AI_SERVICE_URL` | plain: URL `javara-events-ai` |
  | `DATABASE_URL` | secret `database-url:latest` (service **dan** job) |
  | `AI_INTERNAL_API_KEY` | secret `internal-api-key:latest` |
  | `JWT_SECRET` | secret `jwt-secret:latest` |
  | `GCS_BUCKET` | plain: `javara-events-content` (setelah fitur upload gambar di-merge; lokal memakai `javara-events-content-dev`) |

- **Flag**: `--max-instances=2` (batasi biaya dan koneksi DB; tiap instance membuka pool hingga 10). `--set-env-vars`/`--set-secrets` mengganti seluruh daftar, jadi selalu kirim semuanya.
- **Akses**: deploy dengan `--no-allow-unauthenticated` (privat, hanya pemegang `roles/run.invoker`; uji pakai `gcloud auth print-identity-token`) sampai autentikasi admin di-merge. Front-end baru bisa memanggil api setelah service dibuat publik (`--allow-unauthenticated`).
- **Rollback**: `gcloud run services update-traffic javara-events-api --to-revisions=<REVISION>=100`, atau deploy ulang image dengan tag SHA sebelumnya. Migrasi yang sudah jalan **tidak** ikut mundur.
- **Belum disiapkan**: secret Telegram, Cloud Scheduler.

## Secret Manager

| Secret | Label `service` | Dipakai oleh | Env var | Accessor |
|---|---|---|---|---|
| `gemini-api-key` | `ai` | `javara-events-ai` | `GEMINI_API_KEY` | SA `javara-events-ai` |
| `internal-api-key` | `shared` | `javara-events-ai` (verifikasi), `javara-events-api` (kirim) | `INTERNAL_API_KEY` / `AI_INTERNAL_API_KEY` | SA `javara-events-ai`, SA `javara-events-api` |
| `database-url` | `api` | `javara-events-api` (service + job migrate) | `DATABASE_URL` | SA `javara-events-api` |
| `jwt-secret` | `api` | `javara-events-api` | `JWT_SECRET` | SA `javara-events-api` |

- `database-url` berisi connection string Neon **direct** (host tanpa `-pooler`, tetap `sslmode=require`). `prisma migrate deploy` tidak andal lewat pooler, dan job migrate memakai URL yang sama dengan service.
- Mengganti nilai `jwt-secret` membuat semua token admin yang sudah terbit tidak berlaku.

**Belum dibuat**: `telegram-bot-token`, `telegram-webhook-secret`.

Konvensi:
- Nama secret **kebab-case** dengan label `service=<ai|api|shared>`.
- `AI_INTERNAL_API_KEY` di api **harus** memakai secret yang sama, `internal-api-key`. Jangan buat secret kedua dengan nilai salinan.
- Beri `secretAccessor` per secret ke SA yang membutuhkan, bukan di level project.
- Ubah nilai dengan `gcloud secrets versions add <name> --data-file=-`, bukan hapus lalu buat ulang (menghapus secret juga menghapus grant aksesnya).
- Membaca nilai (`gcloud secrets versions access`) hanya jika benar-benar perlu. Jangan tampilkan di output, tulis ke file, atau commit.

## Cloud Storage

| Bucket | Lokasi | Kegunaan |
|---|---|---|
| `javara-events-content` | `ASIA` (multi-region) | Gambar promosi PNG (`drafts/<event_id>/...`). Privat: public access prevention `enforced`, uniform access. Soft delete 7 hari. **Masih kosong**. SA `javara-events-api` punya `storage.objectAdmin` di bucket ini. |
| `javara-events-content-dev` | `asia-southeast2` | Uji lokal developer (upload + signed URL). Privat (PAP `enforced`, uniform access), soft delete mati, label `service=api, env=dev`. Hanya SA `javara-events-api-dev` yang punya `objectAdmin`. Lifecycle: objek dihapus otomatis setelah 7 hari. Panduan developer: `javara-events-api/docs/local-gcs-dev.md`. |
| `run-sources-asah-a26-cs286-asia-southeast2` | asia-southeast2 | Otomatis: source upload `gcloud run deploy --source` |
| `asah-a26-cs286_cloudbuild` | US | Otomatis: Cloud Build |

Akses gambar dari front-end memakai **signed URL berumur pendek (±15 menit)**, dibuat oleh `javara-events-api`. Di Cloud Run tidak ada file key, jadi SA runtime api butuh `roles/iam.serviceAccountTokenCreator` pada dirinya sendiri (untuk `signBlob`) dan `roles/storage.objectAdmin` pada bucket.

## Artifact Registry

| Repo | Format | Lokasi | Isi |
|---|---|---|---|
| `cloud-run-source-deploy` | Docker | asia-southeast2 | `javara-events-ai`, `javara-events-slm` (±7,2 GB). Nanti juga `javara-events-api` dan `javara-events-api-migrate`. |

- `javara-events-api/cloudbuild.yaml` mendorong ke repo ini (`_REPOSITORY: cloud-run-source-deploy`). Default `_TAG` masih `latest`, jadi selalu kirim `_TAG=<commit sha>` saat build.
- Free tier Artifact Registry hanya 0,5 GB. Kelebihan ±7 GB tetap kena biaya kecil per bulan, jadi hapus image SLM lama yang tidak dipakai.

## Service account

| SA | Kegunaan | Role penting |
|---|---|---|
| `javara-events-ai@asah-a26-cs286.iam.gserviceaccount.com` | Runtime `javara-events-ai` | secretAccessor (2 secret), invoker `javara-events-slm` |
| `javara-events-api@asah-a26-cs286.iam.gserviceaccount.com` | Runtime service + job `javara-events-api` | secretAccessor per secret (`database-url`, `jwt-secret`, `internal-api-key`). Tanpa role level project. `storage.objectAdmin` di bucket `javara-events-content`, `serviceAccountTokenCreator` pada dirinya sendiri (signed URL) |
| `javara-events-api-dev@asah-a26-cs286.iam.gserviceaccount.com` | Dipakai developer lewat impersonation (ADC lokal) untuk menguji Cloud Storage | `storage.objectAdmin` hanya di bucket `javara-events-content-dev`. Tanpa role level project. `serviceAccountTokenCreator` di SA ini: Bardana |
| `625892590530-compute@developer.gserviceaccount.com` | Default compute; runtime `javara-events-slm` | `roles/editor` + secretAccessor level project (terlalu luas; idealnya SLM pakai SA sendiri tanpa role) |
| `github-action-1445854558@asah-a26-cs286.iam.gserviceaccount.com` | GitHub Actions `javara-events-web` → Firebase Hosting | firebasehosting.admin, run.viewer, dll. Key disimpan di GitHub secret `FIREBASE_SERVICE_ACCOUNT_ASAH_A26_CS286` |
| `firebase-adminsdk-fbsvc@...` | Firebase Admin SDK (otomatis) | — |
| `ais-gemini-key-...@625892590530.iam.gserviceaccount.com` | Dibuat AI Studio ("Caption Generator") untuk Gemini API key | — |

## Firebase Hosting (front-end)
- Site: `asah-a26-cs286` → https://asah-a26-cs286.web.app
- Config: `javara-events-web/firebase.json` (SPA rewrite `** → /index.html`, cache aset immutable).
- CI/CD: merge ke `main` → deploy `live`; setiap PR → preview channel (`.github/workflows/firebase-hosting-*.yml`).
- `VITE_API_URL` produksi menunggu URL `javara-events-api`.

## CI/CD back-end (`javara-events-api`)
- **CI** (`.github/workflows/ci.yml`, branch `chore/ci-oxlint`, belum di-merge): format, lint (oxlint), typecheck, build di setiap PR dan push ke `main`. Belum ada test otomatis, jadi CI tidak menangkap kesalahan logika.
- Branch protection **tidak tersedia** di plan org GitHub, sehingga CI tidak bisa memblokir merge. Aturan tim: jangan merge PR yang CI-nya merah.
- **CD belum ada**; deploy masih manual dari laptop. Rencana: GitHub Actions saat merge ke `main` → build image tag SHA → job migrate → deploy service → smoke test `/api/v1/health`.
- Login GitHub Actions ke GCP untuk CD memakai **Workload Identity Federation**, bukan JSON key (berbeda dengan workflow front-end). Butuh workload identity pool + provider untuk repo `ASAH-A26-CS286/javara-events-api`, SA deployer terpisah (`run.admin`, `artifactregistry.writer`, `cloudbuild.builds.editor`, `iam.serviceAccountUser` pada SA `javara-events-api`), dan API `sts.googleapis.com`.
- Syarat sebelum CD diaktifkan: auth admin sudah di-merge (atau deploy `--no-allow-unauthenticated`), dan file migrasi di setiap PR di-review karena migrasi berjalan otomatis dan tidak bisa dibatalkan.

## API yang aktif
Aktif: Cloud Run, Artifact Registry, Cloud Build, Secret Manager, Cloud Storage, Generative Language (Gemini), Firebase (Hosting, Auth/Identity Toolkit), Logging, Monitoring, Trace, Pub/Sub, BigQuery.

**Belum aktif** (perlu diaktifkan sebelum dipakai): `cloudscheduler.googleapis.com` (Cloud Scheduler, untuk reminder H-1/feedback H+1), `sts.googleapis.com` (Workload Identity Federation untuk CD). `sqladmin.googleapis.com` hanya perlu jika pindah dari Neon ke Cloud SQL.

## Aturan untuk agent
- Perintah baca (`list`, `describe`, `logs read`) boleh langsung dijalankan.
- **Minta konfirmasi dulu** sebelum aksi yang mengubah resource, menambah biaya, atau sulit dibatalkan: `deploy`, `delete`, membuat Cloud SQL, mengaktifkan API, mengubah IAM, membuat atau mengganti versi secret.
- Billing aktif dan semua tim berbagi kuota gratis Cloud Run. SLM (8 GiB) adalah konsumen terbesar, jadi jangan set `min-instances > 0` tanpa persetujuan.
- Setelah mengubah infrastruktur, perbarui file ini (bagian terkait + tanggal verifikasi).

## Verifikasi kondisi live

```bash
P=asah-a26-cs286
R=asia-southeast2
AR=cloud-run-source-deploy
IMAGE=$R-docker.pkg.dev/$P/$AR

gcloud run services list --project=$P
gcloud run jobs list --project=$P --region=$R
gcloud secrets list --project=$P
gcloud storage buckets list --project=$P
gcloud artifacts repositories list --project=$P
gcloud iam service-accounts list --project=$P
gcloud services list --enabled --project=$P
gcloud run services describe javara-events-ai --project=$P --region=$R   # env, secret, SA
gcloud secrets get-iam-policy database-url --project=$P                  # siapa yang boleh membaca
gcloud artifacts docker images list $IMAGE --include-tags                 # image + tag SHA
```
