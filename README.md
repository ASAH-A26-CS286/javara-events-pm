# Javara Events — Project Management

Repo dokumen perencanaan dan pemantauan capstone **A26-CS286** (Asah led by Dicoding supported by GoTo): *Event Management & AI-Powered Promotional Content* untuk Javara.

Kode aplikasi ada di repo terpisah: `web`, `api`, `ai`, `data`.

## Struktur

| Lokasi | Isi | Sifat |
|---|---|---|
| [guidebook/](guidebook/) | Panduan, peraturan, timeline, checklist, dan standar penilaian capstone | Referensi, tetap |
| [use-case/](use-case/) | Use case Javara yang disepakati | Referensi, tetap |
| [analisis-model-ai.md](analisis-model-ai.md) | Analisis model AI berdasarkan use case, main quest, dan side quest | **Baseline** |
| [wbs.md](wbs.md) | Work Breakdown Structure v3.2 | **Baseline** |
| [project-plan/](project-plan/) | Project Plan yang dikumpulkan | **Baseline** |
| [api-contract.md](api-contract.md) | Kontrak API v1.2 | **Baseline** |
| [aktual/](aktual/) | Peta infrastruktur GCP dan laporan audit repo | Diperbarui terus |

## Baseline vs aktual

**Baseline** adalah rencana yang disepakati saat pengerjaan dimulai: 20 November 2026, sedangkan kontrak API 26 November 2026. File baseline tidak diperbarui lagi dan ditandai dengan tag git `baseline-plan`.

Kondisi aktual dicatat di:

| Baseline | Aktual |
|---|---|
| `wbs.md`, `analisis-model-ai.md`, `project-plan/` | WBS di Notion |
| `api-contract.md` | Swagger/OpenAPI di repo `api` dan `ai` |
| — | [aktual/](aktual/) |

Melihat perubahan dibandingkan baseline:

```bash
git diff baseline-plan -- wbs.md          # perubahan sebuah file sejak baseline
git show baseline-plan:api-contract.md    # isi file saat baseline
```

## Aturan update

- **Baseline:** jangan diubah. Perbedaan dengan kondisi nyata dicatat di Notion atau di `aktual/`.
- **`aktual/`:** perbarui tanggal di header setiap kali isi berubah, lalu commit dengan pesan yang jelas, misalnya `docs(aktual): audit ulang api 5 Des`. Riwayat git folder ini menjadi log observasi.
- **Jangan menulis nilai secret** (API key, password, token) di repo ini. Cukup nama secret-nya.
