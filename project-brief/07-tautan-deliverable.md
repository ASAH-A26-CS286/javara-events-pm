# 7. Tautan Deliverable dan Petunjuk Akses

<!-- Tautan yang terisi sudah dicek terbuka (HTTP 200) pada 16 Des 2026. Cek ulang semua tautan dari jendela incognito sebelum mengumpulkan. -->

| Deliverable | Tautan | Fungsi / petunjuk akses |
|---|---|---|
| Aplikasi web | https://asah-a26-cs286.web.app | Halaman peserta: lihat daftar event → buka detail → tanya "Tanya Javara" di widget chat → daftar → simpan kode pendaftaran. Panel admin (`/admin`): login → buat atau ubah event → Generate Caption dan Gambar → lihat pendaftar dan catat kehadiran → dashboard. Halaman Bantuan di `/bantuan`. |
| Layanan pendukung: AI service | https://javara-events-ai-ks6ykc5vqa-et.a.run.app/docs | Swagger UI layanan AI: dokumentasi dan uji coba `/predict-intent`, `/predict-sentiment`, `/chat`, `/generate-caption`, `/generate-image`. Endpoint selain `/health` butuh API key internal (tombol *Authorize*). |
| Layanan pendukung: API back-end | https://javara-events-api-ks6ykc5vqa-et.a.run.app/api/v1/docs/ | Swagger UI back-end (OpenAPI 3). Endpoint publik (daftar event, pendaftaran, chat) bisa dicoba langsung; endpoint admin (ikon gembok) butuh token dari `POST /api/v1/auth/login`. |
| Layanan pendukung: bot Telegram | https://t.me/javara_events_a26_bot | Bot "Tanya Javara" untuk chat, pengingat H-1, dan permintaan feedback H+1. Bot bisa langsung diajak bertanya tanpa mendaftar. Untuk menautkan pendaftaran: daftar event di aplikasi web dan centang opsi Telegram, lalu tekan **Aktifkan pengingat Telegram** di halaman sukses (deep link sekali pakai) dan tekan **Start** di bot. Kirim `/stop` untuk berhenti menerima notifikasi. Alur bot: https://github.com/ASAH-A26-CS286/javara-events-api#51-alur-bot-telegram-javara_events_a26_bot |
| Repositori `javara-events-web` | https://github.com/ASAH-A26-CS286/javara-events-web | Front-end React + Vite. README + lokasi bukti Full-stack (halaman, alasan desain, panduan pengguna). |
| Repositori `javara-events-api` | https://github.com/ASAH-A26-CS286/javara-events-api | Back-end Express + Prisma. README + lokasi bukti Full-stack (endpoint, arsitektur, skema database, deploy). |
| Repositori `javara-events-ai` | https://github.com/ASAH-A26-CS286/javara-events-ai | AI service FastAPI. README + lokasi bukti Gen AI (model intent dan sentimen, RAG, generator konten, evaluasi). |
| Repositori `javara-events-data` | https://github.com/ASAH-A26-CS286/javara-events-data | Dataset sintetis, wrangling, EDA, dan knowledge base. README + lokasi bukti Data Science. |
| Penggunaan produk | <mark>[Tautan dokumen guideline]</mark> | Dokumen panduan penggunaan produk (panduan peserta dan panduan admin dalam satu dokumen PDF terpisah; Anyone with the link sebagai Viewer). |
| Video pitching | <mark>[Tautan YouTube Unlisted]</mark> | Video presentasi proyek di YouTube (visibilitas Unlisted, bisa ditonton siapa pun yang memiliki tautan), maksimal 10 menit. |
| Slide presentasi | <mark>[Tautan]</mark> | Slide pendukung video pitching: latar belakang dan masalah Javara, solusi dan fitur utama, hasil pengembangan dan demo alur utama, hasil pengujian, keterbatasan, dan kesimpulan (Anyone with the link sebagai Viewer). |
