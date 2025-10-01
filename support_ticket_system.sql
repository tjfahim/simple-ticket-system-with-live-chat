-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 01, 2025 at 04:32 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `support_ticket_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `ticket_id`, `user_id`, `comment`, `created_at`, `updated_at`) VALUES
(1, 9, 2, 'ok', '2025-10-01 08:10:26', '2025-10-01 08:10:26'),
(2, 9, 3, 'thanks', '2025-10-01 08:10:38', '2025-10-01 08:10:38');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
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
-- Table structure for table `jobs`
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
-- Table structure for table `job_batches`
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
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `ticket_id`, `user_id`, `message`, `created_at`, `updated_at`) VALUES
(1, 2, 1, 'hi', '2025-10-01 07:15:05', '2025-10-01 07:15:05'),
(2, 2, 1, 'hello', '2025-10-01 07:15:16', '2025-10-01 07:15:16'),
(3, 2, 1, 'hii3', '2025-10-01 07:18:33', '2025-10-01 07:18:33'),
(4, 2, 1, 'as', '2025-10-01 07:22:58', '2025-10-01 07:22:58'),
(5, 2, 1, 'hi', '2025-10-01 07:23:04', '2025-10-01 07:23:04'),
(6, 2, 1, 'asd', '2025-10-01 07:45:15', '2025-10-01 07:45:15'),
(7, 2, 1, 'sd', '2025-10-01 07:45:43', '2025-10-01 07:45:43'),
(8, 8, 1, 'hi', '2025-10-01 07:46:02', '2025-10-01 07:46:02'),
(9, 8, 1, 'hello', '2025-10-01 07:50:32', '2025-10-01 07:50:32'),
(10, 8, 1, 'sad', '2025-10-01 07:50:37', '2025-10-01 07:50:37'),
(11, 8, 1, 'as', '2025-10-01 07:50:49', '2025-10-01 07:50:49'),
(12, 8, 1, 'as', '2025-10-01 07:52:19', '2025-10-01 07:52:19'),
(13, 8, 1, 'as', '2025-10-01 07:52:22', '2025-10-01 07:52:22'),
(14, 8, 1, 'ok', '2025-10-01 07:52:29', '2025-10-01 07:52:29'),
(15, 8, 2, 'hi', '2025-10-01 07:52:53', '2025-10-01 07:52:53'),
(16, 8, 2, 'hi', '2025-10-01 07:54:11', '2025-10-01 07:54:11'),
(17, 8, 2, 'a', '2025-10-01 07:54:18', '2025-10-01 07:54:18'),
(18, 8, 2, 'hi', '2025-10-01 07:55:54', '2025-10-01 07:55:54'),
(19, 8, 2, 'asd', '2025-10-01 07:58:08', '2025-10-01 07:58:08'),
(20, 8, 2, 'as', '2025-10-01 07:59:56', '2025-10-01 07:59:56'),
(21, 8, 2, 'as', '2025-10-01 08:02:16', '2025-10-01 08:02:16'),
(22, 8, 2, 'all ok?', '2025-10-01 08:02:29', '2025-10-01 08:02:29'),
(23, 9, 3, 'hi', '2025-10-01 08:03:18', '2025-10-01 08:03:18'),
(24, 9, 2, 'hello', '2025-10-01 08:03:28', '2025-10-01 08:03:28'),
(25, 9, 3, 'ok', '2025-10-01 08:10:52', '2025-10-01 08:10:52');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_09_30_143350_add_role_to_users_table', 1),
(5, '2025_09_30_145509_create_personal_access_tokens_table', 1),
(6, '2025_09_30_150504_create_tickets_table', 1),
(11, '2025_09_30_150602_create_comments_table', 2),
(12, '2025_10_01_115827_create_messages_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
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

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(2, 'App\\Models\\User', 1, 'apiToken', '5eba3cf09fd54098c25c1bc1a5346a0a87fafba167c4bb8ded738f8cca5a8aee', '[\"*\"]', '2025-10-01 05:21:44', NULL, '2025-10-01 04:59:35', '2025-10-01 05:21:44'),
(3, 'App\\Models\\User', 2, 'apiToken', 'a74a31997c58491c8580dd72c0c378e3f02432187206e44bd43adf18996ddebd', '[\"*\"]', '2025-10-01 05:34:00', NULL, '2025-10-01 05:22:13', '2025-10-01 05:34:00'),
(4, 'App\\Models\\User', 2, 'apiToken', '576eb93863e00fe060ace33438087575b202cb553f0f45be9fb58cfd66b4862a', '[\"*\"]', '2025-10-01 05:50:06', NULL, '2025-10-01 05:34:06', '2025-10-01 05:50:06'),
(5, 'App\\Models\\User', 1, 'apiToken', '89156885014968a7cd5e1f967fc041f2471c40a54421ef761752d639079314cd', '[\"*\"]', '2025-10-01 05:50:28', NULL, '2025-10-01 05:50:19', '2025-10-01 05:50:28'),
(6, 'App\\Models\\User', 2, 'apiToken', '0f8c655307e943e68714e642953db443b5d01b6afb72dc3944b0cf648b524849', '[\"*\"]', '2025-10-01 05:52:03', NULL, '2025-10-01 05:50:54', '2025-10-01 05:52:03'),
(7, 'App\\Models\\User', 3, 'apiToken', '6309e9c09b60bc6b7eafa293f0a13d3a97ce6c53bd7c878c1cf5dd50932210d6', '[\"*\"]', '2025-10-01 05:53:02', NULL, '2025-10-01 05:52:37', '2025-10-01 05:53:02'),
(8, 'App\\Models\\User', 2, 'apiToken', 'deb3b681e4f3e856b1070343d10e16b9f58cc951d5db80e6636b090c0f8050d0', '[\"*\"]', '2025-10-01 05:53:44', NULL, '2025-10-01 05:53:12', '2025-10-01 05:53:44'),
(9, 'App\\Models\\User', 2, 'apiToken', '7ed1fedbae54cfe18a6ac88d55fbee78462cac75b70d93e0ef559b32db40fc7b', '[\"*\"]', NULL, NULL, '2025-10-01 05:53:50', '2025-10-01 05:53:50'),
(10, 'App\\Models\\User', 3, 'apiToken', '4308ab37814c6449a521194a8499c46a40e0a4db3cda4efeb7447397008d1734', '[\"*\"]', '2025-10-01 05:54:02', NULL, '2025-10-01 05:53:54', '2025-10-01 05:54:02'),
(11, 'App\\Models\\User', 2, 'apiToken', 'a1db9e052a4beeb7e926af2158f0fea4d419c655be7cdcc6d7b25662922f2b19', '[\"*\"]', '2025-10-01 06:20:54', NULL, '2025-10-01 05:54:09', '2025-10-01 06:20:54'),
(12, 'App\\Models\\User', 1, 'apiToken', 'dc44f84ddb7dcc46eeb051ace87c5c24355ae87efb05a3565c34c86173537960', '[\"*\"]', '2025-10-01 07:52:34', NULL, '2025-10-01 06:21:11', '2025-10-01 07:52:34'),
(13, 'App\\Models\\User', 2, 'apiToken', '0a236f7946b7a85b844ed641bfc4ac823c2b77953ea6fa31ff69275ff07b6861', '[\"*\"]', '2025-10-01 08:10:59', NULL, '2025-10-01 07:52:43', '2025-10-01 08:10:59'),
(14, 'App\\Models\\User', 3, 'apiToken', '9339d896f5a3509be4ed83495b911ee775a23ad6ec5136ebffd519fc525277f1', '[\"*\"]', '2025-10-01 08:10:53', NULL, '2025-10-01 08:02:49', '2025-10-01 08:10:53');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Q50bAURPW02KMQTepgEmoBKIHG79ZulzCkV419wd', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidXRPQjlTdFBMSFlVTndvTXVsWkRQeTNWbnBURXpIbWNDN2pWU1lweiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90aWNrZXRzLzkvY2hhdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759327859),
('vxgfwpDufDC5lt7V2HRjU9HyytP3YXRIe2GFJ0dw', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMUNUTzFXWUlDQTFIZTBra0p6WmdTOWxDVTJUQ3kzWkRGRHpiU2VxSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC90aWNrZXRzLzkvY2hhdCI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1759327853);

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `priority` enum('Low','Medium','High') NOT NULL DEFAULT 'Low',
  `attachment` varchar(255) DEFAULT NULL,
  `status` enum('Open','In Progress','Resolved','Closed') NOT NULL DEFAULT 'Open',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `user_id`, `subject`, `description`, `category`, `priority`, `attachment`, `status`, `created_at`, `updated_at`) VALUES
(2, 1, 's', 's', 's', 'Low', 'attachments/oCqdjPQnFIBTJOVcpuiCEFIqJncbDIMdEhv0JK0I.jpg', 'Closed', '2025-09-30 09:23:42', '2025-09-30 09:23:42'),
(8, 1, 'bne', 'asd', 'asd', 'Low', NULL, 'Open', '2025-10-01 07:45:55', '2025-10-01 07:45:55'),
(9, 3, 'as', 'ds', 'ds', 'Low', NULL, 'Open', '2025-10-01 08:03:10', '2025-10-01 08:03:10');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'customer'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`) VALUES
(1, 't', 't@t.com', NULL, '$2y$12$s0MH.DsOj0MHG5n2Dgs9JeJhpsGm..RPXsRrOPpsd42QudOr3FEgG', NULL, '2025-09-30 09:17:00', '2025-09-30 09:17:00', 'customer'),
(2, 'admin', 'admin@admin.com', NULL, '$2y$12$u9IsOVUoh1nFO.W5imqLGeaSLgASLl6l1Ko3gLscY5bcGTiE35rUq', NULL, '2025-10-01 05:22:13', '2025-10-01 05:22:13', 'admin'),
(3, 'test', 'test@test.test', NULL, '$2y$12$HFTJgbp.KEyxVsTgKVcDpOFDPTXKtMzY5CG.uHn1GiqENPVl0Q8Ve', NULL, '2025-10-01 05:52:37', '2025-10-01 05:52:37', 'customer');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_ticket_id_foreign` (`ticket_id`),
  ADD KEY `comments_user_id_foreign` (`user_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_ticket_id_foreign` (`ticket_id`),
  ADD KEY `messages_user_id_foreign` (`user_id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tickets_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ticket_id_foreign` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
