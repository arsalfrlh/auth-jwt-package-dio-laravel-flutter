-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 16 Nov 2025 pada 10.56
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
-- Database: `db_auth_jwt`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `barang`
--

CREATE TABLE `barang` (
  `id` int(11) NOT NULL,
  `nama_barang` varchar(255) NOT NULL,
  `merk` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `barang`
--

INSERT INTO `barang` (`id`, `nama_barang`, `merk`, `harga`, `created_at`, `updated_at`) VALUES
(1, 'Test', 'test', 1000, '2025-11-08 20:23:33', '2025-11-10 03:59:26'),
(2, 'Wet', 'wset', 2000, '2025-11-10 03:57:55', '2025-11-10 03:57:55');

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-3pJ7nM7TuhLqHfBI', 'a:1:{s:11:\"valid_until\";i:1762650848;}', 1763859728),
('laravel-cache-57aLDNGToGBbjAxu', 'a:1:{s:11:\"valid_until\";i:1762652475;}', 1763859735),
('laravel-cache-9nxlCgeDOcCnZBot', 'a:1:{s:11:\"valid_until\";i:1762650322;}', 1763859742),
('laravel-cache-avmfkq1z7unoLYpu', 'a:1:{s:11:\"valid_until\";i:1762772242;}', 1763859742),
('laravel-cache-buoZeg0Eq61q0dsu', 'a:1:{s:11:\"valid_until\";i:1762680363;}', 1763859723),
('laravel-cache-cA6g1SBbppiMotQr', 'a:1:{s:11:\"valid_until\";i:1762679117;}', 1763859737),
('laravel-cache-erzCBt8PARA4jqvY', 'a:1:{s:11:\"valid_until\";i:1762679605;}', 1763859745),
('laravel-cache-ex0h5TnDYYAl8mhL', 'a:1:{s:11:\"valid_until\";i:1762650386;}', 1763859746),
('laravel-cache-exKEqLewTv47vt3e', 'a:1:{s:11:\"valid_until\";i:1762680220;}', 1763859760),
('laravel-cache-F425NSdMKQnnb9yt', 'a:1:{s:11:\"valid_until\";i:1762679361;}', 1763859741),
('laravel-cache-g6lwUtIFI7ya8rcA', 'a:1:{s:11:\"valid_until\";i:1762678953;}', 1763859753),
('laravel-cache-GB1LRFrANbEc1ldy', 'a:1:{s:11:\"valid_until\";i:1762650727;}', 1763859727),
('laravel-cache-hrjFaYG4hCYaAMJa', 'a:1:{s:11:\"valid_until\";i:1762650542;}', 1763859722),
('laravel-cache-i5weHbUtzQZmqcyH', 'a:1:{s:11:\"valid_until\";i:1762608727;}', 1763815507),
('laravel-cache-Ibkhguq30lFu7xso', 'a:1:{s:11:\"valid_until\";i:1762658591;}', 1763859731),
('laravel-cache-im5Bwpve6fM2JDtX', 'a:1:{s:11:\"valid_until\";i:1762657117;}', 1763859757),
('laravel-cache-KeRWSPrAC0UqMzPr', 'a:1:{s:11:\"valid_until\";i:1762679528;}', 1763859728),
('laravel-cache-l0EC2QFdPysDMPZs', 'a:1:{s:11:\"valid_until\";i:1762658881;}', 1763859721),
('laravel-cache-L7Hu4OmL3E2MSAiE', 'a:1:{s:11:\"valid_until\";i:1762679178;}', 1763859738),
('laravel-cache-lJdjgmcgHbg4VZLO', 'a:1:{s:11:\"valid_until\";i:1762773108;}', 1763859708),
('laravel-cache-lND8hae22JMAFaAl', 'a:1:{s:11:\"valid_until\";i:1762650984;}', 1763859744),
('laravel-cache-nhqwWdd2Tr9wIdkg', 'a:1:{s:11:\"valid_until\";i:1762679909;}', 1763859749),
('laravel-cache-NvOj4oc5nIwISS95', 'a:1:{s:11:\"valid_until\";i:1762652199;}', 1763859759),
('laravel-cache-Q8Gyaz9T2rGAFGta', 'a:1:{s:11:\"valid_until\";i:1762659367;}', 1763859727),
('laravel-cache-sBeWsuNNkIHJWPjk', 'a:1:{s:11:\"valid_until\";i:1762658664;}', 1763859744),
('laravel-cache-SVpUYET8Ktzn346f', 'a:1:{s:11:\"valid_until\";i:1762651098;}', 1763859738),
('laravel-cache-u3sLxjmogLTgZG5G', 'a:1:{s:11:\"valid_until\";i:1762679049;}', 1763859729),
('laravel-cache-UZhpKF5FLzGR8yCP', 'a:1:{s:11:\"valid_until\";i:1762680692;}', 1763859752),
('laravel-cache-V50KWnG0fIDRMPPB', 'a:1:{s:11:\"valid_until\";i:1762680155;}', 1763859755),
('laravel-cache-v5k9i3GwRbhVNHNw', 'a:1:{s:11:\"valid_until\";i:1762650127;}', 1763859727),
('laravel-cache-wn5HpTpMdlX5Da2e', 'a:1:{s:11:\"valid_until\";i:1762652720;}', 1763859740),
('laravel-cache-X837Q6THlefCdt3o', 'a:1:{s:11:\"valid_until\";i:1762772311;}', 1763859751),
('laravel-cache-XhugvyvO1NvtyuOA', 'a:1:{s:11:\"valid_until\";i:1762679754;}', 1763859714),
('laravel-cache-XkZeLoGgXp8Qa9wN', 'a:1:{s:11:\"valid_until\";i:1762657190;}', 1763859710),
('laravel-cache-ZR3LytpX04bqotd6', 'a:1:{s:11:\"valid_until\";i:1762650255;}', 1763859735),
('laravel-cache-zVGlQURy0fhTC452', 'a:1:{s:11:\"valid_until\";i:1762680462;}', 1763859762),
('laravel-cache-ZWfZYTgYQKbvKjWq', 'a:1:{s:11:\"valid_until\";i:1762679997;}', 1763859717);

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `gambar`
--

CREATE TABLE `gambar` (
  `id` int(11) NOT NULL,
  `id_barang` int(11) NOT NULL,
  `nama_gambar` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `gambar`
--

INSERT INTO `gambar` (`id`, `id_barang`, `nama_gambar`, `created_at`, `updated_at`) VALUES
(1, 1, '1762680701_IMG_20251025_212640.jpg', '2025-11-08 20:23:33', '2025-11-09 02:31:41'),
(2, 1, '1762658613_IMG_20250902_185123.jpg', '2025-11-08 20:23:33', '2025-11-08 20:23:33');

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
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
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_08_110217_create_personal_access_tokens_table', 1),
(5, '2025_11_09_014625_create_barangs_table', 2),
(6, '2025_11_09_014914_create_gambars_table', 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Kwanzaa', 'arsal@gmail.com', NULL, '$2y$12$pTyY5aWllNLNVm9ESdlgv.nelUqL4M/3aUMZ0wHs2MJ4e2rBCTFzW', NULL, '2025-11-08 04:25:56', '2025-11-08 04:25:56');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `gambar`
--
ALTER TABLE `gambar`
  ADD PRIMARY KEY (`id`),
  ADD KEY `gambar_id_barang_foreign` (`id_barang`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `barang`
--
ALTER TABLE `barang`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `gambar`
--
ALTER TABLE `gambar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `gambar`
--
ALTER TABLE `gambar`
  ADD CONSTRAINT `gambar_id_barang_foreign` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
