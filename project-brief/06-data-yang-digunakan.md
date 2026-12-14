# 6. Data yang Digunakan

| Dataset / sumber | Jenis data | Fungsi dalam proyek | Izin / keterbatasan |
|---|---|---|---|
| Dataset event sintetis (event, pendaftaran, kehadiran). Sumber: dibuat tim; [tautan dataset / README data]. | Dummy / sintetis | [Mis. analisis performa event dan dashboard] | [Jumlah baris, periode, asumsi pembuatan; bukan data operasional Javara] |
| Dataset intent berlabel. Sumber: dibuat tim; [tautan]. | Dummy / sintetis | [Melatih dan menguji model klasifikasi intent] | [Jumlah contoh per intent, cara pembuatan; performa pada percakapan nyata belum diketahui] |
| [Dataset feedback/sentimen — hapus jika tidak dipakai]. Sumber: [tautan]. | [Dummy / sintetis] | [Melatih model sentimen] | [Isi] |
| Knowledge base info Javara. Sumber: [info publik Javara + FAQ event dummy; tautan]. | [Publik + Dummy — jelaskan pemisahannya] | [Konteks jawaban asisten chat / RAG] | [Terbatas pada info publik; sumber per dokumen dicatat] |
| [Data event uji untuk evaluasi draft promosi]. Sumber: [tautan]. | [Dummy / sintetis] | [Input evaluasi caption & gambar] | [Isi] |
| [Nama; tautan sumber] | [Primer UMKM / Publik / Dummy] | [Isi] | [Ringkas; tautan detail jika ada] |

Detail pengolahan data: [tautan README `javara-events-data` / notebook]
