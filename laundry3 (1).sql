-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 08, 2026 at 09:31 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laundry3`
--

-- --------------------------------------------------------

--
-- Table structure for table `history_stok`
--

CREATE TABLE `history_stok` (
  `id` int(10) UNSIGNED NOT NULL,
  `stok_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `jenis` enum('masuk','keluar') NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `history_stok`
--

INSERT INTO `history_stok` (`id`, `stok_id`, `user_id`, `jenis`, `jumlah`, `keterangan`, `created_at`) VALUES
(1, 1, 1, 'masuk', 20.00, 'Stok awal', '2026-07-04 12:07:18'),
(2, 2, 1, 'masuk', 10.00, 'Stok awal', '2026-07-04 12:07:59'),
(3, 3, 1, 'masuk', 15.00, 'Stok awal', '2026-07-04 12:08:34'),
(4, 4, 1, 'masuk', 10.00, 'Stok awal', '2026-07-04 12:09:24'),
(5, 5, 1, 'masuk', 10.00, 'Stok awal', '2026-07-04 12:09:52'),
(6, 6, 1, 'masuk', 5.00, 'Stok awal', '2026-07-04 12:10:24');

-- --------------------------------------------------------

--
-- Table structure for table `kategori_layanan`
--

CREATE TABLE `kategori_layanan` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori_layanan`
--

INSERT INTO `kategori_layanan` (`id`, `nama`, `deskripsi`, `created_at`) VALUES
(1, 'Klioan ', 'Cuci lipat atau cuci setrika yang dihitung per kilogram. Cocok untuk pakaian harian.', '2026-07-04 11:42:04'),
(2, 'Satuan', 'Layanan khusus per potong untuk pakaian atau barang yang butuh penanganan ekstra.', '2026-07-04 11:42:17'),
(3, 'Express', 'Layanan super cepat (misal: 3 jam / 6 jam / 24 jam) dengan tarif khusus.', '2026-07-04 11:42:29');

-- --------------------------------------------------------

--
-- Table structure for table `layanan`
--

CREATE TABLE `layanan` (
  `id` int(10) UNSIGNED NOT NULL,
  `kategori_id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `satuan` enum('kg','pcs','item') NOT NULL DEFAULT 'kg',
  `harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `estimasi_jam` int(10) UNSIGNED NOT NULL DEFAULT 24,
  `deskripsi` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `layanan`
--

INSERT INTO `layanan` (`id`, `kategori_id`, `nama`, `satuan`, `harga`, `estimasi_jam`, `deskripsi`, `status`, `created_at`) VALUES
(1, 1, 'Cuci Setrika Kiloan', 'kg', 7000.00, 24, 'Cuci bersih, wangi, plus setrika rapi. Proses pengerjaan standar.', 'aktif', '2026-07-04 11:45:56'),
(2, 3, 'Layanan Kiloan Kliat', 'kg', 14000.00, 6, 'Layanan super cepat, selesai dalam waktu 6 jam saja. Cocok untuk kebutuhan mendesak.', 'aktif', '2026-07-04 11:47:03'),
(3, 2, 'Bed Cover Besar(Jumbo)', 'pcs', 25000.00, 48, 'Pencucian khusus bed cover ukuran besar menggunakan deterjen antiseptik agar tungau dan debu hilang maksimal.', 'aktif', '2026-07-04 11:48:14'),
(4, 1, 'Cuci Kering Lipat', 'kg', 5000.00, 24, 'Cuci bersih dan lipat rapi (tanpa setrika).', 'aktif', '2026-07-04 11:49:34'),
(5, 1, 'Setrika Saja', 'kg', 4500.00, 24, 'Layanan setrika rapi saja untuk pakaian yang sudah dicuci sendiri.', 'aktif', '2026-07-04 11:50:09'),
(6, 2, 'Selimut/ Sprei', 'kg', 15000.00, 24, 'Cuci satuan untuk selimut tebal atau sprei kasur.', 'aktif', '2026-07-04 11:50:53'),
(7, 2, 'Kemeja/ Jas', 'item', 15000.00, 48, 'Penanganan cuci khusus untuk kemeja formal atau jas agar serat kain terjaga.', 'aktif', '2026-07-04 11:51:24'),
(8, 2, 'Sepatu', 'item', 30000.00, 48, 'Cuci dan treatment khusus pembersihan sepatu.', 'aktif', '2026-07-04 11:52:11'),
(9, 2, 'Gaun/ Dress', 'item', 40000.00, 48, 'Penanganan cuci khusus untuk gaun panjang (long dress), gaun pesta, atau pakaian berbahan brokat, sutra, dan berpayet mewah.', 'aktif', '2026-07-04 11:56:18'),
(10, 2, 'Tas ', 'item', 35000.00, 24, 'Cuci satuan untuk ransel sekolah, tas ransel laptop, tote bag kain, atau tas olahraga.', 'aktif', '2026-07-04 12:00:03'),
(11, 2, 'Tas Premium', 'item', 45000.00, 48, 'Perawatan pembersihan mendalam (deep clean) untuk tas berbahan kulit, suede, denim tebal, atau tas jinjing (handbag) premium wanita.', 'aktif', '2026-07-04 12:00:49'),
(12, 2, 'Boneka Kecil (Uk <= 30cm)', 'pcs', 10000.00, 24, 'Cuci satuan untuk boneka ukuran kecil (di bawah 30 cm) seperti gantungan kunci boneka atau boneka tangan.', 'aktif', '2026-07-04 12:03:42'),
(13, 2, 'Boneka Sedang (Uk 30cm - 60cm)', 'pcs', 20000.00, 48, 'Cuci satuan untuk boneka ukuran sedang (tinggi/panjang sekitar 30-60 cm) seperti boneka beruang standar.', 'aktif', '2026-07-04 12:05:02'),
(14, 2, 'Boneka Jumbo (Uk <= 60cm)', 'pcs', 50000.00, 72, 'Cuci khusus untuk boneka ukuran besar atau jumbo (di atas 60 cm) seperti boneka beruang besar (teddy bear besar).', 'aktif', '2026-07-04 12:06:12'),
(15, 3, 'Setrika Saja', 'kg', 5000.00, 24, '', 'aktif', '2026-07-04 14:50:49');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `id` int(10) UNSIGNED NOT NULL,
  `kode_pelanggan` varchar(20) NOT NULL,
  `nama` varchar(100) NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `total_transaksi` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`id`, `kode_pelanggan`, `nama`, `no_hp`, `alamat`, `email`, `total_transaksi`, `created_at`, `updated_at`) VALUES
(1, 'PLG-0001', 'Dhia Kansa Rona', '085956099647', 'Perumahan Taman Seruni Jl. Flamboyan 38 Gamer, Pekalongan Timur, Pekalongan City, Central Java, Indonesia', NULL, 2, '2026-07-04 05:18:24', '2026-07-04 14:54:52');

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan_auth`
--

CREATE TABLE `pelanggan_auth` (
  `id` int(10) UNSIGNED NOT NULL,
  `pelanggan_id` int(10) UNSIGNED NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pelanggan_auth`
--

INSERT INTO `pelanggan_auth` (`id`, `pelanggan_id`, `email`, `password`, `created_at`) VALUES
(1, 1, 'dhiakansa1230@gmail.com', '$2y$10$7qpQJiifbtdLH5a2Du/1SOi9EzQfL64e6VJrGAk1jXzbw8viRmnl2', '2026-07-04 12:18:24');

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama_usaha` varchar(100) NOT NULL DEFAULT 'Mafie Laundry',
  `alamat` text DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `instagram` varchar(100) DEFAULT NULL,
  `jam_operasional` varchar(100) DEFAULT 'Senin - Sabtu: 07:00 - 21:00',
  `logo` varchar(255) DEFAULT NULL,
  `nota_footer` text DEFAULT NULL,
  `nama_bank` varchar(100) DEFAULT NULL,
  `no_rekening` varchar(50) DEFAULT NULL,
  `nama_rekening` varchar(100) DEFAULT NULL,
  `gambar_qris` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengaturan`
--

INSERT INTO `pengaturan` (`id`, `nama_usaha`, `alamat`, `no_hp`, `email`, `instagram`, `jam_operasional`, `logo`, `nota_footer`, `nama_bank`, `no_rekening`, `nama_rekening`, `gambar_qris`, `created_at`, `updated_at`) VALUES
(1, 'Mafie Laundry', 'Badren, Sidarejo, Kec. Tirto, Kabupaten Pekalongan, Jawa Tengah 51151', '085848952219', 'mafielaundry@gmail.com', 'mafielaundry_', 'Senin - Sabtu: 07:00 - 21:00', NULL, 'Terima kasih telah menggunakan jasa kami!', 'BRI', '006801120188506', 'DHIA KANSA RONA', '1783142499_4409f9c1708044ed640b.jpeg', '2026-07-04 11:26:01', '2026-07-05 18:01:26');

-- --------------------------------------------------------

--
-- Table structure for table `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `id` int(10) UNSIGNED NOT NULL,
  `kategori` varchar(100) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `jumlah` decimal(12,2) NOT NULL DEFAULT 0.00,
  `tanggal` date NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `bukti_foto` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `review`
--

CREATE TABLE `review` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaksi_id` int(10) UNSIGNED NOT NULL,
  `pelanggan_id` int(10) UNSIGNED NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `rating_kasir` tinyint(4) DEFAULT NULL,
  `komentar` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `review`
--

INSERT INTO `review` (`id`, `transaksi_id`, `pelanggan_id`, `rating`, `rating_kasir`, `komentar`, `created_at`) VALUES
(1, 1, 1, 5, 5, 'Pelayanan sangat baik, udah cepat, wangi, rapi lagi. Bakal jadi langganan sihh. Rekomended bgtt', '2026-07-04 14:53:18');

-- --------------------------------------------------------

--
-- Table structure for table `stok_bahan`
--

CREATE TABLE `stok_bahan` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama_bahan` varchar(100) NOT NULL,
  `satuan` varchar(30) NOT NULL,
  `stok_saat_ini` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stok_minimum` decimal(10,2) NOT NULL DEFAULT 0.00,
  `harga_per_satuan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stok_bahan`
--

INSERT INTO `stok_bahan` (`id`, `nama_bahan`, `satuan`, `stok_saat_ini`, `stok_minimum`, `harga_per_satuan`, `created_at`, `updated_at`) VALUES
(1, 'Deterjen Cair Premium', 'Liter', 20.00, 5.00, 15000.00, '2026-07-04 05:07:18', '2026-07-04 05:07:18'),
(2, 'Parfum Laundry (Mawar)', 'Liter', 10.00, 2.00, 25000.00, '2026-07-04 05:07:59', '2026-07-04 05:07:59'),
(3, 'Softener/ Pelembut', 'Liter', 15.00, 3.00, 12000.00, '2026-07-04 05:08:34', '2026-07-04 05:08:34'),
(4, 'Plastik Packing 40x60', 'Pack', 10.00, 2.00, 22000.00, '2026-07-04 05:09:24', '2026-07-04 05:09:24'),
(5, 'Plastik Packing Bed Cover', 'Pack', 10.00, 2.00, 30000.00, '2026-07-04 05:09:52', '2026-07-04 05:09:52'),
(6, 'Tag Pin / Label Penanda', 'Kotak', 5.00, 2.00, 18000.00, '2026-07-04 05:10:24', '2026-07-04 05:10:24');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi`
--

CREATE TABLE `transaksi` (
  `id` int(10) UNSIGNED NOT NULL,
  `kode_transaksi` varchar(30) NOT NULL,
  `pelanggan_id` int(10) UNSIGNED NOT NULL,
  `kasir_id` int(10) UNSIGNED DEFAULT NULL,
  `tanggal_masuk` datetime NOT NULL DEFAULT current_timestamp(),
  `estimasi_selesai` datetime DEFAULT NULL,
  `tanggal_selesai` datetime DEFAULT NULL,
  `status` enum('pending','diproses','selesai','diambil','dibatalkan') NOT NULL DEFAULT 'pending',
  `total_harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `diskon` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_bayar` decimal(12,2) NOT NULL DEFAULT 0.00,
  `metode_bayar` enum('tunai','transfer','qris') NOT NULL DEFAULT 'tunai',
  `status_bayar` enum('belum','lunas') NOT NULL DEFAULT 'belum',
  `metode_pengiriman` enum('pickup','antar_jemput') NOT NULL DEFAULT 'pickup',
  `alamat_jemput` text DEFAULT NULL,
  `catatan_jemput` varchar(255) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi`
--

INSERT INTO `transaksi` (`id`, `kode_transaksi`, `pelanggan_id`, `kasir_id`, `tanggal_masuk`, `estimasi_selesai`, `tanggal_selesai`, `status`, `total_harga`, `diskon`, `total_bayar`, `metode_bayar`, `status_bayar`, `metode_pengiriman`, `alamat_jemput`, `catatan_jemput`, `catatan`, `created_at`, `updated_at`) VALUES
(1, 'TRX-20260704-0001', 1, 2, '2026-07-04 05:19:15', '2026-07-06 05:19:15', NULL, 'diambil', 46000.00, 0.00, 46000.00, 'qris', 'lunas', 'pickup', '', '', '', '2026-07-04 05:19:15', '2026-07-05 19:30:19'),
(2, 'TRX-20260704-0002', 1, 2, '2026-07-04 07:54:52', '2026-07-05 07:54:52', '2026-07-05 19:29:53', 'diambil', 10000.00, 0.00, 10000.00, 'transfer', 'lunas', 'pickup', '', '', '', '2026-07-04 07:54:52', '2026-07-05 19:31:45');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_detail`
--

CREATE TABLE `transaksi_detail` (
  `id` int(10) UNSIGNED NOT NULL,
  `transaksi_id` int(10) UNSIGNED NOT NULL,
  `layanan_id` int(10) UNSIGNED NOT NULL,
  `qty` decimal(10,2) NOT NULL DEFAULT 1.00,
  `berat_kg` decimal(10,2) DEFAULT NULL,
  `harga_satuan` decimal(12,2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(12,2) NOT NULL DEFAULT 0.00,
  `catatan_item` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transaksi_detail`
--

INSERT INTO `transaksi_detail` (`id`, `transaksi_id`, `layanan_id`, `qty`, `berat_kg`, `harga_satuan`, `subtotal`, `catatan_item`) VALUES
(1, 1, 1, 1.00, NULL, 7000.00, 7000.00, NULL),
(2, 1, 2, 1.00, NULL, 14000.00, 14000.00, NULL),
(3, 1, 3, 1.00, NULL, 25000.00, 25000.00, NULL),
(4, 2, 15, 2.00, NULL, 5000.00, 10000.00, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','kasir') NOT NULL DEFAULT 'kasir',
  `foto` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `status` enum('aktif','nonaktif') NOT NULL DEFAULT 'aktif',
  `alasan_pecat` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `password`, `role`, `foto`, `no_hp`, `alamat`, `status`, `alasan_pecat`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Administrator', 'admin', '$2y$10$qzzj.Linc4NlYJY1Fn0YcumRzTurxtmVYOiFsKI9609l6g9LIYMwO', 'admin', NULL, NULL, NULL, 'aktif', NULL, '2026-07-04 11:26:01', '2026-07-04 11:26:01', NULL),
(2, 'Mila', 'kasir', '$2y$10$DyVHO3eE2cWJtwsNp4lnkuuwWovP4PEjx5TzYntF0zVUnCGiJ6kv.', 'kasir', NULL, '085956099647', 'Perumahan Taman Seruni Jl. Flamboyan 38 Gamer, Pekalongan Timur, Pekalongan City, Central Java, Indonesia', 'aktif', NULL, '2026-07-04 04:33:16', '2026-07-04 07:56:01', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `history_stok`
--
ALTER TABLE `history_stok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stok_id` (`stok_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `kategori_layanan`
--
ALTER TABLE `kategori_layanan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `layanan`
--
ALTER TABLE `layanan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kategori_id` (`kategori_id`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pelanggan` (`kode_pelanggan`);

--
-- Indexes for table `pelanggan_auth`
--
ALTER TABLE `pelanggan_auth`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pelanggan_id` (`pelanggan_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `review`
--
ALTER TABLE `review`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaksi_id` (`transaksi_id`),
  ADD KEY `pelanggan_id` (`pelanggan_id`);

--
-- Indexes for table `stok_bahan`
--
ALTER TABLE `stok_bahan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_transaksi` (`kode_transaksi`),
  ADD KEY `pelanggan_id` (`pelanggan_id`),
  ADD KEY `kasir_id` (`kasir_id`);

--
-- Indexes for table `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaksi_id` (`transaksi_id`),
  ADD KEY `layanan_id` (`layanan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `history_stok`
--
ALTER TABLE `history_stok`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `kategori_layanan`
--
ALTER TABLE `kategori_layanan`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `layanan`
--
ALTER TABLE `layanan`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pelanggan_auth`
--
ALTER TABLE `pelanggan_auth`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `review`
--
ALTER TABLE `review`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stok_bahan`
--
ALTER TABLE `stok_bahan`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `transaksi`
--
ALTER TABLE `transaksi`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `history_stok`
--
ALTER TABLE `history_stok`
  ADD CONSTRAINT `history_stok_ibfk_1` FOREIGN KEY (`stok_id`) REFERENCES `stok_bahan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `history_stok_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `layanan`
--
ALTER TABLE `layanan`
  ADD CONSTRAINT `layanan_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori_layanan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pelanggan_auth`
--
ALTER TABLE `pelanggan_auth`
  ADD CONSTRAINT `pelanggan_auth_ibfk_1` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD CONSTRAINT `pengeluaran_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `review`
--
ALTER TABLE `review`
  ADD CONSTRAINT `review_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `review_ibfk_2` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaksi`
--
ALTER TABLE `transaksi`
  ADD CONSTRAINT `transaksi_ibfk_1` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_ibfk_2` FOREIGN KEY (`kasir_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transaksi_detail`
--
ALTER TABLE `transaksi_detail`
  ADD CONSTRAINT `transaksi_detail_ibfk_1` FOREIGN KEY (`transaksi_id`) REFERENCES `transaksi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaksi_detail_ibfk_2` FOREIGN KEY (`layanan_id`) REFERENCES `layanan` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
