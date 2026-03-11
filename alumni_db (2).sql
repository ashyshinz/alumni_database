-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3307
-- Generation Time: Mar 11, 2026 at 04:24 AM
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
-- Database: `alumni_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_actions`
--

CREATE TABLE `admin_actions` (
  `id` int(11) NOT NULL,
  `admin_user` varchar(50) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `target_id` int(11) DEFAULT NULL,
  `action_type` enum('Alumni','Report','Announcement') DEFAULT 'Alumni',
  `action_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin_actions`
--

INSERT INTO `admin_actions` (`id`, `admin_user`, `action`, `target_id`, `action_type`, `action_date`) VALUES
(1, NULL, 'Verified Erich Guden', NULL, 'Alumni', '2026-03-04 18:53:52'),
(2, NULL, 'Approved submission of Kyra Horie', NULL, 'Alumni', '2026-03-04 18:53:52'),
(3, NULL, 'Verified Jenn Makiling', NULL, 'Alumni', '2026-03-04 18:53:52');

-- --------------------------------------------------------

--
-- Table structure for table `alumni`
--

CREATE TABLE `alumni` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `batch` varchar(50) NOT NULL,
  `course` varchar(100) NOT NULL,
  `birthDate` varchar(50) DEFAULT NULL,
  `gender` enum('Male','Female','Other') NOT NULL,
  `email` varchar(150) NOT NULL,
  `contact` varchar(20) NOT NULL,
  `employment` enum('Employed','Unemployed') DEFAULT 'Unemployed',
  `verification` enum('Verified','Pending') DEFAULT 'Pending',
  `position` varchar(100) DEFAULT 'N/A',
  `company` varchar(100) DEFAULT 'N/A',
  `industry` varchar(100) DEFAULT 'N/A',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `alumni`
--

INSERT INTO `alumni` (`id`, `name`, `batch`, `course`, `birthDate`, `gender`, `email`, `contact`, `employment`, `verification`, `position`, `company`, `industry`, `created_at`) VALUES
(1, 'John Smith', 'Batch 2020', 'BS Information Technology', 'January 15, 1998', 'Male', 'john.smith@university.edu', '+63 912 345 6789', 'Employed', 'Verified', 'Software Engineer', 'Tech Corp', 'Technology', '2026-03-04 12:28:16'),
(2, 'Sarah Johnson', 'Batch 2020', 'BS Computer Science', 'March 22, 1999', 'Female', 's.johnson@corporate.com', '+63 922 888 1111', 'Employed', 'Verified', 'Data Analyst', 'Data Solutions', 'Data Science', '2026-03-04 12:28:16'),
(3, 'Erich Guden', '2020', 'BSIT', '1999-04-12', 'Female', 'erich.guden@gmail.com', '09123456781', 'Employed', 'Verified', 'Software Developer', 'TechNova Solutions', 'IT', '2026-03-04 18:52:58'),
(4, 'Jenn Makiling', '2021', 'BSCS', '2000-06-18', 'Female', 'jenn.makiling@gmail.com', '09123456782', 'Employed', 'Verified', 'UI/UX Designer', 'Creative Labs', 'Design', '2026-03-04 18:52:58'),
(5, 'AJ Domopoy', '2019', 'BSIT', '1998-09-25', 'Male', 'aj.domopoy@gmail.com', '09123456783', 'Employed', 'Verified', 'Network Engineer', 'NetSecure Corp', 'Networking', '2026-03-04 18:52:58'),
(6, 'Kyra Horie', '2022', 'BSIS', '2001-02-11', 'Female', 'kyra.horie@gmail.com', '09123456784', 'Unemployed', 'Pending', 'N/A', 'N/A', 'N/A', '2026-03-04 18:52:58'),
(7, 'Kathlein Quimay', '2020', 'BSCS', '1999-12-05', 'Female', 'kathlein.quimay@gmail.com', '09123456785', 'Employed', 'Pending', 'QA Analyst', 'SoftWorks Inc', 'Software', '2026-03-04 18:52:58'),
(8, 'Charles Ponto', '2018', 'BSIT', '1997-08-30', 'Male', 'charles.ponto@gmail.com', '09123456786', 'Employed', 'Verified', 'System Administrator', 'DataCore Systems', 'IT', '2026-03-04 18:52:58'),
(9, 'Nash Cabillion', '2021', 'BSIS', '2000-03-19', 'Male', 'nash.cabillion@gmail.com', '09123456787', 'Unemployed', 'Pending', 'N/A', 'N/A', 'N/A', '2026-03-04 18:52:58'),
(10, 'Jake Yap', '2019', 'BSIT', '1998-11-14', 'Male', 'jake.yap@gmail.com', '09123456788', 'Employed', 'Verified', 'Mobile App Developer', 'AppWorks Studio', 'Software', '2026-03-04 18:52:58');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` int(11) NOT NULL,
  `type` enum('Announcement','Event') DEFAULT 'Announcement',
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `author` varchar(100) DEFAULT 'Admin',
  `date_created` date NOT NULL,
  `event_date` varchar(100) DEFAULT NULL,
  `views` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`id`, `type`, `title`, `description`, `author`, `date_created`, `event_date`, `views`) VALUES
(1, 'Event', 'Alumni Reunion 2025', 'Join us for our biggest reunion yet!', 'Admin', '2024-11-15', 'June 15, 2025', 1234),
(2, 'Announcement', 'New Career Services', 'Free career counseling services available.', 'Admin', '2024-11-10', '', 892),
(10, 'Announcement', 'dasd', 'dasdas', 'Admin', '2026-03-05', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `batch_distribution`
--

CREATE TABLE `batch_distribution` (
  `batch_year` year(4) NOT NULL,
  `total_alumni` int(11) DEFAULT NULL,
  `employed` int(11) DEFAULT NULL,
  `verified` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `career_timeline`
--

CREATE TABLE `career_timeline` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_type` enum('Job Change','Promotion','Achievement','Education') NOT NULL,
  `title` varchar(255) NOT NULL,
  `company` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `event_date` varchar(50) DEFAULT 'Present',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `submissions`
--

CREATE TABLE `submissions` (
  `id` int(11) NOT NULL,
  `alumni_id` int(11) NOT NULL,
  `type` enum('Report','Profile Update','Other') DEFAULT 'Other',
  `status` enum('Pending','Approved') DEFAULT 'Pending',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `submissions`
--

INSERT INTO `submissions` (`id`, `alumni_id`, `type`, `status`, `submitted_at`) VALUES
(1, 1, 'Other', 'Approved', '2026-03-04 18:53:10'),
(2, 2, 'Other', 'Approved', '2026-03-04 18:53:10'),
(3, 3, 'Other', 'Approved', '2026-03-04 18:53:10'),
(4, 4, 'Other', 'Pending', '2026-03-04 18:53:10'),
(5, 5, 'Other', 'Pending', '2026-03-04 18:53:10'),
(6, 6, 'Other', 'Approved', '2026-03-04 18:53:10'),
(7, 7, 'Other', 'Pending', '2026-03-04 18:53:10'),
(8, 8, 'Other', 'Approved', '2026-03-04 18:53:10');

-- --------------------------------------------------------

--
-- Table structure for table `surveys`
--

CREATE TABLE `surveys` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `responses` int(11) DEFAULT 0,
  `status` enum('Active','Draft','Closed') DEFAULT 'Draft',
  `date_created` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `surveys`
--

INSERT INTO `surveys` (`id`, `title`, `description`, `responses`, `status`, `date_created`) VALUES
(7, 'sdadas', 'adasdasd', 0, 'Active', '2026-03-11');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL,
  `role` enum('admin','dean','alumni') DEFAULT 'alumni',
  `is_verified` tinyint(1) DEFAULT 0,
  `user_type` varchar(50) DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `last_login` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `password`, `role`, `is_verified`, `user_type`, `status`, `last_login`) VALUES
(4, 'Super User', 'admin', '1', 'admin', 1, NULL, 'active', '2026-03-11 05:11:41'),
(8, 'Janette Claro', 'dean', '1', 'dean', 1, NULL, 'active', '2026-03-11 05:06:27'),
(9, 'alumni user', 'alumni', '1', 'alumni', 1, NULL, 'active', '2026-03-11 06:05:11'),
(11, 'Jenn Makiling', 'jenn@jmc.edu.ph', 'jenn1234', 'alumni', 1, NULL, 'active', NULL),
(12, 'AJ Domopoy', 'alumni1', '1', 'alumni', 1, NULL, 'active', NULL),
(13, 'Jenn Makiling', 'jenn', '1', 'alumni', 0, NULL, 'active', NULL),
(14, 'AJ', 'ad', '1', 'alumni', 0, NULL, 'active', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_activities`
--

CREATE TABLE `user_activities` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `activity` varchar(255) NOT NULL,
  `activity_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_actions`
--
ALTER TABLE `admin_actions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `alumni`
--
ALTER TABLE `alumni`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `batch_distribution`
--
ALTER TABLE `batch_distribution`
  ADD PRIMARY KEY (`batch_year`);

--
-- Indexes for table `career_timeline`
--
ALTER TABLE `career_timeline`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `submissions`
--
ALTER TABLE `submissions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `alumni_id` (`alumni_id`);

--
-- Indexes for table `surveys`
--
ALTER TABLE `surveys`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin_actions`
--
ALTER TABLE `admin_actions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `alumni`
--
ALTER TABLE `alumni`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `career_timeline`
--
ALTER TABLE `career_timeline`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `submissions`
--
ALTER TABLE `submissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `surveys`
--
ALTER TABLE `surveys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user_activities`
--
ALTER TABLE `user_activities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `career_timeline`
--
ALTER TABLE `career_timeline`
  ADD CONSTRAINT `career_timeline_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `submissions`
--
ALTER TABLE `submissions`
  ADD CONSTRAINT `submissions_ibfk_1` FOREIGN KEY (`alumni_id`) REFERENCES `alumni` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_activities`
--
ALTER TABLE `user_activities`
  ADD CONSTRAINT `user_activities_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
