# Rumah Tani Coffee Roasters — Website Starter

Website statis siap-deploy untuk GitHub Pages.

## Isi
- `index.html` — website publik responsif.
- `products.json` — data katalog yang dapat diedit.
- `settings.json` — nomor WhatsApp dan alamat.
- `assets/logo-rumah-tani.png` — logo brand; `assets/produk-rumah-tani-asli.webp` dan dua crop produk — foto dari pengguna.

## Penting tentang fitur admin dan biaya Rp0
GitHub Pages hanya menyajikan file statis. Paket ini tidak memiliki login admin aman, upload gambar/PDF online, atau database bersama. Untuk mengubah katalog publik, edit `products.json` dan `settings.json` di repositori GitHub lalu commit perubahan. Untuk unggah foto, tambahkan file ke folder `assets` dan ubah nilai `image` di `products.json`. Letakkan katalog PDF dengan nama `katalog-rumah-tani.pdf` di folder utama.

Jangan menaruh password, token GitHub, atau rahasia apa pun di file JavaScript publik.

## Pengaturan awal
1. Edit `settings.json`: nomor WhatsApp sudah diisi `628117675171`; dan isi `address`.
2. Edit `products.json`: ganti semua nama, deskripsi, harga, origin, process, tasting notes, dan foto contoh dengan data produk asli. Harga belum diisi karena belum diberikan; masukkan harga asli sebelum menerima pesanan.
3. Logo dan foto produk sudah diganti menggunakan aset yang diberikan.
4. Tambahkan PDF katalog bila sudah tersedia.

## Deploy ke GitHub Pages
1. Buat repository publik bernama `rumah-tani-coffee-roasters` pada akun GitHub.
2. Unggah seluruh isi folder ini (bukan folder pembungkusnya) ke root repository.
3. Buka Settings → Pages.
4. Pada Build and deployment, pilih Deploy from a branch.
5. Pilih branch `main` dan folder `/ (root)`, lalu Save.
6. Tunggu proses publikasi. URL biasanya `https://USERNAME.github.io/rumah-tani-coffee-roasters/`.

GitHub Pages gratis untuk repository publik, tetapi tidak menjamin layanan selalu tersedia tanpa batas waktu. Domain khusus opsional dan biasanya berbayar.

## Admin Dashboard (butuh Supabase Free)
Dashboard admin tersedia di `admin.html`. Agar login, penyimpanan produk, dan upload foto/PDF benar-benar aktif:
1. Buat project gratis di https://supabase.com/ dan salin Project URL serta publishable/anon key.
2. Isi `supabase-config.js` dengan URL dan key tersebut. Key publik/anon boleh berada di frontend jika RLS aktif; JANGAN pernah gunakan `service_role` key.
3. Di Supabase SQL Editor, jalankan isi `supabase-schema.sql`.
4. Di Authentication > Users, buat akun admin dengan email dan password.
5. Di Storage, buat bucket publik bernama `rumah-tani-media`. Atur policy agar hanya `authenticated` yang boleh upload/update/delete, sedangkan pembacaan file publik diperbolehkan.
6. Upload seluruh file ke GitHub, lalu buka `https://USERNAME.github.io/REPOSITORY/admin.html` untuk login.
7. Setelah database diisi, halaman publik akan membaca produk dan pengaturan dari Supabase; bila Supabase belum dikonfigurasi, halaman publik memakai JSON lokal.

Penting: RLS policy pada schema ini mengizinkan semua akun yang berhasil login sebagai authenticated mengelola konten. Jangan aktifkan pendaftaran publik (Sign up) untuk pengunjung. Buat akun admin sendiri melalui dashboard Supabase. Untuk keamanan yang lebih ketat, batasi akses admin berdasarkan email/role.
