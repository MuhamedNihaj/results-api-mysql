-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2027 at 02:10 PM
-- Server version: 10.11.20-MariaDB
-- PHP Version: 8.6.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `icst_results`
--

-- --------------------------------------------------------

--
-- Table structure for table `modules`
--

CREATE TABLE `modules` (
  `code` varchar(10) NOT NULL,
  `title` varchar(100) NOT NULL,
  `credits` tinyint(3) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `modules`
--

INSERT INTO `modules` (`code`, `title`, `credits`) VALUES
('HDIT 12103', 'Website Design and Development', 15),
('HDIT 12104', 'Database Systems', 15),
('HDIT 12105', 'Networking', 15);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `marks` tinyint(3) UNSIGNED NOT NULL CHECK (`marks` <= 100),
  `module_code` varchar(10) NOT NULL DEFAULT 'HDIT 12103',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `marks`, `module_code`, `created_at`) VALUES
(1, 'Nimali', 78, 'HDIT 12103', '2026-12-29 12:13:43'),
(2, 'Kavin', 82, 'HDIT 12103', '2026-12-29 12:13:43'),
(3, 'Fathima', 91, 'HDIT 12103', '2026-12-29 12:13:43'),
(6, 'Sanduni', 58, 'HDIT 12104', '2026-12-29 13:13:33'),
(7, 'Tharindu', 45, 'HDIT 12103', '2026-12-29 15:36:49'),
(8, 'O\'Brien', 75, 'HDIT 12103', '2026-12-29 15:58:42'),
(12, 'Nihaj', 98, 'HDIT 12103', '2026-12-29 17:02:26'),
(13, 'Hasan', 23, 'HDIT 12103', '2026-12-29 17:02:36');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `modules`
--
ALTER TABLE `modules`
  ADD PRIMARY KEY (`code`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD KEY `module_code` (`module_code`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_ibfk_1` FOREIGN KEY (`module_code`) REFERENCES `modules` (`code`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
