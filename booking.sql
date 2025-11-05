-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 04 Bulan Mei 2025 pada 18.06
-- Versi server: 10.4.25-MariaDB
-- Versi PHP: 7.4.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `booking`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `booking_lists`
--

CREATE TABLE `booking_lists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `room_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `purpose` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('PENDING','DISETUJUI','DIGUNAKAN','DITOLAK','EXPIRED','BATAL','SELESAI') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'PENDING',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `booking_lists`
--

INSERT INTO `booking_lists` (`id`, `room_id`, `user_id`, `date`, `start_time`, `end_time`, `purpose`, `status`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 5, 2, '2025-05-07', '08:00:00', '16:00:00', 'Meeting kantor', 'DITOLAK', NULL, '2025-05-04 14:57:35', '2025-05-04 16:04:16'),
(2, 5, 2, '2025-05-04', '22:00:00', '23:00:00', 'Meeting kantor', 'PENDING', NULL, '2025-05-04 14:58:45', '2025-05-04 14:58:45'),
(3, 2, 2, '2025-05-05', '08:00:00', '16:00:00', 'Meeting kantor', 'DISETUJUI', NULL, '2025-05-04 15:49:27', '2025-05-04 16:04:09');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"a7350222-043c-4914-8afc-c3dd12447938\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:5:\\\"08:00\\\";s:8:\\\"end_time\\\";s:5:\\\"16:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746370657, 1746370657),
(2, 'default', '{\"uuid\":\"a67a4899-c480-4eb4-be0b-84cd3890c811\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:5:\\\"08:00\\\";s:8:\\\"end_time\\\";s:5:\\\"16:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746370657, 1746370657),
(3, 'default', '{\"uuid\":\"3ff1569c-b383-4510-8297-fe9ff9c9b5fd\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-04\\\";s:10:\\\"start_time\\\";s:5:\\\"22:00\\\";s:8:\\\"end_time\\\";s:5:\\\"23:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746370725, 1746370725),
(4, 'default', '{\"uuid\":\"c08ab534-d9fe-4da9-b9f4-3eb1494b897d\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-04\\\";s:10:\\\"start_time\\\";s:5:\\\"22:00\\\";s:8:\\\"end_time\\\";s:5:\\\"23:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746370725, 1746370725),
(5, 'default', '{\"uuid\":\"78aebb19-072e-4d42-8896-b55876807ba5\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746372480, 1746372480),
(6, 'default', '{\"uuid\":\"2d8be5c7-d339-476e-a30c-ffd117ff23d8\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746372480, 1746372480),
(7, 'default', '{\"uuid\":\"69bcc430-c845-4c5b-9d79-eab1dfaf0bd3\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:7:\\\"DITOLAK\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373602, 1746373602),
(8, 'default', '{\"uuid\":\"6c84a9d4-ac83-4949-81a8-3551bcbaa069\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:7:\\\"DITOLAK\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373602, 1746373602),
(9, 'default', '{\"uuid\":\"7596721d-70c8-4887-8f9f-d8b92b3bbe79\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373720, 1746373720),
(10, 'default', '{\"uuid\":\"cd4d0020-3f73-4dcf-ba2b-05f18a387f9a\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373720, 1746373720),
(11, 'default', '{\"uuid\":\"b411a116-2a0f-4bd2-ba79-9d0287827e72\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:9:\\\"Meeting 2\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-05\\\";s:10:\\\"start_time\\\";s:5:\\\"08:00\\\";s:8:\\\"end_time\\\";s:5:\\\"16:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373767, 1746373767),
(12, 'default', '{\"uuid\":\"7a9899fa-bd8d-4e08-8f37-7ccfcad519c6\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:9:\\\"Meeting 2\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-05\\\";s:10:\\\"start_time\\\";s:5:\\\"08:00\\\";s:8:\\\"end_time\\\";s:5:\\\"16:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:6:\\\"DIBUAT\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746373767, 1746373767),
(13, 'default', '{\"uuid\":\"2e742525-21c2-4be2-b3e2-6c613258ac1b\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:9:\\\"Meeting 2\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-05\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746374649, 1746374649),
(14, 'default', '{\"uuid\":\"99688c1a-abbc-4be1-8845-2e137a1a0506\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:9:\\\"Meeting 2\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-05\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:9:\\\"DISETUJUI\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746374649, 1746374649),
(15, 'default', '{\"uuid\":\"0f412f6b-74c2-48d3-a9eb-bc25a0a1d5dd\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:13:\\\"user@user.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:4:\\\"USER\\\";s:13:\\\"receiver_name\\\";s:4:\\\"User\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:7:\\\"DITOLAK\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746374656, 1746374656),
(16, 'default', '{\"uuid\":\"4785bb69-a0e8-4ea4-b2da-1ac29d1d6ebd\",\"displayName\":\"App\\\\Jobs\\\\SendEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\SendEmail\",\"command\":\"O:18:\\\"App\\\\Jobs\\\\SendEmail\\\":21:{s:14:\\\"receiver_email\\\";s:15:\\\"admin@admin.com\\\";s:9:\\\"user_name\\\";s:4:\\\"User\\\";s:9:\\\"room_name\\\";s:15:\\\"Meeting Anyelir\\\";s:4:\\\"date\\\";s:10:\\\"2025-05-07\\\";s:10:\\\"start_time\\\";s:8:\\\"08:00:00\\\";s:8:\\\"end_time\\\";s:8:\\\"16:00:00\\\";s:7:\\\"purpose\\\";s:14:\\\"Meeting kantor\\\";s:7:\\\"to_role\\\";s:5:\\\"ADMIN\\\";s:13:\\\"receiver_name\\\";s:5:\\\"Admin\\\";s:3:\\\"url\\\";s:18:\\\"https:\\/\\/google.com\\\";s:6:\\\"status\\\";s:7:\\\"DITOLAK\\\";s:3:\\\"job\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}}\"}}', 0, NULL, 1746374656, 1746374656);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2020_12_30_021429_create_rooms_table', 1),
(5, '2020_12_30_021543_create_booking_lists_table', 1),
(6, '2021_01_20_062644_add_email_to_users_table', 1),
(7, '2021_01_21_201940_create_jobs_table', 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rooms`
--

CREATE TABLE `rooms` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `capacity` int(11) DEFAULT NULL,
  `photo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `rooms`
--

INSERT INTO `rooms` (`id`, `name`, `description`, `capacity`, `photo`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'Meeting 1', 'Ruang meeting Dyeing atas', 20, NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32'),
(2, 'Meeting 2', 'Ruang meeting Dyeing sebelah Meeting 1', 15, NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32'),
(3, 'Meeting 3', 'Ruang meeting di Office bawah', 15, NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32'),
(4, 'Meeting 4', 'Ruang meeting di Weaving', 15, NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32'),
(5, 'Meeting Anyelir', 'ruang meeting belakang', 80, 'assets/image/room/mLOUxrhdX84U2tlxDiT0AYDN2lVJlfo1EkKzJJOa.png', NULL, '2025-05-04 14:55:12', '2025-05-04 14:55:12');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('USER','ADMIN') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'USER',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `name`, `description`, `role`, `deleted_at`, `remember_token`, `created_at`, `updated_at`, `email`) VALUES
(1, 'admin', '$2y$10$og2LZiVomhrunx9eg3puwed3UJ8t/IURtFCqillfNeDc5FxFTArmS', 'Admin', NULL, 'ADMIN', NULL, NULL, '2023-02-21 10:36:31', '2023-02-21 10:36:31', 'admin@admin.com'),
(2, 'user', '$2y$10$PhXgT0/FoY1fE1zOC6situ7tDY.aCFpCnEHkXBF.pe2NK.YTgyMOm', 'User', 'Accounting Staff', 'USER', NULL, NULL, '2023-02-21 10:36:31', '2023-02-21 10:36:31', 'user@user.com'),
(3, 'fajar', '$2y$10$aqNuWxjatNP4uBqvP.biNOqRynxPIESnZEyfn5M0oen.zZp6aNDt2', 'Fajarwz', 'IT Staff', 'USER', NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32', 'fajar@gmail.com'),
(4, 'foo', '$2y$10$F1YKNr9MOEZDgRsQsMx3vu1KE.5wXaOZbGSBaA4XBVHnejmhTxJzm', 'Foo', NULL, 'USER', NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32', 'foo@gmail.com'),
(5, 'bar', '$2y$10$SvNoZYAMXvY/Yila8//HoueYXqT5yA2LO5WWAT3FYrUX8rc7sgW.G', 'Bar', NULL, 'USER', NULL, NULL, '2023-02-21 10:36:32', '2023-02-21 10:36:32', 'bar@gmail.com');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `booking_lists`
--
ALTER TABLE `booking_lists`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_username_email_unique` (`username`,`email`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `booking_lists`
--
ALTER TABLE `booking_lists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
