# D. Sumber Daya Proyek

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. Kondisi aktual dilacak di WBS Notion.

## Tabel sumber daya

Kolom **Ketersediaan / izin** diawali status: *Sudah tersedia* atau *Perlu disiapkan* (beserta tenggatnya).

### Data

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Data synthetic event (≥300 event: target peserta, pendaftaran, kehadiran, lokasi, kolaborator, tema, teks feedback) untuk seed aplikasi, analisis, dan dashboard | Perlu disiapkan: dibuat tim DS sesuai kontrak data (≤23 Nov). Tidak memerlukan izin. | Hanya untuk demonstrasi dan tidak mewakili performa event nyata. Struktur, asumsi, dan keterbatasan didokumentasikan; data diberi label "synthetic". | Dataset publik event yang relevan, dengan sumber dicantumkan |
| Dataset intent berlabel synthetic (≥100 contoh per intent, 5 intent) untuk model AI utama | Perlu disiapkan: dibuat tim DS (≤28 Nov). Tidak memerlukan izin. | Tidak mewakili pertanyaan peserta yang sebenarnya; dilabeli synthetic. | Contoh pertanyaan dari FAQ yang ditulis tim |
| Dataset feedback berlabel synthetic (positif/negatif, ≥150 contoh per kelas) untuk model sentimen | Perlu disiapkan: dibuat tim DS (≤3 Des). Tidak memerlukan izin. | Tidak mewakili kesan peserta Javara yang sebenarnya; dilabeli synthetic. | Ulasan publik berbahasa Indonesia yang relevan (mis. ulasan restoran), dengan sumber dicantumkan |
| Informasi publik Javara (javara.co.id, Instagram @javaraindonesia, halaman flagship store) untuk profil brand di prompt dan knowledge base RAG | Sudah tersedia secara publik; tidak memerlukan izin khusus selama sumber dicantumkan. | Hanya informasi publik, dengan sumber dicantumkan per dokumen. Tidak menyalin konten secara utuh. | Ringkasan profil brand yang ditulis tim |
| Data pendaftaran peserta saat pengujian dan demo | Perlu disiapkan: dibuat tim melalui formulir aplikasi saat pengujian. | Hanya identitas fiktif. Akun Telegram uji memakai akun anggota tim. Tidak ada data pribadi asli. | Tidak diperlukan |

### Layanan dan model AI

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Model klasifikasi intent (scikit-learn), model AI utama | Perlu disiapkan: dilatih sendiri oleh tim AE (≤7 Des). | Dilatih dari data synthetic, sehingga performanya belum mencerminkan pertanyaan nyata peserta | Tidak ada (Main Quest, wajib dibangun sendiri) |
| Model sentimen feedback (scikit-learn) | Perlu disiapkan: dilatih sendiri oleh tim DS dengan dukungan AE (≤8 Des). | Dilatih dari data synthetic | Fitur feedback ditunda (aturan potong scope) |
| Gemini API: model teks (caption utama, cadangan jawaban RAG), model gambar (background promosi), embedding (RAG) | Perlu disiapkan: akun dan API key dibuat pada Minggu 1. Key hanya disimpan di service `javara-events-ai`. | Kuota free tier per project sangat ketat per hari dan langsung menolak permintaan saat habis. Kuota tiap model (termasuk model gambar) dicek pada Minggu 1. | Caption: Claude → template. Gambar: model gambar Gemini lain → background default. Jawaban RAG dan embedding: template + arahan hubungi admin. |
| Claude API: cadangan khusus caption | Perlu disiapkan: akun, API key, dan saldo kredit. | Berbayar per token; hanya dipanggil saat Gemini gagal, timeout, atau kuota habis | Caption template |
| SLM open-source (model instruct 1–4B terkuantisasi, mis. keluarga Gemma atau Qwen) melalui Ollama, sebagai generator utama jawaban RAG | Perlu disiapkan: model open-source (lisensi dicantumkan di README) dijalankan di service `javara-events-slm` (Cloud Run, ≤3 Des) yang hanya bisa dipanggil AI service. | Lambat di CPU (bisa >10 detik per jawaban) dan ada *cold start* saat memuat model. Memakai kuota gratis Cloud Run yang sama dengan BE dan AI service. | Gemini → template |
| ChromaDB (vector database untuk RAG) | Sudah tersedia (open source); dijalankan di dalam container AI service. | Indeks dibangun saat build container; knowledge base terbatas pada info publik | FAISS |

### Infrastruktur dan deploy

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| Firebase Hosting (front-end) | Perlu disiapkan: project Firebase dengan free tier (paket Spark). | Batas storage dan transfer bulanan free tier | Cloudflare Pages, Vercel, Netlify |
| Cloud Run (back-end Express, AI service FastAPI, SLM service Ollama) | Perlu disiapkan: akun billing Google Cloud aktif; memakai free tier bulanan (vCPU-detik, GiB-detik, jumlah request). | *Cold start* saat idle sehingga request pertama lambat. SLM service memakai memori besar (±8 GiB), sehingga kuota gratis lebih cepat terpakai. | Render, Railway; untuk AI service: Hugging Face Spaces |
| Cloud SQL for PostgreSQL (database) | Perlu disiapkan: *free trial instance* 30 hari (satu per project baru) atau kredit free trial Google Cloud. | Bukan always-free. Instance dibuat mendekati deploy (awal Desember) agar masa trial mencakup demo 24–31 Desember. | Neon (free tier); cukup mengganti `DATABASE_URL` di Prisma |
| Cloud Storage (gambar promosi PNG) | Perlu disiapkan: bucket privat dengan free tier kuota storage kecil; membutuhkan billing aktif. | Bucket privat; akses lewat signed URL berumur pendek (±15 menit) | Firebase Storage, Supabase Storage |
| Cloud Scheduler (job reminder H-1 dan feedback H+1) | Perlu disiapkan: free tier untuk sejumlah kecil job per akun billing. | Dua job harian | GitHub Actions *scheduled workflow* yang memanggil endpoint internal |
| Telegram Bot API (pengingat H-1, permintaan feedback H+1, kanal chatbot) | Perlu disiapkan: bot dibuat lewat BotFather (gratis); token disimpan sebagai secret. | Bot hanya bisa mengirim pesan ke pengguna yang sudah memulai chat (melalui *deep link*); batas laju pengiriman Telegram | Widget chat di website tetap tersedia; informasi event tetap ada di website dan halaman bantuan |

### Tools pengembangan dan kolaborasi

| Sumber daya / fungsi | Ketersediaan / izin | Batas pemakaian | Pilihan pengganti |
|---|---|---|---|
| GitHub (organization, 4 repo privat, Issues) | Sudah tersedia; organization dan repo disiapkan pada Minggu 1. | Tidak ada | Tidak ada |
| Notion (task board) | Sudah tersedia (akun gratis); board disiapkan pada Minggu 1. | Batas fitur paket gratis | GitHub Projects |
| Figma (design system dan mockup) | Sudah tersedia (akun gratis). | Batas file paket gratis | Tidak diperlukan |
| Google Colab (eksplorasi data dan pelatihan model) | Sudah tersedia (akun Google). | Sesi dan GPU terbatas | Kaggle Notebook |
| Google Sheets (Test Cases, evaluasi draft, perbandingan model, uji chatbot) | Sudah tersedia (akun Google). | Tidak ada | Notion database |
| Library open source: React, Vite, React Router, Tailwind CSS, shadcn/ui, Axios, Express, Prisma, Joi, express-rate-limit, swagger-ui-express, FastAPI, pandas, scikit-learn, Pillow, ChromaDB, Ollama | Sudah tersedia (gratis, open source). | Mengikuti lisensi masing-masing; dicantumkan di README | Tidak diperlukan |

> **Catatan biaya:** Cloud Run, Cloud SQL, Cloud Storage, dan Cloud Scheduler membutuhkan akun billing Google Cloud aktif walaupun pemakaian masih dalam batas gratis. Tim memasang *budget alert* (WBS 10.2.6), memantau pemakaian kuota gratis Cloud Run dan Gemini, dan mematikan resource setelah demo selesai.

---

## Alur kerja aplikasi

1. **Website** (React, Firebase Hosting) memanggil **back-end Express** (Cloud Run) melalui REST API `/api/v1/...`. Front-end tidak pernah memanggil layanan AI secara langsung, termasuk widget chat "Tanya Javara".
2. **Back-end** membaca dan menyimpan data event, pendaftaran, kehadiran, feedback, draft promosi, dan log chat di **PostgreSQL** (Cloud SQL).
3. **Back-end** memanggil **AI service** `javara-events-ai` (FastAPI, Cloud Run) dengan API key internal:
   - `/chat` → `/predict-intent` mengklasifikasi pesan → routing: info event dari konteks yang dikirim BE, jawaban template, permintaan hubungi admin, penolakan sopan, atau RAG untuk info Javara (ChromaDB + SLM di `javara-events-slm`, cadangan Gemini);
   - `/predict-sentiment` → model sentimen mengklasifikasi feedback peserta;
   - `/generate-caption` dan `/generate-image` → Gemini (cadangan Claude untuk caption, model gambar Gemini lain untuk gambar, lalu template/background default), dan teks event ditempel dengan Pillow.
4. **Back-end** mengunggah gambar hasil generate ke **Cloud Storage**, lalu memberikan **signed URL** kepada website untuk pratinjau dan unduh.
5. **Telegram** mengirim pesan peserta ke webhook back-end. Back-end meneruskannya ke `/chat`, kecuali balasan atas permintaan feedback, yang disimpan sebagai feedback lalu diklasifikasi lewat `/predict-sentiment`.
6. **Cloud Scheduler** memanggil endpoint internal back-end sekali sehari untuk mengirim **pengingat H-1** dan **permintaan feedback H+1** melalui Telegram.

Versi ringkas:

```
Website (termasuk widget chat) → Back-end (Express) ↔ PostgreSQL
                │
                ├─→ AI service (FastAPI): /chat · /predict-intent · /predict-sentiment · /generate-*
                │        ├─→ SLM service (Ollama) — jawaban RAG
                │        └─→ Gemini / Claude
                ├─→ Cloud Storage → signed URL → Website
                └─↔ Telegram (webhook, pengingat, feedback) ← Cloud Scheduler
```

Diagram (opsional, untuk dokumen yang mendukung Mermaid):

```mermaid
flowchart LR
  FE[Website React<br/>+ widget chat<br/>Firebase] -->|REST /api/v1| BE[Back-end Express<br/>Cloud Run]
  BE <--> DB[(PostgreSQL<br/>Cloud SQL)]
  BE -->|API key internal| AI[AI service FastAPI<br/>Cloud Run]
  AI -->|jawaban RAG| SLM[SLM service Ollama<br/>Cloud Run]
  AI --> GM[Gemini]
  AI -.cadangan caption.-> CL[Claude]
  BE --> GCS[(Cloud Storage)]
  GCS -.signed URL.-> FE
  TG[Telegram] <-->|webhook| BE
  SCH[Cloud Scheduler] -->|reminder H-1 & feedback H+1| BE
```
