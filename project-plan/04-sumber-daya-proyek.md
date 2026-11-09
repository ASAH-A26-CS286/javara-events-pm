# D. Sumber Daya Proyek — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Platform disesuaikan dengan WBS: **Cloud Run** (BE & AI service), **Cloud SQL** (database), **Cloud Storage** (gambar), **Cloud Scheduler** (reminder), **Firebase** (FE). Neon dan Render dipindah ke kolom pengganti.
> - Ditambah sumber daya yang belum tercantum: **Claude** (cadangan teks), **Gemini embedding + ChromaDB** (RAG), **Telegram Bot API**, dataset intent, Notion, Google Sheets, dan library open source.
> - Kolom "Batas pemakaian" ditulis jujur: Cloud SQL **bukan always-free**, kuota gambar Gemini di free tier perlu dicek, dan Claude API membutuhkan kredit.
> - Typo "API LMM" diperbaiki menjadi LLM.
> - Alur kerja aplikasi ditulis ulang agar memuat Storage, Telegram, dan Scheduler.

---

## Tabel sumber daya

### Data

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Data synthetic event (≥300 event: target peserta, pendaftaran, kehadiran, lokasi, kolaborator, tema) untuk seed aplikasi, analisis, dashboard, dan model prediksi | Dibuat tim DS sesuai kontrak data. Tidak memerlukan izin. | Hanya untuk demonstrasi dan tidak mewakili performa event nyata. Struktur, asumsi, dan keterbatasan didokumentasikan; data diberi label "synthetic". | Dataset publik event yang relevan, dengan sumber dicantumkan |
| Dataset ucapan berlabel synthetic (±60 contoh per intent) untuk model klasifikasi intent | Dibuat tim DS. Tidak memerlukan izin. | Tidak mewakili pertanyaan peserta yang sebenarnya; dilabeli synthetic. | Contoh pertanyaan dari FAQ yang ditulis tim |
| Informasi publik Javara (javara.co.id, Instagram @javaraindonesia, halaman flagship store) untuk profil brand di prompt dan knowledge base chatbot | Tersedia secara publik | Hanya informasi publik, dengan sumber dicantumkan per dokumen. Tidak menyalin konten secara utuh. | Ringkasan profil brand yang ditulis tim |
| Data pendaftaran peserta saat pengujian dan demo | Dibuat tim melalui formulir aplikasi | Hanya identitas fiktif. Akun Telegram uji memakai akun anggota tim. Tidak ada data pribadi asli. | Tidak diperlukan |

### Layanan AI

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Gemini API: model teks (caption & jawaban chatbot), model gambar (background promosi), embedding (RAG) | Perlu akun dan API key. Key hanya disimpan di service `javara-events-ai`. | Kuota free tier per project (RPM/RPD). Kuota model gambar di free tier dapat berubah atau tidak tersedia, sehingga dicek pada Minggu 1. | Teks: Claude → template. Gambar: model gambar Gemini lain → background default. Embedding: jawaban template + arahan hubungi admin. |
| Claude API: cadangan khusus teks (caption & jawaban chatbot) | Perlu akun, API key, dan saldo kredit | Berbayar per token; hanya dipanggil saat Gemini gagal, timeout, atau kuota habis | Caption atau jawaban template |
| Model prediksi *attendance rate* (scikit-learn) | Dilatih sendiri oleh tim AE | Dilatih dari data synthetic, sehingga performanya belum mencerminkan kondisi nyata | – (Main Quest, wajib dibangun sendiri) |
| ChromaDB (vector database untuk RAG) | Open source, berjalan di dalam container AI service | Indeks dibangun saat build container; knowledge base terbatas pada info publik | FAISS |

### Infrastruktur dan deploy

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Firebase Hosting (front-end) | Free tier (paket Spark) | Batas storage dan transfer bulanan free tier | Cloudflare Pages, Vercel, Netlify |
| Cloud Run (back-end Express & AI service FastAPI) | Free tier bulanan; membutuhkan akun billing Google Cloud aktif | *Cold start* saat idle sehingga request pertama lambat; batas request dan CPU free tier | Render, Railway; untuk AI service: Hugging Face Spaces |
| Cloud SQL for PostgreSQL (database) | *Free trial instance* 30 hari (satu per project baru) atau kredit free trial Google Cloud | Bukan always-free. Instance dibuat mendekati deploy (awal Desember) agar masa trial mencakup demo 24–31 Desember. | Neon (free tier); cukup mengganti `DATABASE_URL` di Prisma |
| Cloud Storage (gambar promosi PNG) | Free tier dengan kuota storage kecil; membutuhkan billing aktif | Bucket privat; akses lewat signed URL berumur pendek (±15 menit) | Firebase Storage, Supabase Storage |
| Cloud Scheduler (job reminder H-1) | Free tier untuk sejumlah kecil job per akun billing | Satu job harian | GitHub Actions *scheduled workflow* yang memanggil endpoint internal |
| Telegram Bot API (pengingat H-1 dan kanal chatbot) | Gratis; token dari BotFather disimpan sebagai secret | Bot hanya bisa mengirim pesan ke pengguna yang sudah memulai chat (melalui *deep link*); batas laju pengiriman Telegram | Informasi event tetap tersedia di website dan halaman bantuan |

### Tools pengembangan dan kolaborasi

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| GitHub (organization, 4 repo privat, Issues) | Tersedia | – | Tidak ada |
| Notion (task board) | Akun gratis | Batas fitur paket gratis | GitHub Projects |
| Figma (design system dan mockup) | Akun gratis | Batas file paket gratis | Tidak diperlukan |
| Google Colab (eksplorasi data dan pelatihan model) | Akun Google | Sesi dan GPU terbatas | Kaggle Notebook |
| Google Sheets (Test Cases, evaluasi draft, perbandingan model) | Akun Google | – | Notion database |
| Library open source: React, Vite, React Router, Tailwind CSS, shadcn/ui, Axios, Express, Prisma, Joi, swagger-ui-express, FastAPI, pandas, scikit-learn, Pillow | Gratis (open source) | Mengikuti lisensi masing-masing; dicantumkan di README | – |

> **Catatan biaya:** Cloud Run, Cloud SQL, Cloud Storage, dan Cloud Scheduler membutuhkan akun billing Google Cloud aktif walaupun pemakaian masih dalam batas gratis. Tim memasang *budget alert* dan mematikan resource setelah demo selesai.

---

## Alur kerja aplikasi

1. **Website** (React, Firebase Hosting) memanggil **back-end Express** (Cloud Run) melalui REST API `/api/v1/...`. Front-end tidak pernah memanggil layanan AI secara langsung.
2. **Back-end** membaca dan menyimpan data event, pendaftaran, kehadiran, draft promosi, dan log chat di **PostgreSQL** (Cloud SQL).
3. **Back-end** memanggil **AI service** `javara-events-ai` (FastAPI, Cloud Run) dengan API key internal:
   - `/predict` → model regresi menghasilkan estimasi *attendance rate*;
   - `/generate-caption` dan `/generate-image` → Gemini (cadangan Claude untuk teks, model gambar Gemini lain untuk gambar, lalu template/background default), dan teks event ditempel dengan Pillow;
   - `/chat` → klasifikasi intent → data event dari BE, jawaban template, RAG (ChromaDB + Gemini), atau diteruskan ke admin.
4. **Back-end** mengunggah gambar hasil generate ke **Cloud Storage**, lalu memberikan **signed URL** kepada website untuk pratinjau dan unduh.
5. **Telegram** mengirim pesan peserta ke webhook back-end, lalu back-end meneruskannya ke `/chat` dan mengirim balasan.
6. **Cloud Scheduler** memanggil endpoint internal back-end sekali sehari untuk mengirim **pengingat H-1** melalui Telegram.

Versi ringkas:

```
Website → Back-end (Express) ↔ PostgreSQL
                │
                ├─→ AI service (FastAPI): /predict · /generate-* · /chat → Gemini / Claude
                ├─→ Cloud Storage → signed URL → Website
                └─↔ Telegram (webhook & pengingat) ← Cloud Scheduler
```

Diagram (opsional, untuk dokumen yang mendukung Mermaid):

```mermaid
flowchart LR
  FE[Website React<br/>Firebase] -->|REST /api/v1| BE[Back-end Express<br/>Cloud Run]
  BE <--> DB[(PostgreSQL<br/>Cloud SQL)]
  BE -->|API key internal| AI[AI service FastAPI<br/>Cloud Run]
  AI --> GM[Gemini]
  AI -.cadangan teks.-> CL[Claude]
  BE --> GCS[(Cloud Storage)]
  GCS -.signed URL.-> FE
  TG[Telegram] <-->|webhook| BE
  SCH[Cloud Scheduler] -->|reminder H-1| BE
```
