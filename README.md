# Elora Bag — Neon + Admin Token

## Setup deploy Vercel (tanpa menempel connection string)
1. Import folder proyek ini ke Vercel.
2. Dari dashboard Vercel, buka Integrations/Marketplace lalu tambahkan dan hubungkan integrasi Neon ke project ini.
3. Integrasi Neon akan menyediakan variabel koneksi database secara otomatis. API mendeteksi `DATABASE_URL`, `POSTGRES_URL`, atau `NEON_DATABASE_URL`; kamu tidak perlu menyalin atau menempel connection string sendiri.
4. Tambahkan Environment Variable `ADMIN_TOKEN` dengan token admin pilihanmu (bebas panjangnya, jangan kosong).
5. Buat database Neon melalui integrasi tersebut, lalu jalankan isi `neon-schema.sql` sekali di Neon SQL Editor.
6. Deploy ulang project. Buka `/admin` dan masuk memakai nilai `ADMIN_TOKEN`.

## Pengembangan lokal
Untuk menjalankan backend database secara lokal, tetap diperlukan database yang bisa diakses. Cara termudah adalah memakai project Neon yang sama dan mengatur `DATABASE_URL` secara lokal di file `.env` (jangan commit file `.env`). Saat deploy Vercel, URL database diisi otomatis oleh integrasi Neon.

## Admin
- Tidak menggunakan Supabase dan tidak membutuhkan email untuk login admin.
- Token admin ditentukan melalui `ADMIN_TOKEN` saat setup. Setelah masuk, token dapat diganti melalui tab Pengaturan; panjang token bebas, tetapi tidak boleh kosong.
- Token disimpan sebagai SHA-256 hash di tabel `admin_config`.
- Pesanan tersimpan di Neon dan diperbarui otomatis tiap 15 detik.

Catatan: akun pelanggan demo yang sudah ada di halaman toko tetap mengikuti implementasi lokal browser; integrasi database/email Supabase sudah dilepas.
