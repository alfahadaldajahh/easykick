-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3308
-- Generation Time: Dec 08, 2026 at 06:16 PM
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
-- Database: `easykick`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `pitch_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` time NOT NULL,
  `status` varchar(50) DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `pitch_id`, `booking_date`, `booking_time`, `status`, `created_at`) VALUES
(5, 1, 4, '2026-05-28', '10:00:00', 'confirmed', '2026-05-24 16:06:23'),
(6, 1, 3, '2026-06-02', '10:00:00', 'cancelled', '2026-05-30 14:48:46'),
(7, 1, 6, '2026-05-31', '11:00:00', 'confirmed', '2026-05-30 15:07:50'),
(8, 3, 5, '2026-06-01', '11:00:00', 'confirmed', '2026-05-31 08:36:38'),
(9, 4, 1, '2026-06-04', '20:00:00', 'cancelled', '2026-06-03 11:07:30'),
(10, 5, 7, '2026-06-03', '12:30:00', 'confirmed', '2026-06-03 11:24:52'),
(11, 1, 1, '2026-06-17', '10:00:00', 'pending', '2026-06-17 00:13:14');

-- --------------------------------------------------------

--
-- Table structure for table `pitches`
--

CREATE TABLE `pitches` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `location` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pitches`
--

INSERT INTO `pitches` (`id`, `name`, `location`, `price`, `description`) VALUES
(1, 'Champions Arena', 'Irbid', 50.00, 'High quality artificial grass pitch'),
(2, 'EasyKick Stadium', 'Amman', 70.00, 'Professional football field with lighting'),
(3, 'Goal Zone', 'Zarqa', 40.00, 'Affordable 5v5 football pitch'),
(4, 'Green Arena', 'Downtown', 25.00, 'Full-size grass pitch with floodlights. Changing rooms included.'),
(5, 'Kick Zone', 'North Side', 15.00, 'Astroturf 5-a-side pitch. Great for small groups.'),
(6, 'The Big Pitch', 'East Quarter', 40.00, 'Professional-grade turf. Seats 200 spectators.'),
(7, 'Urban Kick', 'City Centre', 20.00, 'Compact 3G pitch. Perfect for after-work sessions.');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `is_admin`, `created_at`) VALUES
(1, 'fahad', 'alfahad.aldaja99@gmail.com', '$2y$10$EKyGRKsmmNT1d3W5x8ewY.Sh67rxIXGZuEmAu8bOYL.ONvJATON7u', 1, '2026-05-23 18:35:22'),
(2, 'talya basha', 'talyabasha@gmail.com', '$2y$10$8ZsESTbViGpHKkk8.w7JM./eMXP7LhYRDqLeWKCAC9l25FVJavQje', 0, '2026-05-24 16:00:29'),
(3, 'Rakan Alhamlan', 'alfahadalhamlan@outlook.com', '$2y$10$FwkP2Gy2qibMDgNEo9MqKe.w9Gv69rF/bOerVK5bydfpsh4jqqB/e', 0, '2026-05-31 08:35:39'),
(4, 'alfahad aldajah', 'A.Alhamlan@gju.edu.jo', '$2y$10$fBfc81u4jUChaUljCtqX/OO.oQmXS0a1MNOfCzZAU0Z5FI/m4r5Yy', 0, '2026-06-03 11:07:01'),
(5, 'KENZO_', '12@ex.com', '$2y$10$rPRfQWQzbngr8k48K9.EIukqn3x2ztWzIxDdJHJJ7pRxQjFSPoiPy', 0, '2026-06-03 11:23:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `pitch_id` (`pitch_id`);

--
-- Indexes for table `pitches`
--
ALTER TABLE `pitches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `pitches`
--
ALTER TABLE `pitches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`pitch_id`) REFERENCES `pitches` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
