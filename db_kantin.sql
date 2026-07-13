-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 02 Jun 2026 pada 04.22
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_kantin`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `id` int(11) UNSIGNED NOT NULL,
  `kode` varchar(20) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `stok` decimal(15,2) NOT NULL DEFAULT 0.00,
  `stok_min` decimal(15,2) NOT NULL DEFAULT 0.00,
  `harga_satuan` decimal(15,2) NOT NULL DEFAULT 0.00,
  `supplier_id` int(11) UNSIGNED DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_pembelian`
--

CREATE TABLE `detail_pembelian` (
  `id` int(11) UNSIGNED NOT NULL,
  `pembelian_id` int(11) UNSIGNED NOT NULL,
  `produk_id` int(11) UNSIGNED DEFAULT NULL,
  `nama_item` varchar(150) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `qty` decimal(15,2) NOT NULL,
  `harga_satuan` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `id` int(11) UNSIGNED NOT NULL,
  `penjualan_id` int(11) UNSIGNED NOT NULL,
  `produk_id` int(11) UNSIGNED NOT NULL,
  `nama_produk` varchar(150) NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `qty` int(11) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`id`, `penjualan_id`, `produk_id`, `nama_produk`, `harga`, `qty`, `subtotal`) VALUES
(1, 1, 1, 'Nasi Goreng', 15000.00, 1, 15000.00),
(2, 2, 11, 'Testing 123', 10000.00, 1, 10000.00),
(3, 3, 2, 'Mie Goreng', 13000.00, 1, 13000.00),
(4, 4, 1, 'Nasi Goreng', 15000.00, 2, 30000.00);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kas_flow`
--

CREATE TABLE `kas_flow` (
  `id` int(11) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `jenis` enum('masuk','keluar') NOT NULL DEFAULT 'masuk',
  `kategori` varchar(100) NOT NULL,
  `keterangan` varchar(255) NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `referensi_id` int(11) DEFAULT NULL,
  `referensi_type` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kas_flow`
--

INSERT INTO `kas_flow` (`id`, `tanggal`, `jenis`, `kategori`, `keterangan`, `jumlah`, `referensi_id`, `referensi_type`, `created_at`) VALUES
(1, '2026-06-01', 'masuk', 'Penjualan', 'Penjualan TRX202606010001', 15000.00, 1, 'penjualan', NULL),
(2, '2026-06-01', 'masuk', 'Penjualan', 'Penjualan TRX202606010002', 10000.00, 2, 'penjualan', NULL),
(3, '2026-06-01', 'masuk', 'Penjualan', 'Penjualan TRX202606010003', 13000.00, 3, 'penjualan', NULL),
(4, '2026-06-01', 'masuk', 'Penjualan', 'Penjualan TRX202606010004', 30000.00, 4, 'penjualan', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` int(11) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Makanan Berat', 'Nasi, lauk, dan makanan mengenyangkan', '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(2, 'Makanan Ringan', 'Snack dan cemilan', '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(3, 'Minuman', 'Minuman dingin dan hangat', '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(4, 'Dessert', 'Es krim, kue, dan makanan penutup', '2026-06-01 08:43:11', '2026-06-01 08:43:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int(11) NOT NULL,
  `batch` int(11) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2024-01-01-000001', 'App\\Database\\Migrations\\CreateAllTables', 'default', 'App', 1780303378, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pembelian`
--

CREATE TABLE `pembelian` (
  `id` int(11) UNSIGNED NOT NULL,
  `kode_pembelian` varchar(30) NOT NULL,
  `supplier_id` int(11) UNSIGNED DEFAULT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('diterima','pending','batal') NOT NULL DEFAULT 'diterima',
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `id` int(11) UNSIGNED NOT NULL,
  `tanggal` date NOT NULL,
  `kategori` enum('bahan_baku','operasional','gaji','lainnya') NOT NULL DEFAULT 'operasional',
  `keterangan` varchar(255) NOT NULL,
  `jumlah` decimal(15,2) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `penjualan`
--

CREATE TABLE `penjualan` (
  `id` int(11) UNSIGNED NOT NULL,
  `kode_transaksi` varchar(30) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `tanggal` datetime NOT NULL,
  `total_harga` decimal(15,2) NOT NULL DEFAULT 0.00,
  `diskon` decimal(15,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(15,2) NOT NULL DEFAULT 0.00,
  `uang_bayar` decimal(15,2) NOT NULL DEFAULT 0.00,
  `kembalian` decimal(15,2) NOT NULL DEFAULT 0.00,
  `metode_bayar` enum('tunai','transfer','qris','debit') NOT NULL DEFAULT 'tunai',
  `status` enum('selesai','batal') NOT NULL DEFAULT 'selesai',
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `penjualan`
--

INSERT INTO `penjualan` (`id`, `kode_transaksi`, `user_id`, `tanggal`, `total_harga`, `diskon`, `total_bayar`, `uang_bayar`, `kembalian`, `metode_bayar`, `status`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'TRX202606010001', 1, '2026-06-01 08:52:24', 15000.00, 0.00, 15000.00, 15000.00, 0.00, 'tunai', 'selesai', '', '2026-06-01 08:52:24', '2026-06-01 08:52:24'),
(2, 'TRX202606010002', 1, '2026-06-01 08:53:35', 10000.00, 0.00, 10000.00, 10000.00, 0.00, 'tunai', 'selesai', '', '2026-06-01 08:53:35', '2026-06-01 08:53:35'),
(3, 'TRX202606010003', 1, '2026-06-01 08:55:57', 13000.00, 0.00, 13000.00, 13000.00, 0.00, 'tunai', 'selesai', '', '2026-06-01 08:55:57', '2026-06-01 08:55:57'),
(4, 'TRX202606010004', 3, '2026-06-01 08:59:18', 30000.00, 0.00, 30000.00, 100000.00, 70000.00, 'tunai', 'selesai', '', '2026-06-01 08:59:18', '2026-06-01 08:59:18');

-- --------------------------------------------------------

--
-- Struktur dari tabel `produk`
--

CREATE TABLE `produk` (
  `id` int(11) UNSIGNED NOT NULL,
  `kode_produk` varchar(20) NOT NULL,
  `nama` varchar(150) NOT NULL,
  `kategori_id` int(11) UNSIGNED DEFAULT NULL,
  `harga_beli` decimal(15,2) NOT NULL DEFAULT 0.00,
  `harga_jual` decimal(15,2) NOT NULL DEFAULT 0.00,
  `stok` int(11) NOT NULL DEFAULT 0,
  `stok_min` int(11) NOT NULL DEFAULT 5,
  `satuan` varchar(30) NOT NULL DEFAULT 'pcs',
  `deskripsi` text DEFAULT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `produk`
--

INSERT INTO `produk` (`id`, `kode_produk`, `nama`, `kategori_id`, `harga_beli`, `harga_jual`, `stok`, `stok_min`, `satuan`, `deskripsi`, `gambar`, `aktif`, `created_at`, `updated_at`) VALUES
(1, 'MKN001', 'Nasi Goreng', 1, 8000.00, 15000.00, 47, 5, 'porsi', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(2, 'MKN002', 'Mie Goreng', 1, 7000.00, 13000.00, 39, 5, 'porsi', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(3, 'MKN003', 'Nasi Ayam', 1, 10000.00, 18000.00, 30, 5, 'porsi', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(4, 'MKN004', 'Bakso', 1, 8000.00, 14000.00, 35, 5, 'mangkok', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(5, 'SNK001', 'Keripik Singkong', 2, 3000.00, 5000.00, 100, 10, 'bungkus', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(6, 'SNK002', 'Roti Bakar', 2, 4000.00, 7000.00, 60, 10, 'buah', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(7, 'MNM001', 'Teh Manis', 3, 1500.00, 4000.00, 100, 10, 'gelas', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(8, 'MNM002', 'Es Jeruk', 3, 2000.00, 5000.00, 80, 10, 'gelas', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(9, 'MNM003', 'Air Mineral', 3, 2000.00, 4000.00, 120, 20, 'botol', '', '1780366681_e09064eb8473da65c7f7.webp', 1, '2026-06-01 08:43:11', '2026-06-02 02:18:01'),
(10, 'MNM004', 'Kopi Hitam', 3, 2000.00, 5000.00, 70, 10, 'gelas', NULL, NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(11, 'MAK005', 'Testing 123', 1, 0.00, 10000.00, 7, 5, 'pcs', 'test', NULL, 1, '2026-06-01 08:47:43', '2026-06-01 08:53:24');

-- --------------------------------------------------------

--
-- Struktur dari tabel `supplier`
--

CREATE TABLE `supplier` (
  `id` int(11) UNSIGNED NOT NULL,
  `nama` varchar(150) NOT NULL,
  `telepon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `kontak` varchar(100) DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `supplier`
--

INSERT INTO `supplier` (`id`, `nama`, `telepon`, `email`, `alamat`, `kontak`, `keterangan`, `aktif`, `created_at`, `updated_at`) VALUES
(1, 'UD Sumber Rejeki', '081234567890', 'sumberrejeki@email.com', 'Jl. Pasar Baru No. 10', 'Pak Budi', NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(2, 'CV Maju Bersama', '082345678901', 'majubersama@email.com', 'Jl. Industri No. 5', 'Bu Sari', NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11'),
(3, 'Toko Sembako Jaya', '083456789012', NULL, 'Jl. Raya Utama No. 22', 'Pak Joko', NULL, 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('owner','admin','kasir') NOT NULL DEFAULT 'kasir',
  `aktif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`, `aktif`, `created_at`, `updated_at`) VALUES
(1, 'Owner Kantin', 'owner', '$2y$10$1G9Ox0Feq/9ZVj51nBoFb.T.TGxoqNGjjUcFV3dLAkwuoVRwOoO5m', 'owner', 1, '2026-06-01 08:43:10', '2026-06-01 08:43:10'),
(2, 'Administrator', 'admin', '$2y$10$vqu5T01QZlgJJFzE/kGt9O8YgHePdxlOlckIpWVBNLYGpL/z7k2na', 'admin', 1, '2026-06-01 08:43:10', '2026-06-01 08:43:10'),
(3, 'Kasir 1', 'kasir', '$2y$10$CeTj4sreiqliuEZytatO5.fsex9KirsglaIfWkedOSRQNGX4NBOaC', 'kasir', 1, '2026-06-01 08:43:11', '2026-06-01 08:43:11');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode` (`kode`);

--
-- Indeks untuk tabel `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kas_flow`
--
ALTER TABLE `kas_flow`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pembelian` (`kode_pembelian`);

--
-- Indeks untuk tabel `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_transaksi` (`kode_transaksi`);

--
-- Indeks untuk tabel `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`);

--
-- Indeks untuk tabel `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `bahan_baku`
--
ALTER TABLE `bahan_baku`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `kas_flow`
--
ALTER TABLE `kas_flow`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `produk`
--
ALTER TABLE `produk`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `supplier`
--
ALTER TABLE `supplier`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
