-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 03:10 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_blog_berita`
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

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('portal_berita_cache_b9ef756835742d7d76a4103ca31c1c1a', 'i:1;', 1795752966),
('portal_berita_cache_b9ef756835742d7d76a4103ca31c1c1a:timer', 'i:1795752966;', 1795752966),
('portal_berita_cache_f66b5aa17922c0e39813cea143ee8586', 'i:2;', 1795713861),
('portal_berita_cache_f66b5aa17922c0e39813cea143ee8586:timer', 'i:1795713861;', 1795713861),
('portal_berita_cache_user@blog.test|127.0.0.1', 'i:2;', 1795713861),
('portal_berita_cache_user@blog.test|127.0.0.1:timer', 'i:1795713861;', 1795713861);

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
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Nasional', 'nasional', 'Kumpulan berita seputar nasional.', '2026-11-26 10:21:33', '2026-11-26 10:21:33'),
(2, 'Teknologi', 'teknologi', 'Kumpulan berita seputar teknologi.', '2026-11-26 10:21:33', '2026-11-26 10:21:33'),
(3, 'Ekonomi', 'ekonomi', 'Kumpulan berita seputar ekonomi.', '2026-11-26 10:21:34', '2026-11-26 10:21:34'),
(4, 'Olahraga', 'olahraga', 'Kumpulan berita seputar olahraga.', '2026-11-26 10:21:34', '2026-11-26 10:21:34'),
(5, 'Hiburan', 'hiburan', 'Kumpulan berita seputar hiburan.', '2026-11-26 10:21:34', '2026-11-26 10:21:34');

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
(4, '2026_11_26_155423_add_two_factor_columns_to_users_table', 1),
(5, '2026_11_26_155424_create_passkeys_table', 2),
(6, '2026_11_26_172239_create_permission_tables', 2),
(7, '2026_11_26_181637_create_categories_table', 3),
(8, '2026_11_26_181641_create_posts_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1);

-- --------------------------------------------------------

--
-- Table structure for table `passkeys`
--

CREATE TABLE `passkeys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `credential_id` varchar(255) NOT NULL,
  `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `body` longtext NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `category_id`, `user_id`, `title`, `slug`, `excerpt`, `body`, `image`, `is_featured`, `is_published`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 'Syahrini Akan Gunakan Kostum dari Ivan Gunawan dan Julia Sposa di Konsernya', 'syahrini-akan-gunakan-kostum-dari-ivan-gunawan-dan-julia-sposa-di-konsernya', 'Syahrini kembali bermusik! Intip bocoran persiapan konsernya \'Aku Kembali\' yang penuh kejutan, dari kostum desainer ternama hingga riasan 3 gaya unik.', 'AKARTA, KOMPAS.com - Penyanyi Syahrini akan menggunakan kostum dari desainer Ivan Gunawan dan Julia Sposa dalam konser Aku Kembali. Istri Reino Barack itu mengaku sudah cocok dengan busana dari Ivan Gunawan sejak pertama kali comeback ke dunia hiburan. \"Alhamdulillah kali ini juga Ivan Gunawan akan membawakan beberapa baju untuk kebutuhan konserku Aku Kembali dan satu lagi, Cici Julia Sposa,\" kata Syahrini saat ditemui di Gedung Nyi Ageng Serang, Kamis (26/11/2026). Namun sayangnya, Syahrini enggan memberikan bocoran soal bagaimana desain kostum dari Igun atau Julia.\r\n\r\nSumber: https://entertainment.kompas.com/read/2026/11/26/220055666/syahrini-akan-gunakan-kostum-dari-ivan-gunawan-dan-julia-sposa-di#.', 'posts/oQ5Ky8ZJi7Dq6INVzSHDrYhhAdb7t5Z45oJfdI3N.jpg', 0, 1, '2026-11-26 11:02:42', '2026-11-26 11:02:43', '2026-11-26 11:02:43'),
(4, 2, 1, 'Kampus Lokal Kembangkan Aplikasi Pemantau Kualitas Udara Real-Time', 'kampus-lokal-kembangkan-aplikasi-pemantau-kualitas-udara-real-time', 'Tim mahasiswa teknik informatika merancang sistem sensor IoT yang terhubung langsung ke aplikasi web dan ponsel.', 'Inovasi baru lahir dari laboratorium riset mahasiswa yang berhasil merancang perangkat pemantau kualitas udara berbasis Internet of Things (IoT). Alat ini mampu mengukur kadar polutan serta suhu ruangan secara langsung.\r\n\r\nData yang dikumpulkan sensor dikirimkan setiap menit ke server pusat sehingga masyarakat dapat memantau kondisi udara di sekitar lingkungan mereka melalui web.', 'posts/n41gZllR6KLwcHSuFX4FzaCEfH5P7CcpoImIyRcd.jpg', 1, 1, '2026-11-26 11:21:27', '2026-11-26 11:21:27', '2026-11-26 11:21:27'),
(5, 3, 1, 'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat', 'umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat', 'Pelatihan pemasaran digital dan kemudahan pembayaran QRIS mendorong pelaku usaha kecil memperluas jangkauan pasar.', 'Sektor Usaha Mikro, Kecil, dan Menengah (UMKM) mencatatkan pertumbuhan signifikan sepanjang kuartal ini. Pemanfaatan katalog daring dan sistem pembayaran nontunai mempermudah pelanggan bertransaksi dari mana saja.\r\n\r\nDinas Koperasi setempat terus mengadakan pendampingan foto produk dan pembukuan digital agar pelaku usaha semakin berdaya saing.', 'posts/fz0ugEdCAE6Ftyn99Tj6fVcDEgogSz5YIrD99Q5q.webp', 1, 1, '2026-11-26 11:23:13', '2026-11-26 11:23:13', '2026-11-26 11:23:13'),
(6, 4, 1, 'Timnas Voli Putri Indonesia Naik Peringkat di Asian Games 2026', 'timnas-voli-putri-indonesia-naik-peringkat-di-asian-games-2026', 'Timnas Voli Putri Indonesia menutup perjalanan di Asian Games Aichi-Nagoya 2026 dengan menempati peringkat keenam.', 'Timnas Voli Putri Indonesia menutup perjalanan di Asian Games Aichi-Nagoya 2026 dengan menempati peringkat keenam.\r\nSkuad Merah Putih harus mengakui keunggulan Taiwan dengan kekalahan 0-3 dalam laga perebutan posisi kelima, Selasa (22/9).\r\n\r\nHasil tersebut sekaligus membuat Indonesia memperbaiki pencapaian dibanding penampilan terakhir di Asian Games. Pada edisi 2018 di Jakarta-Palembang, Indonesia finis di posisi ketujuh. Saat itu, Indonesia menutup turnamen dengan kemenangan 3-1 atas Filipina dalam pertandingan perebutan tempat ketujuh.', 'posts/NeKNzTl3NN2EjplwrRQFeHgKnFUluGeyeb5RqMYB.jpg', 1, 1, '2026-11-26 11:27:03', '2026-11-26 11:27:03', '2026-11-26 11:27:03'),
(7, 1, 1, 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun', 'wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun', 'Pengelola kawasan wisata alam menyiapkan jalur pendakian aman serta area berkemah ramah keluarga.', 'Menjelang musim liburan akhir tahun, destinasi wisata pegunungan mulai dipadati wisatawan yang mencari udara sejuk dan pemandangan alam. Pengelola telah menambah papan petunjuk serta pos pemantauan keselamatan.\r\n\r\nPengunjung diimbau untuk tetap menjaga kebersihan kawasan wisata dengan membawa kembali sampah masing-masing.', 'posts/e15fb27dhaFCbt0kLBzr7MIZTz0TgzEEeJwzph2b.jpg', 1, 1, '2026-11-26 11:30:47', '2026-11-26 11:30:47', '2026-11-26 11:30:47'),
(8, 3, 1, 'Harga Kebutuhan Pokok Stabil Menjelang Libur Akhir Tahun', 'harga-kebutuhan-pokok-stabil-menjelang-libur-akhir-tahun', 'Pasokan bahan pangan di sejumlah pasar tradisional terpantau aman sehingga harga komoditas utama tetap terkendali', 'Menjelang libur akhir tahun, harga sejumlah kebutuhan pokok di pasar tradisional terpantau stabil. Ketersediaan stok beras, minyak goreng, gula pasir, dan telur ayam mencukupi untuk memenuhi peningkatan permintaan masyarakat.\r\n\r\nPemerintah daerah bersama distributor pangan terus melakukan pemantauan rutin agar rantai pasok tetap lancar dan tidak terjadi lonjakan harga di tingkat pedagang.', 'posts/ZK80RNpbfLMvCj40QeLJa5XpKnFR3Tzh7YhHzuc7.jpg', 1, 1, '2026-11-26 11:31:52', '2026-11-26 11:31:52', '2026-11-26 11:31:52'),
(9, 1, 1, 'Festival Loy Krathong Hidupkan Tradisi di Bangkok', 'festival-loy-krathong-hidupkan-tradisi-di-bangkok', 'Ratusan warga dan wisatawan merayakan Festival Loy Krathong di kawasan Kuil Wat Arun, Bangkok, Thailand. Mereka melepaskan keranjang hias berisi bunga dan lilin ke perairan sebagai bagian dari tradisi tahunan untuk menghormati Dewi Air.', 'Ratusan warga dan wisatawan merayakan Festival Loy Krathong di kawasan Kuil Wat Arun, Bangkok, Thailand. Mereka melepaskan keranjang hias berisi bunga dan lilin ke perairan sebagai bagian dari tradisi tahunan untuk menghormati Dewi Air.', 'posts/u0ZJDJZmb3CZ6yjzDHTVsXr8rzrXkEq92mJVsb4c.jpg', 1, 1, '2026-11-26 20:14:13', '2026-11-26 20:14:14', '2026-11-26 20:14:14'),
(10, 1, 1, 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota', 'festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota', 'Ribuan pengunjung memadati kawasan pusat kota untuk menyaksikan parade seni daerah dan pameran kuliner nusantara.', 'Acara tahunan Festival Budaya Nusantara kembali digelar dengan meriah pada akhir pekan ini. Berbagai sanggar seni dari seluruh provinsi turut menampilkan tarian tradisional serta alat musik khas daerah masing-masing.\r\n\r\nSelain pertunjukan panggung, tersedia pula puluhan stan kuliner tradisional dan kerajinan tangan UMKM lokal yang menarik perhatian wisatawan domestik maupun mancanegara.', 'posts/wJYNjtbhRtylLteOorhgvQFWJD4mTDZASRXrhz1w.jpg', 0, 1, '2026-11-26 20:17:23', '2026-11-26 20:17:23', '2026-11-26 20:17:23'),
(11, 5, 1, 'Phuwin Tangsakyuen bahagia gelar fancon perdana di Indonesia 2026 ini', 'phuwin-tangsakyuen-bahagia-gelar-fancon-perdana-di-indonesia-2026-ini', 'Artis Thailand Phuwin Tangsakyuen sukses menggelar fancon perdana di Balai Kartini Jakarta pada Sabtu, 3 Oktober 2026', 'uara.com - Artis asal Thailand, Phuwin Tangsakyuen mengungkapkan rasa bahagianya bisa menyapa penggemar Indonesia lewat fancon perdana. Momen tersebut menjadi salah satu pengalaman spesial bagi Phuwin karena akhirnya bisa bertemu langsung dengan para penggemarnya di Jakarta.\r\nFancon bertajuk “2026 Phuwin 1st Fancon in Indonesia” digelar di Balai Kartini, Jakarta Selatan, pada Sabtu (3/10/2026). Acara yang dipromotori Three Angles Production tersebut berlangsung dengan meriah dan dipenuhi penggemar Phuwin. \r\nDalam kesempatan tersebut, Phuwin menyampaikan rasa terima kasihnya kepada penggemar yang telah menantikan kehadirannya di Indonesia.\r\nDalam kesempatan tersebut, Phuwin menyampaikan rasa terima kasihnya kepada penggemar yang telah menantikan kehadirannya di Indonesia.\r\nPemain Me and Thee the Series itu juga mengaku merasa terhormat bisa mendapatkan kesempatan untuk tampil di hadapan penggemar Indonesia.\r\nIa turut menyampaikan apresiasi kepada seluruh tim produksi yang telah membantu terwujudnya fancon tersebut.\r\n\"Aku merasa terhormat bisa tampil di sini. Terima kasih buat tim produksi,\" sambungnya lagi.\r\n\"Saya berharap kalian membawa pengalaman yang luar biasa dan bisa bercerita kepada orang-orang di rumah nanti,\" kata Phuwin.\r\nDalam “2026 Phuwin 1st Fancon in Indonesia”, Phuwin tidak hanya berinteraksi dengan penggemar, tetapi juga menunjukkan kemampuan bernyanyinya. Ia membawakan total 15 lagu sepanjang acara.\r\nLagu-lagu yang dibawakan Phuwin terdiri dari sejumlah lagu solonya hingga soundtrack dari serial yang pernah dibintanginya. Penampilan tersebut menjadi salah satu bagian utama yang dinantikan penggemar.', 'posts/oAfHccBHHT3peuKqg0yJKwwHCz5gxVnh0NCUzIdi.jpg', 1, 1, '2026-11-26 20:18:43', '2026-11-26 20:18:43', '2026-11-26 20:18:43');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'web', '2026-11-26 09:22:55', '2026-11-26 09:22:55');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('1c2EQrRYn3gHi82mcJKuZ9SyggyZoagbdfXOa7gs', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieDBTNEVKdnBSa05WSm5Sd1hyM05kamVpY2tzZUE5bVhQaVlMUlVXWCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751474),
('6VMTlVKlsEKJqay2RkP8dGDQ82d11g3KEa20URJN', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSERTV2dJM1c2THRDZGJJU1hKenpNUVg1VENMOVRTNUhZbmFzbGx6NCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751458),
('bIGQILcl16A0mNYLRkqwC3weenzJCT9RVm5Xggj0', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQUFzTGFXMklESExsYnRGN3lyRUxXbER0aHhnR3daNFdGcDdoZU5tayI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751454),
('bRbUuFdM7NEgaoG13F8XVwxrDsj5OZc9mmfR9LBj', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiMjVXdDF2ZXZWWUpXcXQ2SjI0TTZCVjFJSmdTYXBScnVHemJMM1QwTyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2Rhc2hib2FyZCI7czo1OiJyb3V0ZSI7czoxNToiYWRtaW4uZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751476),
('chmGlyJP5NIfUPeMl1SNHC9OiPUNGHlJD2XvlCjb', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiQklRbUlrVmk1dlNoZkZlWmRZdzRyS2EyWFhnYUZpR0hMTEdmSjF2OCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795750335),
('dGmEuf9z5wIMwkUD0XyaUJ3g4wBvj2qozh5APlpa', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoic0RtMERENVJoRlhaTHo3cDE5OXBpWm9NNlhzNWwwTEQyakt5Q3VIbSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751471),
('eGWGldUUhQuD92UWUaxgn1vnEIVAFQEoqrpC1dP5', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlpaZXdqYlNNV0NxRzNkZzJEY1BheG5vU1NvaGl4cHlhcnk4T0w5VSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9fQ==', 1795754962),
('hh6n6FmWep0rMZWsXlaoft50fgL7UgNQVFzQE4CU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYldJU0hlZ2ZpU2Robzd6VWNDSWc3aTYwaWtnSjh6d3ZtQ0xlR2RLciI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751633),
('kEGcr0PFJQhqNqkVMQQ9D8v8NKoitGV1hujq16wq', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOUFaTmk0SmQ5RTBhYUlYYUduUXh2b1VienprdzR0Q0gwaDFvelJFMCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751456),
('m5PVfTxisKxtEkxY7H6QZJhfaSBHOGezkWl5aaer', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2lpY1NWelo4RkszNHFhV2dsTmNrMGJOVUdSSm9VYmNiTEdnVHIwZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751468),
('MKBUJcFjhk0gVjR107T1ACGsql6IiCV4CNJResBw', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiSmJyTlJLY096M0M3cE9aTDJVdTl0aURxSHBZZ09Pa00yZ0ZWOU5TWCI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751473),
('oOx77cuYhpvP4JshAXTYhuPULKNT413qFJNP3m8X', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNVhYdHdpQzhaMEkwbmE3U1dJeEhEWVpIWTVhYllMbThlcXhFQWttZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7czo0OiJob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751451),
('p1BSjXz6LvE77bWVP3hGn9p2avvDqcWiQq6hr9DS', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiOHVybUM1bXJ6RXpUVnhvOE1NUFVaMDZhbndjSDFGQncyZ0ZVUU5YYyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751472),
('p6riltFLApz12rWpt5c1HdtJrnB0xwLFw2N045Ls', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiR1BuT0oxUjVYZld3bTRwSnFybDFpQXY1Z0hLRTZnUnZIeVlPaXh0TSI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751474),
('plrnWgH1I5cFq2pWu2xEBSfJlHjv5MxpwBb3K7nM', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRHVHY0JBTmczamE2N3RoVWFCaXJKRkZpT2xKT3ZOQ0t2TmN1d0FZciI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czozNzoiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2FkbWluL2Rhc2hib2FyZCI7czo1OiJyb3V0ZSI7czoxNToiYWRtaW4uZGFzaGJvYXJkIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1795751479),
('zJOHuE2M3DSdrwh2j77AjxXDBEjEiixk2B10jcvI', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVHJnOFFiZEJieWxhb2k2aU16ZFFrWk93aE41N2ZTMlR0bG80VHdrcyI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjk6Il9wcmV2aW91cyI7YToyOntzOjM6InVybCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjtzOjU6InJvdXRlIjtzOjQ6ImhvbWUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1795751465);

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
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@blog.test', NULL, '$2y$12$w7qVG4bp4IF.FJkEVHxfOuzv5HfSkFpKj4K7wHfqmvu2gpJi4QRPS', NULL, NULL, NULL, 'ji6zaS3dflZnJALwktvMm9URzOGXqm2cHxnOrheIcmBCvNnDSqnjrm2EbU2v', '2026-11-26 09:22:56', '2026-11-26 09:22:56'),
(2, 'User Biasa', 'user@blog.test', NULL, '$2y$12$Me9bN4f/A3g9qMSs7OuYKO3iguvNrWHQR9JeLYgeRDMxZ/sVRlFH2', NULL, NULL, NULL, NULL, '2026-11-26 09:22:56', '2026-11-26 09:22:56');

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  ADD KEY `passkeys_user_id_index` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `posts_category_id_foreign` (`category_id`),
  ADD KEY `posts_user_id_foreign` (`user_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `passkeys`
--
ALTER TABLE `passkeys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
