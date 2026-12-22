<p align="center">
  <img src="assets/logo.svg" alt="LemariKu logo" width="640">
</p>

<h1 align="center">LemariKu</h1>
<p align="center"><strong>Outfit berikutnya sudah ada di lemarimu.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-831843">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3, belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Belum ada kode produk, user, atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Lemari penuh tapi outfit terasa itu-itu saja. Tidak ada catatan kombinasi yang sudah dipakai, dan pakaian yang sama sering terbeli dobel.

## Untuk siapa

Anak muda urban dan kreator outfit yang punya banyak pakaian dan bingung mix-and-match.

## Flow MVP

1. Foto pakaian yang sudah dimiliki, masuk lemari digital.
2. Studio mix-and-match untuk menyusun kombinasi.
3. Simpan lookbook favorit.
4. Perencana outfit mingguan dengan riwayat pakai.

## Fitur & arah produk

- Katalog lemari dari foto pakaian sendiri.
- Studio kombinasi atasan-bawahan-aksesoris.
- Lookbook dan riwayat pakai agar tidak mengulang outfit yang sama.

## Roadmap

- [ ] Onboarding foto super cepat sebagai syarat utama.
- [ ] MVP katalog → studio → lookbook.
- [ ] Rekomendasi cuaca/acara untuk paket berbayar.

## Catatan stack produk ini

Belum ada kode. Target: upload dan katalog foto, studio kombinasi, perencana mingguan.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | LemariKu (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Outfit berikutnya sudah ada di lemarimu. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#831843` |
| Warna aksen | `#FB7185` |
| Warna latar lembut | `#FFF1F2` |
| Tipografi | Headline: serif display lembut untuk kesan fashion, body Inter. Wordmark tetap sans agar terbaca kecil. |
| Voice/tone | Ringan, personal, Bahasa Indonesia sehari-hari. Fokus memakai yang sudah dimiliki, bukan mendorong belanja baru. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
