CREATE DATABASE IF NOT EXISTS db_ecommerce CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE db_ecommerce;
CREATE TABLE IF NOT EXISTS produk (
 id INT AUTO_INCREMENT PRIMARY KEY, nama VARCHAR(150) NOT NULL, deskripsi TEXT, harga DECIMAL(12,2) NOT NULL DEFAULT 0, stok INT NOT NULL DEFAULT 0, gambar VARCHAR(500), kategori VARCHAR(100) DEFAULT 'Pilihan', dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS pesanan (
 id INT AUTO_INCREMENT PRIMARY KEY, nama_pelanggan VARCHAR(150) NOT NULL, email VARCHAR(150) NOT NULL, telepon VARCHAR(40) NOT NULL, alamat TEXT NOT NULL, total DECIMAL(12,2) NOT NULL, status ENUM('Baru','Diproses','Dikirim','Selesai','Dibatalkan') DEFAULT 'Baru', dibuat_pada TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS detail_pesanan (
 id INT AUTO_INCREMENT PRIMARY KEY, pesanan_id INT NOT NULL, produk_id INT NULL, nama_produk VARCHAR(150) NOT NULL, harga DECIMAL(12,2) NOT NULL, jumlah INT NOT NULL, subtotal DECIMAL(12,2) NOT NULL, FOREIGN KEY (pesanan_id) REFERENCES pesanan(id) ON DELETE CASCADE, FOREIGN KEY (produk_id) REFERENCES produk(id) ON DELETE SET NULL
) ENGINE=InnoDB;
INSERT INTO produk (nama,deskripsi,harga,stok,gambar,kategori) VALUES
('Vas Forma','Vas keramik buatan tangan dengan siluet lembut dan glasir matte.',285000,12,'https://images.unsplash.com/photo-1578500494198-246f612d3b3d?auto=format&fit=crop&w=1000&q=85','Dekorasi'),
('Linen Table Runner','Kain linen natural yang ditenun untuk meja makan sehari-hari.',320000,8,'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?auto=format&fit=crop&w=1000&q=85','Tekstil'),
('Cangkir Sora','Sepasang cangkir stoneware dengan sentuhan glaze bernuansa pasir.',195000,16,'https://images.unsplash.com/photo-1514228742587-6b1558fcca3d?auto=format&fit=crop&w=1000&q=85','Keramik'),
('Lampu Senja','Lampu meja beraksen kayu dan cahaya hangat untuk sudut baca.',790000,5,'https://images.unsplash.com/photo-1507473885765-e6ed057f782c?auto=format&fit=crop&w=1000&q=85','Pencahayaan'),
('Mangkuk Awan','Mangkuk keramik bertekstur, dibuat dan diselesaikan dengan tangan.',165000,10,'https://images.unsplash.com/photo-1578749556568-bc2c40e68b61?auto=format&fit=crop&w=1000&q=85','Keramik'),
('Bantal Rami','Sarung bantal katun-linen dengan tekstur tenun yang ringan.',275000,7,'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?auto=format&fit=crop&w=1000&q=85','Tekstil');
