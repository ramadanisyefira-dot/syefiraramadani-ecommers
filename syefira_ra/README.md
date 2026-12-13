# Syefira Ramadani — Toko E-Commerce PHP Native

## Menjalankan aplikasi

1. Salin folder ini ke document root web server PHP (misalnya `htdocs/syefira-ramadani`).
2. Pastikan PHP 8+ dengan ekstensi `mysqli` dan MySQL/MariaDB aktif.
3. Impor `database.sql` melalui phpMyAdmin atau `mysql -u root -p < database.sql`.
4. Sesuaikan `$db_host`, `$db_user`, dan `$db_pass` di `koneksi.php` bila diperlukan.
5. Buka `http://localhost/syefira-ramadani/`.

Panel Admin: `admin.php`, kata sandi awal `admin123`. Ubah `$admin_password` di `admin.php` sebelum dipakai online. Ini autentikasi contoh; untuk toko publik, tambahkan pengelololaan akun dan HTTPS.

## Isi

- `index.php` katalog dan pencarian produk
- `produk.php` detail produk
- `keranjang.php`, `checkout.php`, `nota.php` alur pemesanan dan cetak invoice
- `admin.php` CRUD produk, status, dan daftar pesanan
- `database.sql` skema MySQL InnoDB dan data contoh

Koleksi gambar dan font menggunakan URL layanan eksternal; koneksi internet diperlukan untuk memuatnya. Transaksi checkout mengunci stok produk dan mengurangi stok hanya ketika seluruh pesanan berhasil dicatat.
