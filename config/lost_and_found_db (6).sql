-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 13, 2026 at 02:14 PM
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
-- Database: `lost_and_found_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_signatures`
--

CREATE TABLE `admin_signatures` (
  `admin_user_id` int(11) NOT NULL,
  `signature_name` varchar(255) NOT NULL,
  `signature_staff_id` varchar(100) NOT NULL,
  `signature_position` varchar(255) DEFAULT NULL,
  `signature_department` varchar(255) DEFAULT NULL,
  `signature_image` varchar(255) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_signatures`
--

INSERT INTO `admin_signatures` (`admin_user_id`, `signature_name`, `signature_staff_id`, `signature_position`, `signature_department`, `signature_image`, `updated_at`) VALUES
(1, 'Administrator', '1', 'Administrator', 'Auxiliary Police and Security Office', 'assets/uploads/signatures/admin_signature_1_1777990271.png', '2026-05-05 14:11:11');

-- --------------------------------------------------------

--
-- Table structure for table `claim_requests`
--

CREATE TABLE `claim_requests` (
  `claim_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `claimant_id` int(11) NOT NULL,
  `claim_date` date DEFAULT NULL,
  `proof_image_url` varchar(500) DEFAULT NULL,
  `status` enum('pending','approved','rejected','completed','cancelled') DEFAULT 'pending',
  `admin_notes` text DEFAULT NULL,
  `claimant_signature` text DEFAULT NULL,
  `founder_signature` text DEFAULT NULL,
  `admin_signature` text DEFAULT NULL,
  `agreement_confirmed` tinyint(1) DEFAULT 0,
  `item_condition` enum('complete','incomplete') DEFAULT 'complete',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `proof_imageURL` varchar(500) DEFAULT NULL,
  `claimant_description` text DEFAULT NULL,
  `verified_by` int(11) DEFAULT NULL,
  `verified_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `claim_requests`
--

INSERT INTO `claim_requests` (`claim_id`, `item_id`, `claimant_id`, `claim_date`, `proof_image_url`, `status`, `admin_notes`, `claimant_signature`, `founder_signature`, `admin_signature`, `agreement_confirmed`, `item_condition`, `created_at`, `proof_imageURL`, `claimant_description`, `verified_by`, `verified_date`) VALUES
(3, 20, 7, NULL, 'assets/uploads/proofs/69e115b32e3c3_botol air hitam.jpg', 'completed', '', NULL, NULL, 'Administrator', 1, 'complete', '2026-04-16 17:00:35', NULL, 'there has sticker on it', 1, '2026-04-18 10:11:32'),
(4, 24, 13, NULL, 'assets/uploads/proofs/fa3037dfed7f6bdae5290ec1db2a81dd.png', 'completed', '', NULL, NULL, '{\"name\":\"Administrator\",\"id\":\"1\",\"position\":\"Administrator\",\"department\":\"Auxiliary Police and Security Office\",\"date\":\"April 28, 2026 05:11 PM\",\"image\":\"\\/reclaim-system\\/assets\\/uploads\\/signatures\\/admin_signature_1_1777389020.png\"}', 1, 'complete', '2026-04-26 15:19:11', NULL, 'It’s a black PINENG power bank with a carbon-texture surface, has a digital display showing percentage, and two USB output ports.', 1, '2026-04-28 15:11:04'),
(5, 24, 14, NULL, 'assets/uploads/proofs/7c6cbe0831ed8419d97eb95b388cd31d.jpg', 'completed', '', NULL, NULL, '{\"name\":\"Administrator\",\"id\":\"ST001254\",\"position\":\"Administrator\",\"department\":\"Auxiliary Police and Security Office\",\"date\":\"April 28, 2026 07:06 PM\",\"image\":\"\\/reclaim-system\\/assets\\/uploads\\/signatures\\/admin_signature_1_1777395942.png\"}', 1, 'complete', '2026-04-26 15:26:07', NULL, 'Power bank color black, has screen showing battery percentage and multiple charging ports.', 1, '2026-04-28 17:06:01'),
(6, 29, 6, NULL, '', 'completed', '', NULL, NULL, '{\"name\":\"Administrator\",\"id\":\"1\",\"position\":\"Administrator\",\"department\":\"Auxiliary Police and Security Office\",\"date\":\"May 08, 2026 04:42 AM\",\"image\":\"\\/reclaim-system\\/assets\\/uploads\\/signatures\\/admin_signature_1_1777990271.png\"}', 1, 'complete', '2026-05-08 02:41:13', NULL, 'My matric number', 1, '2026-05-08 02:42:32');

-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--

CREATE TABLE `email_logs` (
  `log_id` int(11) NOT NULL,
  `recipient_email` varchar(100) NOT NULL,
  `recipient_name` varchar(100) DEFAULT NULL,
  `subject` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT 'notification',
  `status` enum('sent','failed','pending') DEFAULT 'sent',
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `email_logs`
--

INSERT INTO `email_logs` (`log_id`, `recipient_email`, `recipient_name`, `subject`, `message`, `type`, `status`, `sent_at`) VALUES
(1, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Wallet\'. Our team will review it.', 'success', 'failed', '2026-04-08 14:23:53'),
(2, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Red Purse\'. Our team will review it.', 'success', 'failed', '2026-04-09 12:14:36'),
(3, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Wallet\'. Our team will review it.', 'success', 'failed', '2026-04-09 12:55:47'),
(4, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Wallet\'.', 'success', 'failed', '2026-04-09 13:03:01'),
(5, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Wallet\'.', 'success', 'failed', '2026-04-09 15:01:51'),
(6, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Air pod Earphone\'.', 'success', 'failed', '2026-04-09 15:09:02'),
(7, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Pencil Case Blue\'.', 'success', 'failed', '2026-04-09 15:28:22'),
(8, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Wallet\'.', 'success', 'failed', '2026-04-09 15:41:42'),
(9, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Pencil Case Blue Color\'.', 'success', 'failed', '2026-04-09 15:44:41'),
(10, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Pencil Case Blue color\'.', 'success', 'failed', '2026-04-09 16:04:07'),
(11, 'anatashia123@gmail.com', 'Anatashia Lenny', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Red Purse\'.', 'success', 'failed', '2026-04-09 16:25:40'),
(12, 'jefrinikol@gmail.com', 'Jefri Nikol', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Apple Watch Pink Case\'.', 'success', 'failed', '2026-04-09 16:30:35'),
(13, 'vivianeye@gmail.com', 'Vivian Eye Yee Hooi', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black Small Wallet\'.', 'success', 'failed', '2026-04-09 16:35:19'),
(14, 'andreakoliah@gmail.com', 'Andrea Koliah', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Power Bank Penang - Color Black\'.', 'success', 'failed', '2026-04-09 16:39:56'),
(15, 'stevebdiq@gmail.com', 'Steve Bdiq', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Water Bottle Pink Tupperware\'.', 'success', 'failed', '2026-04-09 16:47:26'),
(16, 'wety@gmail.com', 'Wety Agung', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Watch\'.', 'success', 'failed', '2026-04-09 16:52:18'),
(17, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Black Bottle\'.', 'success', 'failed', '2026-04-16 15:34:29'),
(18, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Black Bottle\'.', 'success', 'failed', '2026-04-16 16:56:48'),
(19, 'anatashia123@gmail.com', 'Anatashia Lenny', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Black wallet\'.', 'success', 'failed', '2026-04-16 16:59:33'),
(20, 'anatashia123@gmail.com', 'Anatashia Lenny', '[Reclaim System] ✅ Claim Approved!', 'Congratulations! Your claim for \'Black Bottle\' has been approved.\n\n📍 Item can be collected at: Auxiliary Police and Security Office\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 'success', 'sent', '2026-04-18 10:11:36'),
(21, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 📦 Your Found Item Has Been Claimed!', 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Black Bottle\n👤 Claimed by: Anatashia Lenny\n📍 Item was kept at: Auxiliary Police and Security Office\n\nThank you for your honesty! 🎉', 'success', 'sent', '2026-04-18 10:11:40'),
(22, 'admin@lostfound.com', 'Administrator', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:09:42'),
(23, 'student@reclaim.com', 'John Doe', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:09:47'),
(24, 'staff@reclaim.com', 'Jane Smith', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:09:53'),
(25, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:09:58'),
(26, 'anatashia123@gmail.com', 'Anatashia Lenny', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:04'),
(27, 'jefrinikol@gmail.com', 'Jefri Nikol', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:08'),
(28, 'vivianeye@gmail.com', 'Vivian Eye Yee Hooi', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:15'),
(29, 'andreakoliah@gmail.com', 'Andrea Koliah', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:21'),
(30, 'angelina@gmail.com', 'Angelina Valentine', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:25'),
(31, 'joshua@gmail.com', 'Joshua Mikail', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:31'),
(32, 'charles@gmail.com', 'Charles Felix', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:37'),
(33, 'stevebdiq@gmail.com', 'Steve Bdiq', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:42'),
(34, 'wety@gmail.com', 'Wety Agung', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:48'),
(35, 'sitihajar@gmail.com', 'Siti Hajar', '[Reclaim System] System is under Maintenance', 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 'info', 'sent', '2026-04-21 07:10:52'),
(36, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Watch\'.', 'success', 'sent', '2026-04-26 14:43:59'),
(37, 'jefrinikol@gmail.com', 'Jefri Nikol', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Wireless Earbuds\'.', 'success', 'sent', '2026-04-26 14:47:29'),
(38, 'vivianeye@gmail.com', 'Vivian Eye Yee Hooi', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Powerbank\'.', 'success', 'sent', '2026-04-26 14:53:08'),
(39, 'andreakoliah@gmail.com', 'Andrea Koliah', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Bracelet\'.', 'success', 'sent', '2026-04-26 14:57:09'),
(40, 'angelina@gmail.com', 'Angelina Valentine', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Pencil Case (Turtle Pattern)\'.', 'success', 'sent', '2026-04-26 15:02:46'),
(41, 'joshua@gmail.com', 'Joshua Mikail', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Water Bottle\'.', 'success', 'sent', '2026-04-26 15:07:12'),
(42, 'charles@gmail.com', 'Charles Felix', '[Reclaim System] ✅ Claim Approved!', 'Congratulations! Your claim for \'Powerbank\' has been approved.\n\n📍 Item can be collected at: Library Counter Level 1\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 'success', 'sent', '2026-04-28 15:11:09'),
(43, 'vivianeye@gmail.com', 'Vivian Eye Yee Hooi', '[Reclaim System] 📦 Your Found Item Has Been Claimed!', 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Powerbank\n👤 Claimed by: Charles Felix\n📍 Item was kept at: Library Counter Level 1\n\nThank you for your honesty! 🎉', 'success', 'sent', '2026-04-28 15:11:14'),
(44, 'stevebdiq@gmail.com', 'Steve Bdiq', '[Reclaim System] ✅ Claim Approved!', 'Congratulations! Your claim for \'Powerbank\' has been approved.\n\n📍 Item can be collected at: Library Counter Level 1\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 'success', 'sent', '2026-04-28 17:06:07'),
(45, 'vivianeye@gmail.com', 'Vivian Eye Yee Hooi', '[Reclaim System] 📦 Your Found Item Has Been Claimed!', 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Powerbank\n👤 Claimed by: Steve Bdiq\n📍 Item was kept at: Library Counter Level 1\n\nThank you for your honesty! 🎉', 'success', 'sent', '2026-04-28 17:06:12'),
(46, 'hanani@uthm.edu.my', 'nani', '[Reclaim System] 🔍 Lost Item Reported', 'You have successfully reported a lost item: \'Wallet\'.', 'success', 'sent', '2026-05-08 02:33:21'),
(47, 'hanani@uthm.edu.my', 'nani', '[Reclaim System] 📍 Found Item Reported', 'You have successfully reported a found item: \'Student Card\'.', 'success', 'sent', '2026-05-08 02:35:26'),
(48, 'jodyadilla442@gmail.com', 'Jody Adilla', '[Reclaim System] ✅ Claim Approved!', 'Congratulations! Your claim for \'Student Card\' has been approved.\n\n📍 Item can be collected at: Security Office - Main Gate\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 'success', 'sent', '2026-05-08 02:42:36'),
(49, 'hanani@uthm.edu.my', 'nani', '[Reclaim System] 📦 Your Found Item Has Been Claimed!', 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Student Card\n👤 Claimed by: Jody Adilla\n📍 Item was kept at: Security Office - Main Gate\n\nThank you for your honesty! 🎉', 'success', 'sent', '2026-05-08 02:42:40');

-- --------------------------------------------------------

--
-- Table structure for table `found_reports`
--

CREATE TABLE `found_reports` (
  `reportID` int(11) NOT NULL,
  `itemID` int(11) NOT NULL,
  `reporterID` int(11) NOT NULL,
  `found_by` varchar(200) DEFAULT NULL,
  `report_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `found_reports`
--

INSERT INTO `found_reports` (`reportID`, `itemID`, `reporterID`, `found_by`, `report_date`) VALUES
(7, 20, 6, 'Jody Adilla', '2026-04-16 16:56:48'),
(8, 24, 9, 'Vivian Eye Yee Hooi', '2026-04-26 14:53:08'),
(9, 25, 10, 'Andrea Koliah', '2026-04-26 14:57:09'),
(10, 29, 17, 'nani', '2026-05-08 02:35:26');

-- --------------------------------------------------------

--
-- Table structure for table `image_analysis`
--

CREATE TABLE `image_analysis` (
  `analysis_id` int(11) NOT NULL,
  `image_url` varchar(500) DEFAULT NULL,
  `extracted_text` text DEFAULT NULL,
  `labels` text DEFAULT NULL,
  `confidence_score` decimal(5,2) DEFAULT NULL,
  `matched_item_ids` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `image_analysis`
--

INSERT INTO `image_analysis` (`analysis_id`, `image_url`, `extracted_text`, `labels`, `confidence_score`, `matched_item_ids`, `created_at`) VALUES
(1, 'C:\\xampp\\htdocs\\reclaim-system\\api/../assets/uploads/temp/69d7e5bf815a8_watch.jpg', 'device, key, knife', '[\"device\",\"key\",\"knife\"]', 0.80, NULL, '2026-04-09 17:45:37'),
(2, 'C:\\xampp\\htdocs\\reclaim-system\\api/../assets/uploads/temp/69d7e5d175e67_botolair.jpg', 'bottle, lotion, container, liquid, glass, plastic', '[\"bottle\",\"lotion\",\"container\",\"liquid\",\"glass\",\"plastic\"]', 0.80, NULL, '2026-04-09 17:45:55'),
(3, 'C:\\xampp\\htdocs\\reclaim-system\\api/../assets/uploads/temp/69d84e86886af_watch.jpg', 'device, key, knife', '[\"device\",\"key\",\"knife\"]', 0.80, NULL, '2026-04-10 01:12:41'),
(4, 'C:\\xampp\\htdocs\\reclaim-system\\api/../assets/uploads/temp/69e10687e1acc_botolairhitam.jpg', 'bottle, water bottle, container, vessel', '[\"bottle\",\"water bottle\",\"container\",\"vessel\"]', 0.80, NULL, '2026-04-16 15:55:54'),
(5, 'C:\\xampp\\htdocs\\reclaim-system\\api/../assets/uploads/temp/69e33d725651b_botolairhitam.jpg', 'bottle, water bottle, container, vessel', '[\"bottle\",\"water bottle\",\"container\",\"vessel\"]', 0.80, NULL, '2026-04-18 08:14:44'),
(6, 'assets/uploads/temp/2ae5111f930e47ecf991952e89d707ed.jpg', 'gem, bangle', '[\"gem\",\"bangle\"]', 0.80, NULL, '2026-04-28 16:26:57'),
(7, 'assets/uploads/temp/6c6c25533d02e4debf814ada18a27e30.jpg', 'device, lighter, bottle, container, object', '[\"device\",\"lighter\",\"bottle\",\"container\",\"object\"]', 0.80, NULL, '2026-04-28 16:27:28'),
(8, 'assets/uploads/temp/7cf6788c03e1a37a7be3ea7c45454c41.jpg', '7cf6788c03e1a37a7be3ea7c45454c41', '[\"7cf6788c03e1a37a7be3ea7c45454c41\"]', 0.80, NULL, '2026-05-08 03:00:02'),
(9, 'assets/uploads/temp/49237fb8313ed403806a1eff4a84f26a.jpg', '49237fb8313ed403806a1eff4a84f26a', '[\"49237fb8313ed403806a1eff4a84f26a\"]', 0.80, NULL, '2026-05-08 03:00:26'),
(10, 'assets/uploads/temp/ec7a6ffb318cdb549fcb2b1b2087b0dc.jpg', 'ec7a6ffb318cdb549fcb2b1b2087b0dc', '[\"ec7a6ffb318cdb549fcb2b1b2087b0dc\"]', 0.80, NULL, '2026-05-08 03:00:42'),
(11, 'assets/uploads/temp/894a67b5061c315a071b04adb216f99b.jpg', '894a67b5061c315a071b04adb216f99b', '[\"894a67b5061c315a071b04adb216f99b\"]', 0.80, NULL, '2026-05-08 03:03:06'),
(12, 'assets/uploads/temp/6880c25e6217d153e1707180c9b050f0.jpg', '6880c25e6217d153e1707180c9b050f0', '[\"6880c25e6217d153e1707180c9b050f0\"]', 0.80, NULL, '2026-05-08 03:03:27'),
(13, 'assets/uploads/temp/a6293e798d092508621d9d87ed68069a.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-10 13:20:51'),
(14, 'assets/uploads/temp/9b415019c873b0c3f292b55787d9c5e2.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-10 13:32:12'),
(15, 'assets/uploads/temp/3bf07547d4f2ff9635fbac3ba0c539e0.jpg', 'earbuds, electronics', '[\"earbuds\",\"electronics\"]', 0.80, NULL, '2026-05-10 13:33:00'),
(16, 'assets/uploads/temp/c4f1438d73f05931a47dad255cb663ae.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-10 13:33:49'),
(17, 'assets/uploads/temp/803dc6c587f8bedb87436e2c00ceb7e7.png', 'powerbank', '[\"powerbank\"]', 0.80, NULL, '2026-05-10 13:34:38'),
(18, 'assets/uploads/temp/f011c3144929dd9d10a2f13da1d115e6.jpg', 'device, lighter, bottle, container, object', '[\"device\",\"lighter\",\"bottle\",\"container\",\"object\"]', 0.80, NULL, '2026-05-10 13:34:57'),
(19, 'assets/uploads/temp/73453779e7085ad788b7b248721a405d.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-12 13:40:20'),
(20, 'assets/uploads/temp/7d6bc3ae3271e2bc20a173807d90fd8a.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-12 13:46:19'),
(21, 'assets/uploads/temp/b3111987dd2b2d056ebe066a44ca1602.jpg', 'envelope, container, message, device', '[\"envelope\",\"container\",\"message\",\"device\"]', 0.80, '[29,28,27,26,25]', '2026-05-12 13:55:20'),
(22, 'assets/uploads/temp/1678dc30517cb394f583d3edc8970c44.jpg', 'earbuds', '[\"earbuds\"]', 0.80, NULL, '2026-05-12 13:55:44'),
(23, 'assets/uploads/temp/3c5f9d0c8ba23ff3e00ddf32b4a612c6.jpg', 'device, lighter, metal', '[\"device\",\"lighter\",\"metal\"]', 0.80, '[29,28,27,26,25]', '2026-05-12 13:57:41'),
(24, 'assets/uploads/temp/2d7d927d53d90493aea9adccfff9be7a.jpg', 'device, lighter, bottle, container, object', '[\"device\",\"lighter\",\"bottle\",\"container\",\"object\"]', 0.80, NULL, '2026-05-12 14:21:49'),
(25, 'assets/uploads/temp/21df26a3e726482e2f8526c857263ec4.jpg', 'envelope, container', '[\"envelope\",\"container\"]', 0.80, NULL, '2026-05-12 14:22:21'),
(26, 'assets/uploads/temp/138a5bc1a8ce98dafe8879a4fb92d70a.jpg', 'device', '[\"device\"]', 0.80, NULL, '2026-05-12 14:25:19'),
(27, 'assets/uploads/temp/54e749eadda91ce287141c033dda98f7.jpg', 'device, lighter, bottle, container, object, plastic, toiletry, liquid, clean, spray', '[\"device\",\"lighter\",\"bottle\",\"container\",\"object\",\"plastic\",\"toiletry\",\"liquid\",\"clean\",\"spray\"]', 0.39, '[27,20,29,28,26]', '2026-05-12 14:53:14'),
(28, 'assets/uploads/temp/0c55f614a346eca1e394d3ff41b9357c.jpg', 'equipment, modem, electronic equipment, device, technology, radio, electronic, digital, mobile, data', '[\"equipment\",\"modem\",\"electronic equipment\",\"device\",\"technology\",\"radio\",\"electronic\",\"digital\",\"mobile\",\"data\"]', 0.48, '[24,23,29,28,27]', '2026-05-12 14:53:48'),
(29, 'assets/uploads/temp/f44cd679f02793b193d6eecaac4f887d.png', 'electronic equipment, modem, phone, telephone, equipment, mobile, technology, communication, hand, electronic', '[\"electronic equipment\",\"modem\",\"phone\",\"telephone\",\"equipment\",\"mobile\",\"technology\",\"communication\",\"hand\",\"electronic\"]', 1.00, '[23,28,27,26,25]', '2026-05-13 10:24:54');

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `item_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `brand` varchar(100) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `location` varchar(200) DEFAULT NULL,
  `date_found` datetime DEFAULT NULL,
  `status` enum('lost','found','returned','resolved') DEFAULT 'lost',
  `image_url` varchar(500) DEFAULT NULL,
  `image_tags` text DEFAULT NULL,
  `image_tags_updated` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reported_by` int(11) DEFAULT NULL,
  `found_location` varchar(200) DEFAULT NULL,
  `delivery_location` varchar(200) DEFAULT NULL,
  `reported_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`item_id`, `user_id`, `title`, `description`, `category`, `brand`, `color`, `location`, `date_found`, `status`, `image_url`, `image_tags`, `image_tags_updated`, `created_at`, `reported_by`, `found_location`, `delivery_location`, `reported_date`) VALUES
(20, 6, 'Black Bottle', 'Have sticker on it', 'Household', 'Tupperware', 'Black', NULL, '2026-04-07 12:00:00', 'returned', 'assets/uploads/69e114cca4a6c_1776358604.jpg', NULL, NULL, '2026-04-16 16:56:44', 6, '', 'Auxiliary Police and Security Office', '2026-04-16 16:56:44'),
(21, 7, 'Black wallet', 'Have several cards inside and ID card.', 'Wallet', 'Prada', 'Black', NULL, '2026-04-08 12:59:00', 'lost', 'assets/uploads/69e11572434fe_1776358770.jpg', NULL, NULL, '2026-04-16 16:59:30', 7, 'Fsktm MKP Level 1', '', '2026-04-16 16:59:30'),
(22, 6, 'Watch', '- Brown leather \r\n- Chronograph sub-dials\r\n- Roman numeral at 12 positions', 'Accessories', '', 'Brown', NULL, '2026-02-18 10:40:00', 'lost', 'assets/uploads/88b7cac1e95655897cd23176a701102f.png', NULL, NULL, '2026-04-26 14:43:53', 6, 'G3 Block E', '', '2026-04-26 14:43:53'),
(23, 8, 'Wireless Earbuds', 'In-ear earbuds with short stem design\r\nCompact oval-shaped charging case with flip lid\r\nLED indicator light on front of case', 'Electronics', 'Havit', 'Black', NULL, '2026-02-20 12:00:00', 'lost', 'assets/uploads/df9f59203a02334af7466682b20d573a.jpg', NULL, NULL, '2026-04-26 14:47:24', 8, 'Library Level 4', '', '2026-04-26 14:47:24'),
(24, 9, 'Powerbank', 'Rectangular shape with curved edges\r\nGlossy strip near display panel\r\n20000mah', 'Electronics', 'Pineng', 'Black', NULL, '2026-03-03 10:30:00', 'returned', 'assets/uploads/e80fcbde184754813c8450e9a0cccba7.jpg', NULL, NULL, '2026-04-26 14:53:02', 9, 'Library Level 1', 'Library Counter Level 1', '2026-04-26 14:53:02'),
(25, 10, 'Bracelet', 'Medium-length bracelet\r\nSlightly thick compared to standard chain bracelets', 'Jewelry', 'Pandora', 'Gold', NULL, '2026-03-11 13:00:00', 'found', 'assets/uploads/623ea23e3cff96d4083a8c2305a438c1.jpg', NULL, NULL, '2026-04-26 14:57:04', 10, 'FKEE Level 1', 'Auxiliary Police and Security Office', '2026-04-26 14:57:04'),
(26, 11, 'Pencil Case (Turtle Pattern)', 'Repeating pattern of cute green turtles with orange shells\r\nBright and playful design, easily recognizable\r\nNo visible brand logo', 'Books', '', 'Blue', NULL, '2026-04-01 12:00:00', 'lost', 'assets/uploads/91216e51f4dac9b5220bae3f3ebde3ae.png', NULL, NULL, '2026-04-26 15:02:41', 11, 'F2 Hall (Atas)', '', '2026-04-26 15:02:41'),
(27, 12, 'Water Bottle', 'Medium to large capacity bottle\r\nTall and slightly wide body\r\nHave name sticker on it', 'Household', 'Hydro Flask', 'Blue', NULL, '2026-03-10 16:10:00', 'lost', 'assets/uploads/761d704b5ae71883dbed45f47c75a710.jpg', NULL, NULL, '2026-04-26 15:07:08', 12, 'Library Level 4', '', '2026-04-26 15:07:08'),
(28, 17, 'Wallet', 'Beg telah lusuh', 'Bag', 'Coach', 'Pink', NULL, '2026-05-08 08:30:00', 'lost', 'assets/uploads/aff5b34dc2005be330245511683a0bfb.jpg', NULL, NULL, '2026-05-08 02:33:17', 17, 'MKP Level 1', '', '2026-05-08 02:33:17'),
(29, 17, 'Student Card', 'Own by DI2500332', 'Documents', '', '', NULL, '2026-05-08 15:34:00', 'returned', '', NULL, NULL, '2026-05-08 02:35:22', 17, 'Library Level 4', 'Security Office - Main Gate', '2026-05-08 02:35:22');

-- --------------------------------------------------------

--
-- Table structure for table `lost_reports`
--

CREATE TABLE `lost_reports` (
  `reportID` int(11) NOT NULL,
  `itemID` int(11) NOT NULL,
  `reporterID` int(11) NOT NULL,
  `report_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `lost_reports`
--

INSERT INTO `lost_reports` (`reportID`, `itemID`, `reporterID`, `report_date`) VALUES
(12, 21, 7, '2026-04-16 16:59:33'),
(13, 22, 6, '2026-04-26 14:43:59'),
(14, 23, 8, '2026-04-26 14:47:29'),
(15, 26, 11, '2026-04-26 15:02:46'),
(16, 27, 12, '2026-04-26 15:07:12'),
(17, 28, 17, '2026-05-08 02:33:21');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `notification_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `message` text DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `title` varchar(255) DEFAULT NULL,
  `type` varchar(50) DEFAULT 'info'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`notification_id`, `user_id`, `message`, `is_read`, `created_at`, `title`, `type`) VALUES
(12, 8, 'You have successfully reported a lost item: \'Apple Watch Pink Case\'.', 1, '2026-04-09 16:30:33', '🔍 Lost Item Reported', 'success'),
(13, 9, 'You have successfully reported a lost item: \'Black Small Wallet\'.', 0, '2026-04-09 16:35:16', '🔍 Lost Item Reported', 'success'),
(14, 10, 'You have successfully reported a found item: \'Power Bank Penang - Color Black\'.', 0, '2026-04-09 16:39:53', '📍 Found Item Reported', 'success'),
(15, 14, 'You have successfully reported a lost item: \'Water Bottle Pink Tupperware\'.', 1, '2026-04-09 16:47:22', '🔍 Lost Item Reported', 'success'),
(16, 15, 'You have successfully reported a found item: \'Watch\'.', 0, '2026-04-09 16:52:15', '📍 Found Item Reported', 'success'),
(17, 15, 'Your claim for \'Apple Watch Pink Case\' has been approved. ', 1, '2026-04-14 14:32:20', 'Claim Approved!', 'success'),
(19, 6, 'You have successfully reported a found item: \'Black Bottle\'.', 1, '2026-04-16 16:56:44', '📍 Found Item Reported', 'success'),
(20, 7, 'You have successfully reported a lost item: \'Black wallet\'.', 1, '2026-04-16 16:59:30', '🔍 Lost Item Reported', 'success'),
(21, 7, 'Congratulations! Your claim for \'Black Bottle\' has been approved.\n\n📍 Item can be collected at: Auxiliary Police and Security Office\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 1, '2026-04-18 10:11:32', '✅ Claim Approved!', 'success'),
(22, 6, 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Black Bottle\n👤 Claimed by: Anatashia Lenny\n📍 Item was kept at: Auxiliary Police and Security Office\n\nThank you for your honesty! 🎉', 1, '2026-04-18 10:11:36', '📦 Your Found Item Has Been Claimed!', 'success'),
(26, 6, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 1, '2026-04-21 07:09:53', 'System is under Maintenance', 'info'),
(27, 7, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 1, '2026-04-21 07:09:58', 'System is under Maintenance', 'info'),
(28, 8, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 1, '2026-04-21 07:10:04', 'System is under Maintenance', 'info'),
(29, 9, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:08', 'System is under Maintenance', 'info'),
(30, 10, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:15', 'System is under Maintenance', 'info'),
(31, 11, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:21', 'System is under Maintenance', 'info'),
(32, 12, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:25', 'System is under Maintenance', 'info'),
(33, 13, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 1, '2026-04-21 07:10:31', 'System is under Maintenance', 'info'),
(34, 14, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 1, '2026-04-21 07:10:37', 'System is under Maintenance', 'info'),
(35, 15, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:42', 'System is under Maintenance', 'info'),
(36, 16, 'Maintenance from 21 April 2026 at 6.00AM to 22 April 2026 at 12.00PM.', 0, '2026-04-21 07:10:48', 'System is under Maintenance', 'info'),
(37, 6, 'You have successfully reported a lost item: \'Watch\'.', 1, '2026-04-26 14:43:53', '🔍 Lost Item Reported', 'success'),
(38, 8, 'You have successfully reported a lost item: \'Wireless Earbuds\'.', 0, '2026-04-26 14:47:24', '🔍 Lost Item Reported', 'success'),
(39, 9, 'You have successfully reported a found item: \'Powerbank\'.', 0, '2026-04-26 14:53:02', '📍 Found Item Reported', 'success'),
(40, 10, 'You have successfully reported a found item: \'Bracelet\'.', 0, '2026-04-26 14:57:04', '📍 Found Item Reported', 'success'),
(41, 11, 'You have successfully reported a lost item: \'Pencil Case (Turtle Pattern)\'.', 0, '2026-04-26 15:02:41', '🔍 Lost Item Reported', 'success'),
(42, 12, 'You have successfully reported a lost item: \'Water Bottle\'.', 0, '2026-04-26 15:07:08', '🔍 Lost Item Reported', 'success'),
(43, 13, 'Congratulations! Your claim for \'Powerbank\' has been approved.\n\n📍 Item can be collected at: Library Counter Level 1\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 1, '2026-04-28 15:11:04', '✅ Claim Approved!', 'success'),
(44, 9, 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Powerbank\n👤 Claimed by: Charles Felix\n📍 Item was kept at: Library Counter Level 1\n\nThank you for your honesty! 🎉', 0, '2026-04-28 15:11:09', '📦 Your Found Item Has Been Claimed!', 'success'),
(45, 14, 'Congratulations! Your claim for \'Powerbank\' has been approved.\n\n📍 Item can be collected at: Library Counter Level 1\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 1, '2026-04-28 17:06:01', '✅ Claim Approved!', 'success'),
(46, 9, 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Powerbank\n👤 Claimed by: Steve Bdiq\n📍 Item was kept at: Library Counter Level 1\n\nThank you for your honesty! 🎉', 0, '2026-04-28 17:06:07', '📦 Your Found Item Has Been Claimed!', 'success'),
(47, 17, 'You have successfully reported a lost item: \'Wallet\'.', 0, '2026-05-08 02:33:17', '🔍 Lost Item Reported', 'success'),
(48, 17, 'You have successfully reported a found item: \'Student Card\'.', 0, '2026-05-08 02:35:22', '📍 Found Item Reported', 'success'),
(49, 6, 'Congratulations! Your claim for \'Student Card\' has been approved.\n\n📍 Item can be collected at: Security Office - Main Gate\n📅 Please bring your ID for verification.\n\nThank you for using Reclaim System!', 1, '2026-05-08 02:42:32', '✅ Claim Approved!', 'success'),
(50, 17, 'Good news! The item you reported as found has been claimed by the rightful owner.\n\n📌 Item: Student Card\n👤 Claimed by: Jody Adilla\n📍 Item was kept at: Security Office - Main Gate\n\nThank you for your honesty! 🎉', 0, '2026-05-08 02:42:36', '📦 Your Found Item Has Been Claimed!', 'success');

-- --------------------------------------------------------

--
-- Table structure for table `reclaim_transactions`
--

CREATE TABLE `reclaim_transactions` (
  `transactionID` int(11) NOT NULL,
  `claimID` int(11) NOT NULL,
  `itemID` int(11) NOT NULL,
  `approved_by` int(11) NOT NULL,
  `receipt_number` varchar(100) DEFAULT NULL,
  `status` enum('pending','completed','cancelled') DEFAULT 'pending',
  `transaction_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `completion_date` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `report_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `reporter_id` int(11) NOT NULL,
  `report_type` enum('lost','found') NOT NULL,
  `date_reported` date DEFAULT NULL,
  `is_resolved` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `search_history`
--

CREATE TABLE `search_history` (
  `searchID` int(11) NOT NULL,
  `userID` int(11) DEFAULT NULL,
  `search_term` varchar(255) DEFAULT NULL,
  `results_count` int(11) DEFAULT 0,
  `search_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `search_history`
--

INSERT INTO `search_history` (`searchID`, `userID`, `search_term`, `results_count`, `search_date`) VALUES
(1, 6, 'laptop', 1, '2026-04-08 09:47:38'),
(2, 6, 'card', 1, '2026-04-08 09:47:50'),
(3, 6, 'laptop', 1, '2026-04-08 10:53:02'),
(4, 6, 'wallet', 3, '2026-04-10 01:13:41'),
(5, 6, 'laptop', 0, '2026-04-26 10:44:06'),
(6, 6, 'bottle', 1, '2026-04-26 10:44:13'),
(7, 6, 'ec7a6ffb318cdb549fcb2b1b2087b0dc', 0, '2026-05-08 03:01:29'),
(8, 6, 'wallet', 1, '2026-05-08 03:01:45'),
(9, 6, 'wallet', 2, '2026-05-12 14:54:32'),
(10, 6, 'wallet', 2, '2026-05-12 14:54:41');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `notification_email` varchar(100) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','staff','admin') NOT NULL DEFAULT 'student',
  `student_staff_id` varchar(50) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `username` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `profile_image` varchar(500) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `email_notifications` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `name`, `email`, `notification_email`, `password`, `role`, `student_staff_id`, `department`, `created_at`, `last_login`, `username`, `phone`, `profile_image`, `is_active`, `email_notifications`) VALUES
(1, 'Administrator', 'admin@lostfound.com', NULL, '$2y$10$kbVHjOYYd1LzeXYnomq8vOGGE8Hy3z97u9KfEetylYMzBwY5RpMj.', 'admin', NULL, 'Auxiliary Police and Security Office (APSeM)', '2026-04-03 10:26:57', '2026-05-08 10:38:44', 'administrator', '601136591855', NULL, 1, 1),
(6, 'Jody Adilla', 'jodyadilla442@gmail.com', NULL, '$2y$10$36xKkfI4CbiDoPyL9YJ/1uonLjwItx.LSs3P34AIJZF3afCSr5py6', 'student', 'DI230141', 'Faculty of Science Computer and Information Technology (FSKTM)', '2026-04-08 09:27:04', '2026-05-13 19:29:19', 'Jody123', '01136591855', 'assets/uploads/profiles/f27487df5080dbf33602da50c02adf25.png', 1, 1),
(7, 'Anatashia Lenny', 'anatashia123@gmail.com', NULL, '$2y$10$sambXm9oTpf7fi9bVLGiKOo4BepTOq8ER1KtipFhBetWQbI64uD1y', 'student', 'DI230112', 'Faculty of Technology Management and Business (FPTP)', '2026-04-09 16:12:44', '2026-04-26 22:16:00', 'Ana', '01116445612', NULL, 1, 1),
(8, 'Jefri Nikol', 'jefrinikol@gmail.com', NULL, '$2y$10$9j0OLcGLECJpqkJmJUhh4.NZrCIAJT2hXhEzvINDPpRimjTpJHtGe', 'student', 'DI2300011', 'Faculty of Civil Engineering and Built Environment (FKAAB)', '2026-04-09 16:13:52', '2026-04-26 22:45:17', 'Jefri Nikol', '', 'assets/uploads/profiles/cac6d314c4adbe4fd724fb8db2310f9f.jpg', 1, 1),
(9, 'Vivian Eye Yee Hooi', 'vivianeye@gmail.com', NULL, '$2y$10$qU.OJDRic7jmooZM/u8uaO/YbIEt2m4cMbj9vRh3BfHS.va.kZ7Oi', 'student', 'DI2300024', 'Faculty of Science Computer and Information Technology (FSKTM)', '2026-04-09 16:15:16', '2026-04-26 22:49:33', 'Vivian Eye', '01110886387', 'assets/uploads/profiles/7f661ecd986eecd248577ccc59335073.jpg', 1, 1),
(10, 'Andrea Koliah', 'andreakoliah@gmail.com', NULL, '$2y$10$iart4lwW.LJl48/C8YGIP.25k8RVoKaih6liC/0ejeVR4FCnLup/G', 'student', 'DI230152', 'Faculty of Electric and Electronic Engineering (FKEE)', '2026-04-09 16:16:18', '2026-04-26 22:55:41', 'Andrea', '0128322300', 'assets/uploads/profiles/5d67c1f3d821026d42be04bd9508f8ba.jpg', 1, 1),
(11, 'Angelina Valentine', 'angelina@gmail.com', NULL, '$2y$10$HPCYxPjcqaHVtmoUndHhbubJ7/U6G3TrSkWEsXzdhUB/A1AiXACM6', 'student', 'AI230166', 'Faculty of Science Computer and Information Technology (FSKTM)', '2026-04-09 16:17:33', '2026-04-26 22:59:21', 'Angel', '0143963293', NULL, 1, 1),
(12, 'Joshua Mikail', 'joshua@gmail.com', NULL, '$2y$10$s4qD.sOnJ8SsQ9RLVRWD3uFgPZRy3tvOriPPdsJYvAdc0RvWUVvYi', 'student', 'AI230157', 'Faculty of Civil Engineering and Built Environment (FKAAB)', '2026-04-09 16:18:37', '2026-04-26 23:04:48', 'Joshua M', '0182500769', 'assets/uploads/profiles/c3fd746a859ba46d0dd4b5e5e67c966e.jpg', 1, 1),
(13, 'Charles Felix', 'charles@gmail.com', NULL, '$2y$10$A78M3DlnQ/RtUs999xVmL.U95gpChrmsqk5ynhK.OuBYlL94r8DuC', 'student', 'DI230211', 'Faculty of Applied Science and Technology (FAST)', '2026-04-09 16:19:42', '2026-04-29 00:59:27', 'Charles', '0136530691', NULL, 1, 1),
(14, 'Steve Bdiq', 'stevebdiq@gmail.com', NULL, '$2y$10$.ES6587dOy.HE1wDtcPjeeGOifkiNK03IrZA4GF806YedNLWS5rLC', 'staff', 'STF0051', 'Faculty of Mechanical and Manufacturing Engineering (FKMP)', '2026-04-09 16:21:00', '2026-04-29 01:06:40', 'Steve', '0178667049', NULL, 1, 1),
(15, 'Wety Agung', 'wety@gmail.com', NULL, '$2y$10$uoSYa3GYvugdV/k0De0.GuGl83u71r/M5Yms2UViB57GDM5xWNHhq', 'staff', 'ST0026', 'Faculty of Technical and Vocational Education (FPTV)', '2026-04-09 16:21:56', '2026-04-14 22:33:46', 'Wety', '0138187869', NULL, 1, 1),
(16, 'Siti Hajar', 'sitihajar@gmail.com', NULL, '$2y$10$eBOFN/yqssRVFS7IuodEpuWwihr7ce1lwubSswpjPICj4Wp1QPEV6', 'staff', 'ST0018', 'Faculty of Civil Engineering and Built Environment (FKAAB)', '2026-04-09 16:23:00', NULL, 'Hajar', '01135873736', NULL, 1, 1),
(17, 'nani', 'hanani@uthm.edu.my', NULL, '$2y$10$XX1x0g2Mi2Al6Bntfd0T5.dS5aIi1XJeH1cqHUygvBhXmUYINQLJu', 'student', '00008', 'Faculty of Science Computer and Information Technology (FSKTM)', '2026-05-08 02:28:01', '2026-05-08 10:29:58', 'naniComel', '0239', NULL, 1, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_signatures`
--
ALTER TABLE `admin_signatures`
  ADD PRIMARY KEY (`admin_user_id`);

--
-- Indexes for table `claim_requests`
--
ALTER TABLE `claim_requests`
  ADD PRIMARY KEY (`claim_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `claimant_id` (`claimant_id`),
  ADD KEY `verified_by` (`verified_by`);

--
-- Indexes for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD PRIMARY KEY (`log_id`);

--
-- Indexes for table `found_reports`
--
ALTER TABLE `found_reports`
  ADD PRIMARY KEY (`reportID`),
  ADD KEY `itemID` (`itemID`),
  ADD KEY `reporterID` (`reporterID`);

--
-- Indexes for table `image_analysis`
--
ALTER TABLE `image_analysis`
  ADD PRIMARY KEY (`analysis_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `items_ibfk_2` (`reported_by`);

--
-- Indexes for table `lost_reports`
--
ALTER TABLE `lost_reports`
  ADD PRIMARY KEY (`reportID`),
  ADD KEY `itemID` (`itemID`),
  ADD KEY `reporterID` (`reporterID`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `reclaim_transactions`
--
ALTER TABLE `reclaim_transactions`
  ADD PRIMARY KEY (`transactionID`),
  ADD UNIQUE KEY `receipt_number` (`receipt_number`),
  ADD KEY `claimID` (`claimID`),
  ADD KEY `itemID` (`itemID`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`report_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `reporter_id` (`reporter_id`);

--
-- Indexes for table `search_history`
--
ALTER TABLE `search_history`
  ADD PRIMARY KEY (`searchID`),
  ADD KEY `userID` (`userID`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `claim_requests`
--
ALTER TABLE `claim_requests`
  MODIFY `claim_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `email_logs`
--
ALTER TABLE `email_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT for table `found_reports`
--
ALTER TABLE `found_reports`
  MODIFY `reportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `image_analysis`
--
ALTER TABLE `image_analysis`
  MODIFY `analysis_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `lost_reports`
--
ALTER TABLE `lost_reports`
  MODIFY `reportID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `notification_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `reclaim_transactions`
--
ALTER TABLE `reclaim_transactions`
  MODIFY `transactionID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `report_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `search_history`
--
ALTER TABLE `search_history`
  MODIFY `searchID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `claim_requests`
--
ALTER TABLE `claim_requests`
  ADD CONSTRAINT `claim_requests_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `claim_requests_ibfk_2` FOREIGN KEY (`claimant_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `claim_requests_ibfk_3` FOREIGN KEY (`verified_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `found_reports`
--
ALTER TABLE `found_reports`
  ADD CONSTRAINT `found_reports_ibfk_1` FOREIGN KEY (`itemID`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `found_reports_ibfk_2` FOREIGN KEY (`reporterID`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `items_ibfk_2` FOREIGN KEY (`reported_by`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `lost_reports`
--
ALTER TABLE `lost_reports`
  ADD CONSTRAINT `lost_reports_ibfk_1` FOREIGN KEY (`itemID`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lost_reports_ibfk_2` FOREIGN KEY (`reporterID`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reclaim_transactions`
--
ALTER TABLE `reclaim_transactions`
  ADD CONSTRAINT `reclaim_transactions_ibfk_1` FOREIGN KEY (`claimID`) REFERENCES `claim_requests` (`claim_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reclaim_transactions_ibfk_2` FOREIGN KEY (`itemID`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reclaim_transactions_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `reports`
--
ALTER TABLE `reports`
  ADD CONSTRAINT `reports_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reports_ibfk_2` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `search_history`
--
ALTER TABLE `search_history`
  ADD CONSTRAINT `search_history_ibfk_1` FOREIGN KEY (`userID`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
