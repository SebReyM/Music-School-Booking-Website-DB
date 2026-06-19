-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 09, 2026 at 03:37 AM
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
-- Database: `music_lessons`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int(11) NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `timeslot_id` int(11) DEFAULT NULL,
  `payment_method` enum('card','cash') DEFAULT NULL,
  `payment_status` enum('pending','paid') DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `customer_id`, `timeslot_id`, `payment_method`, `payment_status`, `created_at`) VALUES
(1, 2, 1, 'cash', 'pending', '2026-04-12 20:38:16'),
(4, 11, 2, 'cash', 'pending', '2026-05-07 15:41:05'),
(5, 2, 6, 'card', 'pending', '2026-05-07 16:55:32'),
(6, 2, 7, 'cash', 'pending', '2026-05-08 00:31:44'),
(7, 27, 224, 'cash', 'pending', '2026-05-08 04:46:41'),
(8, 29, 128, 'card', 'pending', '2026-05-08 05:12:57'),
(9, 29, 152, 'cash', 'pending', '2026-05-08 05:13:22'),
(10, 30, 169, 'cash', 'pending', '2026-05-08 05:23:30'),
(11, 30, 170, 'cash', 'pending', '2026-05-08 05:23:44'),
(12, 30, 143, 'cash', 'pending', '2026-05-08 05:24:41'),
(13, 31, 207, 'card', 'paid', '2026-05-08 06:12:11'),
(14, 31, 195, 'cash', 'pending', '2026-05-08 06:12:47'),
(15, 33, 270, 'card', 'paid', '2026-05-08 06:27:50'),
(16, 33, 108, 'cash', 'pending', '2026-05-08 06:28:14');

-- --------------------------------------------------------

--
-- Table structure for table `instruments`
--

CREATE TABLE `instruments` (
  `instrument_id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `instruments`
--

INSERT INTO `instruments` (`instrument_id`, `name`) VALUES
(1, 'Guitar'),
(2, 'Bass'),
(3, 'Piano'),
(4, 'Drums'),
(5, 'Voice'),
(6, 'Violin'),
(7, 'Saxophone');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `booking_id` int(11) DEFAULT NULL,
  `amount` decimal(6,2) DEFAULT NULL,
  `payment_date` datetime DEFAULT NULL,
  `method` enum('card','cash') DEFAULT NULL,
  `status` enum('pending','completed') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `teachers`
--

CREATE TABLE `teachers` (
  `teacher_id` int(11) NOT NULL,
  `bio` text DEFAULT NULL,
  `hourly_rate` decimal(6,2) DEFAULT NULL,
  `profile_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teachers`
--

INSERT INTO `teachers` (`teacher_id`, `bio`, `hourly_rate`, `profile_image`) VALUES
(3, 'Hi, I\'m Janet! I have my Master\'s Degree in Classical Guitar Studies, but I also play pop piano in 4 different bands across the city! Come book a lesson with me!', 45.00, 'janet.jpg'),
(9, 'Hiya! I\'m Lydia and I\'ve been teaching for nearly 10 years! For Classical Violin and Voice, I\'m your gal!', 40.00, 'LTeachero.png'),
(10, 'Hi!, I specialize in salsa and flamenco guitar. Trained in Spain and Puerto Rico.', 30.00, 'ATeachero.png'),
(13, 'I’m a classically trained violinist who fell in love with vocal jazz during college. My teaching focuses on expressive performance and helping students find their own artistic voice.', 45.00, 'BTeachero.png'),
(14, 'I grew up playing in funk and R&B bands, so rhythm is my home base. I teach students how to lock into grooves and build confidence through tight, steady playing.', 35.00, 'CTeachero.png'),
(15, 'I specialize in smooth jazz and soulful improvisation. My lessons help students understand how melody and harmony dance together in expressive ways.', 33.00, 'DTeachero.png'),
(16, 'I started in folk music before moving into cinematic composition. I love teaching students how to create emotional storytelling through strings.', 33.00, 'ETeachero.png'),
(17, 'I’ve performed in musical theatre for years, and I bring that dramatic flair into my lessons. My goal is to help students build confidence and connect deeply with their audience.', 30.00, 'FTeachero.png'),
(18, 'I’m a rock and metal musician who loves teaching powerful riffs and tight rhythm work. Students learn how to build tone, stamina, and stage presence.', 37.00, 'GTeachero.png'),
(19, 'I grew up in a marching band world and later transitioned into jazz ensembles. I teach students how to balance precision with expressive improvisation.', 40.00, 'HTeachero.png'),
(20, 'I blend indie folk and experimental sound design in my work. I love helping students explore unconventional textures and creative expression.', 32.00, 'ITeachero.png'),
(21, 'I started as an orchestral violinist but discovered a passion for funk bass later in life. My lessons encourage students to explore both structure and groove.', 33.00, 'MTeachero.png'),
(22, 'I’m a punk musician who loves high‑energy teaching environments. I help students build confidence through bold, expressive playing.', 31.00, 'NTeachero.png'),
(23, 'I compose ambient and electronic music, using piano and bass as my foundation. I teach students how to create atmosphere and emotional depth in their sound.', 45.00, 'OTeachero.png'),
(24, 'I’m a singer‑songwriter who focuses on lyrical storytelling. My lessons help students craft songs that reflect their personal experiences.', 30.00, 'PTeachero.png'),
(25, 'I’ve played in both jazz quartets and chamber ensembles, giving me a wide stylistic range. I teach students how to adapt their tone and phrasing to different musical settings.', 35.00, 'QTeachero.png'),
(26, 'I’m an alternative rock vocalist and bassist who loves bold, expressive performances. My lessons help students develop stage presence and emotional authenticity.', 39.00, 'RTeachero.png'),
(32, 'Hello! my name is zoe I blah blah blah saxophone and voice', 35.00, 'ZTeachero.png');

-- --------------------------------------------------------

--
-- Table structure for table `teacher_instruments`
--

CREATE TABLE `teacher_instruments` (
  `teacher_id` int(11) NOT NULL,
  `instrument_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `teacher_instruments`
--

INSERT INTO `teacher_instruments` (`teacher_id`, `instrument_id`) VALUES
(3, 1),
(3, 3),
(9, 6),
(10, 1),
(10, 6),
(13, 5),
(13, 6),
(14, 2),
(14, 4),
(15, 3),
(16, 1),
(17, 3),
(17, 5),
(18, 1),
(18, 2),
(19, 4),
(19, 7),
(20, 3),
(20, 5),
(21, 2),
(21, 6),
(22, 1),
(22, 4),
(23, 2),
(23, 3),
(24, 1),
(24, 5),
(25, 6),
(25, 7),
(26, 2),
(26, 5),
(32, 5),
(32, 7);

-- --------------------------------------------------------

--
-- Table structure for table `timeslots`
--

CREATE TABLE `timeslots` (
  `timeslot_id` int(11) NOT NULL,
  `teacher_id` int(11) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `is_booked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `timeslots`
--

INSERT INTO `timeslots` (`timeslot_id`, `teacher_id`, `start_time`, `end_time`, `is_booked`) VALUES
(1, 3, '2026-04-15 15:00:00', '2026-04-15 16:00:00', 1),
(2, 3, '2026-04-16 15:00:00', '2026-04-16 16:00:00', 1),
(4, 9, '2026-05-11 15:00:00', '2026-05-11 16:00:00', 0),
(5, 9, '2026-05-11 16:00:00', '2026-05-11 17:00:00', 0),
(6, 9, '2026-05-11 17:00:00', '2026-05-11 18:00:00', 1),
(7, 9, '2026-05-11 18:00:00', '2026-05-11 19:00:00', 1),
(8, 9, '2026-05-11 19:00:00', '2026-05-11 20:00:00', 0),
(9, 3, '2026-05-11 09:00:00', '2026-05-11 10:00:00', 0),
(10, 3, '2026-05-11 10:00:00', '2026-05-11 11:00:00', 0),
(11, 3, '2026-05-11 11:00:00', '2026-05-11 12:00:00', 0),
(12, 3, '2026-05-11 12:00:00', '2026-05-11 13:00:00', 0),
(13, 3, '2026-05-11 13:00:00', '2026-05-11 14:00:00', 0),
(14, 3, '2026-05-11 14:00:00', '2026-05-11 15:00:00', 0),
(15, 3, '2026-05-11 15:00:00', '2026-05-11 16:00:00', 0),
(16, 3, '2026-05-11 16:00:00', '2026-05-11 17:00:00', 0),
(17, 3, '2026-05-11 17:00:00', '2026-05-11 18:00:00', 0),
(18, 3, '2026-05-13 14:47:00', '2026-05-13 15:47:00', 0),
(19, 3, '2026-05-13 15:47:00', '2026-05-13 16:47:00', 0),
(20, 3, '2026-05-13 16:47:00', '2026-05-13 17:47:00', 0),
(21, 3, '2026-05-13 17:47:00', '2026-05-13 18:47:00', 0),
(22, 3, '2026-05-13 18:47:00', '2026-05-13 19:47:00', 0),
(23, 3, '2026-05-14 07:30:00', '2026-05-14 08:30:00', 0),
(24, 3, '2026-05-14 08:30:00', '2026-05-14 09:30:00', 0),
(25, 3, '2026-05-14 09:30:00', '2026-05-14 10:30:00', 0),
(26, 3, '2026-05-14 10:30:00', '2026-05-14 11:30:00', 0),
(27, 9, '2026-05-12 16:00:00', '2026-05-12 17:00:00', 0),
(28, 9, '2026-05-12 17:00:00', '2026-05-12 18:00:00', 0),
(29, 9, '2026-05-12 18:00:00', '2026-05-12 19:00:00', 0),
(30, 9, '2026-05-12 19:00:00', '2026-05-12 20:00:00', 0),
(31, 9, '2026-05-12 20:00:00', '2026-05-12 21:00:00', 0),
(32, 9, '2026-05-12 21:00:00', '2026-05-12 22:00:00', 0),
(33, 9, '2026-05-12 22:00:00', '2026-05-12 23:00:00', 0),
(34, 9, '2026-05-16 17:00:00', '2026-05-16 18:00:00', 0),
(35, 9, '2026-05-16 18:00:00', '2026-05-16 19:00:00', 0),
(36, 9, '2026-05-16 19:00:00', '2026-05-16 20:00:00', 0),
(37, 9, '2026-05-16 20:00:00', '2026-05-16 21:00:00', 0),
(38, 9, '2026-05-16 21:00:00', '2026-05-16 22:00:00', 0),
(39, 9, '2026-05-16 22:00:00', '2026-05-16 23:00:00', 0),
(40, 10, '2026-05-13 05:00:00', '2026-05-13 06:00:00', 0),
(41, 10, '2026-05-13 06:00:00', '2026-05-13 07:00:00', 0),
(42, 10, '2026-05-13 07:00:00', '2026-05-13 08:00:00', 0),
(43, 10, '2026-05-13 08:00:00', '2026-05-13 09:00:00', 0),
(44, 10, '2026-05-13 09:00:00', '2026-05-13 10:00:00', 0),
(45, 10, '2026-05-13 10:00:00', '2026-05-13 11:00:00', 0),
(46, 10, '2026-05-13 11:00:00', '2026-05-13 12:00:00', 0),
(47, 10, '2026-05-14 14:30:00', '2026-05-14 15:30:00', 0),
(48, 10, '2026-05-14 15:30:00', '2026-05-14 16:30:00', 0),
(49, 10, '2026-05-14 16:30:00', '2026-05-14 17:30:00', 0),
(50, 10, '2026-05-14 17:30:00', '2026-05-14 18:30:00', 0),
(51, 10, '2026-05-14 18:30:00', '2026-05-14 19:30:00', 0),
(52, 13, '2026-05-10 14:00:00', '2026-05-10 15:00:00', 0),
(53, 13, '2026-05-10 15:00:00', '2026-05-10 16:00:00', 0),
(54, 13, '2026-05-10 16:00:00', '2026-05-10 17:00:00', 0),
(55, 13, '2026-05-10 17:00:00', '2026-05-10 18:00:00', 0),
(56, 13, '2026-05-10 18:00:00', '2026-05-10 19:00:00', 0),
(57, 13, '2026-05-10 19:00:00', '2026-05-10 20:00:00', 0),
(58, 13, '2026-05-10 20:00:00', '2026-05-10 21:00:00', 0),
(59, 13, '2026-05-10 21:00:00', '2026-05-10 22:00:00', 0),
(60, 13, '2026-05-10 22:00:00', '2026-05-10 23:00:00', 0),
(61, 13, '2026-05-11 06:00:00', '2026-05-11 07:00:00', 0),
(62, 13, '2026-05-11 07:00:00', '2026-05-11 08:00:00', 0),
(63, 13, '2026-05-11 08:00:00', '2026-05-11 09:00:00', 0),
(64, 13, '2026-05-11 09:00:00', '2026-05-11 10:00:00', 0),
(65, 13, '2026-05-11 10:00:00', '2026-05-11 11:00:00', 0),
(66, 13, '2026-05-16 19:00:00', '2026-05-16 20:00:00', 0),
(67, 13, '2026-05-16 20:00:00', '2026-05-16 21:00:00', 0),
(68, 13, '2026-05-16 21:00:00', '2026-05-16 22:00:00', 0),
(69, 13, '2026-05-16 22:00:00', '2026-05-16 23:00:00', 0),
(70, 14, '2026-05-15 05:00:00', '2026-05-15 06:00:00', 0),
(71, 14, '2026-05-15 06:00:00', '2026-05-15 07:00:00', 0),
(72, 14, '2026-05-15 07:00:00', '2026-05-15 08:00:00', 0),
(73, 14, '2026-05-15 08:00:00', '2026-05-15 09:00:00', 0),
(74, 14, '2026-05-15 09:00:00', '2026-05-15 10:00:00', 0),
(75, 14, '2026-05-15 10:00:00', '2026-05-15 11:00:00', 0),
(76, 14, '2026-05-13 14:00:00', '2026-05-13 15:00:00', 0),
(77, 14, '2026-05-13 15:00:00', '2026-05-13 16:00:00', 0),
(78, 14, '2026-05-13 16:00:00', '2026-05-13 17:00:00', 0),
(79, 14, '2026-05-13 17:00:00', '2026-05-13 18:00:00', 0),
(80, 14, '2026-05-13 18:00:00', '2026-05-13 19:00:00', 0),
(81, 14, '2026-05-13 19:00:00', '2026-05-13 20:00:00', 0),
(82, 14, '2026-05-13 20:00:00', '2026-05-13 21:00:00', 0),
(83, 14, '2026-05-11 04:00:00', '2026-05-11 05:00:00', 0),
(84, 14, '2026-05-11 05:00:00', '2026-05-11 06:00:00', 0),
(85, 14, '2026-05-11 06:00:00', '2026-05-11 07:00:00', 0),
(86, 14, '2026-05-11 07:00:00', '2026-05-11 08:00:00', 0),
(87, 14, '2026-05-11 08:00:00', '2026-05-11 09:00:00', 0),
(88, 14, '2026-05-11 09:00:00', '2026-05-11 10:00:00', 0),
(89, 14, '2026-05-11 10:00:00', '2026-05-11 11:00:00', 0),
(90, 15, '2026-05-12 03:00:00', '2026-05-12 04:00:00', 0),
(91, 15, '2026-05-12 04:00:00', '2026-05-12 05:00:00', 0),
(92, 15, '2026-05-12 05:00:00', '2026-05-12 06:00:00', 0),
(93, 15, '2026-05-12 06:00:00', '2026-05-12 07:00:00', 0),
(94, 15, '2026-05-12 07:00:00', '2026-05-12 08:00:00', 0),
(95, 15, '2026-05-12 08:00:00', '2026-05-12 09:00:00', 0),
(96, 15, '2026-05-14 08:00:00', '2026-05-14 09:00:00', 0),
(97, 15, '2026-05-14 09:00:00', '2026-05-14 10:00:00', 0),
(98, 15, '2026-05-14 10:00:00', '2026-05-14 11:00:00', 0),
(99, 15, '2026-05-14 11:00:00', '2026-05-14 12:00:00', 0),
(100, 15, '2026-05-14 12:00:00', '2026-05-14 13:00:00', 0),
(101, 15, '2026-05-14 13:00:00', '2026-05-14 14:00:00', 0),
(102, 15, '2026-05-14 14:00:00', '2026-05-14 15:00:00', 0),
(103, 15, '2026-05-14 15:00:00', '2026-05-14 16:00:00', 0),
(104, 15, '2026-05-14 16:00:00', '2026-05-14 17:00:00', 0),
(105, 16, '2026-05-10 09:00:00', '2026-05-10 10:00:00', 0),
(106, 16, '2026-05-10 10:00:00', '2026-05-10 11:00:00', 0),
(107, 16, '2026-05-10 11:00:00', '2026-05-10 12:00:00', 0),
(108, 16, '2026-05-14 16:00:00', '2026-05-14 17:00:00', 1),
(109, 16, '2026-05-14 17:00:00', '2026-05-14 18:00:00', 0),
(110, 16, '2026-05-14 18:00:00', '2026-05-14 19:00:00', 0),
(111, 16, '2026-05-14 19:00:00', '2026-05-14 20:00:00', 0),
(112, 16, '2026-05-14 20:00:00', '2026-05-14 21:00:00', 0),
(113, 16, '2026-05-14 21:00:00', '2026-05-14 22:00:00', 0),
(114, 16, '2026-05-14 22:00:00', '2026-05-14 23:00:00', 0),
(115, 16, '2026-05-14 05:00:00', '2026-05-14 06:00:00', 0),
(116, 16, '2026-05-14 06:00:00', '2026-05-14 07:00:00', 0),
(117, 16, '2026-05-14 07:00:00', '2026-05-14 08:00:00', 0),
(118, 16, '2026-05-14 08:00:00', '2026-05-14 09:00:00', 0),
(119, 16, '2026-05-14 09:00:00', '2026-05-14 10:00:00', 0),
(120, 17, '2026-05-15 16:00:00', '2026-05-15 17:00:00', 0),
(121, 17, '2026-05-15 17:00:00', '2026-05-15 18:00:00', 0),
(122, 17, '2026-05-15 18:00:00', '2026-05-15 19:00:00', 0),
(123, 17, '2026-05-15 19:00:00', '2026-05-15 20:00:00', 0),
(124, 17, '2026-05-15 20:00:00', '2026-05-15 21:00:00', 0),
(125, 17, '2026-05-15 21:00:00', '2026-05-15 22:00:00', 0),
(126, 17, '2026-05-12 17:00:00', '2026-05-12 18:00:00', 0),
(127, 17, '2026-05-12 18:00:00', '2026-05-12 19:00:00', 0),
(128, 17, '2026-05-12 19:00:00', '2026-05-12 20:00:00', 1),
(129, 17, '2026-05-12 20:00:00', '2026-05-12 21:00:00', 0),
(130, 17, '2026-05-12 21:00:00', '2026-05-12 22:00:00', 0),
(131, 17, '2026-05-12 22:00:00', '2026-05-12 23:00:00', 0),
(132, 18, '2026-05-13 16:00:00', '2026-05-13 17:00:00', 0),
(133, 18, '2026-05-13 17:00:00', '2026-05-13 18:00:00', 0),
(134, 18, '2026-05-13 18:00:00', '2026-05-13 19:00:00', 0),
(135, 18, '2026-05-13 19:00:00', '2026-05-13 20:00:00', 0),
(136, 18, '2026-05-13 20:00:00', '2026-05-13 21:00:00', 0),
(137, 18, '2026-05-13 21:00:00', '2026-05-13 22:00:00', 0),
(138, 18, '2026-05-13 22:00:00', '2026-05-13 23:00:00', 0),
(139, 18, '2026-05-15 16:00:00', '2026-05-15 17:00:00', 0),
(140, 18, '2026-05-15 17:00:00', '2026-05-15 18:00:00', 0),
(141, 18, '2026-05-15 18:00:00', '2026-05-15 19:00:00', 0),
(142, 18, '2026-05-15 19:00:00', '2026-05-15 20:00:00', 0),
(143, 18, '2026-05-15 20:00:00', '2026-05-15 21:00:00', 1),
(144, 18, '2026-05-15 21:00:00', '2026-05-15 22:00:00', 0),
(145, 19, '2026-05-10 17:00:00', '2026-05-10 18:00:00', 0),
(146, 19, '2026-05-10 18:00:00', '2026-05-10 19:00:00', 0),
(147, 19, '2026-05-10 19:00:00', '2026-05-10 20:00:00', 0),
(148, 19, '2026-05-10 20:00:00', '2026-05-10 21:00:00', 0),
(149, 19, '2026-05-10 21:00:00', '2026-05-10 22:00:00', 0),
(150, 19, '2026-05-10 22:00:00', '2026-05-10 23:00:00', 0),
(151, 19, '2026-05-14 04:00:00', '2026-05-14 05:00:00', 0),
(152, 19, '2026-05-14 05:00:00', '2026-05-14 06:00:00', 1),
(153, 19, '2026-05-14 06:00:00', '2026-05-14 07:00:00', 0),
(154, 19, '2026-05-14 07:00:00', '2026-05-14 08:00:00', 0),
(155, 19, '2026-05-14 08:00:00', '2026-05-14 09:00:00', 0),
(156, 19, '2026-05-14 09:00:00', '2026-05-14 10:00:00', 0),
(157, 19, '2026-05-14 10:00:00', '2026-05-14 11:00:00', 0),
(158, 20, '2026-05-16 05:00:00', '2026-05-16 06:00:00', 0),
(159, 20, '2026-05-16 06:00:00', '2026-05-16 07:00:00', 0),
(160, 20, '2026-05-16 07:00:00', '2026-05-16 08:00:00', 0),
(161, 20, '2026-05-16 08:00:00', '2026-05-16 09:00:00', 0),
(162, 20, '2026-05-16 09:00:00', '2026-05-16 10:00:00', 0),
(163, 20, '2026-05-16 10:00:00', '2026-05-16 11:00:00', 0),
(164, 20, '2026-05-13 05:00:00', '2026-05-13 06:00:00', 0),
(165, 20, '2026-05-13 06:00:00', '2026-05-13 07:00:00', 0),
(166, 20, '2026-05-13 07:00:00', '2026-05-13 08:00:00', 0),
(167, 20, '2026-05-13 08:00:00', '2026-05-13 09:00:00', 0),
(168, 20, '2026-05-13 09:00:00', '2026-05-13 10:00:00', 0),
(169, 20, '2026-05-13 10:00:00', '2026-05-13 11:00:00', 1),
(170, 21, '2026-05-12 16:00:00', '2026-05-12 17:00:00', 1),
(171, 21, '2026-05-12 17:00:00', '2026-05-12 18:00:00', 0),
(172, 21, '2026-05-12 18:00:00', '2026-05-12 19:00:00', 0),
(173, 21, '2026-05-12 19:00:00', '2026-05-12 20:00:00', 0),
(174, 21, '2026-05-12 20:00:00', '2026-05-12 21:00:00', 0),
(175, 21, '2026-05-12 21:00:00', '2026-05-12 22:00:00', 0),
(176, 21, '2026-05-12 22:00:00', '2026-05-12 23:00:00', 0),
(177, 21, '2026-05-16 04:00:00', '2026-05-16 05:00:00', 0),
(178, 21, '2026-05-16 05:00:00', '2026-05-16 06:00:00', 0),
(179, 21, '2026-05-16 06:00:00', '2026-05-16 07:00:00', 0),
(180, 21, '2026-05-16 07:00:00', '2026-05-16 08:00:00', 0),
(181, 21, '2026-05-16 08:00:00', '2026-05-16 09:00:00', 0),
(182, 21, '2026-05-16 09:00:00', '2026-05-16 10:00:00', 0),
(183, 21, '2026-05-16 10:00:00', '2026-05-16 11:00:00', 0),
(184, 21, '2026-05-16 11:00:00', '2026-05-16 12:00:00', 0),
(185, 21, '2026-05-16 12:00:00', '2026-05-16 13:00:00', 0),
(186, 22, '2026-05-13 17:00:00', '2026-05-13 18:00:00', 0),
(187, 22, '2026-05-13 18:00:00', '2026-05-13 19:00:00', 0),
(188, 22, '2026-05-13 19:00:00', '2026-05-13 20:00:00', 0),
(189, 22, '2026-05-13 20:00:00', '2026-05-13 21:00:00', 0),
(190, 22, '2026-05-13 21:00:00', '2026-05-13 22:00:00', 0),
(191, 22, '2026-05-13 22:00:00', '2026-05-13 23:00:00', 0),
(192, 22, '2026-05-11 13:00:00', '2026-05-11 14:00:00', 0),
(193, 22, '2026-05-11 14:00:00', '2026-05-11 15:00:00', 0),
(194, 22, '2026-05-11 15:00:00', '2026-05-11 16:00:00', 0),
(195, 22, '2026-05-11 16:00:00', '2026-05-11 17:00:00', 1),
(196, 22, '2026-05-11 17:00:00', '2026-05-11 18:00:00', 0),
(197, 22, '2026-05-11 18:00:00', '2026-05-11 19:00:00', 0),
(198, 22, '2026-05-11 19:00:00', '2026-05-11 20:00:00', 0),
(199, 22, '2026-05-11 20:00:00', '2026-05-11 21:00:00', 0),
(200, 22, '2026-05-11 21:00:00', '2026-05-11 22:00:00', 0),
(201, 22, '2026-05-11 22:00:00', '2026-05-11 23:00:00', 0),
(202, 23, '2026-05-12 04:00:00', '2026-05-12 05:00:00', 0),
(203, 23, '2026-05-12 05:00:00', '2026-05-12 06:00:00', 0),
(204, 23, '2026-05-12 06:00:00', '2026-05-12 07:00:00', 0),
(205, 23, '2026-05-12 07:00:00', '2026-05-12 08:00:00', 0),
(206, 23, '2026-05-12 08:00:00', '2026-05-12 09:00:00', 0),
(207, 23, '2026-05-12 09:00:00', '2026-05-12 10:00:00', 1),
(208, 23, '2026-05-12 10:00:00', '2026-05-12 11:00:00', 0),
(209, 23, '2026-05-12 11:00:00', '2026-05-12 12:00:00', 0),
(210, 23, '2026-05-12 12:00:00', '2026-05-12 13:00:00', 0),
(211, 23, '2026-05-12 13:00:00', '2026-05-12 14:00:00', 0),
(212, 23, '2026-05-14 17:00:00', '2026-05-14 18:00:00', 0),
(213, 23, '2026-05-14 18:00:00', '2026-05-14 19:00:00', 0),
(214, 23, '2026-05-14 19:00:00', '2026-05-14 20:00:00', 0),
(215, 23, '2026-05-14 20:00:00', '2026-05-14 21:00:00', 0),
(216, 23, '2026-05-14 21:00:00', '2026-05-14 22:00:00', 0),
(217, 23, '2026-05-14 22:00:00', '2026-05-14 23:00:00', 0),
(218, 24, '2026-05-15 10:00:00', '2026-05-15 11:00:00', 0),
(219, 24, '2026-05-15 11:00:00', '2026-05-15 12:00:00', 0),
(220, 24, '2026-05-15 12:00:00', '2026-05-15 13:00:00', 0),
(221, 24, '2026-05-15 13:00:00', '2026-05-15 14:00:00', 0),
(222, 24, '2026-05-15 14:00:00', '2026-05-15 15:00:00', 0),
(223, 24, '2026-05-15 15:00:00', '2026-05-15 16:00:00', 0),
(224, 24, '2026-05-15 16:00:00', '2026-05-15 17:00:00', 1),
(225, 24, '2026-05-15 17:00:00', '2026-05-15 18:00:00', 0),
(226, 24, '2026-05-16 13:00:00', '2026-05-16 14:00:00', 0),
(227, 24, '2026-05-16 14:00:00', '2026-05-16 15:00:00', 0),
(228, 24, '2026-05-16 15:00:00', '2026-05-16 16:00:00', 0),
(229, 24, '2026-05-16 16:00:00', '2026-05-16 17:00:00', 0),
(230, 24, '2026-05-16 17:00:00', '2026-05-16 18:00:00', 0),
(231, 24, '2026-05-16 18:00:00', '2026-05-16 19:00:00', 0),
(232, 24, '2026-05-16 19:00:00', '2026-05-16 20:00:00', 0),
(233, 24, '2026-05-16 20:00:00', '2026-05-16 21:00:00', 0),
(234, 25, '2026-05-12 05:00:00', '2026-05-12 06:00:00', 0),
(235, 25, '2026-05-12 06:00:00', '2026-05-12 07:00:00', 0),
(236, 25, '2026-05-12 07:00:00', '2026-05-12 08:00:00', 0),
(237, 25, '2026-05-12 08:00:00', '2026-05-12 09:00:00', 0),
(238, 25, '2026-05-12 09:00:00', '2026-05-12 10:00:00', 0),
(239, 25, '2026-05-12 10:00:00', '2026-05-12 11:00:00', 0),
(240, 25, '2026-05-12 11:00:00', '2026-05-12 12:00:00', 0),
(241, 25, '2026-05-12 12:00:00', '2026-05-12 13:00:00', 0),
(242, 25, '2026-05-12 13:00:00', '2026-05-12 14:00:00', 0),
(243, 25, '2026-05-13 05:00:00', '2026-05-13 06:00:00', 0),
(244, 25, '2026-05-13 06:00:00', '2026-05-13 07:00:00', 0),
(245, 25, '2026-05-13 07:00:00', '2026-05-13 08:00:00', 0),
(246, 25, '2026-05-13 08:00:00', '2026-05-13 09:00:00', 0),
(247, 25, '2026-05-13 09:00:00', '2026-05-13 10:00:00', 0),
(248, 25, '2026-05-13 10:00:00', '2026-05-13 11:00:00', 0),
(249, 26, '2026-05-12 05:00:00', '2026-05-12 06:00:00', 0),
(250, 26, '2026-05-12 06:00:00', '2026-05-12 07:00:00', 0),
(251, 26, '2026-05-12 07:00:00', '2026-05-12 08:00:00', 0),
(252, 26, '2026-05-12 08:00:00', '2026-05-12 09:00:00', 0),
(253, 26, '2026-05-12 09:00:00', '2026-05-12 10:00:00', 0),
(254, 26, '2026-05-12 10:00:00', '2026-05-12 11:00:00', 0),
(255, 26, '2026-05-15 17:00:00', '2026-05-15 18:00:00', 0),
(256, 26, '2026-05-15 18:00:00', '2026-05-15 19:00:00', 0),
(257, 26, '2026-05-15 19:00:00', '2026-05-15 20:00:00', 0),
(258, 26, '2026-05-15 20:00:00', '2026-05-15 21:00:00', 0),
(259, 26, '2026-05-15 21:00:00', '2026-05-15 22:00:00', 0),
(260, 26, '2026-05-15 22:00:00', '2026-05-15 23:00:00', 0),
(261, 26, '2026-05-13 17:00:00', '2026-05-13 18:00:00', 0),
(262, 26, '2026-05-13 18:00:00', '2026-05-13 19:00:00', 0),
(263, 26, '2026-05-13 19:00:00', '2026-05-13 20:00:00', 0),
(264, 26, '2026-05-13 20:00:00', '2026-05-13 21:00:00', 0),
(265, 26, '2026-05-13 21:00:00', '2026-05-13 22:00:00', 0),
(266, 26, '2026-05-13 22:00:00', '2026-05-13 23:00:00', 0),
(267, 32, '2026-05-14 09:00:00', '2026-05-14 10:00:00', 0),
(268, 32, '2026-05-14 10:00:00', '2026-05-14 11:00:00', 0),
(269, 32, '2026-05-14 11:00:00', '2026-05-14 12:00:00', 0),
(270, 32, '2026-05-14 12:00:00', '2026-05-14 13:00:00', 1),
(271, 32, '2026-05-14 13:00:00', '2026-05-14 14:00:00', 0),
(272, 32, '2026-05-14 14:00:00', '2026-05-14 15:00:00', 0),
(273, 32, '2026-05-14 15:00:00', '2026-05-14 16:00:00', 0),
(274, 32, '2026-05-14 16:00:00', '2026-05-14 17:00:00', 0),
(275, 32, '2026-05-14 17:00:00', '2026-05-14 18:00:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `role` enum('admin','teacher','customer') DEFAULT NULL,
  `created_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Admin 1', 'admin1@test.com', 'test', 'admin', '2026-04-12 20:35:40'),
(2, 'Jimmy Studento', 'Jimmy@test.com', 'test', 'customer', '2026-04-12 20:35:40'),
(3, 'Janet Teachero', 'janet@test.com', 'test', 'teacher', '2026-04-12 20:35:40'),
(5, 'Alan Teachero', 'alan@test.com', 'test', 'teacher', '2026-05-07 14:36:40'),
(9, 'Lydia Teachero', 'lydia@test.com', 'test', 'teacher', '2026-05-07 14:38:31'),
(10, 'Armand Teachero', 'armand@test.com', 'test', 'teacher', '2026-05-07 14:40:05'),
(11, 'Diana Studento', 'diana@test.com', 'test', 'customer', '2026-05-07 15:39:37'),
(13, 'Bianca Teachero', 'bianca@test.com', 'test', 'teacher', '2026-05-08 02:03:38'),
(14, 'Cyrus Teachero', 'cyrus@test.com', 'test', 'teacher', '2026-05-08 02:04:39'),
(15, 'Denise Teachero', 'Denise@test.com', 'test', 'teacher', '2026-05-08 02:05:55'),
(16, 'Elias Teachero', 'elias@test.com', 'test', 'teacher', '2026-05-08 02:06:53'),
(17, 'Freya Teachero', 'freya@test.com', 'test', 'teacher', '2026-05-08 02:08:11'),
(18, 'Gavin Teachero', 'gavin@test.com', 'test', 'teacher', '2026-05-08 02:09:20'),
(19, 'Helena Teachero', 'helena@test.com', 'test', 'teacher', '2026-05-08 02:10:55'),
(20, 'Isaac Teachero', 'isaac@test.com', 'test', 'teacher', '2026-05-08 02:12:03'),
(21, 'Milo Teachero', 'milo@test.com', 'test', 'teacher', '2026-05-08 02:15:32'),
(22, 'Nadia Teachero', 'nadia@test.com', 'test', 'teacher', '2026-05-08 02:16:48'),
(23, 'Orion Teachero', 'orion@test.com', 'test', 'teacher', '2026-05-08 02:19:33'),
(24, 'Priya Teachero', 'priya@test.com', 'test', 'teacher', '2026-05-08 02:22:26'),
(25, 'Quentin Teachero', 'quentin@test.com', 'test', 'teacher', '2026-05-08 02:23:14'),
(26, 'Ryan Teachero', 'ryan@test.com', 'test', 'teacher', '2026-05-08 02:27:55'),
(27, 'Pam Studento', 'pam@test.com', 'test', 'customer', '2026-05-08 04:42:44'),
(29, 'Matt Studento', 'matt@test.com', 'test', 'customer', '2026-05-08 05:12:14'),
(30, 'Alex Studento', 'alex@test.com', 'test', 'customer', '2026-05-08 05:16:35'),
(31, 'Ricky Studento', 'ricky@test.com', 'test', 'customer', '2026-05-08 06:06:04'),
(32, 'Zoe Teachero', 'zoe@test.com', 'test', 'teacher', '2026-05-08 06:21:06'),
(33, 'Howard Studento', 'howard@test.com', 'test', 'customer', '2026-05-08 06:25:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `timeslot_id` (`timeslot_id`);

--
-- Indexes for table `instruments`
--
ALTER TABLE `instruments`
  ADD PRIMARY KEY (`instrument_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `booking_id` (`booking_id`);

--
-- Indexes for table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`teacher_id`);

--
-- Indexes for table `teacher_instruments`
--
ALTER TABLE `teacher_instruments`
  ADD PRIMARY KEY (`teacher_id`,`instrument_id`),
  ADD KEY `instrument_id` (`instrument_id`);

--
-- Indexes for table `timeslots`
--
ALTER TABLE `timeslots`
  ADD PRIMARY KEY (`timeslot_id`),
  ADD KEY `teacher_id` (`teacher_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `instruments`
--
ALTER TABLE `instruments`
  MODIFY `instrument_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timeslots`
--
ALTER TABLE `timeslots`
  MODIFY `timeslot_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=276;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`timeslot_id`) REFERENCES `timeslots` (`timeslot_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`);

--
-- Constraints for table `teachers`
--
ALTER TABLE `teachers`
  ADD CONSTRAINT `teachers_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `teacher_instruments`
--
ALTER TABLE `teacher_instruments`
  ADD CONSTRAINT `teacher_instruments_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`),
  ADD CONSTRAINT `teacher_instruments_ibfk_2` FOREIGN KEY (`instrument_id`) REFERENCES `instruments` (`instrument_id`);

--
-- Constraints for table `timeslots`
--
ALTER TABLE `timeslots`
  ADD CONSTRAINT `timeslots_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
