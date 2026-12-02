# A. Ringkasan Eksekutif

> **Status: BASELINE, dibekukan 20 November 2026** (awal pengerjaan). Dokumen ini tidak diperbarui lagi. Kondisi aktual dilacak di WBS Notion.

## Teks siap pakai

> Batas template: maks. 2.000 karakter.

Javara adalah UMKM pangan produk natural, organik, dan artisan Indonesia dengan *flagship store* di Kemang, Jakarta Selatan. Untuk menarik pengunjung ke toko, Javara menggelar event dan kolaborasi bersama restoran, chef, dan komunitas.

**Masalah.** Informasi event, target peserta, RSVP, kehadiran, dan hasil event belum tercatat dalam satu alur, sehingga performa antarkegiatan sulit dibandingkan. Materi promosi media sosial untuk setiap event juga masih dibuat manual.

**Pengguna.** Admin (tim Javara) mengelola event, kehadiran, performa, dan draft promosi. Peserta melihat informasi event, bertanya, dan mendaftar.

**Solusi.** Prototype website Event Management & AI-Powered Promotional Content dengan alur: buat event → buat draft promosi → pendaftaran → pencatatan kehadiran → analisis performa. Fitur utama:

1. Pengelolaan event oleh admin (dengan login), daftar pendaftar, dan pencatatan kehadiran.
2. Halaman informasi dan pendaftaran event.
3. Dashboard target vs pendaftar vs kehadiran, dengan filter lokasi, periode, dan tema.
4. Tombol "Generate Caption dan Gambar" berbasis Gemini untuk draft promosi Instagram (4:5 dan 9:16) yang dapat ditinjau, disunting, dibuat ulang, disalin, dan diunduh.
5. Asisten chat "Tanya Javara" di website dan Telegram dengan model klasifikasi intent buatan tim yang mengarahkan pertanyaan ke jawaban yang sesuai.

Fitur tambahan: jawaban info Javara berbasis RAG dengan model bahasa open-source yang di-host sendiri, pengingat H-1, serta feedback peserta yang diklasifikasi model sentimen.

**Manfaat.** Tim Javara memiliki satu alur kerja dari pembuatan hingga evaluasi event. Draft promosi lebih cepat disiapkan, sementara keputusan publikasi tetap di tangan tim. Calon peserta mendapat informasi kapan saja. Semuanya mendukung peningkatan *traffic* ke Javara Store Kemang. Prototype memakai data synthetic, sehingga hasilnya perlu divalidasi dengan data nyata.

---

## Bahan untuk presentasi (pahami, jangan dihafal)

> Bagian ini catatan internal tim, tidak disalin ke template.

- **Kenapa model AI utamanya klasifikasi intent?**
  - Main Quest Gen AI mewajibkan model yang dibangun sendiri dari data tim DS.
  - Prediksi jumlah kehadiran sempat direncanakan, tetapi dihapus karena jumlah peserta bukan masalah bagi Javara: event kolaborasi biasanya mengundang peserta yang jelas dan hampir pasti hadir.
  - Klasifikasi intent dipilih karena setiap pesan ke asisten chat melewati model ini. 4 dari 5 intent dijawab tanpa LLM, sehingga hemat kuota dan asisten tetap berjalan saat layanan LLM gagal.
- **Kenapa asisten chat ada di website dan Telegram?** Di website, asisten bisa dicoba langsung di browser tanpa akun. Di Telegram, bot yang sama juga dipakai untuk pengingat dan permintaan feedback.
- **Kenapa memakai model bahasa open-source yang di-host sendiri?** Pada volume prototype, biayanya kemungkinan masih masuk kuota gratis Cloud Run dan tidak terkena batas harian API. Gemini tetap menjadi cadangan.
- **Kenapa teks pada gambar ditempel sistem, bukan dibuat AI?** Model gambar sering salah menulis teks. Dengan menempelkan judul, tanggal, lokasi, dan kolaborator dari database, informasi penting dijamin sesuai data event.
- **Kenapa RAG, pengingat, dan feedback hanya tambahan?** Ketiganya tidak diminta use case. Jika waktu tidak cukup, fitur-fitur ini dipangkas lebih dulu tanpa mengganggu alur utama.
