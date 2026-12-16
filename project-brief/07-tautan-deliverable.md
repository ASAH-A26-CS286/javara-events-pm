# 7. Tautan Deliverable dan Petunjuk Akses

<!-- Tautan yang terisi sudah dicek terbuka (HTTP 200) pada 16 Des 2026. Cek ulang semua tautan dari jendela incognito sebelum mengumpulkan. -->

| Deliverable | Tautan | Fungsi / petunjuk akses |
|---|---|---|
| Aplikasi web | https://asah-a26-cs286.web.app | Halaman peserta: lihat daftar event → buka detail → tanya "Tanya Javara" di widget chat → daftar → simpan kode pendaftaran. Panel admin (`/admin`): login → buat atau ubah event → Generate Caption dan Gambar → lihat pendaftar dan catat kehadiran → dashboard. Halaman Bantuan di `/bantuan`. Akun demo admin diberikan melalui <mark>[kanal terbatas]</mark>. |
| Layanan pendukung: AI service | https://javara-events-ai-ks6ykc5vqa-et.a.run.app/docs | Swagger UI layanan AI: dokumentasi dan uji coba `/predict-intent`, `/predict-sentiment`, `/chat`, `/generate-caption`, `/generate-image`. Endpoint selain `/health` butuh API key internal (tombol *Authorize*), yang diberikan melalui <mark>[kanal terbatas]</mark>. Status model: `/health`. |
| Layanan pendukung: API back-end | https://javara-events-api-625892590530.asia-southeast2.run.app/api/v1/docs/ | Swagger UI back-end (OpenAPI 3). Endpoint publik (daftar event, pendaftaran, chat) bisa dicoba langsung; endpoint admin (ikon gembok) butuh token dari `POST /api/v1/auth/login`. |
| Layanan pendukung: bot Telegram | <mark>[Tautan / Tidak ada]</mark> | <mark>[Isi bila bot aktif: buka bot lewat tautan di halaman sukses pendaftaran, kirim pertanyaan, `/stop` untuk berhenti menerima notifikasi.]</mark> |
| Repositori `javara-events-web` | https://github.com/ASAH-A26-CS286/javara-events-web | Front-end React + Vite. README + lokasi bukti Full-stack (halaman, alasan desain, panduan pengguna). |
| Repositori `javara-events-api` | https://github.com/ASAH-A26-CS286/javara-events-api | Back-end Express + Prisma. README + lokasi bukti Full-stack (endpoint, arsitektur, skema database, deploy). |
| Repositori `javara-events-ai` | https://github.com/ASAH-A26-CS286/javara-events-ai | AI service FastAPI. README + lokasi bukti Gen AI (model intent dan sentimen, RAG, generator konten, evaluasi). |
| Repositori `javara-events-data` | https://github.com/ASAH-A26-CS286/javara-events-data | Dataset sintetis, wrangling, EDA, dan knowledge base. README + lokasi bukti Data Science. |
| Penggunaan produk | <mark>[Tautan dokumen guideline]</mark> | Dokumen guideline: panduan peserta dan panduan admin di repo `javara-events-web`. |
| Video pitching | <mark>[Tautan YouTube Unlisted]</mark> | Presentasi proyek, maksimal 10 menit. |
| Slide presentasi | <mark>[Tautan]</mark> | Anyone with the link sebagai Viewer. |

## Tautan Penggunaan Produk (Video atau Dokumen)

Bentuk yang dipilih: Dokumen guideline

- Panduan peserta: <mark>[tautan langsung ke bagian]</mark>
- Panduan admin: <mark>[tautan langsung ke bagian]</mark>

## Video Pitching

Tautan: <mark>[Tautan YouTube Unlisted]</mark>

| Segmen | Pembicara | Durasi |
|---|---|---|
| Latar belakang & masalah Javara | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Solusi & fitur utama | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Demo alur admin | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Demo alur peserta & chat | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Model AI & evaluasi | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Data & dashboard | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| Pengujian, keterbatasan, kesimpulan | <mark>[Nama]</mark> | <mark>[mm:ss]</mark> |
| **Total** | | **≤ 10:00** |

## Slide Presentasi

Tautan: <mark>[Tautan slide]</mark>
