-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db.izin
CREATE DATABASE IF NOT EXISTS `db.izin` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db.izin`;

-- Dumping structure for table db.izin.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.cache: ~0 rows (approximately)

-- Dumping structure for table db.izin.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.cache_locks: ~0 rows (approximately)

-- Dumping structure for table db.izin.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table db.izin.izins
CREATE TABLE IF NOT EXISTS `izins` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `verifikator_id` bigint unsigned DEFAULT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_izin` enum('cuti','sakit','izin lain') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('diajukan','ditolak','diterima','dibatalkan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'diajukan',
  `komentar_verifikator` text COLLATE utf8mb4_unicode_ci,
  `tgl_diajukan` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `izins_user_id_foreign` (`user_id`),
  KEY `izins_verifikator_id_foreign` (`verifikator_id`),
  CONSTRAINT `izins_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `izins_verifikator_id_foreign` FOREIGN KEY (`verifikator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.izins: ~2 rows (approximately)
INSERT INTO `izins` (`id`, `user_id`, `verifikator_id`, `judul`, `isi`, `jenis_izin`, `status`, `komentar_verifikator`, `tgl_diajukan`, `created_at`, `updated_at`) VALUES
	(4, 1, 2, 'Sakit Demam', 'Demam 2 hari', 'sakit', 'diterima', 'selamat istirahat', '2025-08-09', '2025-08-08 04:35:40', '2025-08-08 06:46:34'),
	(5, 1, 2, 'Izin Jalan jalan', 'Main Ke Yogya', 'izin lain', 'ditolak', 'masih bisa di hari libur', '2025-08-11', '2025-08-08 04:36:12', '2025-08-08 07:11:36');

-- Dumping structure for table db.izin.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.jobs: ~0 rows (approximately)

-- Dumping structure for table db.izin.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.job_batches: ~0 rows (approximately)

-- Dumping structure for table db.izin.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.migrations: ~4 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_08_06_150502_create_personal_access_tokens_table', 1),
	(6, '2025_08_06_151610_create_izins_table', 2);

-- Dumping structure for table db.izin.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table db.izin.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.personal_access_tokens: ~31 rows (approximately)
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
	(1, 'App\\Models\\User', 1, 'api_token', 'd066650aeb0b199045e1dce06aa48517648a956563239a5b23dde825215012b9', '["*"]', NULL, NULL, '2025-08-06 09:15:17', '2025-08-06 09:15:17'),
	(2, 'App\\Models\\User', 1, 'api_token', 'a229786bdd4de2371df315f1f93e36bebf9afb2ea9b80b131b6f5093d35ab6fa', '["*"]', NULL, NULL, '2025-08-06 09:15:44', '2025-08-06 09:15:44'),
	(3, 'App\\Models\\User', 1, 'api_token', '88a967f69270c3f58e61bc9b484bda799d4863ec70c465e3496609b2729e4ef2', '["*"]', NULL, NULL, '2025-08-06 09:17:08', '2025-08-06 09:17:08'),
	(4, 'App\\Models\\User', 1, 'api_token', '849df520e841c706e4f2ea05a7a0e4eadec81fd1357bba0127192020ff77c8c2', '["*"]', '2025-08-06 09:51:26', NULL, '2025-08-06 09:25:43', '2025-08-06 09:51:26'),
	(5, 'App\\Models\\User', 1, 'api_token', 'b978f5d8a8d906c09a1fc42df315f1a07bce7976eaffefa10496d314cd0ac144', '["*"]', NULL, NULL, '2025-08-06 10:05:33', '2025-08-06 10:05:33'),
	(6, 'App\\Models\\User', 1, 'api_token', '399a047f053a4cb1e79ceec5a6b983942ee465cbf4ffd7da9a13029b619ebe59', '["*"]', NULL, NULL, '2025-08-06 10:10:55', '2025-08-06 10:10:55'),
	(7, 'App\\Models\\User', 1, 'api_token', '8724fb83319c1f568037a44e9cb3e42cdab9d2fa17f9edc795f65b3fea3df247', '["*"]', NULL, NULL, '2025-08-06 10:10:57', '2025-08-06 10:10:57'),
	(8, 'App\\Models\\User', 1, 'api_token', '661bcdce0c729177313d72ea549038b1abd5627d79e69864afc0744a8dbacaf5', '["*"]', NULL, NULL, '2025-08-06 10:10:58', '2025-08-06 10:10:58'),
	(9, 'App\\Models\\User', 1, 'api_token', 'b3bb4b4df259895a58cecf13287f6021286c8c07887d1b6a5f60eff467f697c9', '["*"]', NULL, NULL, '2025-08-06 10:10:59', '2025-08-06 10:10:59'),
	(10, 'App\\Models\\User', 1, 'api_token', 'b11c3c8110da84c5c6c25ee1901b4dd2f2cbf244e6185bb1370112e530e22d00', '["*"]', NULL, NULL, '2025-08-06 10:10:59', '2025-08-06 10:10:59'),
	(11, 'App\\Models\\User', 1, 'api_token', '5e551f4dc4c60083baa27b813ad38dff1520e9d54327f1d4a3832b315aa41844', '["*"]', NULL, NULL, '2025-08-06 10:11:00', '2025-08-06 10:11:00'),
	(12, 'App\\Models\\User', 1, 'api_token', '7123088a003dccd834318423f74bb60bc1f7ec6678429d86062dc99cdd9f99b7', '["*"]', NULL, NULL, '2025-08-06 10:11:01', '2025-08-06 10:11:01'),
	(13, 'App\\Models\\User', 1, 'api_token', '85595421c7c3c3cdb550c1033113c599f6ccdf9ff0c8d33dbfd0c90b9f2e10da', '["*"]', NULL, NULL, '2025-08-06 10:11:17', '2025-08-06 10:11:17'),
	(14, 'App\\Models\\User', 1, 'api_token', '75032dd5c5f34cd683584923d707314183c4259c0f875e1c2496ada809c47537', '["*"]', NULL, NULL, '2025-08-06 10:13:51', '2025-08-06 10:13:51'),
	(15, 'App\\Models\\User', 1, 'api_token', '60674d833470df75ac7751aacd1c11c86cfcd1bf54341d05a13a65163ab03fcf', '["*"]', NULL, NULL, '2025-08-06 10:14:02', '2025-08-06 10:14:02'),
	(16, 'App\\Models\\User', 1, 'api_token', '6ca53474370233eed3c19f0c407f1573b05faaa84016932b7a710a6773b5ac3b', '["*"]', NULL, NULL, '2025-08-06 10:14:43', '2025-08-06 10:14:43'),
	(17, 'App\\Models\\User', 1, 'api_token', '36300df20316b57c2bcca6e2475c97fa0c14d2d544e690b1b4cc4a7cd310d767', '["*"]', NULL, NULL, '2025-08-06 10:16:31', '2025-08-06 10:16:31'),
	(18, 'App\\Models\\User', 1, 'api_token', '2cffe48efd11451da0f3e743cd83a1c4edf0724f6d7ac06cfaa77d1fc8016815', '["*"]', NULL, NULL, '2025-08-06 10:16:38', '2025-08-06 10:16:38'),
	(19, 'App\\Models\\User', 1, 'api_token', '0c87308aeeec3249b71c64a93a8a9b86d365efa1367ff76b4eac32426423bba8', '["*"]', NULL, NULL, '2025-08-06 10:18:29', '2025-08-06 10:18:29'),
	(20, 'App\\Models\\User', 1, 'api_token', '6fec6e01b51d6959c5f8b67e13ad07a290324b43e83ebc62ebc909fed4567ad1', '["*"]', NULL, NULL, '2025-08-06 10:18:48', '2025-08-06 10:18:48'),
	(21, 'App\\Models\\User', 1, 'api_token', '96fa01c7c19c4941d3d8cc61016d9ba77d9e97f9b936dd9be4722d1e54b3c134', '["*"]', NULL, NULL, '2025-08-06 10:19:06', '2025-08-06 10:19:06'),
	(22, 'App\\Models\\User', 1, 'api_token', 'b16db7ad8584f9c129bf9b7d933434dfe1a6f51ddcd5ebd5c26b49ffa38a547d', '["*"]', '2025-08-06 10:33:04', NULL, '2025-08-06 10:33:03', '2025-08-06 10:33:04'),
	(23, 'App\\Models\\User', 1, 'api_token', '7af4b6a92b2a693e7838f271b04cf5a3393e0fb1f5b640855f0d6de0dfc39834', '["*"]', '2025-08-06 10:37:05', NULL, '2025-08-06 10:37:05', '2025-08-06 10:37:05'),
	(24, 'App\\Models\\User', 1, 'api_token', 'a1286b5e41d60ae139d919daf5c5e4b36c77d1bcbffd8232c802fc96be6522e8', '["*"]', '2025-08-06 10:38:25', NULL, '2025-08-06 10:38:25', '2025-08-06 10:38:25'),
	(25, 'App\\Models\\User', 1, 'api_token', '6ea11854badf3d9b4e7c000b5a5a6b34d710d32f423c34e1991d47eb421ece1d', '["*"]', '2025-08-06 10:39:46', NULL, '2025-08-06 10:39:46', '2025-08-06 10:39:46'),
	(26, 'App\\Models\\User', 1, 'api_token', '55c065532a4ba4a09a7e8c2097dd7dc5b67e33a71eb32271ca00d4ced10bbd8e', '["*"]', '2025-08-06 10:41:24', NULL, '2025-08-06 10:41:24', '2025-08-06 10:41:24'),
	(27, 'App\\Models\\User', 1, 'api_token', 'd3ee4f7c874cc6028dd8015ebbb23de1b068e4bb5f542c82adb1897e6e684a44', '["*"]', NULL, NULL, '2025-08-06 10:42:55', '2025-08-06 10:42:55'),
	(28, 'App\\Models\\User', 1, 'api_token', '3ae0e45caa29005c3dbd9530ff0d3333b702aba1eed50a3da18f57ce4683019d', '["*"]', '2025-08-06 10:44:07', NULL, '2025-08-06 10:44:07', '2025-08-06 10:44:07'),
	(29, 'App\\Models\\User', 2, 'api_token', 'c01fe47e7615ec42bbb1d61d843b590b0d0cf3264e738f1071baa03b9ed7d495', '["*"]', NULL, NULL, '2025-08-06 10:58:27', '2025-08-06 10:58:27'),
	(30, 'App\\Models\\User', 2, 'api_token', 'ef45db1ba2aecb3c3aecd33e076c5732fcf8f9c2bafd0b8dcd76479ba010e8e8', '["*"]', '2025-08-06 10:58:37', NULL, '2025-08-06 10:58:37', '2025-08-06 10:58:37'),
	(31, 'App\\Models\\User', 2, 'api_token', 'efd15ab4dc0f2d5a7b617cdf91c914baecf6f47d26fa719aa6fd392f71a63d6a', '["*"]', '2025-08-06 11:15:24', NULL, '2025-08-06 11:01:50', '2025-08-06 11:15:24'),
	(32, 'App\\Models\\User', 1, 'api_token', 'f34e9d38edcaa6b8e2b96a3f1bd904a173aa46a05061fff85a73c28da41b19b7', '["*"]', NULL, NULL, '2025-08-07 00:37:59', '2025-08-07 00:37:59'),
	(33, 'App\\Models\\User', 1, 'api_token', '762093daffeb49b9bac3634df8479c8964cd0b4e1f84a8914a5648b0c2e42d05', '["*"]', '2025-08-08 03:54:10', NULL, '2025-08-08 03:54:09', '2025-08-08 03:54:10'),
	(34, 'App\\Models\\User', 1, 'api_token', '542979f8e0f266a5eb03607b283b165613edc8c54bbcda19b511706e898c1fbf', '["*"]', NULL, NULL, '2025-08-08 03:55:04', '2025-08-08 03:55:04'),
	(35, 'App\\Models\\User', 1, 'api_token', '0ddbf7bbe9082639faf64b700e72917e40e3643e5eceaf61e16cfa07bdf877fe', '["*"]', '2025-08-08 05:27:13', NULL, '2025-08-08 03:55:12', '2025-08-08 05:27:13'),
	(36, 'App\\Models\\User', 2, 'api_token', 'cce79ab03fdc7da4b71ae3fa6baf1d44939517e0e31f847933952809bd078510', '["*"]', '2025-08-08 05:41:42', NULL, '2025-08-08 05:39:54', '2025-08-08 05:41:42'),
	(37, 'App\\Models\\User', 1, 'api_token', '4a66bf1a584a0b6aa36c5d15d9b121d61994ccfefb9d2694ce3cb0f9a07d07b4', '["*"]', '2025-08-08 05:44:28', NULL, '2025-08-08 05:41:58', '2025-08-08 05:44:28'),
	(38, 'App\\Models\\User', 1, 'api_token', 'b4b48a7e51a09076c8a2e1c0eb5f3aeded4bb0b1fc9a4028a1f21978fc7ba9f9', '["*"]', '2025-08-08 05:44:37', NULL, '2025-08-08 05:44:35', '2025-08-08 05:44:37'),
	(39, 'App\\Models\\User', 1, 'api_token', '1fea9ecbc9d092f80adfbd459d5fc0232d20dcd4f02bf678cb827cc5967c4ff1', '["*"]', NULL, NULL, '2025-08-08 05:47:29', '2025-08-08 05:47:29'),
	(40, 'App\\Models\\User', 1, 'api_token', '426611a2cc71aaa1e8f0f58f72655075678d02967d5bc2ebf4067ae0259db716', '["*"]', NULL, NULL, '2025-08-08 05:50:34', '2025-08-08 05:50:34'),
	(41, 'App\\Models\\User', 1, 'api_token', '8b9606c2d52f5e3fec175375f12f7b3cdf182a5075d80ca7e69d5f9a829eebdb', '["*"]', '2025-08-08 05:54:02', NULL, '2025-08-08 05:50:40', '2025-08-08 05:54:02'),
	(42, 'App\\Models\\User', 1, 'api_token', '04370ecc778f91b48e4a2830a38e839bdf6ef05bb3e1d558a7216b09d299ffae', '["*"]', '2025-08-08 06:13:07', NULL, '2025-08-08 05:54:17', '2025-08-08 06:13:07'),
	(43, 'App\\Models\\User', 2, 'api_token', '1ec7b38593bb1b0f10e9de142ee2713c071db144a41d8d3afda1d75775a335a8', '["*"]', '2025-08-08 07:01:56', NULL, '2025-08-08 06:13:22', '2025-08-08 07:01:56'),
	(44, 'App\\Models\\User', 1, 'api_token', 'd2b9a8cc3b84a54b07f24bec442370201028c4cd85d18cf384799be4386634a8', '["*"]', '2025-08-08 07:09:23', NULL, '2025-08-08 07:02:30', '2025-08-08 07:09:23'),
	(45, 'App\\Models\\User', 2, 'api_token', '5f9e99309357b2e05ce77e4bc0488bde92268b6ed1b0482e76d2709a40117bbb', '["*"]', '2025-08-08 07:40:01', NULL, '2025-08-08 07:10:32', '2025-08-08 07:40:01'),
	(46, 'App\\Models\\User', 3, 'api_token', '900b4575de9adffe89cbd30cf8f59c7f039c1f487f22d20cdb4585dd29c32fec', '["*"]', NULL, NULL, '2025-08-08 07:40:31', '2025-08-08 07:40:31'),
	(47, 'App\\Models\\User', 2, 'api_token', '6f89130bc71263af4831564a7b227a0fc0c30f62d2b61871dfe3e0cc2e990fb5', '["*"]', '2025-08-08 07:46:00', NULL, '2025-08-08 07:45:50', '2025-08-08 07:46:00'),
	(48, 'App\\Models\\User', 1, 'api_token', 'c1e764d28d4f529ccb7a141adee0901f7bbb99758e05389cda49221b9b199911', '["*"]', '2025-08-08 07:57:28', NULL, '2025-08-08 07:57:27', '2025-08-08 07:57:28'),
	(50, 'App\\Models\\User', 4, 'api_token', '26d604d8b259b97df8656c5bfab74c96d82e508b7b22cdc55f82d93aef5b509d', '["*"]', NULL, NULL, '2025-08-08 09:01:33', '2025-08-08 09:01:33'),
	(53, 'App\\Models\\User', 5, 'api_token', '36cefffca6e751cb85bc5b996b5cc48ed40fdfbe7226af2cdcac22cce78fdf08', '["*"]', NULL, NULL, '2025-08-08 09:17:39', '2025-08-08 09:17:39'),
	(61, 'App\\Models\\User', 2, 'api_token', '0ecea9cd59bcc6902f42040dff70113483569eacaa3b3fb31fe45df14cdfedc1', '["*"]', '2025-08-08 15:00:20', NULL, '2025-08-08 09:38:51', '2025-08-08 15:00:20'),
	(62, 'App\\Models\\User', 6, 'api_token', 'f2b95a4251df64573bc707012f51b5e7a4bfb83096e026b116b9213a40a73fd1', '["*"]', NULL, NULL, '2025-08-08 15:14:02', '2025-08-08 15:14:02');

-- Dumping structure for table db.izin.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.sessions: ~2 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('Jv06XlIJ4AgoWb4qW2Bd6B21e9D1aPAOkIlwwi3x', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUmQyaFlicjhjc3htQjBvNmh0bVdOcHNFRFhvUVlYQ0lOV05BbHRocSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC92ZXJpZmlrYXRvci9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1754690419),
	('UvXpZE5os5wfvpNBxkNd5k8Rt5aKroMrEAAyezRk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHVIamtSbWJ4ZE04c3JPbm11eTMzbEZBcFk1SFhXTnplY1hVbjN3QyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC92ZXJpZmlrYXRvci9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1754671131);

-- Dumping structure for table db.izin.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_verified_at` bigint DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','verifikator','user') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db.izin.users: ~3 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `id_verified_at`, `password`, `role`, `is_verified`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'user', 'user@gmail.com', NULL, '$2y$12$LgVysyh5GG0OE/mVPA0wKep3c.wCD26gQxQDKeE5yJ34D3okfqYHy', 'user', 1, NULL, '2025-08-06 09:15:17', '2025-08-08 08:35:43'),
	(2, 'verifikator', 'verifikator@gmail.com', NULL, '$2y$12$7TCmsHTDQFRRj71l2OoOgOWZYKeP0UndU.Ir0s6NFGk/.ZjGZMRK6', 'verifikator', 0, NULL, '2025-08-06 10:58:26', '2025-08-08 09:38:37'),
	(3, 'admin', 'admin@gmail.com', NULL, '$2y$12$jqp09uM1EXMOAcZUuY5QxuBgjPDAbRz0b9phXxdgakDY8yjJNm2lW', 'admin', 1, NULL, '2025-08-08 07:40:30', '2025-08-08 07:45:56'),
	(6, 'User Test', 'user@example.com', NULL, '$2y$12$nIGZkhCvZlagaMxn0bNoVOhvduLpu3l1vn4/SmqbMdD6ldrU6ARta', 'user', 0, NULL, '2025-08-08 15:14:02', '2025-08-08 15:14:02');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
