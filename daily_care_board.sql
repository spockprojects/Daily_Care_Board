-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 17, 2026 at 08:35 PM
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
-- Database: `daily_care_board`
--

-- --------------------------------------------------------

--
-- Table structure for table `daily_stats`
--

CREATE TABLE `daily_stats` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `water_current` int(11) DEFAULT 0,
  `kcal_current` int(11) DEFAULT 0,
  `steps_current` int(11) DEFAULT 0,
  `sleep_current` decimal(4,1) DEFAULT 0.0,
  `water_goal` int(11) DEFAULT 2000,
  `kcal_goal` int(11) DEFAULT 2000,
  `steps_goal` int(11) DEFAULT 10000,
  `sleep_goal` decimal(4,1) DEFAULT 8.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `daily_stats`
--

INSERT INTO `daily_stats` (`id`, `user_id`, `date`, `water_current`, `kcal_current`, `steps_current`, `sleep_current`, `water_goal`, `kcal_goal`, `steps_goal`, `sleep_goal`) VALUES
(1, 1, '2026-01-06', 0, 0, 0, 0.0, 3300, 2058, 10000, 9.0),
(3, 1, '2026-01-07', 0, 0, 0, 0.0, 2475, 1558, 10000, 8.0),
(4, 1, '2026-01-28', 0, 0, 0, 0.0, 3300, 1677, 12000, 8.0),
(6, 2, '2026-01-28', 1250, 1850, 6500, 7.5, 2500, 2200, 10000, 8.0),
(7, 3, '2026-01-28', 500, 2800, 1200, 5.0, 3000, 2500, 8000, 7.5),
(8, 4, '2026-01-28', 2900, 2400, 14500, 8.5, 3000, 2800, 15000, 8.0),
(9, 2, '2026-01-21', 2000, 2100, 8500, 7.0, 2500, 2200, 10000, 8.0),
(10, 2, '2026-01-22', 2500, 2300, 10200, 8.1, 2500, 2200, 10000, 8.0),
(11, 2, '2026-01-23', 1000, 2500, 3000, 6.0, 2500, 2200, 10000, 8.0),
(12, 2, '2026-01-24', 2400, 2000, 11000, 9.0, 2500, 2200, 10000, 8.0),
(13, 2, '2026-01-25', 2500, 2100, 9500, 7.5, 2500, 2200, 10000, 8.0),
(14, 2, '2026-01-26', 1800, 1900, 7500, 7.0, 2500, 2200, 10000, 8.0),
(15, 2, '2026-01-27', 2200, 2200, 10050, 8.2, 2500, 2200, 10000, 8.0),
(16, 3, '2026-01-21', 800, 3000, 1500, 5.5, 3000, 2500, 8000, 7.5),
(17, 3, '2026-01-22', 1200, 2800, 2000, 6.0, 3000, 2500, 8000, 7.5),
(18, 3, '2026-01-23', 3000, 2400, 5000, 7.0, 3000, 2500, 8000, 7.5),
(19, 3, '2026-01-24', 500, 3200, 500, 4.0, 3000, 2500, 8000, 7.5),
(20, 3, '2026-01-25', 1500, 2600, 1200, 10.0, 3000, 2500, 8000, 7.5),
(21, 3, '2026-01-26', 2000, 2500, 4000, 6.5, 3000, 2500, 8000, 7.5),
(22, 3, '2026-01-27', 1000, 2900, 2500, 5.0, 3000, 2500, 8000, 7.5),
(23, 4, '2026-01-21', 3500, 2900, 16000, 8.5, 3000, 2800, 15000, 8.0),
(24, 4, '2026-01-22', 3000, 2800, 14500, 8.0, 3000, 2800, 15000, 8.0),
(25, 4, '2026-01-23', 3200, 3000, 17000, 7.8, 3000, 2800, 15000, 8.0),
(26, 4, '2026-01-24', 2800, 3500, 20000, 9.0, 3000, 2800, 15000, 8.0),
(27, 4, '2026-01-25', 3000, 2500, 12000, 8.5, 3000, 2800, 15000, 8.0),
(28, 4, '2026-01-26', 3100, 2800, 15500, 8.0, 3000, 2800, 15000, 8.0),
(29, 4, '2026-01-27', 2900, 2750, 14800, 7.9, 3000, 2800, 15000, 8.0),
(30, 4, '2026-01-31', 2750, 1267, 8500, 7.0, 3960, 2223, 10000, 8.0);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `created_at`) VALUES
(1, 'spock1', '$2y$10$13KQ32YFWCCwUoz2KqCrP.WZ02wlSYEXYJ7p3h2Ye2c1jpGnNMcWy', '2026-01-06 22:48:04'),
(2, 'kocur12', '$2y$10$yaVbSOf3g0v70eVW0yz3Xe.ACebjtUqpifn1HQlkQjT3XocaY5rgW', '2026-01-28 15:11:08'),
(3, 'orion', '$2y$10$X2WufPf4Q1RmEMGL7AKWree/CPh6cx/6x9HBkVAocjtrb4VwCIIna', '2026-01-28 15:11:43'),
(4, 'waldek', '$2y$10$AD1VJGF0ija7H1GD05BBfezxE0yN2r15Bex2hSGEgwzWEGuPhxTpC', '2026-01-28 15:11:57'),
(5, 'kotek', '$2y$10$sqjON7Wjcfu7SERy0FeNOeJoZnz5VqgwpyX98UtaCDqJ//jD9w0Yy', '2026-01-31 17:24:20');

-- --------------------------------------------------------

--
-- Table structure for table `widgets`
--

CREATE TABLE `widgets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `type` varchar(20) NOT NULL,
  `content` text DEFAULT NULL,
  `pos_x` int(11) DEFAULT 50,
  `pos_y` int(11) DEFAULT 50,
  `width` int(11) DEFAULT 300,
  `height` int(11) DEFAULT 220,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `widgets`
--

INSERT INTO `widgets` (`id`, `user_id`, `type`, `content`, `pos_x`, `pos_y`, `width`, `height`, `created_at`) VALUES
(1, 1, 'todo', '{\"items\":[]}', 593, 164, 300, 220, '2026-01-06 22:59:53'),
(2, 1, 'note', '{\"text\":\"bla bla bla\"}', 87, 409, 300, 220, '2026-01-06 23:00:06'),
(3, 2, 'note', '{\"text\":\"Pamiętać o wizycie u weterynarza w piątek!\"}', 50, 50, 300, 220, '2026-01-28 15:15:39'),
(4, 2, 'todo', '{\"items\":[{\"done\":true,\"text\":\"Zakupy spożywcze\"},{\"done\":false,\"text\":\"Wymienić żarówkę\"},{\"done\":false,\"text\":\"Opłacić rachunki\"}]}', 400, 50, 300, 220, '2026-01-28 15:15:39'),
(5, 3, 'note', '{\"text\":\"Kod do domofonu: 4589#\"}', 100, 100, 250, 180, '2026-01-28 15:15:39'),
(6, 3, 'todo', '{\"items\":[{\"done\":false,\"text\":\"Naprawić teleskop\"},{\"done\":true,\"text\":\"Zrobić backup bazy\"}]}', 370, 100, 320, 240, '2026-01-28 15:15:39'),
(9, 4, 'note', '{\"text\":\"TRENING !!!\"}', 1068, 182, 300, 220, '2026-01-31 14:24:24'),
(10, 4, 'todo', '{\"items\":[{\"done\":false,\"text\":\"\\u015bniadanie\"},{\"done\":false,\"text\":\"obiad\"},{\"done\":false,\"text\":\"kolacja\"}]}', 649, 297, 300, 220, '2026-01-31 14:27:16'),
(11, 4, 'reminder', '{\"active\":false,\"msg\":\"\"}', 225, 146, 300, 220, '2026-01-31 14:29:50'),
(12, 5, 'note', '{\"text\":\"uiegnrergvr\"}', 483, 186, 300, 220, '2026-01-31 17:24:34'),
(13, 5, 'todo', '{\"items\":[{\"done\":false,\"text\":\"t34gt3w\"},{\"done\":true,\"text\":\"g34\"}]}', 109, 127, 300, 220, '2026-01-31 17:24:43');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `daily_stats`
--
ALTER TABLE `daily_stats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_user_date` (`user_id`,`date`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `widgets`
--
ALTER TABLE `widgets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `daily_stats`
--
ALTER TABLE `daily_stats`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=38;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `widgets`
--
ALTER TABLE `widgets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `daily_stats`
--
ALTER TABLE `daily_stats`
  ADD CONSTRAINT `daily_stats_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `widgets`
--
ALTER TABLE `widgets`
  ADD CONSTRAINT `widgets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
