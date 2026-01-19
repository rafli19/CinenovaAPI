-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 19, 2026 at 04:32 PM
-- Server version: 10.11.14-MariaDB-cll-lve
-- PHP Version: 8.4.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dgefgadl_distreaming`
--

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
-- Table structure for table `has_category`
--

CREATE TABLE `has_category` (
  `id_movie` bigint(20) UNSIGNED NOT NULL,
  `id_category` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `has_category`
--

INSERT INTO `has_category` (`id_movie`, `id_category`) VALUES
(1, 3),
(2, 1),
(2, 4),
(3, 9),
(4, 4),
(5, 3),
(6, 3),
(7, 4),
(7, 5),
(8, 9),
(9, 9),
(10, 1),
(11, 3),
(11, 7),
(12, 1),
(12, 2),
(13, 1),
(13, 2),
(14, 1),
(14, 2),
(15, 1),
(15, 2),
(16, 1),
(16, 2),
(33, 3),
(34, 1),
(35, 12),
(36, 5),
(37, 1),
(38, 4),
(39, 9),
(40, 1),
(41, 3),
(42, 1),
(43, 5),
(44, 9),
(45, 5),
(46, 7),
(47, 8),
(48, 3);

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
(1, '0001_01_01_000001_create_cache_table', 1),
(2, '0001_01_01_000002_create_jobs_table', 1),
(3, '2025_12_10_210822_create_movie_category_table', 1),
(8, '2025_12_10_210832_create_movies_table', 1),
(22, '2025_12_10_210851_create_watch_table', 5),
(23, '2025_12_10_213522_create_personal_access_tokens_table', 5),
(24, '2026_01_14_190602_create_sessions_table', 6),
(25, '2026_01_15_012439_create_users_table', 7),
(29, '2026_01_15_014741_create_has_category_table', 9),
(30, '2026_01_17_102354_create_sessions_table', 10),
(31, '2026_01_18_183828_add_synopsis_to_movies_table', 11);

-- --------------------------------------------------------

--
-- Table structure for table `movies`
--

CREATE TABLE `movies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `release_year` int(11) NOT NULL,
  `duration_minutes` int(11) NOT NULL,
  `director` varchar(255) NOT NULL,
  `rating` double NOT NULL,
  `poster` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `synopsis` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `movies`
--

INSERT INTO `movies` (`id`, `title`, `release_year`, `duration_minutes`, `director`, `rating`, `poster`, `created_at`, `updated_at`, `synopsis`) VALUES
(1, 'Send Help', 2023, 119, 'Sam Raimi', 8.8, '/storage/posters/1_send_help.jpg', NULL, NULL, 'Dalam dunia yang penuh kekacauan digital, seorang remaja introvert terjebak dalam game online misterius yang mengharuskannya menyelamatkan dunia nyata dari ancaman AI jahat — hanya dengan bantuan teman-teman virtualnya yang... ternyata bukan manusia.'),
(2, 'Greenland 2', 2026, 98, 'Gerard Butler', 8.7, '/storage/posters/2_greenland2.jpg', NULL, NULL, 'Keluarga Garrity kembali — kali ini tidak hanya melarikan diri dari bencana, tapi harus menjadi penyelamat bagi umat manusia saat asteroid kedua mengancam Bumi. Dengan waktu yang semakin sempit, mereka harus memilih: lari... atau bertarung.'),
(3, 'Zootopia 2', 2025, 107, 'Yvett Merino', 7.5, '/storage/posters/3_zootopia2.jpg', NULL, NULL, 'Judy Hopps dan Nick Wilde kembali menyelidiki kasus baru: hewan-hewan mulai kehilangan ingatan akan identitas mereka. Di balik misteri ini, ada konspirasi besar yang mengancam harmoni Zootopia — dan satu-satunya yang bisa menghentikannya adalah duo polisi paling tidak biasa di kota itu.'),
(4, 'Avatar: Fire and Ash', 2025, 197, 'Johannes Roberts', 8.3, '/storage/posters/4_avatar_fire_and_ash.jpg', NULL, NULL, 'Setelah perang melawan RDA, Jake Sully dan Neytiri harus menghadapi ancaman baru: pasukan alien dari planet lain yang datang untuk mengambil Pandora. Api dan abu menjadi simbol perjuangan — antara menjaga rumah atau membuka pintu bagi masa depan yang tak pasti.'),
(5, 'Primate', 2020, 113, 'Johannes Roberts', 8.4, '/storage/posters/5_primate.jpg', NULL, NULL, 'Sebuah eksperimen genetik gagal menciptakan primata super-cerdas yang justru menjadi pembunuh berantai. Ketika ia kabur dari laboratorium, satu-satunya orang yang bisa menghentikannya adalah ilmuwan yang menciptakannya — dan dia punya rahasia gelap tentang asal-usul makhluk itu.'),
(6, 'Housemaid', 2025, 133, 'Paul Feig', 8.1, '/storage/posters/6_housemaid.jpg', NULL, NULL, 'Seorang pembantu rumah tangga muda diterima bekerja di rumah keluarga kaya — tapi ia segera menyadari bahwa semua anggota keluarga itu... bukan manusia. Mereka adalah makhluk yang membutuhkan “makanan” tertentu — dan dia adalah menu utama malam ini.'),
(7, 'Anaconda', 2025, 99, 'Tom Gormican', 9.7, '/storage/posters/7_anaconda.jpg', NULL, NULL, 'Tim peneliti di Amazon menemukan spesies ular raksasa baru — lebih besar, lebih pintar, dan lebih haus darah. Saat mereka berusaha menangkapnya, ular itu justru mengejar mereka... dan ternyata, ia memiliki tujuan: balas dendam atas kepunahan rasnya.'),
(8, 'Spongebobs The Movie: Search For Squarepants', 2025, 97, 'Derek Drymon', 9.5, '/storage/posters/8_spongebob_movie.jpg', NULL, NULL, 'SpongeBob tiba-tiba menghilang dari Bikini Bottom — dan semua temannya harus berpetualang ke dunia nyata untuk menemukannya. Tapi di sana, mereka belajar bahwa SpongeBob bukan hanya karakter kartun... dia adalah kunci untuk menyelamatkan alam semesta dari kebosanan!'),
(9, 'David', 2025, 111, 'Phil Cunningham dan Brent Dawes', 7.8, '/storage/posters/9_david.jpg', NULL, NULL, 'David, seorang anak yatim yang hidup di jalanan, menemukan pedang ajaib yang membuatnya menjadi pahlawan legendaris. Tapi kekuatan itu datang dengan harga: setiap kali dia menggunakannya, ia kehilangan kenangan terpenting dalam hidupnya.'),
(10, 'Mercy', 2025, 100, 'Timur Bekmambetov', 8.1, '/storage/posters/10_mercy.jpg', NULL, NULL, 'Seorang mantan tentara yang trauma perang menerima misi terakhir: menyelamatkan seorang gadis kecil dari kultus misterius. Namun, ia tidak tahu bahwa gadis itu adalah “Mercy” — entitas suci yang bisa mengubah nasib dunia... atau menghancurkannya.'),
(11, 'Rust 3', 2024, 109, 'Joe Lujan', 6.3, '/storage/posters/11_rust3.jpg', NULL, NULL, 'Mobil-mobil tua yang ditinggalkan mulai hidup dan membentuk pasukan untuk membalas dendam pada manusia yang mengabaikan mereka. Satu-satunya yang bisa berbicara dengan mereka? Seorang mekanik tua yang masih percaya bahwa mesin punya jiwa.'),
(12, 'Venom: Last Dance', 2024, 110, 'Kelly Marcel', 5.9, '/storage/posters/12_venom_last_dance.jpg', NULL, NULL, 'Carnage kembali — lebih ganas, lebih licin, dan lebih haus darah. Tapi kali ini, ia tidak sendirian. Ia membawa pasukan symbiote baru yang siap mengubah Bumi menjadi neraka. Hanya Venom yang bisa menghentikannya — jika ia masih bisa mengendalikan dirinya sendiri.'),
(13, 'Venom: Let The Be Carnage', 2021, 96, 'Andy Serkis', 8.9, '/storage/posters/13_venom_carnage.jpg', NULL, NULL, 'Carnage kembali — lebih ganas, lebih licin, dan lebih haus darah. Tapi kali ini, ia tidak sendirian. Ia membawa pasukan symbiote baru yang siap mengubah Bumi menjadi neraka. Hanya Venom yang bisa menghentikannya — jika ia masih bisa mengendalikan dirinya sendiri.'),
(14, 'Spider-Man: No Way Home', 2021, 148, 'Jon Watts', 8.7, '/storage/posters/14_spiderman_no_way_home.jpg', NULL, NULL, 'Peter Parker meminta bantuan Doctor Strange untuk menghapus identitas Spider-Man dari ingatan dunia — tapi mantra itu gagal, dan membuka portal ke multiverse. Musuh-musuh dari dimensi lain datang... dan Peter harus belajar bahwa menjadi pahlawan berarti siap kehilangan segalanya.'),
(15, 'Spider-Man: Far From Home', 2019, 129, 'Jon Watts', 9.1, '/storage/posters/15_spiderman_far_from_home.jpg', NULL, NULL, 'Setelah kemenangan atas Thanos, Peter Parker berusaha menikmati liburan Eropa bersama teman-temannya — tapi ia terpaksa kembali menjadi Spider-Man ketika musuh baru muncul: Mysterio, seorang ilusionis yang mengaku sebagai pahlawan dari dimensi lain.'),
(16, 'Superman', 2025, 130, 'James Gunn', 7.8, '/storage/posters/16_superman_2025.jpg', NULL, NULL, 'Kal-El kembali ke Bumi — tapi kali ini, ia bukan lagi pahlawan yang disambut hangat. Dunia telah berubah, dan banyak yang tak percaya padanya. Ia harus membuktikan bahwa Superman bukan mitos... tapi harapan terakhir manusia.'),
(33, 'The Activated Man', 2024, 123, 'Nicholas Gyeney', 7.7, '/storage/posters/17_the_activated_man.jpg', NULL, NULL, 'Seorang insinyur biasa terkena radiasi eksperimen rahasia dan mendapat kekuatan listrik super. Tapi setiap kali ia menggunakan kekuatannya, ia kehilangan bagian dari ingatannya. Kini, ia harus memilih: menyelamatkan dunia... atau menyelamatkan dirinya sendiri.'),
(34, 'Bad Boys: Ride or Die', 2024, 136, 'Adil El Arbi', 8.4, '/storage/posters/18_bad_boys_ride_or_die.jpg', NULL, NULL, 'Mike Lowrey dan Marcus Burnett kembali — kali ini, mereka harus menyelamatkan mantan rekan mereka yang dituduh membunuh bos kartel. Dengan mobil baru, senjata lebih gila, dan chemistry yang tetap lucu, mereka siap menghancurkan semua aturan — lagi.'),
(35, 'Cyberpunk: Edgerunners', 2022, 127, 'Adveet Catadrij', 6.8, '/storage/posters/19_cyberpunk_edgerunners.jpg', NULL, NULL, 'Di dunia masa depan yang dipenuhi teknologi dan korupsi, seorang anak muda tanpa masa depan bergabung dengan kelompok “Edgerunners” — para hacker, pembunuh, dan penjahat yang hidup di pinggiran kota. Tapi semakin tinggi ia naik, semakin cepat ia jatuh.'),
(36, 'Good Boys', 2019, 102, 'Jacob Tremblay', 7.2, '/storage/posters/20_good_boys.jpg', NULL, NULL, 'Tiga anak laki-laki usia 12 tahun berusaha menyelesaikan misi paling sulit: mendapatkan tiket ke pesta “cool kids”. Dengan bantuan drone, aplikasi kencan, dan keberanian yang salah tempat, mereka belajar bahwa menjadi dewasa itu... sangat rumit.'),
(37, 'Joker', 2019, 132, 'Todd Phillips', 9.3, '/storage/posters/21_joker.jpg', NULL, NULL, 'Arthur Fleck, seorang komedian gagal, terperangkap dalam kemiskinan dan pengabaian masyarakat. Saat dunia terus menolaknya, ia berubah menjadi simbol kekacauan — Joker. Dan ia tidak ingin menjadi pahlawan... ia ingin menjadi legenda.'),
(38, 'All That Breathes', 2022, 96, 'Shaunak Sen', 7.4, '/storage/posters/22_all_that_breathes.jpg', NULL, NULL, 'Dokumenter indah tentang dua saudara di Delhi yang menyelamatkan burung-burung elang yang terluka akibat polusi udara. Mereka bukan pahlawan super — tapi mereka adalah manusia paling berani di tengah kota yang mati perlahan.'),
(39, 'The Bad Guys', 2022, 114, 'Pierre Perifel', 8.4, '/storage/posters/23_bad_guys.jpg', NULL, NULL, 'Sekelompok penjahat — serigala, hiu, ular, dan rubah — berjanji akan berubah jadi baik. Tapi ketika mereka ditugaskan menyelamatkan kota, mereka harus memilih: jadi pahlawan... atau tetap jadi penjahat yang menyenangkan?'),
(40, 'The Batman', 2022, 120, 'Matt Reeves', 8.7, '/storage/posters/24_the_batman.jpg', NULL, NULL, 'Bruce Wayne masih muda, masih marah, dan masih belajar menjadi Batman. Ketika pembunuh misterius mulai membunuh elit Gotham, ia harus mengungkap rahasia keluarganya — sebelum kota itu runtuh sepenuhnya.'),
(41, 'The Resort', 2021, 116, 'Taylor Chien', 8.3, '/storage/posters/25_the_resort.jpg', NULL, NULL, 'Pasangan muda yang sedang berlibur di resor tropis menemukan catatan lama yang mengungkap misteri hilangnya pasangan lain 15 tahun lalu. Semakin mereka menyelidiki, semakin mereka sadar: mereka bukan tamu... mereka adalah target.'),
(42, 'Resident Evil: Welcome to Raccoon City', 2021, 135, 'Johannes Roberts', 9.7, '/storage/posters/26_resident_evil_welcome_to_raccoon_city.jpg', NULL, NULL, NULL),
(43, 'The Real Charlie Chaplin', 2021, 104, 'Pete Middleton / James Spinney', 8.9, '/storage/posters/27_real_charlie_chaplin.jpg', NULL, NULL, NULL),
(44, 'Raya and the Last Dragon', 2021, 98, 'Dekarov Kalowski', 7.8, '/storage/posters/28_raya_and_the_last_dragon.jpg', NULL, NULL, NULL),
(45, 'You\'re Cordially Invited', 2025, 97, 'Zed Karnigg', 6.8, '/storage/posters/29_youre_cordially_invited.jpg', NULL, NULL, NULL),
(46, 'Wolf Man', 2025, 116, 'Lara Cradist', 8.8, '/storage/posters/30_wolf_man.jpg', NULL, NULL, NULL),
(47, 'Karen Kingsbury\'s the Christmas Ring', 2025, 109, 'Medy Alanta', 7.5, '/storage/posters/31_med_karen_kingsburys_the_christmas_ring.jpg', NULL, NULL, NULL),
(48, 'Keeper', 2025, 122, 'Blitzkrieg Anumerta', 7.8, '/storage/posters/32_keeper.jpg', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `movie_category`
--

CREATE TABLE `movie_category` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `movie_category`
--

INSERT INTO `movie_category` (`id`, `category_name`) VALUES
(1, 'Action'),
(2, 'Sci-Fi'),
(3, 'Thriller'),
(4, 'Adventure'),
(5, 'Comedy'),
(6, 'Drama'),
(7, 'Horror'),
(8, 'Romance'),
(9, 'Animation'),
(10, 'Documentary'),
(11, 'Fantasy'),
(12, 'Cyberpunk');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 2, 'auth_token', '06330098c7c71405a13221efd2724671fce34a7946f9833089d0e619ac8396c8', '[\"*\"]', NULL, NULL, '2026-01-14 20:40:58', '2026-01-14 20:40:58'),
(2, 'App\\Models\\User', 2, 'auth_token', 'f9b6f4e4f2ba9c803e21ba772f31f00981d6a5ba74e664aa6c1cd26c8612f578', '[\"*\"]', NULL, NULL, '2026-01-14 20:41:20', '2026-01-14 20:41:20'),
(3, 'App\\Models\\User', 2, 'auth_token', '601158fb9cb3b376f4f384c768e45a1a73b8f4ef55d0fcbcc04c737e83359dcc', '[\"*\"]', NULL, NULL, '2026-01-14 20:41:20', '2026-01-14 20:41:20'),
(5, 'App\\Models\\User', 3, 'auth_token', 'e8c5069e25ac042f919e63b9833511b307c9949c842fb1fb671606fd33913e71', '[\"*\"]', NULL, NULL, '2026-01-14 20:41:41', '2026-01-14 20:41:41'),
(7, 'App\\Models\\User', 4, 'auth_token', '6f7ee2e11681761d40d8d2a3af57a79cb86b1a486c7d814cc61c68c197932922', '[\"*\"]', NULL, NULL, '2026-01-14 21:06:06', '2026-01-14 21:06:06'),
(8, 'App\\Models\\User', 5, 'auth_token', '1a3b70081d13309cf052057b7e6b0ad314fe69ae9b5e1b2c24bfbd8dd08a84e8', '[\"*\"]', NULL, NULL, '2026-01-14 21:06:29', '2026-01-14 21:06:29'),
(9, 'App\\Models\\User', 6, 'auth_token', '832fc8fd7af29e071334328b818343edcc025c79cfc2fd928e0d36af1e216043', '[\"*\"]', NULL, NULL, '2026-01-14 21:06:51', '2026-01-14 21:06:51'),
(10, 'App\\Models\\User', 7, 'auth_token', '924b14a6540d68cb5bd25d114aefee004b6041740804264e0f147db6d4344027', '[\"*\"]', NULL, NULL, '2026-01-14 21:07:13', '2026-01-14 21:07:13'),
(11, 'App\\Models\\User', 8, 'auth_token', '4b97ffaf4cea0aee77bcd1f4602e98aab58c8ec108a1db506980c78672dceee7', '[\"*\"]', NULL, NULL, '2026-01-14 21:07:35', '2026-01-14 21:07:35'),
(12, 'App\\Models\\User', 9, 'auth_token', '476e476d70888dcd4347ca7a5709bfca0c168cbeb164df3eb2ed1f26746e02c8', '[\"*\"]', NULL, NULL, '2026-01-14 21:08:00', '2026-01-14 21:08:00'),
(14, 'App\\Models\\User', 10, 'auth_token', '1d2867faa450cfed440d71198e2e63bd30ad2347be0a5a79bc61a35bc6edb3fd', '[\"*\"]', NULL, NULL, '2026-01-14 21:10:48', '2026-01-14 21:10:48'),
(16, 'App\\Models\\User', 11, 'auth_token', '73db950790a82c169ddd1e414ce1f737dcbb899851552bb4cce2a04aad4c03fb', '[\"*\"]', NULL, NULL, '2026-01-14 21:16:56', '2026-01-14 21:16:56'),
(17, 'App\\Models\\User', 12, 'auth_token', '057aeeb80fa52859da2d994dbe3802d7a86a9ffd65401db049ac5e7c6e331ed9', '[\"*\"]', NULL, NULL, '2026-01-14 21:17:21', '2026-01-14 21:17:21'),
(19, 'App\\Models\\User', 9, 'auth_token', 'a66bb0837276dfb9493f704a0ff8caf85ac4b4f9153ed3066b4d558c78015f7d', '[\"*\"]', '2026-01-17 19:45:44', NULL, '2026-01-15 05:37:46', '2026-01-17 19:45:44'),
(24, 'App\\Models\\User', 2, 'auth_token', 'b8c9d2c9a08e38528817b6dc0ba75c1187b3ed3a9fdeb054600ef833adf8b2f9', '[\"*\"]', NULL, NULL, '2026-01-16 20:26:44', '2026-01-16 20:26:44'),
(26, 'App\\Models\\User', 2, 'auth_token', '08ba316baf84a3e37f0cd9e0c8aa5cbc92d3d066968a95a4bb2eb41c69a4d259', '[\"*\"]', NULL, NULL, '2026-01-16 20:45:31', '2026-01-16 20:45:31'),
(27, 'App\\Models\\User', 2, 'auth_token', 'e4361c9f042d2596d8bb937f02b7143d51c3feb2855430f2ce7268bf0c6dc29b', '[\"*\"]', NULL, NULL, '2026-01-16 20:55:31', '2026-01-16 20:55:31'),
(39, 'App\\Models\\User', 2, 'auth_token', '338c1a1675ce2a40f9489ba880ee73a742ab3cf3f9e66dec7b5179f5a1de9ce7', '[\"*\"]', NULL, NULL, '2026-01-18 14:33:58', '2026-01-18 14:33:58'),
(40, 'App\\Models\\User', 2, 'auth_token', 'deb2135a5141efe30020530b28f9ed98be9801d72d8018d2a5b547074db96974', '[\"*\"]', NULL, NULL, '2026-01-18 14:34:36', '2026-01-18 14:34:36'),
(41, 'App\\Models\\User', 2, 'auth_token', '6793a0b68d2b45fc9094c22a35bc1d89f79f541eb3a883062c19b988cc5189fd', '[\"*\"]', NULL, NULL, '2026-01-18 14:38:28', '2026-01-18 14:38:28'),
(42, 'App\\Models\\User', 9, 'auth_token', 'b6e3523dad09fb388f09e02ec340e48c57b1a9a002341e30d70547c0fd7ec6c8', '[\"*\"]', NULL, NULL, '2026-01-18 14:53:00', '2026-01-18 14:53:00'),
(43, 'App\\Models\\User', 9, 'auth_token', '38e7680022b18bb2c3bd209172edb3e8be16b40eb91e91bdd05be2c66f740191', '[\"*\"]', NULL, NULL, '2026-01-18 15:06:30', '2026-01-18 15:06:30'),
(46, 'App\\Models\\User', 3, 'auth_token', '25aee21a4b5e886e35bc7887e8df0debf3065cadb60c71fe101a2a80285167e8', '[\"*\"]', NULL, NULL, '2026-01-19 02:11:16', '2026-01-19 02:11:16'),
(47, 'App\\Models\\User', 3, 'auth_token', 'a56a38483995d0717d7d46f902769ab81d9c55d7704ea033e5284d530f1ba2d8', '[\"*\"]', NULL, NULL, '2026-01-19 02:11:46', '2026-01-19 02:11:46'),
(48, 'App\\Models\\User', 6, 'auth_token', '3ea292ff332ed9f65cddc01c1f5848f9392cda48e9cf24e0dbb6d036d5feabf7', '[\"*\"]', NULL, NULL, '2026-01-19 02:15:30', '2026-01-19 02:15:30'),
(49, 'App\\Models\\User', 6, 'auth_token', 'ed983b32e104cc885f3312af989cf6738468fe17867bdae5d67f8207f62b1cd9', '[\"*\"]', NULL, NULL, '2026-01-19 02:21:05', '2026-01-19 02:21:05');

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
('0pWh2sLIsw7TqoypGBC4X7frPBIKEUoLOzVPnGZj', NULL, '74.7.243.210', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; GPTBot/1.3; +https://openai.com/gptbot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTXp0TFE3WWt4YjRkdVk3emIydUJQZ3dwZ3Zhc3A5SnpaRnhDc1lmaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768673138),
('2uSYDm2PDCnLi6O42TBU2PZ4njEyfvyfTcN4ErXG', NULL, '91.231.89.101', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:134.0) Gecko/20100101 Firefox/134.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTm92N0JKa2g5NmJnTUxudmduUHZaMllSaHhZUDJkZDlYMExUTEpnbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly93d3cuYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768671689),
('3C0190oiZQ4IufF8b7oElgWyz5lo5E93Jbzdxsl2', NULL, '104.252.191.230', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSDl2WnVnb1lLSUVqQTJLZGU5NzRnbkF0Vmk0SExuMXJGMFBxdjIzSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vcmFmdm9pZC5teS5pZC9hcGkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768769824),
('3HZupvz6GxkRxF9xzUznZnAlbMSf6NvfaCZKA8HK', NULL, '195.178.110.54', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_7_5) AppleWebKit/536.26.17 (KHTML like Gecko) Version/6.0.2 Safari/536.26.17', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUtRcXdINnVKYXMxQ1NOZW5aS3piWG5TaUVRbEpGZE8xVHRTTU5CWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768773946),
('4yBBn8phBIUcRW0cki5UBAoC5hM3sNRHVvUvYpxq', NULL, '3.25.111.179', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36 Assetnote/1.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNnRBZWdLWVM2bmxhOHFza0x5S0FsQ3NQRlN1cHFQSTN2eU5IZzd0QyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768648408),
('4YFYdaKKX0sxkA5TDLM8Nf7eTiQyWWktk30E8pQs', NULL, '149.57.180.66', 'Mozilla/5.0 (X11; Linux i686; rv:109.0) Gecko/20100101 Firefox/120.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVRzS2c1M0ZGRTlrZ1h1dk42TUxPaUM1czhZR011SjRpZUhGVE9MSCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768805025),
('59cXOhbdzNRi7OfUFnylM4GUU5wEfynKJHNlYmkO', NULL, '23.27.145.159', 'Mozilla/5.0 (X11; Linux i686; rv:109.0) Gecko/20100101 Firefox/120.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicVNTb2lva01QUXJvVHRxNjRremlBSml1UFc0MUt5RUJtMndMVHhSaSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768654095),
('5OrdS15P3wIMiGQwpfv24jSOOKQJgvMAbaQAI81z', NULL, '74.7.243.207', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; GPTBot/1.3; +https://openai.com/gptbot)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1dkekg4UDhraVdMbldDd21aNkd4ajdIWW43Rjh1TGcza2pnV1FPYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vcmFmdm9pZC5teS5pZC9hcGkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768774065),
('6yNbFj4FmqgT4ZDjgtDbWxjpbVTSl8xrzQDwRMIJ', NULL, '152.32.129.154', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 9_0_2) AppleWebKit/577.53 (KHTML, like Gecko) Chrome/89.0.1039 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidlVBUXg2STRyakJvQWc3czhxTXhFcGt6cnZFdDlpMG9BeTVwd3dEMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768669661),
('7mc5G6UyPaXXC5t5nYIRO4P2Worfz5y7itq6eccM', NULL, '185.247.137.71', 'Mozilla/5.0 (compatible; InternetMeasurement/1.0; +https://internet-measurement.com/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiY0dyOWpDV253YmJLTUU0M0l1a1RjMzJHRmN5SU4wdVR5OVBCMHhERyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768675671),
('8JzBb5tAr2GnwRZhP7RNSyQ5j17ftppaZpnKp20w', NULL, '23.27.145.38', 'Mozilla/5.0 (X11; Linux i686; rv:109.0) Gecko/20100101 Firefox/120.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR2JHeWhpY3dRSm5DRU1FdGQyc1JKYTJDZFJ0RzQxZ0RnTWl4U0tCSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768655919),
('9x9wqqFHWnrrXzWcI6zsbZOyG0CJMTOzbWVwkblH', NULL, '136.111.53.80', 'Mozilla/5.0 (Windows NT 6.2; rv:22.0) Gecko/20130405 Firefox/23.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM2cwZ0U1U0JmVWdnUXFLZXh6SEViWnk1V29nZWhNRWFCN3hZSkFpeSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768677762),
('a4ChvnBFw9aP9dtz6tKXd1mbieNZcs7C5IxTcSMw', NULL, '152.32.128.214', 'Mozilla/5.0 (Windows NT 7_1; Win64; x64) AppleWebKit/557.50 (KHTML, like Gecko) Chrome/103.0.2254 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialRpZ3B6S2ZMTTVEMlFNWVdwcTlBMHNNYUNqZ1daMGhjQWZhd0Y5ZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768669706),
('AY4trPMi2pevN8k4zei944FmpO29zDemCxO9LYn1', NULL, '139.59.224.193', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/80.0.3987.149 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVFnNnZUWDk2bnd2bVdoSnc0UDVEMmhGM0hXenczeDMxTm5xOGwxTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768793434),
('capbkpCJD7tqPaVBayD8rrxy1fEtFBVExtEveQuu', NULL, '35.195.128.221', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWkZnbHh6dGNRUGpVZkJFU25xR1FFZjZ5ZUx5NE5Nd3hWcG1HT3cyZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768748693),
('dMs9wRaesP8dbfnkLTaYG1eTK2QPg8KH9vbZabs8', NULL, '64.23.151.88', 'vercel-screenshot/1.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNm9FWmdQR3pqOXR2ZHJieUJiV3o4NFg2eUxCbjc2N0VFQWNJbmZaeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768677300),
('E1opeH8J81pmlVR8OeFQzR7CwbmoHBIq056BBP3C', NULL, '118.194.251.37', 'Mozilla/5.0 (Windows NT 8_0_1; Win64; x64) AppleWebKit/559.36 (KHTML, like Gecko) Chrome/56.0.70 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1MwaHYyUDJMTmdadXVNZkd5bGN4d0xYa1BOTXZJS0xERG1EenFTUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768743719),
('F9inwASqu2bZxn7cMBHC9mSRZtYyyQ06t4RE7lMA', NULL, '164.90.157.111', 'Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid092eDl0YVZGdzRPOVd6U3JKcG0zMVpwdERQNGo4TW5aUU82c216YyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly93d3cuYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768680489),
('fI3OUZ7kTHFC0pjLohkDkQEo2grr0XtcJ4dyLlmy', NULL, '3.123.229.59', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/60.0.3112.113 Safari/537.36 Assetnote/1.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV2Y3QTdTbW9NTHhKbTFnS3YwdDV5b1B1U3RadGJyR1YyU1ZMRGVWYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768649085),
('HMWHNz3PVXZrtgDvP1OV43jmZl5LmH3yvkzbwCvD', NULL, '64.15.129.122', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVkxLaU9KSEszUGdlQjFkcFFJUkhBcVBHNHpQY2hpUDBrVmpoUXlmUyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768673227),
('hS5A8xJcYMUgCe4dfsxNBz76h03Gc07RA7cuZUsG', NULL, '84.32.41.136', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/114.0.0.0 Safari/537.36 Edg/114.0.1264.71', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicklPQ01LSFNDY2JRa2hDOUNOZENtNFJFSElSVVQ5OFNJeWRvSkpHcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9yYWZ2b2lkLm15LmlkL2FwaSI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768736441),
('I6e4BFeNOi4fi3d1zI5Zn0eWgzCSnnxaEJHO54Xr', NULL, '111.7.100.23', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.107 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUHFPOENQQ3ZTUjdGQzdURTNleHJBb1JMNDRsYnNlYU01ejl5U3NGaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768797157),
('I6QZ5wxjKZZc7ur6AeFXWbh9N32WWMBWhD6XgIQm', NULL, '64.227.73.33', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTmwxeXFkZlp3QzZONHJTWkNUeFM2RlFYS2gxMXZoaGN4QWIzM1V6RiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768809658),
('I8Y9s0sQgPEPZDWYSWr55pgnMWET03OoX684yNRK', NULL, '34.50.174.190', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRmFKaDQwYmRiWVZCSlBGVXZSQjZmbTMyamwyV0pKZldOeEJKMU5FaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly93d3cuYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768750534),
('IBzvr0atVfyzpS6xYf6U7lv0hqegqkyNrfoKcy46', NULL, '151.244.158.168', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUI3bXlZdVlkWmxxZWl2VkZvQzNNOUFKYnBiTzR2ck1JcXJ2ZHpSdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768651434),
('jDv5Q2Ct77252xuc4WmHQSchh8oY7hv1OSVALMnT', NULL, '147.182.200.94', 'Mozilla/5.0 (l9scan/2.0.2363e25353e26363e2735313; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieEdsbFJJMnZ0ZUpuRjNYVUkwNVFUV0tVaVhyNkdJSDh1cFJicmR1QiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768669888),
('Jox77NVvRskIVKbmZxw0wURzpaQs3I6eKzcBjKha', NULL, '87.236.176.78', 'Mozilla/5.0 (compatible; InternetMeasurement/1.0; +https://internet-measurement.com/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMDkxNjdOTGFFaUpGNDliQXVkMENvVVBNTUVtQjdYV1Y1MGpnUDVITSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768684750),
('JrqXcvkQNMgqiYdwgKdiRWtZ9rEjl4ekJUTP0UHF', NULL, '113.196.56.150', 'python-requests/2.32.3', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWljaFQyYkFUUFRGYllCbzF0cUZ0WURVVzVSM0VwQmhhVldNc1ZwNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vcmFmdm9pZC5teS5pZC9hcGkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768672977),
('KdiOh0IUpXQeDo4qN8NNMqZKYC8l71xCdJi1Akgc', NULL, '152.32.209.62', 'curl/7.29.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYnlGQk5Gc21MRlFZUnNLTXg1U3BCbkhoWGJUSmJIbXNyWHpLSTBKVyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768667372),
('l3HDlxGsrNZtRpCYHW2cK6FaXC1MvdVM0ctDQYK4', NULL, '152.32.209.62', 'curl/7.29.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNUcyRmJ0eUhjUW9ESGVJVzFjZ2FUbnlRWHlzODJSbmY1MmpQVFRjaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768667382),
('nIZoDAgODcm6IbX4TwZLmURFA4HQ9MvCnQb1sVbz', NULL, '192.175.111.245', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiR0pNWkttUzF0WGUzbTlPSWxTRUx6elBZRk1rcHhSS1BsY2JwRUVCOSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768673230),
('OdBPE6W0hqNsq21BuSXxTlC9f4PejvcpckUn4TAa', NULL, '64.15.129.103', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUXNCd0wzeDV1UXNTem5CeEhrb1VkelQ0cE1QaWNOWGhsd0RPSTl4biI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768673221),
('oVYPyiV7VRSdhzWRbYlev2oFXomRMDKa01he2ucm', NULL, '125.165.7.237', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMjQwTlpNQnp5UHRlMUhiWXRGNDJpeDZnVVV3V2t1S1dtZjdjVDJsdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQvaW5kZXgucGhwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768710943),
('pN9T0XhLCACIgHo1mM17XdWLiFWZj1NymvFHmwyN', NULL, '91.231.89.102', 'Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:134.0) Gecko/20100101 Firefox/134.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQ0kxSnBtZndHU3pHa0xwOGVPT2VNYUFTb2h6UFpzTm5YRlBGZUoyaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768671784),
('PXG6D9MXmsRzbSHhndwCWabCdoxvOCTuz5ejAjIc', NULL, '165.227.84.14', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMXFuZ3V3N2ZESVFxZmw2RDdUcGY2TWNDTzlSYUtMalZBcHFJOXlzOCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768669888),
('qcdtVvIFAtJIhdt3SZmEGa4U3u7Hs8XnBgX1N42p', NULL, '143.198.142.218', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTBkOXl4TENXSXVJb3daRlJiaVZsckNneFJkVXBmOHpXVXZuRXpWQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768712752),
('QgyLoPT6Dib5RMoMQ6EDolt2rLgqMI5J1JxWE99M', NULL, '111.7.100.26', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.107 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMEJIV2RlejUzdmhXdjFmRkd0SHJFamhPQWZZRm02SkJTOXpyMnVldiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768764157),
('qiRtDePv0mEkI4DFYsGNb7y4sSV9F0rvqDztqIsO', NULL, '45.194.70.249', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/574.35 (KHTML, like Gecko) Chrome/62.0.1644 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaU50TEhoZ2JNTnpWVFFEN1VmelVUanlTRmVxdXQ1TEZPN2hZUVdvMSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768743720),
('qw0wylp2UQtcZRyG6Kh3MbEc220OvnIkCo9K9qpY', NULL, '125.165.7.237', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/141.0.0.0 Safari/537.36 Edg/141.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiM0RtRUpnaW9EV3hDckxaUThxUXFBQmQ5dWNYNlQwbzFPdXM4ZUN3TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768771573),
('QX4dV6xJc96wmCkEvMv3rdFMenT5rBgf1wzpKjEw', NULL, '104.198.191.168', 'Mozilla/5.0 (Windows NT 4.0; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/37.0.2049.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnhkNnJpekRjWmJUakgwbmk1Q1lsVFZiYk1pS1p0RDh0Z05OWDBtcSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjg6Imh0dHA6Ly93d3cuYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768677760),
('rew3MHNfaudt9Qpyj733QDYjD9iJWss0uSzITDjg', NULL, '149.57.180.133', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT3oxYTYycXpVWWJyMzJWT1h5elZ4TFY5NEJIQnlrbnIxY0s5dXdZTSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768808155),
('RLP4SDdetuRxviNfUGSbDpNLd7hTvdMShmhZdzpp', NULL, '111.7.100.26', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/92.0.4515.107 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiU2J0VWtNbUZQemt6NW5wQUVUY2hCWlFXNnZjd0hFZG10U0dWOTMwNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768764157),
('S6qtOS3gidrpsYuzLQ2UmeI9cNnPzuEL8v5pZIn6', NULL, '147.182.236.253', 'vercel-screenshot/1.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRkZ6dHA3RWFicjNrZVpPMkt3YXY5Z1NxaVhaV0hOUTFSMWMyOXNwYSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768677300),
('sa3eH4QZTnFjpv78XQCVjgql0xHLUUE9WwyNIErQ', NULL, '192.175.111.230', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSmdmd2VQekVnZlB1WXRIZVRkem90NzFzVHNhWDRqY2ZDUjc1M293dSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768673222),
('sff6slmvg30hTmcFkZroDAhnU0rrA4wFH3v6Ajz3', NULL, '34.221.21.250', 'Mozilla/5.0 (X11; Linux i686; rv:124.0) Gecko/20100101 Firefox/124.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWDZwQVlhUFpvT0tkWVh5SU5VMElISnBMd2JIQk13SEhlbnUxT1UzSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768719260),
('thvljnCJ8kOEScW4SDjnJH96wHQdNjNYnmlBgp7q', NULL, '103.4.251.83', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/117.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTjNhcGRRNmZnS25wRE9pUDlwVlN1TDNKVVhFRnY2UUdNWHdIRGFZdiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vcmFmdm9pZC5teS5pZC9hcGkiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768773359),
('uWXEkGFCKZFpPbO3wi7VpKnCAfQCfKj2hcMSlSoP', NULL, '147.182.200.94', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSWNGWGtTODRhZ2pDeVJFc0FOUHgwVjM2ZlBoUHR3RGpubTNUSUVEbiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768669886),
('W8MtGKEhFDvdfv37O9neL0f62L53TZDtz1O9XRG0', NULL, '195.178.110.54', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:2.0.1) Gecko/20100101 Firefox/4.0.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidjBTMVE1dUtaSGlyZHMwYTYzVjlFYU5SbEdwd3ZiNkZUQVRGS1RzaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768754512),
('wGAUZ7hDO5LGKikEi3GggR4VrH8fe04if3n1vtEP', NULL, '147.182.200.94', 'Mozilla/5.0 (l9scan/2.0.2363e25353e26363e2735313; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidzZKN3dxOWRLS1UyMm5mVHpaWW1wQXJmMDU5ZTJiQ2Q4bUM1QXhvViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NTg6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZC8/cmVzdF9yb3V0ZT0lMkZ3cCUyRnYyJTJGdXNlcnMlMkYiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768669937),
('x63acF0q0MXkUyvLNDGYK8VCUSFavvwjPOgAQNgE', NULL, '192.175.111.235', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoidHpTc05ibW5WQzJ2cHBNaldsTlRWUDdQdUZ4bHhrZG1Mem1ZcERiSiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768673229),
('x93FDda6dnWCi5Xomq0Drou24fnzO3oXMG8ipZBE', NULL, '23.27.145.112', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/119.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiSTdMRHFvUUxjQ2c5RU5JN3FhYUExdG1LQnpNYm1rZXhmYkczRGt4MiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768658672),
('xmpT2KEPwITMlyBoFsMQ33M2E4y7zUzS7BIKGClC', NULL, '87.252.174.225', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYXI4UUQ4Qk9VbGxtZXY5dWl1UEw0aFo2QWxNWEdCR20yeFB0Vkt6NyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQvZGVidWcucGhwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768647120),
('Y8Axi2dgZdgeqyQdwNLfViDODevwHysmISuFytME', NULL, '165.227.84.14', 'Mozilla/5.0 (l9scan/2.0.2363e25353e26363e2735313; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZnZIdTgxbXRjcXRaRlZENGRkSjVWR2M1b0JFSEU2c1pWQ1ZKdWtMMiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768669890),
('YWvlX8rMZBNU5fB4Q5qrrW8stWvI3IFCrQqaDQhl', NULL, '118.194.251.101', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 8_0) AppleWebKit/556.38 (KHTML, like Gecko) Chrome/76.0.1647 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib0pwUUhlMG5CZHhKVExHSDRSVG1Ja0hHMWNvaThKMUFFYW95ZHpxUiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768746817),
('Z43id6sGPBfnaM06PCyn5zCEmleRLaQRTj7otpR6', NULL, '64.227.73.33', 'Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoid2FMNVZKaDlWRm9nbEZkT2xpelE2UzV4S3ZJdjdQSzQ5enVFZUpRbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768809662),
('Z5dkDr0vQ9PaHaepvMItSiOxHy9m04P0xeIrSQbr', NULL, '143.198.142.218', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUWE0RjlVSlo0SWtHTGhrMVlCa1VLVTZMbUU4bFFQcXZHMVMwdmxEWSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjQ6Imh0dHA6Ly9hcGkucmFmdm9pZC5teS5pZCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1768712751),
('zJ8RDzIqHBKZ3dyFN8CKJVwwLalDyi8t1zqffJek', NULL, '164.90.157.111', 'Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiblFlazFSNWd3ZDhYcGNsb1ZmYkQzc1VBSE5Ca3JtN2lXOE94akw1OCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHBzOi8vd3d3LmFwaS5yYWZ2b2lkLm15LmlkIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768680491),
('zJeById0E5qB5IWwIpPpr2FcjxFcQKV0B5fl9wC2', NULL, '125.165.7.237', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRHBzTlVaQTV3aXV3Y21aYWN6aGNCRUczYU5vZGJ4TlJMekJKNU5NNiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzU6Imh0dHBzOi8vYXBpLnJhZnZvaWQubXkuaWQvZGVidWcucGhwIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1768647070);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `avatar`, `created_at`, `updated_at`) VALUES
(2, 'Rinai', 'rinai@mail.com', '$2y$12$pVLw7Zw.DiFfgXoll8Zzj.cSlib3YB/b6XfQNH7DkXj/UFUaAKzSm', '/avatars/0UFGkr4WcPFsuvrcsXb9g6PhLaERoO9rhPoQ6w5P.jpg', '2026-01-14 20:40:58', '2026-01-18 12:24:56'),
(3, 'Budi', 'budi@mail.com', '$2y$12$4XbKILdhvKGlKI0yZzQiyu9FekoRtJI6vfxa6fArSn01VoNnXMaQO', '/avatars/XAODjxm1HkrWNhYBdvX2JHmbGqLZVvAimyTIVyKr.jpg', '2026-01-14 20:41:41', '2026-01-18 12:37:46'),
(4, 'Doni', 'doni@mail.com', '$2y$12$oxntuRjw2OmSmT8BhjEuYeYh45f7PD8F.qfjOtuldXj96DFd7Ko2a', '/avatars/7VSCgcyzXIAlcOnHSBcvy4XgwHhRU3tIEwdqm3gW.jpg', '2026-01-14 21:06:06', '2026-01-18 12:25:37'),
(5, 'Dono', 'dono@mail.com', '$2y$12$KOQLi2Yh0A.Fa1EepAWIz.6a0EjOEFC3a49qR5lsvC1Fuf4L3kys.', '/avatars/Jm0QPedPrq21BAXVn5HwccVIijBhcr77Mgew9fdx.jpg', '2026-01-14 21:06:29', '2026-01-18 12:26:02'),
(6, 'Rafli', 'rafli@mail.com', '$2y$12$j98zMKe147FsAJxP7DZaEON354pC0b7HB6GyW823Mlw7wZmWO6nlS', '/avatars/KPjGkTkCOZdwF0EiUnipzKUUXeNOLADGHojob4ui.jpg', '2026-01-14 21:06:50', '2026-01-18 12:27:03'),
(7, 'Jarip', 'jarip@mail.com', '$2y$12$pWkfAULTUSNnDhoob004zO2.i/pRhy.O30cMwt5R5KqrqASz3lBqa', '/avatars/bFPJfX4SWXPv53gH6U6ZJ7pM8bGwCI1Z5NHCRPwv.jpg', '2026-01-14 21:07:13', '2026-01-17 22:12:26'),
(8, 'Dante', 'dante@mail.com', '$2y$12$sJfOJHlGn1PgGtcTyKZsuOK5qij8OnurGSFWsujAW6I6AqxEAjBR.', '/avatars/fCwHpvAW6i1wRLU5Ojf5q2FZFtppKIjd9EMcYKx4.jpg', '2026-01-14 21:07:35', '2026-01-18 12:27:15'),
(9, 'Theodore', 'theodore@mail.com', '$2y$12$PXygde1VW9zdoDLuwvwlXO3YGNUGX64df85Hmwi9Wk1m5CzY.yT.C', '/avatars/08EQixIJKBhAWk8bHg1zVaqlUrwhIp3J1qxLstTz.jpg', '2026-01-14 21:08:00', '2026-01-17 22:54:43'),
(10, 'Amdusias', 'amdusias@mail.com', '$2y$12$1ip9LmbO/YhderFa1oFcr.xkC1v/N5w1nZxuajk3yyJ/UALtFrmJi', NULL, '2026-01-14 21:10:48', '2026-01-14 21:10:48'),
(11, 'Andre', 'andre@mail.com', '$2y$12$RpdzhxprzOvwAGowL0V65.UzDfYe2u8vjgVVWn53KFUeJd1Ynt9ra', NULL, '2026-01-14 21:16:56', '2026-01-14 21:16:56'),
(12, 'Iyung', 'iyung@mail.com', '$2y$12$cZKxEatcYJad8mVPa5/UIetKsU981hdSUHC7fTyayJiDtpYEOmPTS', NULL, '2026-01-14 21:17:21', '2026-01-14 21:17:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `has_category`
--
ALTER TABLE `has_category`
  ADD PRIMARY KEY (`id_movie`,`id_category`);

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
-- Indexes for table `movies`
--
ALTER TABLE `movies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `movie_category`
--
ALTER TABLE `movie_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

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
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `movies`
--
ALTER TABLE `movies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `movie_category`
--
ALTER TABLE `movie_category`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
