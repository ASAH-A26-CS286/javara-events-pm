# E. Risiko dan Cara Mengatasinya — Versi Perbaikan

> **Yang diubah dan alasannya**
> - Mengikuti WBS v2.2: **satu PJ per risiko** + kolom **Pendukung**.
> - Rencana cadangan GenAI dirinci per fitur sesuai tabel *Konfigurasi Layanan GenAI* (Gemini → Claude → template; gambar → model Gemini cadangan → background default).
> - Ditambah risiko yang muncul dari keputusan WBS: scope chatbot, keterlambatan dataset, kebocoran data pada model, chatbot salah jawab, Telegram, keamanan secret, beban kerja M3, dan biaya/kuota cloud. Rubrik "Kemungkinan Realisasi" menilai penanganan risiko.

---

## Tabel risiko

| Kendala dan dampak | Cara menangani | Rencana cadangan | PJ | Pendukung |
|---|---|---|---|---|
| Data peserta dan performa event asli tidak tersedia, sehingga hasil analisis dan model tidak mencerminkan kondisi nyata. | Membuat data synthetic berdasarkan asumsi yang realistis dan terdokumentasi, sesuai kontrak data. | Memberi label "Data synthetic" di dashboard dan README, serta menulis pernyataan batasan bahwa temuan belum bisa diklaim sebagai hasil nyata Javara. | Krisna / DS | Zaky / DS |
| Dataset terlambat, sehingga seed back-end dan pelatihan model ikut mundur. | Kontrak data disepakati ≤21 Nov, dataset v1 ≤23 Nov, dataset fitur ≤28 Nov. AI service menyediakan mock `/predict` agar BE bisa integrasi lebih awal. | Model baseline dilatih dari dataset v1 apa adanya; cleaning lanjutan menyusul tanpa menunda integrasi. | Krisna / DS | Aminadab / AE, Bardana / FS |
| Kebocoran data pada model prediksi (mis. data kehadiran aktual ikut menjadi fitur), sehingga performa terlihat bagus tetapi tidak berguna saat event baru dibuat. | Fitur hanya memakai data yang diketahui saat event dibuat. Pembagian train/test dilakukan sebelum preprocessing, dan tuning dengan cross-validation hanya pada data train. | Jika hasil terlalu sempurna, fitur diaudit ulang. Hasil dilaporkan apa adanya beserta keterbatasannya. | Aminadab / AE | Krisna / DS, Naufal / AE |
| Draft AI tidak akurat (salah tanggal, lokasi, atau kolaborator) atau tidak sesuai brand. | Prompt diisi otomatis dari data event tersimpan, profil brand, dan contoh *few-shot*. Informasi penting pada gambar ditempel dari data, bukan dibuat AI. Draft diberi label "Draft AI — wajib ditinjau". | Admin menyunting manual atau menekan generate ulang. | Naufal / AE | Aminadab / AE |
| Gambar sulit dibaca atau tidak sesuai rasio aspek. | Template layout tetap 4:5 dan 9:16 dengan zona teks, margin aman, ukuran font adaptif, dan lapisan gelap. Background diminta tanpa teks. | Background default dengan teks event tetap ditempel sistem. | Aminadab / AE | Naufal / AE |
| API Generative AI lambat, gagal, atau mencapai batas kuota (termasuk kemungkinan kuota gambar di free tier tidak tersedia), sehingga fitur promosi atau chatbot tidak berjalan. | Batas waktu per panggilan, batas jumlah generate, pesan error yang jelas, dan pencatatan model yang terpakai. Kuota setiap model dicek pada Minggu 1. | Caption & chatbot: Gemini → Claude → template. Gambar: model gambar Gemini utama → cadangan → background default. Intent `tanya_event` dan `cara_daftar` dijawab tanpa LLM. | Naufal / AE | Aminadab / AE, Bardana / FS |
| Chatbot menjawab salah, mengarang (halusinasi), atau melayani pertanyaan di luar konteks. | Prompt RAG hanya menjawab dari konteks dan mengatakan "tidak tahu" bila tidak ada. Ambang confidence intent; di bawah ambang diminta klarifikasi atau ditolak sopan. | Uji 15 pertanyaan RAG dan 10 pertanyaan di luar konteks; perbaikan prompt atau knowledge base berdasarkan hasil uji. | Aminadab / AE | Naufal / AE, Zaky / DS |
| Fitur tambahan (chatbot) memakan waktu dan menunda alur utama. | Chatbot dikerjakan setelah fondasi alur utama berjalan dan dipantau di Notion. | Jika alur *end-to-end* belum berjalan pada 10 Des, chatbot dibekukan pada versi intent + jawaban template, tanpa RAG. | Naufal / AE | Aminadab / AE |
| Beban kerja menumpuk di Minggu 3, terutama pada AE (model, chatbot, evaluasi) dan BE (storage, dashboard, Telegram). | Progres dipantau setiap 2–3 hari di Notion; pendukung sudah ditetapkan per paket kerja. | Sebagian pekerjaan dialihkan ke pendukung (mis. penilaian draft dibantu tim DS) dan aturan potong scope diterapkan. | Naufal / AE | Semua anggota |
| Integrasi terlambat atau bug menumpuk mendekati tenggat. | Kontrak API dan mock disiapkan sejak Minggu 1; alur *end-to-end* pertama ditargetkan 10 Des; bug dicatat sebagai GitHub Issue berprioritas. | Code freeze 17 Des. Fitur yang belum stabil tidak ditampilkan (tanpa tombol mati) dan dicatat di bagian keterbatasan. | Bardana / FS | Farrel / FS, Aminadab / AE |
| Kebocoran API key, token bot, atau data pendaftar. | Secret di `.env` dan `.gitignore`; API key Gemini & Claude hanya di AI service; API key internal BE → AI; bucket privat dengan signed URL; header `secret_token` pada webhook Telegram; login admin; data uji fiktif. | Rotasi key segera jika bocor dan hapus dari riwayat git. | Bardana / FS | Naufal / AE |
| Pengingat Telegram gagal terkirim, terkirim dobel, atau dikirim tanpa persetujuan. | Hanya pendaftar yang mencentang persetujuan; `/stop` menghapus `chat_id`; kolom `reminded_at` mencegah kirim ulang; kegagalan kirim dicatat di log. | Informasi event tetap tersedia di website; pengingat yang gagal tidak memblokir alur lain. | Bardana / FS | Krisna / DS |
| Batas atau biaya layanan cloud: masa trial Cloud SQL habis, *cold start* Cloud Run membuat demo lambat, atau tagihan tak terduga. | Instance Cloud SQL dibuat mendekati deploy; *budget alert* dipasang; service "dipanaskan" sebelum demo. | Database dipindah ke Neon (cukup ganti `DATABASE_URL`); back-end atau AI service dipindah ke Render. | Naufal / AE | Bardana / FS |
| Event berlangsung di lokasi berbeda (Javara Store atau mitra), sehingga data lokasi tidak konsisten dan sulit dibandingkan. | Kolom lokasi dibuat terstruktur (pilihan lokasi, bukan teks bebas). | Normalisasi nama lokasi saat cleaning data. | Krisna / DS | Zaky / DS |

---

## Cara menjelaskan saat presentasi

Fokuskan pada tiga risiko terbesar dan kaitkan dengan bukti:

1. **Kuota GenAI** → tunjukkan rantai fallback dan model yang tercatat di riwayat draft.
2. **Data synthetic** → tunjukkan label di dashboard dan pernyataan batasan.
3. **Scope** → jelaskan titik putus 10 Des dan versi chatbot yang akhirnya dipakai.
