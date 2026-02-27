-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 26, 2026 at 07:08 PM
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
-- Database: `laravel`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `judul` varchar(191) NOT NULL,
  `penulis_id` bigint(20) UNSIGNED NOT NULL,
  `penerbit_id` bigint(20) UNSIGNED NOT NULL,
  `kategori_id` bigint(20) UNSIGNED DEFAULT NULL,
  `tahun` year(4) NOT NULL,
  `stok` int(11) NOT NULL,
  `foto` varchar(191) DEFAULT NULL,
  `file_buku` varchar(191) DEFAULT NULL COMMENT 'Path file PDF E-Book',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `judul`, `penulis_id`, `penerbit_id`, `kategori_id`, `tahun`, `stok`, `foto`, `file_buku`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 'Cantik itu luka', 1, 1, 1, '2022', 5, NULL, 'ebooks/A1N8y3xsZIZoVMNCRP4aVOwPLTECTDpyPaHLo6jp.pdf', NULL, NULL, '2026-02-26 16:17:25', 6),
(2, 'Cantik itu luka', 1, 1, 1, '2022', 5, NULL, 'ebooks/mkYF7RoCSkF0kjgv9Z0zcWm9uKbjjgptlRMdn1Lt.pdf', NULL, NULL, NULL, NULL),
(3, 'Kita pergi hari ini', 2, 2, 1, '2022', 10, 'covers/mqpgt3O5YLc0i835bUkwyaNnmY24mvrhpBrGQqmi.jpg', 'ebooks/GN4eurFP6fDgy55A3m1PUl5Xfj48gIlMY2qESq67.pdf', NULL, NULL, NULL, NULL),
(4, 'Bintang', 3, 3, 1, '2023', 12, 'covers/Y01Lfv7xQ4K4M3thQsoUSrTeBp797Qat5PW9h5gs.webp', 'ebooks/NMDnqF9xJSCzfijDa95JaDJpPDnJ8sXmU2lj7BKV.pdf', NULL, NULL, NULL, NULL),
(5, 'Lintang Hukum', 4, 4, 1, '2023', 3, 'covers/3VuoB54RyuGn3fPgHFdDLGrH3ecPCglTzvTv0b7n.jpg', 'ebooks/JAIGGZvpit7YuGANDc8aSiFR60K1O9W0bfXpV63p.pdf', NULL, NULL, NULL, NULL),
(6, 'Bedda - beda emang asyik', 5, 5, 2, '2024', 14, 'covers/AQIwJtfxI2xikhGCo5nhYayssONeuYNQiLjNteGc.png', 'ebooks/xwU1LVVDTZ2tdvnfnR4yy677LnymPy7YXT4WaPlU.pdf', NULL, NULL, NULL, NULL),
(7, 'Tempo', 6, 6, 3, '2024', 4, 'covers/AEGxCXgdXIV7hBeyA8RWfWCyFNhzGSR35f2M33I5.jpg', 'ebooks/RgpyBVoLFMduia9SSqXbOHFGky6gUwmroTI5klGL.pdf', NULL, NULL, NULL, NULL),
(8, 'Gus Dur', 7, 7, 4, '2024', 3, 'covers/O2t3WyV37y1jQfIhbAXucZ5Q3tIPRHw8zSLcPzDV.jpg', 'ebooks/pU7sWYFlV8Hdk0UE50SeJKQ8Iua4dWfjt0JuRQYM.pdf', NULL, NULL, NULL, NULL),
(9, 'Ancika', 8, 8, 5, '2025', 13, 'covers/nZjp3yqPgR2ar0XykSrk3JrWjbEfuqgHaAqY9Jqu.jpg', 'ebooks/bUyDaOCKXi8fUPOuCOhFVKaEGHsKwPitFXMUyyU8.pdf', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `book_reports`
--

CREATE TABLE `book_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `book_id` bigint(20) UNSIGNED NOT NULL,
  `issue_type` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('pending','reviewed','resolved') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(191) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(191) NOT NULL,
  `owner` varchar(191) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `data_masuk_buku`
--

CREATE TABLE `data_masuk_buku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `book_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(11) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `data_masuk_buku`
--

INSERT INTO `data_masuk_buku` (`id`, `book_id`, `jumlah`, `tanggal_masuk`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 9, 10, '2026-02-28', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `denda`
--

CREATE TABLE `denda` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL COMMENT 'Peminjam/Member',
  `book_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Buku yang rusak/hilang',
  `loan_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Referensi peminjaman',
  `tipe_denda` enum('kerusakan','hilang') NOT NULL DEFAULT 'kerusakan' COMMENT 'Tipe denda',
  `nominal_denda` decimal(10,2) NOT NULL DEFAULT 0.00 COMMENT 'Nominal denda dalam rupiah',
  `keterangan` text DEFAULT NULL COMMENT 'Deskripsi kerusakan/hilang',
  `status_persetujuan` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending' COMMENT 'Status approval denda',
  `status_pembayaran` enum('belum_bayar','sudah_bayar') NOT NULL DEFAULT 'belum_bayar' COMMENT 'Status pembayaran',
  `konfirmator_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Admin yang approve denda',
  `tanggal_approval` timestamp NULL DEFAULT NULL COMMENT 'Waktu approval denda',
  `catatan_approval` text DEFAULT NULL COMMENT 'Catatan dari admin saat approve',
  `petugas_id` bigint(20) UNSIGNED DEFAULT NULL COMMENT 'Petugas yang confirm pembayaran',
  `tanggal_konfirmasi_bayar` timestamp NULL DEFAULT NULL COMMENT 'Waktu konfirmasi pembayaran',
  `keterangan_pembayaran` text DEFAULT NULL COMMENT 'Keterangan pembayaran (bukti transfer, dll)',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `edit_histories`
--

CREATE TABLE `edit_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `table_name` varchar(191) NOT NULL,
  `action_type` varchar(191) DEFAULT NULL,
  `row_id` bigint(20) UNSIGNED NOT NULL,
  `perubahan` text DEFAULT NULL,
  `old_values` text DEFAULT NULL,
  `new_values` text DEFAULT NULL,
  `edited_by` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(191) DEFAULT NULL,
  `user_agent` varchar(191) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `edit_histories`
--

INSERT INTO `edit_histories` (`id`, `table_name`, `action_type`, `row_id`, `perubahan`, `old_values`, `new_values`, `edited_by`, `ip_address`, `user_agent`, `latitude`, `longitude`, `created_at`, `updated_at`) VALUES
(1, 'users', 'login', 5, 'User logged in', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264268, 104.00385160, '2026-02-26 14:33:44', '2026-02-26 14:39:08'),
(2, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266315, 104.00386448, '2026-02-26 14:34:03', '2026-02-26 14:34:03'),
(3, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266315, 104.00386448, '2026-02-26 14:34:09', '2026-02-26 14:34:09'),
(4, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266315, 104.00386448, '2026-02-26 14:34:12', '2026-02-26 14:34:12'),
(5, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266315, 104.00386448, '2026-02-26 14:34:15', '2026-02-26 14:34:15'),
(6, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266315, 104.00386448, '2026-02-26 14:34:17', '2026-02-26 14:34:17'),
(7, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264268, 104.00385160, '2026-02-26 14:38:42', '2026-02-26 14:38:42'),
(8, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264268, 104.00385160, '2026-02-26 14:39:08', '2026-02-26 14:39:08'),
(9, 'users', 'logout', 5, 'User logged out', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 14:39:13', '2026-02-26 14:39:13'),
(10, 'users', 'login', 6, 'User logged in', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:46:42', '2026-02-26 14:52:58'),
(11, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:46', '2026-02-26 14:46:46'),
(12, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:48', '2026-02-26 14:46:48'),
(13, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:52', '2026-02-26 14:46:52'),
(14, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:53', '2026-02-26 14:46:53'),
(15, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:55', '2026-02-26 14:46:55'),
(16, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:46:56', '2026-02-26 14:46:56'),
(17, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258719, 104.00383731, '2026-02-26 14:47:01', '2026-02-26 14:47:01'),
(18, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:48', '2026-02-26 14:52:48'),
(19, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:50', '2026-02-26 14:52:50'),
(20, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:52', '2026-02-26 14:52:52'),
(21, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:54', '2026-02-26 14:52:54'),
(22, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:56', '2026-02-26 14:52:56'),
(23, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 14:52:58', '2026-02-26 14:52:58'),
(24, 'users', 'logout', 6, 'User logged out', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 14:59:43', '2026-02-26 14:59:43'),
(25, 'users', 'login', 6, 'User logged in', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13254396, 104.00385132, '2026-02-26 15:00:05', '2026-02-26 15:27:30'),
(26, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13265178, 104.00385489, '2026-02-26 15:00:15', '2026-02-26 15:00:15'),
(27, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261050, 104.00388586, '2026-02-26 15:16:26', '2026-02-26 15:16:26'),
(28, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 15:19:09', '2026-02-26 15:19:09'),
(29, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 15:19:10', '2026-02-26 15:19:10'),
(30, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13271546, 104.00383323, '2026-02-26 15:21:01', '2026-02-26 15:21:01'),
(31, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13271546, 104.00383323, '2026-02-26 15:21:03', '2026-02-26 15:21:03'),
(32, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13271546, 104.00383323, '2026-02-26 15:21:11', '2026-02-26 15:21:11'),
(33, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13271546, 104.00383323, '2026-02-26 15:21:17', '2026-02-26 15:21:17'),
(34, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13271546, 104.00383323, '2026-02-26 15:21:25', '2026-02-26 15:21:25'),
(35, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.14250000, 104.01250000, '2026-02-26 15:22:21', '2026-02-26 15:22:21'),
(36, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 15:24:23', '2026-02-26 15:24:23'),
(37, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13254396, 104.00385132, '2026-02-26 15:27:26', '2026-02-26 15:27:26'),
(38, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13254396, 104.00385132, '2026-02-26 15:27:30', '2026-02-26 15:27:30'),
(39, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13264864, 104.00387399, '2026-02-26 15:35:37', '2026-02-26 15:35:37'),
(40, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 15:43:54', '2026-02-26 15:43:54'),
(41, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.14250000, 104.01250000, '2026-02-26 16:08:32', '2026-02-26 16:08:32'),
(42, 'books', 'create', 1, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:16:46', '2026-02-26 16:16:46'),
(43, 'books', 'create', 2, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:16:51', '2026-02-26 16:16:51'),
(44, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13256826, 104.00391472, '2026-02-26 16:17:21', '2026-02-26 16:17:21'),
(45, 'books', 'delete', 1, 'Buku dihapus (Soft Delete)', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:17:25', '2026-02-26 16:17:25'),
(46, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13256826, 104.00391472, '2026-02-26 16:17:28', '2026-02-26 16:17:28'),
(47, 'books', 'create', 3, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:28:23', '2026-02-26 16:28:23'),
(48, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260658, 104.00386768, '2026-02-26 16:28:49', '2026-02-26 16:28:49'),
(49, 'books', 'create', 4, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:32:25', '2026-02-26 16:32:25'),
(50, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13256795, 104.00391568, '2026-02-26 16:32:40', '2026-02-26 16:32:40'),
(51, 'books', 'create', 5, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:35:25', '2026-02-26 16:35:25'),
(52, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262058, 104.00389127, '2026-02-26 16:35:41', '2026-02-26 16:35:41'),
(53, 'books', 'create', 6, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:38:19', '2026-02-26 16:38:19'),
(54, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258358, 104.00385124, '2026-02-26 16:38:27', '2026-02-26 16:38:27'),
(55, 'books', 'create', 7, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:41:37', '2026-02-26 16:41:37'),
(56, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263299, 104.00387187, '2026-02-26 16:41:54', '2026-02-26 16:41:54'),
(57, 'books', 'create', 8, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:43:33', '2026-02-26 16:43:33'),
(58, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263299, 104.00387187, '2026-02-26 16:43:42', '2026-02-26 16:43:42'),
(59, 'books', 'create', 9, 'Buku baru ditambahkan', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:45:18', '2026-02-26 16:45:18'),
(60, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261110, 104.00390284, '2026-02-26 16:45:31', '2026-02-26 16:45:31'),
(61, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261110, 104.00390284, '2026-02-26 16:45:51', '2026-02-26 16:45:51'),
(62, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268989, 104.00384026, '2026-02-26 16:50:13', '2026-02-26 16:50:13'),
(63, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268989, 104.00384026, '2026-02-26 16:50:18', '2026-02-26 16:50:18'),
(64, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268989, 104.00384026, '2026-02-26 16:50:36', '2026-02-26 16:50:36'),
(65, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268989, 104.00384026, '2026-02-26 16:50:40', '2026-02-26 16:50:40'),
(66, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266399, 104.00386284, '2026-02-26 16:50:44', '2026-02-26 16:50:44'),
(67, 'users', 'delete', 7, 'User dihapus (Soft Delete)', NULL, NULL, 6, NULL, NULL, NULL, NULL, '2026-02-26 16:50:50', '2026-02-26 16:50:50'),
(68, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266399, 104.00386284, '2026-02-26 16:50:51', '2026-02-26 16:50:51'),
(69, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266399, 104.00386284, '2026-02-26 16:50:54', '2026-02-26 16:50:54'),
(70, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13266399, 104.00386284, '2026-02-26 16:51:00', '2026-02-26 16:51:00'),
(71, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:21', '2026-02-26 17:07:21'),
(72, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:46', '2026-02-26 17:07:46'),
(73, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:51', '2026-02-26 17:07:51'),
(74, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:51', '2026-02-26 17:07:51'),
(75, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:53', '2026-02-26 17:07:53'),
(76, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13262282, 104.00386184, '2026-02-26 17:07:55', '2026-02-26 17:07:55'),
(77, 'users', 'logout', 6, 'User logged out', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:08:05', '2026-02-26 17:08:05'),
(78, 'users', 'login', 5, 'User logged in', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:08:28', '2026-02-26 17:09:03'),
(79, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13259848, 104.00385093, '2026-02-26 17:08:30', '2026-02-26 17:08:30'),
(80, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13259848, 104.00385093, '2026-02-26 17:08:36', '2026-02-26 17:08:36'),
(81, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:09:03', '2026-02-26 17:09:03'),
(82, 'users', 'logout', 5, 'User logged out', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:09:06', '2026-02-26 17:09:06'),
(83, 'users', 'login', 5, 'User logged in', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:09:40', '2026-02-26 17:09:53'),
(84, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:09:42', '2026-02-26 17:09:42'),
(85, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:09:45', '2026-02-26 17:09:45'),
(86, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261613, 104.00384117, '2026-02-26 17:09:53', '2026-02-26 17:09:53'),
(87, 'users', 'logout', 5, 'User logged out', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:09:58', '2026-02-26 17:09:58'),
(88, 'users', 'login', 6, 'User logged in', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258093, 104.00395970, '2026-02-26 17:10:27', '2026-02-26 17:22:15'),
(89, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 17:10:31', '2026-02-26 17:10:31'),
(90, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 17:10:35', '2026-02-26 17:10:35'),
(91, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 17:10:41', '2026-02-26 17:10:41'),
(92, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263391, 104.00388016, '2026-02-26 17:10:55', '2026-02-26 17:10:55'),
(93, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261484, 104.00384421, '2026-02-26 17:11:10', '2026-02-26 17:11:10'),
(94, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258093, 104.00395970, '2026-02-26 17:22:06', '2026-02-26 17:22:06'),
(95, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13258093, 104.00395970, '2026-02-26 17:22:15', '2026-02-26 17:22:15'),
(96, 'users', 'logout', 6, 'User logged out', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:22:22', '2026-02-26 17:22:22'),
(97, 'users', 'login', 5, 'User logged in', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13257216, 104.00386395, '2026-02-26 17:22:42', '2026-02-26 17:28:00'),
(98, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:22:44', '2026-02-26 17:22:44'),
(99, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:22:46', '2026-02-26 17:22:46'),
(100, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:22:48', '2026-02-26 17:22:48'),
(101, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:22:59', '2026-02-26 17:22:59'),
(102, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:23:03', '2026-02-26 17:23:03'),
(103, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13260149, 104.00393476, '2026-02-26 17:23:13', '2026-02-26 17:23:13'),
(104, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13257216, 104.00386395, '2026-02-26 17:28:00', '2026-02-26 17:28:00'),
(105, 'users', 'logout', 5, 'User logged out', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:28:05', '2026-02-26 17:28:05'),
(106, 'users', 'login', 5, 'User logged in', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263585, 104.00388624, '2026-02-26 17:32:17', '2026-02-26 17:36:34'),
(107, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13267425, 104.00379042, '2026-02-26 17:32:28', '2026-02-26 17:32:28'),
(108, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13267425, 104.00379042, '2026-02-26 17:32:41', '2026-02-26 17:32:41'),
(109, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268295, 104.00376359, '2026-02-26 17:34:17', '2026-02-26 17:34:17'),
(110, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268295, 104.00376359, '2026-02-26 17:35:15', '2026-02-26 17:35:15'),
(111, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268295, 104.00376359, '2026-02-26 17:35:17', '2026-02-26 17:35:17'),
(112, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268295, 104.00376359, '2026-02-26 17:35:37', '2026-02-26 17:35:37'),
(113, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268519, 104.00376876, '2026-02-26 17:35:59', '2026-02-26 17:35:59'),
(114, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268519, 104.00376876, '2026-02-26 17:36:29', '2026-02-26 17:36:29'),
(115, 'users', 'location_ping', 5, 'User location update', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263585, 104.00388624, '2026-02-26 17:36:34', '2026-02-26 17:36:34'),
(116, 'users', 'logout', 5, 'User logged out', NULL, NULL, 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', NULL, NULL, '2026-02-26 17:36:50', '2026-02-26 17:36:50'),
(117, 'users', 'login', 6, 'User logged in', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268401, 104.00381289, '2026-02-26 17:37:12', '2026-02-26 17:41:09'),
(118, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263585, 104.00388624, '2026-02-26 17:37:13', '2026-02-26 17:37:13'),
(119, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13263585, 104.00388624, '2026-02-26 17:37:28', '2026-02-26 17:37:28'),
(120, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261942, 104.00387509, '2026-02-26 17:39:14', '2026-02-26 17:39:14'),
(121, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13261942, 104.00387509, '2026-02-26 17:39:39', '2026-02-26 17:39:39'),
(122, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268264, 104.00382197, '2026-02-26 17:39:55', '2026-02-26 17:39:55'),
(123, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268264, 104.00382197, '2026-02-26 17:39:56', '2026-02-26 17:39:56'),
(124, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268264, 104.00382197, '2026-02-26 17:40:04', '2026-02-26 17:40:04'),
(125, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268264, 104.00382197, '2026-02-26 17:40:16', '2026-02-26 17:40:16'),
(126, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13265060, 104.00383845, '2026-02-26 17:40:31', '2026-02-26 17:40:31'),
(127, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13265060, 104.00383845, '2026-02-26 17:40:46', '2026-02-26 17:40:46'),
(128, 'users', 'location_ping', 6, 'User location update', NULL, NULL, 6, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 1.13268401, 104.00381289, '2026-02-26 17:41:09', '2026-02-26 17:41:09');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jabatans`
--

CREATE TABLE `jabatans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_jabatan` varchar(100) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_kategori` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id`, `nama_kategori`, `created_at`, `updated_at`) VALUES
(1, 'Novel', NULL, NULL),
(2, 'Komik', NULL, NULL),
(3, 'Majalah', NULL, NULL),
(4, 'Biografi', NULL, NULL),
(5, 'Romantis', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `levels`
--

CREATE TABLE `levels` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_level` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `levels`
--

INSERT INTO `levels` (`id`, `nama_level`, `created_at`, `updated_at`) VALUES
(1, 'Admin', '2026-02-26 14:13:05', '2026-02-26 14:13:05'),
(2, 'Admin2', NULL, NULL),
(3, 'siswa', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_14_111957_create_penulis_table', 1),
(5, '2025_09_14_112004_create_penerbit_table', 1),
(6, '2025_09_16_130231_create_books_table', 1),
(7, '2025_09_25_054201_add_foto_to_books_table', 1),
(8, '2025_10_05_105010_create_data_masuk_buku_table', 1),
(9, '2025_10_05_105016_create_peminjaman_buku_table', 1),
(10, '2025_10_05_130921_add_level_id_to_users_table', 1),
(11, '2025_10_10_090228_create_kategori_table', 1),
(12, '2025_10_11_090542_add_kategori_id_to_books_table', 1),
(13, '2025_10_14_161302_create_jabatans_table', 1),
(14, '2025_10_14_161338_create_penjagas_table', 1),
(15, '2025_10_14_161443_create_peminjams_table', 1),
(16, '2025_11_05_130937_create_levels_table', 1),
(17, '2026_01_12_173225_add_verification_code_to_users_table', 1),
(18, '2026_01_13_042817_update_status_in_peminjaman_buku_table', 1),
(19, '2026_01_13_063645_create_permissions_table', 1),
(20, '2026_01_13_063650_create_role_permissions_table', 1),
(21, '2026_01_13_063653_add_super_admin_level', 1),
(22, '2026_01_13_073418_add_email_verified_at_to_users_table', 1),
(23, '2026_01_13_073448_update_existing_users_email_verified_at', 1),
(24, '2026_01_14_002719_add_soft_deletes_to_books', 1),
(25, '2026_01_14_013336_create_settings_table', 1),
(26, '2026_01_14_015406_add_deleted_at_to_users_table', 1),
(27, '2026_01_14_081603_change_tanggal_columns_to_datetime_in_peminjaman_buku_table', 1),
(28, '2026_01_14_143029_add_deleted_by_to_tables', 1),
(29, '2026_01_14_150000_create_edit_histories_table', 1),
(30, '2026_01_14_160000_add_old_new_values_to_edit_histories_table', 1),
(31, '2026_01_14_200000_create_user_level_histories_table', 1),
(32, '2026_01_26_192000_create_password_resets_table', 1),
(33, '2026_01_26_193500_add_no_hp_to_users_table', 1),
(34, '2026_01_26_195000_add_location_and_ip_to_edit_histories', 1),
(35, '2026_01_26_203000_add_file_buku_to_books_table', 1),
(36, '2026_01_26_221728_add_denda_to_peminjaman_buku_table', 1),
(37, '2026_01_26_222150_add_whatsapp_to_users_table', 1),
(38, '2026_01_26_223300_create_request_buku_table', 1),
(39, '2026_01_26_233826_update_status_enum_add_rusak_hilang_to_peminjaman_buku', 1),
(40, '2026_01_27_080124_add_fonnte_token_to_settings_table', 1),
(41, '2026_01_27_083650_create_book_reports_table', 1),
(42, '2026_02_03_213006_create_menus_table', 1),
(43, '2026_02_03_213015_create_problem_reports_table', 1),
(44, '2026_02_03_213025_add_discord_webhook_to_settings_table', 1),
(45, '2026_02_27_000000_create_denda_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `peminjaman_buku`
--

CREATE TABLE `peminjaman_buku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `book_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_pinjam` datetime NOT NULL,
  `tanggal_kembali` datetime DEFAULT NULL,
  `status` enum('pending_pinjam','dipinjam','pending_kembali','dikembalikan','rusak','hilang') DEFAULT 'pending_pinjam',
  `denda` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjaman_buku`
--

INSERT INTO `peminjaman_buku` (`id`, `book_id`, `user_id`, `tanggal_pinjam`, `tanggal_kembali`, `status`, `denda`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 9, 5, '2026-02-27 00:11:05', '2026-03-06 00:11:05', 'dipinjam', 0, '2026-02-26 17:09:01', NULL, NULL, NULL),
(2, 4, 5, '2026-02-27 00:10:40', '2026-02-27 00:10:54', 'rusak', 55000, '2026-02-26 17:09:52', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `peminjams`
--

CREATE TABLE `peminjams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `jenis_kelamin` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `peminjams`
--

INSERT INTO `peminjams` (`id`, `user_id`, `alamat`, `no_hp`, `jenis_kelamin`, `created_at`, `updated_at`) VALUES
(1, 5, NULL, NULL, NULL, '2026-02-26 14:33:19', '2026-02-26 14:33:19');

-- --------------------------------------------------------

--
-- Table structure for table `penerbit`
--

CREATE TABLE `penerbit` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_penerbit` varchar(191) NOT NULL,
  `alamat` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penerbit`
--

INSERT INTO `penerbit` (`id`, `nama_penerbit`, `alamat`, `created_at`, `updated_at`) VALUES
(1, 'angel', NULL, NULL, NULL),
(2, 'natasya', NULL, NULL, NULL),
(3, 'met', NULL, NULL, NULL),
(4, 'je', NULL, NULL, NULL),
(5, 'mey', NULL, NULL, NULL),
(6, 'nat', NULL, NULL, NULL),
(7, 'liong', NULL, NULL, NULL),
(8, 'jey', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `penjagas`
--

CREATE TABLE `penjagas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `jabatan_id` bigint(20) UNSIGNED NOT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penulis`
--

CREATE TABLE `penulis` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_penulis` varchar(191) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penulis`
--

INSERT INTO `penulis` (`id`, `nama_penulis`, `email`, `created_at`, `updated_at`) VALUES
(1, 'Eka Kurniawan', NULL, NULL, NULL),
(2, 'ziggy', NULL, NULL, NULL),
(3, 'Tere Liye', NULL, NULL, NULL),
(4, 'autwit', NULL, NULL, NULL),
(5, 'Fergi JNX', NULL, NULL, NULL),
(6, 'jofan', NULL, NULL, NULL),
(7, 'zae', NULL, NULL, NULL),
(8, 'diil', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `module` varchar(191) NOT NULL,
  `action` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `problem_reports`
--

CREATE TABLE `problem_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `photo_proof` varchar(191) DEFAULT NULL,
  `status` enum('pending','processed','rejected') NOT NULL DEFAULT 'pending',
  `admin_note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `request_buku`
--

CREATE TABLE `request_buku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `judul_buku` varchar(191) NOT NULL,
  `penulis` varchar(191) DEFAULT NULL,
  `kategori` varchar(191) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `status` enum('pending','disetujui','ditolak') NOT NULL DEFAULT 'pending',
  `alasan_penolakan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `request_buku`
--

INSERT INTO `request_buku` (`id`, `user_id`, `judul_buku`, `penulis`, `kategori`, `deskripsi`, `status`, `alasan_penolakan`, `created_at`, `updated_at`) VALUES
(1, 5, 'take a chance with me', 'niki', NULL, 'sangat berkesan novel nya', 'disetujui', NULL, '2026-02-26 14:39:07', '2026-02-26 15:20:49');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `level_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('rrazZvAAp1grUX0qoiWBZDSZFHGUaL41EY9RA0MI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'YTo2OntzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozNDoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2xhcG9yYW5tYXN1ayI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NjoiX3Rva2VuIjtzOjQwOiJUMVhRekhsZlBNTEtWRnRRMVNCNEJTQkZsbWUweGlpWkZYNGRvb3poIjtzOjI6ImlkIjtpOjY7czo0OiJuYW1lIjtzOjU6ImFkbWluIjtzOjU6ImxldmVsIjtpOjE7fQ==', 1772127669);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `whatsapp` varchar(191) DEFAULT NULL,
  `no_hp` varchar(191) DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) NOT NULL,
  `level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `verification_code` varchar(191) DEFAULT NULL,
  `code_expires_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `whatsapp`, `no_hp`, `email_verified_at`, `password`, `level_id`, `created_at`, `updated_at`, `verification_code`, `code_expires_at`, `deleted_at`, `deleted_by`) VALUES
(5, 'jesi', 'jesi@j', NULL, NULL, '2026-02-26 14:33:19', '$2y$12$71sl1UCVu8pcoje2bhUn9.AatBS.lNlukjiKZs8Nv96cHDnQpINIi', 3, '2026-02-26 14:33:19', '2026-02-26 14:33:19', NULL, NULL, NULL, NULL),
(6, 'admin', 'admin@a', NULL, NULL, NULL, '$2y$12$lpfyta2G7VB8QNMBAGqTO.LdCAGWTWHDmhqb05FnecIOTCnRbG.4G', 1, NULL, NULL, NULL, NULL, NULL, NULL),
(7, '', '', NULL, NULL, NULL, '', 1, NULL, NULL, NULL, NULL, '2026-02-26 16:50:50', 6);

-- --------------------------------------------------------

--
-- Table structure for table `user_level_histories`
--

CREATE TABLE `user_level_histories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `old_level_id` bigint(20) UNSIGNED DEFAULT NULL,
  `new_level_id` bigint(20) UNSIGNED NOT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`),
  ADD KEY `books_penulis_id_foreign` (`penulis_id`),
  ADD KEY `books_penerbit_id_foreign` (`penerbit_id`),
  ADD KEY `books_kategori_id_foreign` (`kategori_id`);

--
-- Indexes for table `book_reports`
--
ALTER TABLE `book_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `book_reports_user_id_foreign` (`user_id`),
  ADD KEY `book_reports_book_id_foreign` (`book_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `data_masuk_buku`
--
ALTER TABLE `data_masuk_buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `data_masuk_buku_book_id_foreign` (`book_id`);

--
-- Indexes for table `denda`
--
ALTER TABLE `denda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `denda_konfirmator_id_foreign` (`konfirmator_id`),
  ADD KEY `denda_petugas_id_foreign` (`petugas_id`),
  ADD KEY `denda_user_id_index` (`user_id`),
  ADD KEY `denda_book_id_index` (`book_id`),
  ADD KEY `denda_loan_id_index` (`loan_id`),
  ADD KEY `denda_status_persetujuan_index` (`status_persetujuan`),
  ADD KEY `denda_status_pembayaran_index` (`status_pembayaran`);

--
-- Indexes for table `edit_histories`
--
ALTER TABLE `edit_histories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jabatans`
--
ALTER TABLE `jabatans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indexes for table `peminjaman_buku`
--
ALTER TABLE `peminjaman_buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjaman_buku_book_id_foreign` (`book_id`),
  ADD KEY `peminjaman_buku_user_id_foreign` (`user_id`);

--
-- Indexes for table `peminjams`
--
ALTER TABLE `peminjams`
  ADD PRIMARY KEY (`id`),
  ADD KEY `peminjams_user_id_foreign` (`user_id`);

--
-- Indexes for table `penerbit`
--
ALTER TABLE `penerbit`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `penjagas`
--
ALTER TABLE `penjagas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `penjagas_user_id_foreign` (`user_id`),
  ADD KEY `penjagas_jabatan_id_foreign` (`jabatan_id`);

--
-- Indexes for table `penulis`
--
ALTER TABLE `penulis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_unique` (`name`),
  ADD UNIQUE KEY `permissions_slug_unique` (`slug`);

--
-- Indexes for table `problem_reports`
--
ALTER TABLE `problem_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `problem_reports_user_id_foreign` (`user_id`);

--
-- Indexes for table `request_buku`
--
ALTER TABLE `request_buku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `request_buku_user_id_foreign` (`user_id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_level_id_permission_id_unique` (`level_id`,`permission_id`),
  ADD KEY `role_permissions_permission_id_foreign` (`permission_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_level_id_foreign` (`level_id`);

--
-- Indexes for table `user_level_histories`
--
ALTER TABLE `user_level_histories`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `book_reports`
--
ALTER TABLE `book_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `data_masuk_buku`
--
ALTER TABLE `data_masuk_buku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `denda`
--
ALTER TABLE `denda`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `edit_histories`
--
ALTER TABLE `edit_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jabatans`
--
ALTER TABLE `jabatans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `levels`
--
ALTER TABLE `levels`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `peminjaman_buku`
--
ALTER TABLE `peminjaman_buku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `peminjams`
--
ALTER TABLE `peminjams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `penerbit`
--
ALTER TABLE `penerbit`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `penjagas`
--
ALTER TABLE `penjagas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `penulis`
--
ALTER TABLE `penulis`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `problem_reports`
--
ALTER TABLE `problem_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `request_buku`
--
ALTER TABLE `request_buku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_level_histories`
--
ALTER TABLE `user_level_histories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books`
--
ALTER TABLE `books`
  ADD CONSTRAINT `books_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `books_penerbit_id_foreign` FOREIGN KEY (`penerbit_id`) REFERENCES `penerbit` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `books_penulis_id_foreign` FOREIGN KEY (`penulis_id`) REFERENCES `penulis` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `book_reports`
--
ALTER TABLE `book_reports`
  ADD CONSTRAINT `book_reports_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `book_reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `data_masuk_buku`
--
ALTER TABLE `data_masuk_buku`
  ADD CONSTRAINT `data_masuk_buku_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `denda`
--
ALTER TABLE `denda`
  ADD CONSTRAINT `denda_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `denda_konfirmator_id_foreign` FOREIGN KEY (`konfirmator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `denda_loan_id_foreign` FOREIGN KEY (`loan_id`) REFERENCES `peminjaman_buku` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `denda_petugas_id_foreign` FOREIGN KEY (`petugas_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `denda_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjaman_buku`
--
ALTER TABLE `peminjaman_buku`
  ADD CONSTRAINT `peminjaman_buku_book_id_foreign` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `peminjaman_buku_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `peminjams`
--
ALTER TABLE `peminjams`
  ADD CONSTRAINT `peminjams_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penjagas`
--
ALTER TABLE `penjagas`
  ADD CONSTRAINT `penjagas_jabatan_id_foreign` FOREIGN KEY (`jabatan_id`) REFERENCES `jabatans` (`id`),
  ADD CONSTRAINT `penjagas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `problem_reports`
--
ALTER TABLE `problem_reports`
  ADD CONSTRAINT `problem_reports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `request_buku`
--
ALTER TABLE `request_buku`
  ADD CONSTRAINT `request_buku_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_level_id_foreign` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_level_id_foreign` FOREIGN KEY (`level_id`) REFERENCES `levels` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
