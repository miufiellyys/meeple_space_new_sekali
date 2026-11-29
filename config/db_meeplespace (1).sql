-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 29, 2026 at 12:36 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_meeplespace`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `activity_title` varchar(100) NOT NULL,
  `activity_icon` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `activity_title`, `activity_icon`, `created_at`) VALUES
(6, 1, 'Change Boardgame', 'fa-rotate', '2026-11-29 12:34:43'),
(7, 1, 'Invited A Friend', 'fa-user-plus', '2026-11-29 12:34:43'),
(8, 1, 'Order Drink', 'fa-mug-saucer', '2026-11-29 12:34:43'),
(9, 1, 'Order Food', 'fa-utensils', '2026-11-29 12:34:43'),
(10, 1, 'Booked A Table For 5 Person', 'fa-calendar-check', '2026-11-29 12:34:43');

-- --------------------------------------------------------

--
-- Table structure for table `badges`
--

CREATE TABLE `badges` (
  `id` int NOT NULL,
  `nama_badge` varchar(50) NOT NULL,
  `deskripsi` varchar(150) NOT NULL,
  `gambar_badge` varchar(255) NOT NULL,
  `xp_reward` int DEFAULT '200'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `badges`
--

INSERT INTO `badges` (`id`, `nama_badge`, `deskripsi`, `gambar_badge`, `xp_reward`) VALUES
(1, 'Energetic', 'Play 20 Boardgames', 'assets/badge-energetic.png', 300),
(2, 'Hungers', 'Order 10 menu in 5 Minutes', 'assets/badge-hungers.png', 250),
(3, 'Loyal', 'Frequently Books', 'assets/badge-loyal.png', 400),
(4, 'Fanatic', 'Play 100+ Boardgames', 'assets/badge-fanatic.png', 1000),
(5, 'Chaotic', 'Invite 10+ Friends', 'assets/badge-chaotic.png', 500),
(6, 'Tourist', 'Explore All Boardgames', 'assets/badge-tourist.png', 600);

-- --------------------------------------------------------

--
-- Table structure for table `board_games`
--

CREATE TABLE `board_games` (
  `id` int NOT NULL,
  `judul` varchar(100) NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `pemain` varchar(20) NOT NULL,
  `durasi` varchar(20) NOT NULL,
  `kategori_utama` enum('Card','Board','Strategic','Memory','Trivia','Dexterity','Word','Puzzle','Cooperative','Mind') NOT NULL,
  `tag_kedua` varchar(50) DEFAULT NULL,
  `tingkat_kesulitan` enum('Easy','Medium','Hard') DEFAULT 'Easy',
  `deskripsi` text,
  `rating` decimal(2,1) DEFAULT '5.0',
  `is_most_wanted` tinyint(1) DEFAULT '0',
  `is_game_of_the_week` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `board_games`
--

INSERT INTO `board_games` (`id`, `judul`, `gambar`, `pemain`, `durasi`, `kategori_utama`, `tag_kedua`, `tingkat_kesulitan`, `deskripsi`, `rating`, `is_most_wanted`, `is_game_of_the_week`) VALUES
(1, 'Fired Up', 'assets/fired-up.jpg', '3-6', '30 min', 'Strategic', 'Party Game', 'Hard', 'Fired Up is a strategic arena board game where players manage crowd excitement and tactical positioning.', 4.5, 1, 0),
(2, 'Uno Wild', 'assets/uno-wild.jpg', '2-10', '30 min', 'Card', 'Party Game', 'Easy', 'Classic card matching game with wild action cards.', 4.8, 1, 0),
(3, 'SE-KATA', 'assets/sekata.jpg', '2-10', '30-45 min', 'Word', 'Card Game', 'Hard', 'Sekata is a board game/card game from Indonesia that exercises quick thinking and mastery of Indonesian vocabulary.', 4.7, 1, 1),
(4, 'Uno No Mercy', 'assets/uno-nomercy.jpg', '2-6', '45 min', 'Card', 'Strategy', 'Medium', 'The most brutal version of UNO with stacking penalties and ruthless rules.', 4.8, 1, 0),
(5, 'Uno Flip', 'assets/uno-flip.jpg', '2-10', '30 min', 'Card', 'Family Game', 'Easy', 'Double-sided deck that flips the game from Light side to Dark side.', 4.6, 1, 0),
(6, 'Monopoly', 'assets/monopoly.jpg', '2-6', '90 min', 'Board', 'All Ages', 'Medium', 'Buy, sell, dream, and scheme your way to riches in this classic property trading game.', 4.5, 1, 0),
(7, 'CATAN', 'assets/catan.jpg', '3-4', '60-90 min', 'Board', 'Strategy', 'Medium', 'Collect resources and build settlements across the island of Catan.', 4.9, 0, 0),
(8, 'Pandemic', 'assets/pandemic.jpg', '2-4', '45 min', 'Cooperative', 'Strategy', 'Medium', 'Work together as a team of specialists to treat infections around the world.', 4.8, 0, 0),
(9, 'The Mind', 'assets/the-mind.jpg', '2-4', '20 min', 'Mind', 'Card Game', 'Easy', 'Players must play cards in ascending order without speaking or signaling.', 4.6, 0, 0),
(10, 'T-C-G-C-P', 'assets/tcgcp.jpg', '3-6', '30 mins', 'Card', 'Reflex Game', 'Medium', 'Taco Cat Goat Cheese Pizza is a fast-paced party card game where players race to slap the central pile when a spoken word matches the played card.', 4.8, 1, 0),
(11, 'LUDO', 'assets/ludo.jpg', '3-6', '35 min', 'Card', 'Strategy', 'Medium', 'Ludo is a classic strategy board game for friends and family where players race their four tokens from start to finish according to the rolls of a single die.', 4.6, 0, 0),
(12, 'UNO GOLD', 'assets/uno-gold.jpg', '3-10', '5-10 min', 'Card', 'Party Game', 'Easy', 'Rayakan permainan mencocokkan kartu klasik dalam edisi gold-foil yang mewah! Cocokkan kartu berdasarkan warna atau angka, gunakan kartu aksi untuk mengacaukan strategi lawan, dan jadilah yang pertama menghabiskan kartu di tangan?jangan lupa teriak \"UNO!\" saat kartu tersisa satu.', 4.5, 0, 0),
(13, 'Checkers', 'assets/checkers.jpg', '2', '15-30 min', 'Board', 'Strategy Game', 'Easy', 'Permainan strategi klasik dua pemain di atas papan kotak-kotak! Gerakkan bidak Anda secara diagonal untuk melompati dan menangkap seluruh bidak lawan hingga mencapai ujung papan untuk menjadi Raja.', 4.5, 0, 0),
(14, 'Chess', 'assets/chess.jpg', '2', '30-60 min', 'Board', 'Strategy Game', 'Hard', 'Permainan papan strategi paling ikonik di dunia! Rencanakan taktik dan atur langkah setiap bidak dengan cermat untuk melindungi Raja Anda sekaligus mengepung dan melakukan skakmat pada Raja lawan.', 4.9, 0, 0),
(15, 'Scrable', 'assets/scrabble.jpg', '2-4', '45-60 min', 'Word', 'Board Game', 'Medium', 'Uji kekayaan kosakata dan strategi menyusun kata Anda! Susun kepingan huruf di atas papan untuk membentuk kata-kata yang saling terhubung dan raih poin tertinggi dari kotak bonus.', 4.7, 0, 0),
(16, 'SPLENDOR', 'assets/splendor.jpg', '3-6', '30 min', 'Strategic', 'Party Game', 'Hard', 'Berperanlah sebagai saudagar kaya di era Renaisans! Kumpulkan token permata untuk mengakuisisi tambang, transportasi, dan toko yang memberikan poin prestise serta menarik perhatian para bangsawan ke kerajaan perhiasan Anda.', 4.5, 0, 0),
(17, 'AZUL', 'assets/azul.jpg', '3-6', '30 min', 'Strategic', 'Party Game', 'Hard', 'Bersainglah sebagai seniman keramik ulung yang ditugaskan menghiasi dinding Istana Kerajaan Evora! Ambil ubin keramik warna-warni dan susun menjadi pola indah di papan Anda untuk memaksimalkan poin sambil menghindari sisa bahan yang terbuang.', 4.5, 0, 0),
(18, 'THATS NOT A HAT', 'assets/thats-not-a-hat.jpg', '3-10', '5-10 min', 'Memory', 'Card Game', 'Medium', 'Permainan pesta bertema memberi hadiah dan menggertak yang terlihat mudah tapi mengecoh! Hafalkan gambar benda sehari-hari pada kartu saat dibagikan tertutup dari satu pemain ke pemain lain?atau menggertaklah dengan meyakinkan saat Anda lupa kartu apa yang sedang dipegang.', 4.5, 0, 0),
(19, 'SIMON', 'assets/simon.jpg', '1-4', '15 min', 'Memory', 'Party Game', 'Medium', 'Permainan elektronik ikonik yang menguji ingatan visual dan suara! Perhatikan urutan lampu warna yang menyala, dengarkan nadanya, lalu ulangi polanya dengan tepat seiring urutan yang semakin panjang dan cepat di setiap babak.', 4.5, 0, 0),
(20, 'TRIVIAL PURSUIT', 'assets/trivial-pursuit.jpg', '3-10', '5-10 min', 'Trivia', 'Party Game', 'Hard', 'Pamerkan wawasan umum Anda dalam enam kategori klasik?mulai dari Sejarah dan Geografi hingga Hiburan dan Sains! Jawab pertanyaan dengan benar untuk mengumpulkan kepingan warna dan jadilah yang pertama mencapai pusat papan untuk menang.', 4.5, 0, 0),
(21, 'SMART 10', 'assets/smart-10.jpg', '3-10', '5-10 min', 'Trivia', 'Strategy Game', 'Hard', 'Permainan kuis ringkas serba ada di mana setiap pemain mendapat giliran pada setiap pertanyaan! Cabut penanda jawaban dari Smartbox untuk melihat apakah tebakan Anda benar, lalu putuskan untuk menyimpan poin atau mengambil risiko kehilangan semuanya.', 4.5, 0, 0),
(22, 'WITS AND WAGERS', 'assets/wits-and-wagers.jpg', '3-10', '5-10 min', 'Trivia', 'Party Game', 'Hard', 'Permainan kuis di mana Anda tidak harus tahu jawaban pastinya untuk menang! Semua pemain menuliskan tebakan angka atas pertanyaan trivia seru, lalu bertaruh menggunakan chip pada jawaban di meja yang menurut mereka paling mendekati tanpa melebihi angka aslinya.', 4.5, 0, 0),
(23, 'FORBIDDEN ISLAND', 'assets/forbidden-island.jpg', '3-10', '5-10 min', 'Cooperative', 'Party Game', 'Hard', 'Bergabunglah dalam tim petualang pemberani di sebuah pulau yang perlahan tenggelam! Koordinasikan kemampuan unik tiap karakter untuk mengamankan empat harta karun suci dan kembali ke landasan helikopter sebelum pulau menghilang ditelan ombak.', 4.5, 0, 0),
(24, 'HORRIFIED', 'assets/horrified.jpg', '3-10', '5-10 min', 'Cooperative', 'Party Game', 'Hard', 'Lindungi desa Anda dari serangan monster film klasik seperti Dracula, Frankenstein, dan Manusia Serigala! Bekerja samalah sebagai tim untuk menyelamatkan warga, mengumpulkan barang penting, dan mengungkap kelemahan unik setiap monster sebelum teror menguasai kota.', 4.5, 0, 0),
(25, 'HANABI', 'assets/hanabi.jpg', '3-10', '5-10 min', 'Cooperative', 'Party Game', 'Hard', 'Permainan kartu kooperatif unik di mana semua pemain bisa melihat kartu Anda, kecuali Anda sendiri! Berikan petunjuk terbatas untuk membantu rekan tim memainkan kartu kembang api warna-warni sesuai urutan angka demi menciptakan pertunjukan yang spektakuler.', 4.5, 0, 0),
(26, 'CODENAMES', 'assets/codenames.jpg', '3-10', '5-10 min', 'Mind', 'Strategy Game', 'Hard', 'Dua ketua mata-mata yang bersaing memberikan petunjuk satu kata cerdas yang merujuk pada beberapa kata di papan! Bekerja samalah dengan agen lapangan Anda untuk menemukan seluruh agen rahasia lebih dulu sambil menghindari pembunuh bayaran yang mematikan.', 4.5, 0, 0),
(27, 'BLOKUS XL', 'assets/blokus-xl.jpg', '3-10', '5-10 min', 'Mind', 'Strategy Game', 'Hard', 'Mudah dipelajari namun penuh strategi! Bergantianlah meletakkan 21 kepingan geometris ke atas papan?setiap kepingan baru harus menyentuh setidaknya satu sudut dari kepingan milik Anda sendiri, sembari memblokir ruang gerak lawan.', 4.5, 0, 0),
(28, 'HIVE', 'assets/hive.jpg', '3-10', '5-10 min', 'Mind', 'Strategy Game', 'Hard', 'Permainan strategi dua pemain yang mendalam tanpa memerlukan papan! Letakkan dan gerakkan ubin heksagonal bergambar berbagai serangga?masing-masing memiliki gaya gerak unik?untuk mengepung sepenuhnya Ratu Lebah milik lawan.', 4.5, 0, 0),
(29, 'FLICK EM UP', 'assets/flick-em-up.jpg', '3-10', '5-10 min', 'Dexterity', 'Strategy Game', 'Easy', 'Masuki dunia Wild West dalam permainan ketangkasan kayu penuh aksi ini! Sentil cakram kayu untuk menggerakkan koboi Anda, berlindung di balik bangunan, dan tembak para penjahat lawan untuk menyelesaikan berbagai skenario seru.', 4.5, 0, 0),
(30, 'JENGA', 'assets/jenga.jpg', '3-10', '5-10 min', 'Dexterity', 'Strategy Game', 'Easy', 'Uji ketenangan tangan dan nyali Anda! Bergantianlah menarik satu per satu balok kayu dari menara yang tersusun dan meletakkannya kembali di bagian paling atas. Seiring menara semakin tinggi dan goyah, satu gerakan yang salah akan meruntuhkan semuanya.', 4.5, 0, 0),
(31, 'KLASK', 'assets/klask.jpg', '3-10', '5-10 min', 'Dexterity', 'Strategy Game', 'Easy', 'Permainan meja magnetik berkecepatan tinggi yang memadukan sensasi air hockey dan foosball! Kendalikan bidak magnet Anda dari bawah papan untuk memasukkan bola ke gawang lawan sambil menghindari \"biskuit\" magnet putih di tengah arena.', 4.5, 0, 0),
(32, 'SAGRADA', 'assets/sagrada.jpg', '3-10', '5-10 min', 'Puzzle', 'Strategy Game', 'Hard', 'Pilih dadu transparan warna-warni untuk merancang jendela kaca patri yang memukau! Tempatkan setiap dadu dengan cermat ke bingkai jendela Anda sambil mematuhi aturan warna dan angka demi memenuhi target misi.', 4.5, 0, 0),
(33, 'UBONGO', 'assets/ubongo.jpg', '3-10', '5-10 min', 'Puzzle', 'Strategy Game', 'Hard', 'Balapan menyusun puzzle geometris yang seru dan menegangkan! Lempar dadu untuk menentukan kepingan bentuk yang harus dipakai, lalu berpacu melawan waktu dan pemain lain untuk menyusunnya secara pas di papan sebelum berteriak \"Ubongo!\".', 4.5, 0, 0),
(34, 'RUSH HOUR', 'assets/rush-hour.jpg', '3-10', '5-10 min', 'Puzzle', 'Strategy Game', 'Hard', 'Tantangan logika keluar dari kemacetan! Geser mobil dan truk yang menghalangi jalan maju atau mundur di dalam kotak arena untuk membuka jalur keluar bagi mobil merah Anda dari jalan raya yang macet total.', 4.5, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int NOT NULL,
  `booking_code` varchar(20) NOT NULL,
  `user_id` int DEFAULT NULL,
  `table_id` int NOT NULL,
  `board_game_id` int DEFAULT NULL,
  `booking_date` date NOT NULL,
  `arrival_time` varchar(10) NOT NULL,
  `number_of_people` int NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_username` varchar(50) DEFAULT NULL,
  `phone_number` varchar(20) NOT NULL,
  `additional_notes` text,
  `table_price` int NOT NULL,
  `tax_amount` int DEFAULT '10000',
  `total_amount` int NOT NULL,
  `payment_method` varchar(30) DEFAULT 'QRIS',
  `payment_status` enum('Unpaid','Paid') DEFAULT 'Unpaid',
  `booking_status` enum('Pending','Confirmed','Cancelled') DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_code`, `user_id`, `table_id`, `board_game_id`, `booking_date`, `arrival_time`, `number_of_people`, `customer_name`, `customer_username`, `phone_number`, `additional_notes`, `table_price`, `tax_amount`, `total_amount`, `payment_method`, `payment_status`, `booking_status`, `created_at`) VALUES
(1, 'KHZ8J-9', 2, 4, 3, '2026-11-15', '14.00', 4, 'austin', 'austin', '089670982983', NULL, 50000, 10000, 120000, 'QRIS', 'Paid', 'Confirmed', '2026-11-23 03:38:25'),
(2, 'BK001', 2, 4, 6, '2026-06-15', '14.00', 4, 'Austin', 'austin', '089670982983', NULL, 50000, 10000, 60000, 'QRIS', 'Paid', 'Confirmed', '2026-11-29 12:34:42'),
(3, 'BK002', 1, 8, 2, '2026-06-15', '14.30', 5, 'Gicelle', 'giceccel', '089670982983', NULL, 75000, 10000, 85000, 'QRIS', 'Unpaid', 'Pending', '2026-11-29 12:34:42'),
(4, 'BK003', NULL, 6, 3, '2026-06-15', '13.30', 4, 'Herwish', 'herwish', '081298765432', NULL, 75000, 10000, 85000, 'QRIS', 'Unpaid', 'Pending', '2026-11-29 12:34:42'),
(5, 'BK004', NULL, 8, 5, '2026-06-15', '16.30', 6, 'Dylan', 'dylan', '081298765433', NULL, 75000, 10000, 85000, 'QRIS', 'Paid', 'Confirmed', '2026-11-29 12:34:42'),
(6, 'BK005', NULL, 4, 6, '2026-06-15', '17.00', 3, 'Daven', 'daven', '081298765434', NULL, 50000, 10000, 60000, 'QRIS', 'Unpaid', 'Cancelled', '2026-11-29 12:34:42');

-- --------------------------------------------------------

--
-- Table structure for table `booking_menus`
--

CREATE TABLE `booking_menus` (
  `id` int NOT NULL,
  `booking_id` int NOT NULL,
  `menu_item_id` int NOT NULL,
  `quantity` int NOT NULL DEFAULT '1',
  `subtotal` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `booking_menus`
--

INSERT INTO `booking_menus` (`id`, `booking_id`, `menu_item_id`, `quantity`, `subtotal`) VALUES
(2, 1, 1, 2, 60000),
(7, 2, 6, 2, 60000),
(8, 2, 7, 2, 60000),
(9, 3, 1, 1, 30000),
(10, 4, 15, 2, 60000);

-- --------------------------------------------------------

--
-- Table structure for table `cafe_tables`
--

CREATE TABLE `cafe_tables` (
  `id` int NOT NULL,
  `table_name` varchar(50) NOT NULL,
  `capacity` varchar(30) NOT NULL,
  `price_per_session` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `cafe_tables`
--

INSERT INTO `cafe_tables` (`id`, `table_name`, `capacity`, `price_per_session`) VALUES
(1, 'Table 1', '2-4 Person', 50000),
(2, 'Table 2', '2-4 Person', 50000),
(3, 'Table 3', '2-4 Person', 50000),
(4, 'Table 4', '2-4 Person', 50000),
(5, 'Table 5', '4-6 Person', 75000),
(6, 'Table 6', '4-6 Person', 75000),
(7, 'Table 7', '4-6 Person', 75000),
(8, 'Table 8', '4-6 Person', 75000);

-- --------------------------------------------------------

--
-- Table structure for table `game_reviews`
--

CREATE TABLE `game_reviews` (
  `id` int NOT NULL,
  `board_game_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `komentar` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Dumping data for table `game_reviews`
--

INSERT INTO `game_reviews` (`id`, `board_game_id`, `user_id`, `rating`, `komentar`, `created_at`) VALUES
(4, 3, 1, 5, 'Seru banget main SE-KATA bareng teman-teman, bikin mikir cepat!', '2026-11-29 12:34:43'),
(5, 2, 2, 5, 'Uno Wild selalu bikin heboh satu meja.', '2026-11-29 12:34:43'),
(6, 6, 3, 4, 'Klasik dan selalu asik dimainkan rame-rame.', '2026-11-29 12:34:43');

-- --------------------------------------------------------

--
-- Table structure for table `marquee_icons`
--

CREATE TABLE `marquee_icons` (
  `id` int NOT NULL,
  `nama_ikon` varchar(50) NOT NULL,
  `gambar` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `marquee_icons`
--

INSERT INTO `marquee_icons` (`id`, `nama_ikon`, `gambar`) VALUES
(1, 'Cards', 'assets/icon-cards.png'),
(2, 'Brain', 'assets/icon-brain.png'),
(3, 'Labyrinth', 'assets/icon-maze.png'),
(4, 'Word', 'assets/icon-word.png'),
(5, 'Crossword', 'assets/icon-cross.png'),
(6, 'UNO', 'assets/icon-uno.png');

-- --------------------------------------------------------

--
-- Table structure for table `menu_categories`
--

CREATE TABLE `menu_categories` (
  `id` int NOT NULL,
  `nama_kategori` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menu_categories`
--

INSERT INTO `menu_categories` (`id`, `nama_kategori`) VALUES
(1, 'Food'),
(2, 'Drink'),
(3, 'Snack');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int NOT NULL,
  `category_id` int NOT NULL,
  `nama_menu` varchar(100) NOT NULL,
  `harga` int NOT NULL,
  `gambar` varchar(255) NOT NULL,
  `deskripsi` text,
  `rating` decimal(2,1) DEFAULT '5.0',
  `is_favorite_home` tinyint(1) DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`id`, `category_id`, `nama_menu`, `harga`, `gambar`, `deskripsi`, `rating`, `is_favorite_home`) VALUES
(1, 1, 'Chicken Katsu', 30000, 'assets/katsu.jpg', 'Chicken Katsu (or Torikatsu) is a popular Japanese dish that features a tender, juicy chicken breast coated in crisp panko breadcrumbs and fried to a golden perfection, traditionally served with shredded cabbage and savory tonkatsu sauce?a staple comfort food in Japanese cuisine.', 4.5, 1),
(2, 1, 'Rice With Anchovies', 30000, 'assets/anchovies.jpg', 'Steamed white rice served with crispy fried anchovies, boiled egg, and fresh cucumber slices.', 4.6, 1),
(3, 1, 'Spaghetti Bolognese', 30000, 'assets/bolognese.jpg', 'Classic al dente spaghetti topped with rich minced beef tomato sauce and herbs.', 4.7, 1),
(4, 1, 'Spaghetti Carbonara', 30000, 'assets/carbonara.jpg', 'Creamy parmesan spaghetti tossed with smoked beef and black pepper.', 4.6, 1),
(5, 1, 'Chicken Katsu Teriyaki', 30000, 'assets/teriyaki.jpg', 'Crispy chicken katsu glazed with sweet and savory homemade teriyaki sauce.', 4.7, 1),
(6, 1, 'Indomie Goreng', 30000, 'assets/indomie-goreng.jpg', 'Classic Indonesian fried noodles served with sunny-side up egg and fresh vegetables.', 4.9, 1),
(7, 2, 'Matcha', 30000, 'assets/matcha.jpg', 'Authentic Japanese ceremonial matcha whisked with fresh creamy milk.', 4.8, 0),
(8, 2, 'Orange Juice', 30000, 'assets/orange-juice.jpg', 'Freshly squeezed sweet oranges served chilled.', 4.5, 0),
(9, 2, 'Americano Ice', 30000, 'assets/americano.jpg', 'Double shot espresso poured over cold water and ice.', 4.6, 0),
(10, 2, 'Blue Lagoon', 30000, 'assets/blue-lagoon.jpg', 'Refreshing citrus soda mocktail with a splash of lime.', 4.7, 0),
(11, 2, 'Strawberry Milk Shake', 30000, 'assets/strawberry-shake.jpg', 'Creamy blended strawberry milkshake topped with whipped cream.', 4.8, 0),
(12, 2, 'Ice Coffee', 30000, 'assets/ice-coffee.jpg', 'Smooth house-blend iced coffee with palm sugar.', 4.7, 0),
(13, 3, 'Onigiri', 30000, 'assets/onigiri.jpg', 'Japanese rice balls wrapped in crisp nori seaweed with savory filling.', 4.6, 0),
(14, 3, 'Caramel Pudding', 30000, 'assets/pudding.jpg', 'Silky smooth custard pudding topped with rich golden caramel.', 4.7, 0),
(15, 3, 'French Fries', 30000, 'assets/fries.jpg', 'Crispy golden shoestring fries served with tomato and chili sauce.', 4.5, 0),
(16, 3, 'Chicken Tender Bite', 30000, 'assets/tender.jpg', 'Bite-sized crispy seasoned chicken strips with dipping sauce.', 4.8, 0),
(17, 3, 'Brownies Slices', 30000, 'assets/brownies.jpg', 'Fudgy dark chocolate brownies baked to perfection.', 4.9, 0),
(18, 3, 'Churros', 30000, 'assets/churros.jpg', 'Crispy cinnamon-sugar pastry sticks served with warm chocolate dip.', 4.7, 0),
(19, 1, 'Indomie Kaldu', 30000, 'assets/indomie-kaldu.jpg', 'Warm and comforting Indonesian chicken broth noodle soup served with boiled egg, chicken slices, and fresh vegetables.', 4.7, 1),
(20, 1, 'Indomie Soto', 30000, 'assets/indomie-soto.jpg', 'Fragrant Indonesian soto-flavored instant noodles topped with shredded chicken, boiled egg, lime, and savory broth.', 4.8, 1),
(21, 1, 'Indomie Rendang', 30000, 'assets/indomie-rendang.jpg', 'Rich and spicy fried noodles infused with authentic Indonesian rendang spices and tender beef toppings.', 4.9, 1),
(22, 2, 'CookiesNCream Milkshake', 30000, 'assets/cookies-cream-shake.jpg', 'Creamy vanilla milkshake blended with crunchy chocolate sandwich cookies and topped with whipped cream.', 4.8, 0),
(23, 2, 'Coca-Cola', 30000, 'assets/coca-cola.jpg', 'Chilled sparkling cola served with ice cubes and a fresh slice of lime.', 4.5, 0),
(24, 2, 'Mango Milkshake', 30000, 'assets/mango-shake.jpg', 'Sweet and refreshing tropical mango blended with fresh milk and topped with whipped cream.', 4.7, 0),
(25, 3, 'Dimsum', 30000, 'assets/dimsum.jpg', 'Steamed savory chicken and shrimp dumplings served warm with chili oil dipping sauce.', 4.8, 0),
(26, 3, 'Chicken Sticks', 30000, 'assets/chicken-sticks.jpg', 'Crispy golden breaded chicken strips served with spicy tomato dipping sauce.', 4.6, 0),
(27, 3, 'Cookies', 30000, 'assets/cookies.jpg', 'Freshly baked soft-centered chocolate chip cookies.', 4.7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `menu_reviews`
--

CREATE TABLE `menu_reviews` (
  `id` int NOT NULL,
  `menu_item_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` int DEFAULT NULL,
  `komentar` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Dumping data for table `menu_reviews`
--

INSERT INTO `menu_reviews` (`id`, `menu_item_id`, `user_id`, `rating`, `komentar`, `created_at`) VALUES
(4, 1, 1, 5, 'Chicken Katsu-nya renyah banget dan porsinya pas.', '2026-11-29 12:34:43'),
(5, 6, 2, 5, 'Indomie Goreng paling pas buat nemenin main board game.', '2026-11-29 12:34:43'),
(6, 7, 3, 5, 'Matcha-nya creamy dan nggak terlalu manis.', '2026-11-29 12:34:43');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `username` varchar(50) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `avatar` varchar(255) DEFAULT 'assets/default-avatar.png',
  `level_badge` varchar(50) DEFAULT 'LEVEL 1 - Beginner',
  `current_xp` int DEFAULT '0',
  `max_xp` int DEFAULT '1000',
  `role` enum('user','admin') DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `full_name`, `email`, `password`, `phone_number`, `date_of_birth`, `avatar`, `level_badge`, `current_xp`, `max_xp`, `role`, `created_at`) VALUES
(1, 'giceccel', 'giceccel', 'gicellegabrielfierse@gmail.com', 'cells20100313', '089670982983', '2010-03-13', 'assets/avatar-giceccel.jpg', 'LEVEL 3 - Explorer', 2200, 3000, 'admin', '2026-11-29 12:34:41'),
(2, 'austin', 'Austin', 'austin@gmail.com', 'frederickdev1203', '089670982983', '2005-11-15', 'assets/default-avatar.png', 'LEVEL 2 - Player', 1500, 2000, 'user', '2026-11-23 03:34:25'),
(3, 'cecellyyys', 'Cecellyyys', 'cecellyyys@gmail.com', '$2y$10$jjG1aCilLHcApOl/hVxtIuPY9HViJHtcrayw2.rErC6OFPKiYhBRe', '089670982983', '2010-03-13', 'assets/default-avatar.png', 'LEVEL 1 - Beginner', 0, 1000, 'admin', '2026-11-27 03:29:25'),
(4, 'gabriel', 'Gabriel', 'gabriel@gmail.com', 'gabriel123', '081234567890', '2006-05-10', 'assets/default-avatar.png', 'LEVEL 4 - Master', 4820, 5000, 'user', '2026-11-29 12:32:56'),
(5, 'ferse', 'Ferse', 'ferse@gmail.com', 'ferse123', '081234567891', '2007-08-20', 'assets/default-avatar.png', 'LEVEL 4 - Master', 4120, 5000, 'user', '2026-11-29 12:32:56'),
(6, 'gugugaga', 'Gugugaga', 'gugugaga@gmail.com', 'gugugaga123', '081234567892', '2008-01-15', 'assets/default-avatar.png', 'LEVEL 3 - Explorer', 2820, 3000, 'user', '2026-11-29 12:32:56');

-- --------------------------------------------------------

--
-- Table structure for table `user_badges`
--

CREATE TABLE `user_badges` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `badge_id` int NOT NULL,
  `unlocked_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_favorites`
--

CREATE TABLE `user_favorites` (
  `id` int NOT NULL,
  `user_id` int NOT NULL,
  `item_type` enum('menu','boardgame') NOT NULL,
  `item_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_favorites`
--

INSERT INTO `user_favorites` (`id`, `user_id`, `item_type`, `item_id`, `created_at`) VALUES
(4, 1, 'menu', 1, '2026-11-29 12:34:43'),
(5, 1, 'menu', 21, '2026-11-29 12:34:43'),
(6, 1, 'menu', 3, '2026-11-29 12:34:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `badges`
--
ALTER TABLE `badges`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `board_games`
--
ALTER TABLE `board_games`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_code` (`booking_code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `table_id` (`table_id`),
  ADD KEY `board_game_id` (`board_game_id`);

--
-- Indexes for table `booking_menus`
--
ALTER TABLE `booking_menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_id` (`booking_id`),
  ADD KEY `menu_item_id` (`menu_item_id`);

--
-- Indexes for table `cafe_tables`
--
ALTER TABLE `cafe_tables`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `game_reviews`
--
ALTER TABLE `game_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `board_game_id` (`board_game_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `marquee_icons`
--
ALTER TABLE `marquee_icons`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_categories`
--
ALTER TABLE `menu_categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `menu_reviews`
--
ALTER TABLE `menu_reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_item_id` (`menu_item_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_badges`
--
ALTER TABLE `user_badges`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `badge_id` (`badge_id`);

--
-- Indexes for table `user_favorites`
--
ALTER TABLE `user_favorites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `badges`
--
ALTER TABLE `badges`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `board_games`
--
ALTER TABLE `board_games`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `booking_menus`
--
ALTER TABLE `booking_menus`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `cafe_tables`
--
ALTER TABLE `cafe_tables`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `game_reviews`
--
ALTER TABLE `game_reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `marquee_icons`
--
ALTER TABLE `marquee_icons`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `menu_categories`
--
ALTER TABLE `menu_categories`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `menu_reviews`
--
ALTER TABLE `menu_reviews`
  MODIFY `id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_badges`
--
ALTER TABLE `user_badges`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_favorites`
--
ALTER TABLE `user_favorites`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`table_id`) REFERENCES `cafe_tables` (`id`),
  ADD CONSTRAINT `bookings_ibfk_3` FOREIGN KEY (`board_game_id`) REFERENCES `board_games` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `booking_menus`
--
ALTER TABLE `booking_menus`
  ADD CONSTRAINT `booking_menus_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_menus_ibfk_2` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`);

--
-- Constraints for table `game_reviews`
--
ALTER TABLE `game_reviews`
  ADD CONSTRAINT `game_reviews_ibfk_1` FOREIGN KEY (`board_game_id`) REFERENCES `board_games` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `game_reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `menu_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_reviews`
--
ALTER TABLE `menu_reviews`
  ADD CONSTRAINT `menu_reviews_ibfk_1` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_reviews_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_badges`
--
ALTER TABLE `user_badges`
  ADD CONSTRAINT `user_badges_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_badges_ibfk_2` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_favorites`
--
ALTER TABLE `user_favorites`
  ADD CONSTRAINT `user_favorites_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
