-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 06, 2026 at 06:43 AM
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
-- Database: `gymsync`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(10) UNSIGNED DEFAULT NULL,
  `details` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `entity_type`, `entity_id`, `details`, `ip_address`, `created_at`) VALUES
(99, 15, 'account_registered', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\",\"role\":\"student\"}', '::1', '2026-10-26 12:01:28'),
(100, 15, 'login', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\"}', '::1', '2026-10-26 12:01:28'),
(101, 15, 'reservation_submitted', 'reservation', 14, '{\"reference\":\"GYM-2026-592C7\",\"activity\":\"General Meeting\",\"date\":\"2026-10-27\",\"start\":\"08:00:00\",\"end\":\"16:00:00\"}', '::1', '2026-10-26 12:02:43'),
(102, 1, 'reservation_approved', 'reservation', 14, '{\"reference\":\"GYM-2026-592C7\",\"note\":\"\"}', '::1', '2026-10-26 12:03:19'),
(103, 15, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-10-26 12:03:42'),
(104, 16, 'account_registered', 'user', 16, '{\"email\":\"miggy@ctu.edu.ph\",\"role\":\"student\"}', '192.168.1.4', '2026-10-26 12:25:17'),
(105, 16, 'login', 'user', 16, '{\"email\":\"miggy@ctu.edu.ph\"}', '192.168.1.4', '2026-10-26 12:25:17'),
(106, 16, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '192.168.1.4', '2026-10-26 12:25:28'),
(107, 16, 'reservation_submitted', 'reservation', 15, '{\"reference\":\"GYM-2026-BE34B\",\"activity\":\"Meeting\",\"date\":\"2026-10-28\",\"start\":\"08:00:00\",\"end\":\"12:00:00\"}', '192.168.1.4', '2026-10-26 12:26:55'),
(108, 15, 'logout', 'user', 15, NULL, '::1', '2026-10-26 13:36:16'),
(109, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-03 10:03:23'),
(110, 1, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-11-03 10:04:57'),
(111, 1, 'reservation_rejected', 'reservation', 15, '{\"reference\":\"GYM-2026-BE34B\",\"reason\":\"iih\"}', '::1', '2026-11-03 10:05:19'),
(112, 1, 'logout', 'user', 1, NULL, '::1', '2026-11-03 10:12:04'),
(113, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-03 10:18:25'),
(114, 1, 'reservation_checked_in', 'reservation', 14, '{\"by\":\"Maria Santos\"}', '::1', '2026-11-03 10:19:44'),
(115, 1, 'report_exported', 'report', NULL, '{\"from\":\"2026-11-01\",\"to\":\"2026-11-03\",\"status\":\"\",\"event_type\":\"\",\"search\":\"\",\"records\":0,\"by\":\"Maria Santos\"}', '::1', '2026-11-03 10:20:28'),
(116, 1, 'settings_updated', 'settings', NULL, '{\"changed\":{\"opening_time\":{\"from\":\"06:00\",\"to\":\"07:00:00\"},\"closing_time\":{\"from\":\"22:00\",\"to\":\"22:00:00\"}},\"by\":\"Maria Santos\"}', '::1', '2026-11-03 10:22:11'),
(117, 1, 'user_password_reset', 'user', 15, NULL, '::1', '2026-11-03 10:25:03'),
(118, 15, 'login', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\"}', '::1', '2026-11-03 10:26:49'),
(119, 15, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-11-03 10:27:06'),
(120, 15, 'reservation_submitted', 'reservation', 16, '{\"reference\":\"GYM-2026-3DAD3\",\"activity\":\"Halloween Party\",\"date\":\"2026-11-05\",\"start\":\"08:00:00\",\"end\":\"10:00:00\"}', '::1', '2026-11-03 10:30:50'),
(121, 1, 'reservation_approved', 'reservation', 16, '{\"reference\":\"GYM-2026-3DAD3\",\"note\":\"no\"}', '::1', '2026-11-03 10:32:22'),
(122, 15, 'reschedule_requested', 'reservation', 16, '{\"reschedule_request_id\":3,\"new_date\":\"2026-11-06\",\"new_start\":\"08:00:00\",\"new_end\":\"10:00:00\",\"reason\":\"UHM WALA ALNG\"}', '::1', '2026-11-03 10:35:23'),
(123, 1, 'reschedule_rejected', 'reservation', 16, '{\"reschedule_request_id\":3,\"reason\":\"DILI KAY GAMITOM UGMA\"}', '::1', '2026-11-03 10:36:08'),
(124, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '127.0.0.1', '2026-11-03 20:47:53'),
(125, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '127.0.0.1', '2026-11-03 20:52:41'),
(126, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '127.0.0.1', '2026-11-03 20:52:55'),
(127, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:47:34'),
(128, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:47:47'),
(129, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:49:33'),
(130, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:49:48'),
(131, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:50:08'),
(132, NULL, 'login_failed', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\"}', '::1', '2026-11-06 13:51:02'),
(133, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:54:08'),
(134, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:54:50'),
(135, 17, 'account_registered', 'user', 17, '{\"email\":\"janeuwu@gmal.com\",\"role\":\"teacher\"}', '::1', '2026-11-06 13:57:08'),
(136, 17, 'login', 'user', 17, '{\"email\":\"janeuwu@gmal.com\"}', '::1', '2026-11-06 13:57:08'),
(137, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-06 13:59:07'),
(138, 17, 'logout', 'user', 17, NULL, '::1', '2026-11-06 14:03:30'),
(139, 17, 'login', 'user', 17, '{\"email\":\"janeuwu@gmal.com\"}', '::1', '2026-11-06 14:03:50'),
(140, NULL, 'login_failed', 'user', NULL, '{\"email\":\"admin@gymsync.local\"}', '::1', '2026-11-07 14:03:15'),
(141, NULL, 'login_failed', 'user', NULL, '{\"email\":\"admin@gymsync.local\"}', '::1', '2026-11-07 14:03:21'),
(142, NULL, 'login_failed', 'user', NULL, '{\"email\":\"admin@gymsync.local\"}', '::1', '2026-11-07 14:03:34'),
(143, NULL, 'login_failed', 'user', NULL, '{\"email\":\"admin@gymsync.local\"}', '::1', '2026-11-07 14:04:27'),
(144, NULL, 'login_failed', 'user', NULL, '{\"email\":\"admin@gymsync.local\"}', '::1', '2026-11-07 14:04:32'),
(145, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-07 14:04:57'),
(146, NULL, 'login_failed', 'user', NULL, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-11-07 14:08:17'),
(147, NULL, 'login_failed', 'user', NULL, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-11-07 14:08:29'),
(148, NULL, 'login_failed', 'user', NULL, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-11-07 14:16:25'),
(149, NULL, 'login_failed', 'user', NULL, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-11-07 14:16:28'),
(150, 18, 'login', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-11-07 14:18:31'),
(151, 18, 'logout', 'user', 18, NULL, '::1', '2026-11-07 14:19:29'),
(152, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-07 14:19:34'),
(153, 1, 'logout', 'user', 1, NULL, '::1', '2026-11-07 14:20:47'),
(154, 19, 'account_registered', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\",\"role\":\"visitor\"}', '::1', '2026-11-07 14:21:38'),
(155, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-11-07 14:21:38'),
(156, 19, 'logout', 'user', 19, NULL, '::1', '2026-11-07 14:21:41'),
(157, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-07 14:21:51'),
(158, 1, 'reminder_scan_run', 'system', NULL, NULL, '::1', '2026-11-07 14:23:28'),
(159, 1, 'logout', 'user', 1, NULL, '::1', '2026-11-07 14:32:44'),
(160, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-11-07 14:32:58'),
(161, 20, 'account_registered', 'user', 20, '{\"email\":\"danielceasar@gmail.com\",\"role\":\"teacher\"}', '::1', '2026-11-07 14:33:50'),
(162, 20, 'login', 'user', 20, '{\"email\":\"danielceasar@gmail.com\"}', '::1', '2026-11-07 14:33:50'),
(163, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-08 09:58:10'),
(164, 1, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-11-08 09:59:49'),
(165, 1, 'report_exported', 'report', NULL, '{\"from\":\"2026-11-01\",\"to\":\"2026-11-08\",\"status\":\"\",\"event_type\":\"\",\"search\":\"\",\"records\":1,\"by\":\"Maria Santos\"}', '::1', '2026-11-08 12:22:26'),
(166, 1, 'settings_updated', 'settings', NULL, '{\"changed\":{\"contact_phone\":{\"from\":\"(032) 000-0000\",\"to\":\"0983838383838\"}},\"by\":\"Maria Santos\"}', '::1', '2026-11-08 14:12:24'),
(167, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-08 22:10:47'),
(168, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-08 22:10:55'),
(169, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-08 22:11:09'),
(170, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 11:18:12'),
(171, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 11:18:39'),
(172, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 11:21:13'),
(173, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 11:21:30'),
(174, NULL, 'local_admin_password_reset', 'user', 1, '{\"reason\":\"local account recovery\"}', 'cli', '2026-11-30 11:23:28'),
(175, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 11:23:59'),
(176, 1, 'password_changed', 'user', 1, NULL, '::1', '2026-11-30 11:26:12'),
(177, 1, 'settings_updated', 'settings', NULL, '{\"changed\":[],\"by\":\"Maria Santos\"}', '::1', '2026-11-30 11:29:18'),
(178, 1, 'reminder_scan_run', 'system', NULL, NULL, '::1', '2026-11-30 12:00:27'),
(179, 1, 'logout', 'user', 1, NULL, '::1', '2026-11-30 12:04:16'),
(180, 21, 'account_registered', 'user', 21, '{\"email\":\"ayachu@gmail.com\",\"role\":\"visitor\"}', '::1', '2026-11-30 12:05:53'),
(181, 21, 'login', 'user', 21, '{\"email\":\"ayachu@gmail.com\"}', '::1', '2026-11-30 12:05:53'),
(182, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-11-30 12:16:27'),
(183, 1, 'user_status_changed', 'user', 19, '{\"from\":\"active\",\"to\":\"inactive\"}', '::1', '2026-11-30 12:17:57'),
(184, 1, 'settings_updated', 'settings', NULL, '{\"changed\":{\"gym_rules\":{\"from\":null,\"to\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}},\"by\":\"Maria Santos\"}', '::1', '2026-11-30 12:25:17'),
(185, 21, 'logout', 'user', 21, NULL, '::1', '2026-11-30 12:28:37'),
(186, NULL, 'login_failed', 'user', 21, '{\"email\":\"ayachu@gmail.com\"}', '::1', '2026-11-30 12:29:33'),
(187, 21, 'login', 'user', 21, '{\"email\":\"ayachu@gmail.com\"}', '::1', '2026-11-30 12:29:52'),
(188, 21, 'reservation_submitted', 'reservation', 17, '{\"reference\":\"GYM-2026-24628\",\"activity\":\"IT WEEK General Meeting\",\"date\":\"2026-12-17\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-11-30 12:30:30'),
(189, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:43:00'),
(190, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:43:12'),
(191, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:43:21'),
(192, 1, 'user_password_reset', 'user', 19, NULL, '::1', '2026-12-03 20:44:46'),
(193, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-03 20:44:49'),
(194, NULL, 'login_blocked_inactive', 'user', 19, NULL, '::1', '2026-12-03 20:44:58'),
(195, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:45:16'),
(196, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:45:23'),
(197, 1, 'user_status_changed', 'user', 19, '{\"from\":\"inactive\",\"to\":\"active\"}', '::1', '2026-12-03 20:45:31'),
(198, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-03 20:45:34'),
(199, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 20:45:41'),
(200, 19, 'reservation_submitted', 'reservation', 18, '{\"reference\":\"GYM-2026-5EECE\",\"activity\":\"Meeting\",\"date\":\"2026-12-04\",\"start\":\"09:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-03 20:46:19'),
(201, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-03 20:46:22'),
(202, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 20:46:31'),
(203, 1, 'reservation_approved', 'reservation', 18, '{\"reference\":\"GYM-2026-5EECE\",\"note\":\"asjxydg\"}', '::1', '2026-12-03 20:46:47'),
(204, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-03 21:06:23'),
(205, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:06:29'),
(206, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-03 21:06:58'),
(207, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 21:07:06'),
(208, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-03 21:07:14'),
(209, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:07:21'),
(210, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:07:32'),
(211, 19, 'reservation_submitted', 'reservation', 19, '{\"reference\":\"GYM-2026-45DE3\",\"activity\":\"testing\",\"date\":\"2026-12-07\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-03 21:07:57'),
(212, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-03 21:08:00'),
(213, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 21:08:09'),
(214, 1, 'reservation_approved', 'reservation', 19, '{\"reference\":\"GYM-2026-45DE3\",\"note\":\"asdxadewefrdw\"}', '::1', '2026-12-03 21:08:23'),
(215, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-03 21:13:36'),
(216, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:13:43'),
(217, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:13:51'),
(218, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-03 21:14:02'),
(219, 19, 'reservation_submitted', 'reservation', 20, '{\"reference\":\"GYM-2026-1336F\",\"activity\":\"dance palabas\",\"date\":\"2026-12-04\",\"start\":\"12:00:00\",\"end\":\"13:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-03 21:14:41'),
(220, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-03 21:14:48'),
(221, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-03 21:15:04'),
(222, 1, 'reservation_approved', 'reservation', 20, '{\"reference\":\"GYM-2026-1336F\",\"note\":\"dlkweuhdsyusgxywe\"}', '::1', '2026-12-03 21:15:31'),
(223, NULL, 'login_failed', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\"}', '::1', '2026-12-04 11:01:24'),
(224, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 11:02:08'),
(225, 1, 'reminder_scan_run', 'system', NULL, NULL, '::1', '2026-12-04 11:02:27'),
(226, 1, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:02:35'),
(227, 1, 'user_status_changed', 'user', 16, '{\"from\":\"active\",\"to\":\"inactive\"}', '::1', '2026-12-04 11:03:53'),
(228, 1, 'user_password_reset', 'user', 15, NULL, '::1', '2026-12-04 11:04:19'),
(229, 15, 'login', 'user', 15, '{\"email\":\"dinoymegan40@gmail.com\"}', '::1', '2026-12-04 11:04:33'),
(230, 15, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:04:54'),
(231, 15, 'reservation_submitted', 'reservation', 21, '{\"reference\":\"GYM-2026-A0770\",\"activity\":\"General Meeting\",\"date\":\"2026-12-05\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-04 11:05:25'),
(232, 1, 'reservation_approved', 'reservation', 21, '{\"reference\":\"GYM-2026-A0770\",\"note\":\"ok\"}', '::1', '2026-12-04 11:06:12'),
(233, 1, 'reservation_cancelled', 'reservation', 21, '{\"reference\":\"GYM-2026-A0770\",\"reason\":\"naa diay mogamit sorry\",\"closed_reschedule_requests\":0}', '::1', '2026-12-04 11:07:33'),
(234, 15, 'reservation_submitted', 'reservation', 22, '{\"reference\":\"GYM-2026-ADC62\",\"activity\":\"General Meeting\",\"date\":\"2026-12-05\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-04 11:08:53'),
(235, 1, 'reservation_rejected', 'reservation', 22, '{\"reference\":\"GYM-2026-ADC62\",\"reason\":\"nope\"}', '::1', '2026-12-04 11:09:04'),
(236, 15, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:10:24'),
(237, 1, 'reservation_rejected', 'reservation', 17, '{\"reference\":\"GYM-2026-24628\",\"reason\":\"wa\"}', '::1', '2026-12-04 11:12:30'),
(238, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-04 11:13:04'),
(239, 22, 'account_registered', 'user', 22, '{\"email\":\"dinoymegann@gmail.com\",\"role\":\"student\"}', '::1', '2026-12-04 11:15:49'),
(240, 22, 'login', 'user', 22, '{\"email\":\"dinoymegann@gmail.com\"}', '::1', '2026-12-04 11:15:49'),
(241, 22, 'reservation_submitted', 'reservation', 23, '{\"reference\":\"GYM-2026-94DA1\",\"activity\":\"Wedding\",\"date\":\"2026-12-05\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-04 11:17:14'),
(242, 22, 'reschedule_requested', 'reservation', 23, '{\"reschedule_request_id\":4,\"new_date\":\"2026-12-25\",\"new_start\":\"08:00:00\",\"new_end\":\"10:00:00\",\"reason\":\"basat aysig pangutana\"}', '::1', '2026-12-04 11:18:02'),
(243, 15, 'logout', 'user', 15, NULL, '::1', '2026-12-04 11:18:46'),
(244, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 11:19:10'),
(245, 1, 'reservation_rejected', 'reservation', 23, '{\"reference\":\"GYM-2026-94DA1\",\"reason\":\"dili pwede\"}', '::1', '2026-12-04 11:19:26'),
(246, 1, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:21:24'),
(247, 22, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:24:19'),
(248, 22, 'logout', 'user', 22, NULL, '::1', '2026-12-04 11:27:16'),
(249, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 11:27:23'),
(250, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-04 11:27:47'),
(251, NULL, 'login_failed', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-12-04 11:29:55'),
(252, NULL, 'login_failed', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-12-04 11:30:12'),
(253, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 11:30:21'),
(254, 1, 'report_exported', 'report', NULL, '{\"from\":\"2026-12-01\",\"to\":\"2026-12-04\",\"status\":\"\",\"event_type\":\"\",\"search\":\"\",\"records\":2,\"by\":\"Maria Santos\"}', '::1', '2026-12-04 11:31:36'),
(255, 1, 'report_exported', 'report', NULL, '{\"from\":\"2026-11-01\",\"to\":\"2026-11-30\",\"status\":\"\",\"event_type\":\"\",\"search\":\"\",\"records\":1,\"by\":\"Maria Santos\"}', '::1', '2026-12-04 11:33:27'),
(256, 1, 'user_password_reset', 'user', 18, NULL, '::1', '2026-12-04 11:34:33'),
(257, NULL, 'login_failed', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-12-04 11:35:08'),
(258, NULL, 'login_failed', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-12-04 11:35:28'),
(259, 1, 'user_password_reset', 'user', 18, NULL, '::1', '2026-12-04 11:35:53'),
(260, 18, 'login', 'user', 18, '{\"email\":\"gymadmin@gymsync.local\"}', '::1', '2026-12-04 11:36:01'),
(261, 18, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 11:36:20'),
(262, 18, 'logout', 'user', 18, NULL, '::1', '2026-12-04 11:37:48'),
(263, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 11:41:23'),
(264, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-04 11:43:24'),
(265, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 19:50:38'),
(266, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-04 19:51:30'),
(267, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-04 19:51:38'),
(268, 19, 'notifications_marked_read', 'notification', NULL, '{\"scope\":\"all\"}', '::1', '2026-12-04 19:51:44'),
(269, 19, 'reservation_submitted', 'reservation', 24, '{\"reference\":\"GYM-2026-A6BFE\",\"activity\":\"Meeting\",\"date\":\"2026-12-14\",\"start\":\"08:00:00\",\"end\":\"10:00:00\",\"gym_rules_acknowledged\":true,\"gym_rules_snapshot\":\"*Use the gym only during your approved reservation schedule.\\r\\n*Follow gym staff instructions and respect other gym users.\\r\\n*Handle gym equipment carefully and return it after use.\\r\\n*Keep the facility clean and dispose of waste properly.\\r\\n*Wear appropriate sports attire and footwear for your activity.\\r\\n*Report damaged equipment or safety concerns to gym staff promptly.\"}', '::1', '2026-12-04 19:52:27'),
(270, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-04 19:52:29'),
(271, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-04 19:52:35'),
(272, 1, 'reservation_approved', 'reservation', 24, '{\"reference\":\"GYM-2026-A6BFE\",\"note\":\"\"}', '::1', '2026-12-04 19:52:53'),
(273, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 19:56:27'),
(274, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 19:56:37'),
(276, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-05 20:06:37'),
(277, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:06:58'),
(279, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:07:45'),
(280, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 20:09:38'),
(282, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-05 20:10:36'),
(283, NULL, 'login_failed', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:10:46'),
(284, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:10:51'),
(287, 1, 'block_created', 'block', 3, '{\"title\":\"AC CLEANING\",\"start_date\":\"2026-12-14\",\"end_date\":\"2026-12-16\",\"start_time\":null,\"end_time\":null}', '::1', '2026-12-05 20:17:39'),
(288, 1, 'block_affected_reservations', 'block', 3, '{\"reservation_ids\":[24],\"count\":1}', '::1', '2026-12-05 20:17:39'),
(289, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:17:42'),
(290, NULL, 'login_failed', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 20:17:50'),
(291, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 20:18:04'),
(292, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-05 20:19:06'),
(293, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:19:16'),
(294, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:22:57'),
(295, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 20:23:36'),
(297, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-05 20:24:59'),
(298, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:25:14'),
(300, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:25:35'),
(301, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:25:50'),
(303, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:26:57'),
(304, 19, 'login', 'user', 19, '{\"email\":\"donutdunkin531@gmail.com\"}', '::1', '2026-12-05 20:27:05'),
(306, 19, 'logout', 'user', 19, NULL, '::1', '2026-12-05 20:27:56'),
(307, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:28:03'),
(308, 1, 'block_created', 'block', 4, '{\"title\":\"limpyo floor\",\"start_date\":\"2026-12-17\",\"end_date\":\"2026-12-17\",\"start_time\":null,\"end_time\":null}', '::1', '2026-12-05 20:28:44'),
(309, 1, 'block_affected_reservations', 'block', 4, '{\"reservation_ids\":[28],\"count\":1,\"cancelled_approved\":0}', '::1', '2026-12-05 20:28:44'),
(310, 1, 'block_deleted', 'block', 4, '{\"title\":\"limpyo floor\",\"start_date\":\"2026-12-17\",\"end_date\":\"2026-12-17\"}', '::1', '2026-12-05 20:29:40'),
(312, 1, 'block_updated', 'block', 3, '{\"title\":\"AC CLEANING\",\"start_date\":\"2026-12-17\",\"end_date\":\"2026-12-17\",\"start_time\":null,\"end_time\":null}', '::1', '2026-12-05 20:30:09'),
(314, 1, 'block_affected_reservations', 'block', 3, '{\"reservation_ids\":[28],\"count\":1,\"cancelled_approved\":1}', '::1', '2026-12-05 20:30:13'),
(315, 1, 'test_email_sent', 'settings', NULL, '{\"recipient\":\"donutdunkin531@gmail.com\",\"ok\":true,\"by\":\"Maria Santos\"}', '::1', '2026-12-05 20:36:05'),
(316, 1, 'logout', 'user', 1, NULL, '::1', '2026-12-05 20:41:01'),
(317, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-05 20:41:18'),
(318, 1, 'reservation_cancelled', 'reservation', 24, '{\"reference\":\"GYM-2026-A6BFE\",\"reason\":\"due to bad weather, roof is broken.\",\"closed_reschedule_requests\":0}', '::1', '2026-12-05 20:41:53'),
(319, 1, 'login', 'user', 1, '{\"email\":\"sysadmin@gymsync.local\"}', '::1', '2026-12-06 10:55:46');

-- --------------------------------------------------------

--
-- Table structure for table `blocked_periods`
--

CREATE TABLE `blocked_periods` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `reason` text DEFAULT NULL,
  `created_by` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blocked_periods`
--

INSERT INTO `blocked_periods` (`id`, `title`, `start_date`, `end_date`, `start_time`, `end_time`, `reason`, `created_by`, `created_at`, `updated_at`) VALUES
(3, 'AC CLEANING', '2026-12-17', '2026-12-17', NULL, NULL, 'LIMPYOHAN ANG AC', 1, '2026-12-05 20:17:39', '2026-12-05 20:30:09');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(160) NOT NULL,
  `message` text NOT NULL,
  `type` enum('info','success','warning','danger') NOT NULL DEFAULT 'info',
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `message`, `type`, `link`, `is_read`, `read_at`, `created_at`) VALUES
(71, 15, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gym-sync/index.php', 1, '2026-10-26 12:01:32', '2026-10-26 12:01:28'),
(72, 1, 'New user registered', 'Megan Dinoy created a Student account using dinoymegan40@gmail.com.', 'info', '/xampp/gym-sync/admin/users.php', 1, '2026-10-26 12:04:03', '2026-10-26 12:01:28'),
(73, 15, 'Reservation request received', 'Your request GYM-2026-592C7 for General Meeting on Oct 27, 2026 is now pending review.', 'info', '/xampp/gym-sync/reservation_detail.php?id=14', 1, '2026-10-26 12:02:47', '2026-10-26 12:02:43'),
(74, 1, 'New reservation request', 'Megan Dinoy submitted General Meeting on Oct 27, 2026 (— – 4:00 PM).', 'info', '/xampp/gym-sync/admin/reservation_view.php?id=14', 1, '2026-10-26 12:04:02', '2026-10-26 12:02:43'),
(75, 15, 'Reservation approved', 'Your reservation GYM-2026-592C7 for General Meeting on Oct 27, 2026 has been approved.', 'success', '/xampp/gym-sync/reservation_detail.php?id=14', 1, '2026-10-26 12:03:42', '2026-10-26 12:03:19'),
(76, 15, 'Upcoming gym reservation', 'Reminder: General Meeting (GYM-2026-592C7) is scheduled for Oct 27, 2026 at —.', 'info', '/xampp/gym-sync/reservation_detail.php?id=14', 1, '2026-10-26 12:03:42', '2026-10-26 12:03:23'),
(77, 16, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gym-sync/index.php', 1, '2026-10-26 12:25:28', '2026-10-26 12:25:17'),
(78, 1, 'New user registered', 'Miggy DEE created a Student account using miggy@ctu.edu.ph.', 'info', '/xampp/gym-sync/admin/users.php', 1, '2026-11-03 10:04:57', '2026-10-26 12:25:17'),
(79, 16, 'Reservation request received', 'Your request GYM-2026-BE34B for Meeting on Oct 28, 2026 is now pending review.', 'info', '/xampp/gym-sync/reservation_detail.php?id=15', 0, NULL, '2026-10-26 12:26:55'),
(80, 1, 'New reservation request', 'Miggy DEE submitted Meeting on Oct 28, 2026 (— – 12:00 PM).', 'info', '/xampp/gym-sync/admin/reservation_view.php?id=15', 1, '2026-11-03 10:04:54', '2026-10-26 12:26:55'),
(81, 16, 'Reservation rejected', 'Your reservation GYM-2026-BE34B for Meeting was not approved. Reason: iih', 'danger', '/xampp/gym-sync/reservation_detail.php?id=15', 0, NULL, '2026-11-03 10:05:19'),
(82, 15, 'Reservation check-in recorded', 'Your attendance for GYM-2026-592C7 (General Meeting) has been recorded.', 'success', '/xampp/gym-sync/reservation_detail.php?id=14', 1, '2026-11-03 10:27:05', '2026-11-03 10:19:44'),
(83, 15, 'Your password was reset', 'A system administrator reset the password for your GymSync account. Sign in with the new password provided to you.', 'warning', NULL, 1, '2026-11-03 10:27:06', '2026-11-03 10:25:03'),
(84, 15, 'Reservation request received', 'Your request GYM-2026-3DAD3 for Halloween Party on Nov 5, 2026 is now pending review.', 'info', '/xampp/gym-sync/reservation_detail.php?id=16', 1, '2026-11-03 10:31:27', '2026-11-03 10:30:50'),
(85, 1, 'New reservation request', 'Megan Dinoy submitted Halloween Party on Nov 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gym-sync/admin/reservation_view.php?id=16', 1, '2026-11-03 10:32:27', '2026-11-03 10:30:50'),
(86, 15, 'Reservation approved', 'Your reservation GYM-2026-3DAD3 for Halloween Party on Nov 5, 2026 has been approved.', 'success', '/xampp/gym-sync/reservation_detail.php?id=16', 1, '2026-11-03 10:36:46', '2026-11-03 10:32:22'),
(87, 1, 'Schedule change requested', 'Megan Dinoy requested a new schedule for GYM-2026-3DAD3: Nov 6, 2026 at — – 10:00 AM.', 'warning', '/xampp/gym-sync/admin/reservation_view.php?id=16', 1, '2026-11-03 10:36:14', '2026-11-03 10:35:23'),
(88, 15, 'Schedule change rejected', 'Your requested schedule change for GYM-2026-3DAD3 was rejected. Reason: DILI KAY GAMITOM UGMA', 'danger', '/xampp/gym-sync/reservation_detail.php?id=16', 1, '2026-11-03 10:36:43', '2026-11-03 10:36:08'),
(89, 17, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gym-sync/index.php', 1, '2026-11-06 14:01:07', '2026-11-06 13:57:08'),
(90, 1, 'New user registered', 'Jane Doe created a Faculty account using janeuwu@gmal.com.', 'info', '/xampp/gym-sync/admin/users.php', 1, '2026-11-08 09:59:49', '2026-11-06 13:57:08'),
(91, 19, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gymsync-main/index.php', 1, '2026-12-04 19:51:44', '2026-11-07 14:21:38'),
(92, 1, 'New user registered', 'Bea Stall created a Visitor account using donutdunkin531@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-11-08 09:59:49', '2026-11-07 14:21:38'),
(93, 18, 'New user registered', 'Bea Stall created a Visitor account using donutdunkin531@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-12-04 11:36:20', '2026-11-07 14:21:38'),
(94, 20, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gymsync-main/index.php', 0, NULL, '2026-11-07 14:33:50'),
(95, 1, 'New user registered', 'Daniel Mercedes created a Faculty account using danielceasar@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-11-08 09:59:49', '2026-11-07 14:33:50'),
(96, 18, 'New user registered', 'Daniel Mercedes created a Faculty account using danielceasar@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-12-04 11:36:20', '2026-11-07 14:33:50'),
(97, 21, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gymsync-main/index.php', 1, '2026-11-30 12:05:58', '2026-11-30 12:05:53'),
(98, 1, 'New user registered', 'Aya Chu created a Visitor account using ayachu@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-11-30 12:17:09', '2026-11-30 12:05:53'),
(99, 18, 'New user registered', 'Aya Chu created a Visitor account using ayachu@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-12-04 11:36:20', '2026-11-30 12:05:53'),
(100, 19, 'Account status updated', 'Your GymSync account has been deactivated by a system administrator.', 'warning', NULL, 1, '2026-12-04 19:51:44', '2026-11-30 12:17:57'),
(101, 21, 'Reservation request received', 'Your request GYM-2026-24628 for IT WEEK General Meeting on Dec 17, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=17', 1, '2026-11-30 12:30:34', '2026-11-30 12:30:30'),
(102, 1, 'New reservation request', 'Aya Chu submitted IT WEEK General Meeting on Dec 17, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=17', 1, '2026-12-04 11:02:35', '2026-11-30 12:30:30'),
(103, 18, 'New reservation request', 'Aya Chu submitted IT WEEK General Meeting on Dec 17, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=17', 1, '2026-12-04 11:36:20', '2026-11-30 12:30:30'),
(104, 19, 'Your password was reset', 'A system administrator reset the password for your GymSync account. Sign in with the new password provided to you.', 'warning', NULL, 1, '2026-12-04 19:51:44', '2026-12-03 20:44:46'),
(105, 19, 'Account status updated', 'Your GymSync account has been reactivated by a system administrator.', 'success', NULL, 1, '2026-12-04 19:51:44', '2026-12-03 20:45:31'),
(106, 19, 'Reservation request received', 'Your request GYM-2026-5EECE for Meeting on Dec 4, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=18', 1, '2026-12-04 19:51:44', '2026-12-03 20:46:19'),
(107, 1, 'New reservation request', 'Bea Stall submitted Meeting on Dec 4, 2026 (9:00 AM – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=18', 1, '2026-12-04 11:02:35', '2026-12-03 20:46:19'),
(108, 18, 'New reservation request', 'Bea Stall submitted Meeting on Dec 4, 2026 (9:00 AM – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=18', 1, '2026-12-04 11:36:20', '2026-12-03 20:46:19'),
(109, 19, 'Reservation approved', 'Your reservation GYM-2026-5EECE for Meeting on Dec 4, 2026 has been approved.', 'success', '/xampp/gymsync-main/reservation_detail.php?id=18', 1, '2026-12-04 19:51:44', '2026-12-03 20:46:47'),
(110, 19, 'Upcoming gym reservation', 'Reminder: Meeting (GYM-2026-5EECE) is scheduled for Dec 4, 2026 at 9:00 AM.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=18', 1, '2026-12-04 19:51:44', '2026-12-03 21:06:29'),
(111, 19, 'Reservation request received', 'Your request GYM-2026-45DE3 for testing on Dec 7, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=19', 1, '2026-12-04 19:51:44', '2026-12-03 21:07:57'),
(112, 1, 'New reservation request', 'Bea Stall submitted testing on Dec 7, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=19', 1, '2026-12-04 11:02:35', '2026-12-03 21:07:57'),
(113, 18, 'New reservation request', 'Bea Stall submitted testing on Dec 7, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=19', 1, '2026-12-04 11:36:20', '2026-12-03 21:07:57'),
(114, 19, 'Reservation approved', 'Your reservation GYM-2026-45DE3 for testing on Dec 7, 2026 has been approved.', 'success', '/xampp/gymsync-main/reservation_detail.php?id=19', 1, '2026-12-04 19:51:44', '2026-12-03 21:08:23'),
(115, 19, 'Reservation request received', 'Your request GYM-2026-1336F for dance palabas on Dec 4, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=20', 1, '2026-12-04 19:51:44', '2026-12-03 21:14:41'),
(116, 1, 'New reservation request', 'Bea Stall submitted dance palabas on Dec 4, 2026 (12:00 PM – 1:00 PM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=20', 1, '2026-12-04 11:02:35', '2026-12-03 21:14:41'),
(117, 18, 'New reservation request', 'Bea Stall submitted dance palabas on Dec 4, 2026 (12:00 PM – 1:00 PM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=20', 1, '2026-12-04 11:36:20', '2026-12-03 21:14:41'),
(118, 19, 'Reservation approved', 'Your reservation GYM-2026-1336F for dance palabas on Dec 4, 2026 has been approved.', 'success', '/xampp/gymsync-main/reservation_detail.php?id=20', 1, '2026-12-04 19:51:44', '2026-12-03 21:15:31'),
(119, 19, 'Upcoming gym reservation', 'Reminder: dance palabas (GYM-2026-1336F) is scheduled for Dec 4, 2026 at 12:00 PM.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=20', 1, '2026-12-04 19:51:44', '2026-12-04 11:02:08'),
(120, 16, 'Account status updated', 'Your GymSync account has been deactivated by a system administrator.', 'warning', NULL, 0, NULL, '2026-12-04 11:03:53'),
(121, 15, 'Your password was reset', 'A system administrator reset the password for your GymSync account. Sign in with the new password provided to you.', 'warning', NULL, 1, '2026-12-04 11:04:54', '2026-12-04 11:04:19'),
(122, 15, 'Reservation request received', 'Your request GYM-2026-A0770 for General Meeting on Dec 5, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=21', 1, '2026-12-04 11:05:56', '2026-12-04 11:05:25'),
(123, 1, 'New reservation request', 'Megan Dinoy submitted General Meeting on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=21', 1, '2026-12-04 11:21:24', '2026-12-04 11:05:25'),
(124, 18, 'New reservation request', 'Megan Dinoy submitted General Meeting on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=21', 1, '2026-12-04 11:36:20', '2026-12-04 11:05:25'),
(125, 15, 'Reservation approved', 'Your reservation GYM-2026-A0770 for General Meeting on Dec 5, 2026 has been approved.', 'success', '/xampp/gymsync-main/reservation_detail.php?id=21', 1, '2026-12-04 11:10:24', '2026-12-04 11:06:12'),
(126, 15, 'Reservation cancelled', 'Your reservation GYM-2026-A0770 for General Meeting on Dec 5, 2026 has been cancelled by an administrator. Reason: naa diay mogamit sorry', 'warning', '/xampp/gymsync-main/reservation_detail.php?id=21', 1, '2026-12-04 11:10:24', '2026-12-04 11:07:33'),
(127, 15, 'Reservation request received', 'Your request GYM-2026-ADC62 for General Meeting on Dec 5, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=22', 1, '2026-12-04 11:10:24', '2026-12-04 11:08:53'),
(128, 1, 'New reservation request', 'Megan Dinoy submitted General Meeting on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=22', 1, '2026-12-04 11:12:11', '2026-12-04 11:08:53'),
(129, 18, 'New reservation request', 'Megan Dinoy submitted General Meeting on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=22', 1, '2026-12-04 11:36:20', '2026-12-04 11:08:53'),
(130, 15, 'Reservation rejected', 'Your reservation GYM-2026-ADC62 for General Meeting was not approved. Reason: nope', 'danger', '/xampp/gymsync-main/reservation_detail.php?id=22', 1, '2026-12-04 11:10:24', '2026-12-04 11:09:04'),
(131, 21, 'Reservation rejected', 'Your reservation GYM-2026-24628 for IT WEEK General Meeting was not approved. Reason: wa', 'danger', '/xampp/gymsync-main/reservation_detail.php?id=17', 0, NULL, '2026-12-04 11:12:30'),
(132, 22, 'Welcome to GymSync', 'Your account is ready. You can now check gym availability and submit reservation requests.', 'success', '/xampp/gymsync-main/index.php', 1, '2026-12-04 11:16:15', '2026-12-04 11:15:49'),
(133, 1, 'New user registered', 'Myles Dinoy created a Student account using dinoymegann@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-12-04 11:21:24', '2026-12-04 11:15:49'),
(134, 18, 'New user registered', 'Myles Dinoy created a Student account using dinoymegann@gmail.com.', 'info', '/xampp/gymsync-main/admin/users.php', 1, '2026-12-04 11:36:20', '2026-12-04 11:15:49'),
(135, 22, 'Reservation request received', 'Your request GYM-2026-94DA1 for Wedding on Dec 5, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=23', 1, '2026-12-04 11:24:19', '2026-12-04 11:17:14'),
(136, 1, 'New reservation request', 'Myles Dinoy submitted Wedding on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=23', 1, '2026-12-04 11:21:24', '2026-12-04 11:17:14'),
(137, 18, 'New reservation request', 'Myles Dinoy submitted Wedding on Dec 5, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=23', 1, '2026-12-04 11:36:20', '2026-12-04 11:17:14'),
(138, 1, 'Schedule change requested', 'Myles Dinoy requested a new schedule for GYM-2026-94DA1: Dec 25, 2026 at — – 10:00 AM.', 'warning', '/xampp/gymsync-main/admin/reservation_view.php?id=23', 1, '2026-12-04 11:19:16', '2026-12-04 11:18:02'),
(139, 18, 'Schedule change requested', 'Myles Dinoy requested a new schedule for GYM-2026-94DA1: Dec 25, 2026 at — – 10:00 AM.', 'warning', '/xampp/gymsync-main/admin/reservation_view.php?id=23', 1, '2026-12-04 11:36:20', '2026-12-04 11:18:02'),
(140, 22, 'Reservation rejected', 'Your reservation GYM-2026-94DA1 for Wedding was not approved. Reason: dili pwede', 'danger', '/xampp/gymsync-main/reservation_detail.php?id=23', 1, '2026-12-04 11:24:19', '2026-12-04 11:19:26'),
(141, 18, 'Your password was reset', 'A system administrator reset the password for your GymSync account. Sign in with the new password provided to you.', 'warning', NULL, 1, '2026-12-04 11:36:20', '2026-12-04 11:34:33'),
(142, 18, 'Your password was reset', 'A system administrator reset the password for your GymSync account. Sign in with the new password provided to you.', 'warning', NULL, 1, '2026-12-04 11:36:20', '2026-12-04 11:35:53'),
(143, 19, 'Reservation request received', 'Your request GYM-2026-A6BFE for Meeting on Dec 14, 2026 is now pending review.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=24', 0, NULL, '2026-12-04 19:52:27'),
(144, 1, 'New reservation request', 'Bea Stall submitted Meeting on Dec 14, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=24', 0, NULL, '2026-12-04 19:52:27'),
(145, 18, 'New reservation request', 'Bea Stall submitted Meeting on Dec 14, 2026 (— – 10:00 AM).', 'info', '/xampp/gymsync-main/admin/reservation_view.php?id=24', 0, NULL, '2026-12-04 19:52:27'),
(146, 19, 'Reservation approved', 'Your reservation GYM-2026-A6BFE for Meeting on Dec 14, 2026 has been approved.', 'success', '/xampp/gymsync-main/reservation_detail.php?id=24', 0, NULL, '2026-12-04 19:52:53'),
(156, 19, 'Approved reservation affected by gym block', 'The gym has been marked unavailable for Meeting on Dec 14, 2026 – Dec 16, 2026 (All day) due to: AC CLEANING. The gym administration will contact you regarding this change.', 'danger', '/xampp/gymsync-main/reservation_detail.php?id=24', 0, NULL, '2026-12-05 20:17:39'),
(168, 19, 'Reservation cancelled', 'Your reservation GYM-2026-A6BFE for Meeting on Dec 14, 2026 has been cancelled by an administrator. Reason: due to bad weather, roof is broken.', 'warning', '/xampp/gymsync-main/reservation_detail.php?id=24', 0, NULL, '2026-12-05 20:41:53'),
(169, 19, 'Upcoming gym reservation', 'Reminder: testing (GYM-2026-45DE3) is scheduled for Dec 7, 2026 at —.', 'info', '/xampp/gymsync-main/reservation_detail.php?id=19', 0, NULL, '2026-12-06 10:55:46');

-- --------------------------------------------------------

--
-- Table structure for table `reschedule_requests`
--

CREATE TABLE `reschedule_requests` (
  `id` int(10) UNSIGNED NOT NULL,
  `reservation_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `new_date` date NOT NULL,
  `new_start_time` time NOT NULL,
  `new_end_time` time NOT NULL,
  `reason` text NOT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `admin_note` text DEFAULT NULL,
  `reviewed_by` int(10) UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reschedule_requests`
--

INSERT INTO `reschedule_requests` (`id`, `reservation_id`, `user_id`, `new_date`, `new_start_time`, `new_end_time`, `reason`, `status`, `admin_note`, `reviewed_by`, `reviewed_at`, `created_at`, `updated_at`) VALUES
(3, 16, 15, '2026-11-06', '08:00:00', '10:00:00', 'UHM WALA ALNG', 'rejected', 'DILI KAY GAMITOM UGMA', 1, '2026-11-03 10:36:08', '2026-11-03 10:35:23', '2026-11-03 10:36:08'),
(4, 23, 22, '2026-12-25', '08:00:00', '10:00:00', 'basat aysig pangutana', 'pending', NULL, NULL, NULL, '2026-12-04 11:18:02', '2026-12-04 11:18:02');

-- --------------------------------------------------------

--
-- Table structure for table `reservations`
--

CREATE TABLE `reservations` (
  `id` int(10) UNSIGNED NOT NULL,
  `reference_no` varchar(30) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `activity_name` varchar(150) NOT NULL,
  `organization` varchar(160) DEFAULT NULL,
  `event_type` enum('class','sports','school_event','organization','meeting','other') NOT NULL DEFAULT 'other',
  `reservation_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `purpose` text NOT NULL,
  `attendees` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `equipment` text DEFAULT NULL,
  `setup_notes` text DEFAULT NULL,
  `status` enum('pending','approved','rejected','cancelled','completed') NOT NULL DEFAULT 'pending',
  `admin_note` text DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `approved_by` int(10) UNSIGNED DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `cancelled_by` int(10) UNSIGNED DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `cancellation_reason` text DEFAULT NULL,
  `checked_in_at` datetime DEFAULT NULL,
  `checked_in_by` int(10) UNSIGNED DEFAULT NULL,
  `no_show` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reservations`
--

INSERT INTO `reservations` (`id`, `reference_no`, `user_id`, `activity_name`, `organization`, `event_type`, `reservation_date`, `start_time`, `end_time`, `purpose`, `attendees`, `equipment`, `setup_notes`, `status`, `admin_note`, `rejection_reason`, `approved_by`, `approved_at`, `cancelled_by`, `cancelled_at`, `cancellation_reason`, `checked_in_at`, `checked_in_by`, `no_show`, `reminder_sent_at`, `created_at`, `updated_at`) VALUES
(14, 'GYM-2026-592C7', 15, 'General Meeting', 'Codetech', 'meeting', '2026-10-27', '08:00:00', '16:00:00', 'genral metting ngani', 300, 'chairs, sound system', '', 'approved', NULL, NULL, 1, '2026-10-26 12:03:19', NULL, NULL, NULL, '2026-11-03 10:19:44', 1, 0, '2026-10-26 12:03:23', '2026-10-26 12:02:43', '2026-11-03 10:19:44'),
(15, 'GYM-2026-BE34B', 16, 'Meeting', 'Codetech', 'meeting', '2026-10-28', '08:00:00', '12:00:00', 'Meeting mi ron sir', 300, 'Chairs', '', 'rejected', 'iih', 'iih', 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-10-26 12:26:55', '2026-11-03 10:05:19'),
(16, 'GYM-2026-3DAD3', 15, 'Halloween Party', 'Codetech', 'meeting', '2026-11-05', '08:00:00', '10:00:00', 'mag party mi ugma kaylangn namog gym', 100, 'chairs, sound system,decoration', '', 'approved', 'no', NULL, 1, '2026-11-03 10:32:22', NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-11-03 10:30:50', '2026-11-03 10:32:22'),
(17, 'GYM-2026-24628', 21, 'IT WEEK General Meeting', '', 'meeting', '2026-12-17', '08:00:00', '10:00:00', 'mag meeting ngani mi hala', 123, 'chairs, sound system,decoration', '', 'rejected', 'wa', 'wa', 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-11-30 12:30:30', '2026-12-04 11:12:30'),
(18, 'GYM-2026-5EECE', 19, 'Meeting', 'N/A', 'other', '2026-12-04', '09:00:00', '10:00:00', 'wdwedefwefefer', 40, 'chairs', 'wexfewf', 'approved', 'asjxydg', NULL, 1, '2026-12-03 20:46:47', NULL, NULL, NULL, NULL, NULL, 0, '2026-12-03 21:06:29', '2026-12-03 20:46:19', '2026-12-03 21:06:29'),
(19, 'GYM-2026-45DE3', 19, 'testing', 'N/A', 'other', '2026-12-07', '08:00:00', '10:00:00', 'fcert5fet45vtftrv', 10, '', 'ewdcrere4vtrtvby', 'approved', 'asdxadewefrdw', NULL, 1, '2026-12-03 21:08:23', NULL, NULL, NULL, NULL, NULL, 0, '2026-12-06 10:55:46', '2026-12-03 21:07:57', '2026-12-06 10:55:46'),
(20, 'GYM-2026-1336F', 19, 'dance palabas', 'N/A', 'other', '2026-12-04', '12:00:00', '13:00:00', 'wxasdwedsercfdws', 23, '', 'xsderfweft5tete5ys', 'approved', 'dlkweuhdsyusgxywe', NULL, 1, '2026-12-03 21:15:31', NULL, NULL, NULL, NULL, NULL, 0, '2026-12-04 11:02:08', '2026-12-03 21:14:41', '2026-12-04 11:02:08'),
(21, 'GYM-2026-A0770', 15, 'General Meeting', 'Codetech', 'other', '2026-12-05', '08:00:00', '10:00:00', 'mag meeting for it week all bsit students', 300, 'chairs, sound system,decoration', '', 'cancelled', 'ok', NULL, 1, '2026-12-04 11:06:12', 1, '2026-12-04 11:07:33', 'naa diay mogamit sorry', NULL, NULL, 0, NULL, '2026-12-04 11:05:25', '2026-12-04 11:07:33'),
(22, 'GYM-2026-ADC62', 15, 'General Meeting', 'Codetech', 'meeting', '2026-12-05', '08:00:00', '10:00:00', 'mag meeting ngani mi', 100, 'chairs, sound system,decoration', '', 'rejected', 'nope', 'nope', 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-04 11:08:53', '2026-12-04 11:09:04'),
(23, 'GYM-2026-94DA1', 22, 'Wedding', 'N/A', 'other', '2026-12-05', '08:00:00', '10:00:00', 'We will have our wedding', 500, 'chairs', '', 'rejected', 'dili pwede', 'dili pwede', 1, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, '2026-12-04 11:17:14', '2026-12-04 11:19:26'),
(24, 'GYM-2026-A6BFE', 19, 'Meeting', 'N/A', 'meeting', '2026-12-14', '08:00:00', '10:00:00', 'testingtttttttttttttttttttttttttt', 10, '', 'testingggggggggggggggggggggggg', 'cancelled', NULL, NULL, 1, '2026-12-04 19:52:53', 1, '2026-12-05 20:41:53', 'due to bad weather, roof is broken.', NULL, NULL, 0, NULL, '2026-12-04 19:52:27', '2026-12-05 20:41:53');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `setting_key` varchar(80) NOT NULL,
  `setting_value` text DEFAULT NULL,
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`setting_key`, `setting_value`, `updated_at`) VALUES
('allow_registration', '1', '2026-11-30 12:25:17'),
('auto_reminder_hours', '24', '2026-11-30 12:25:17'),
('buffer_minutes', '15', '2026-11-30 12:25:17'),
('closing_time', '22:00:00', '2026-11-30 12:25:17'),
('contact_email', 'gymnasium@ctu.edu.ph', '2026-11-30 12:25:17'),
('contact_phone', '0983838383838', '2026-11-30 12:25:17'),
('email_notifications', '1', '2026-12-03 21:05:14'),
('gym_name', 'CTU – Daanbantayan Campus Gymnasium', '2026-11-30 12:25:17'),
('gym_rules', '*Use the gym only during your approved reservation schedule.\r\n*Follow gym staff instructions and respect other gym users.\r\n*Handle gym equipment carefully and return it after use.\r\n*Keep the facility clean and dispose of waste properly.\r\n*Wear appropriate sports attire and footwear for your activity.\r\n*Report damaged equipment or safety concerns to gym staff promptly.', '2026-11-30 12:25:17'),
('gym_short_name', 'CTU Gymnasium', '2026-11-30 12:25:17'),
('max_advance_days', '90', '2026-11-30 12:25:17'),
('max_attendees', '1000', '2026-11-30 12:25:17'),
('max_duration_hours', '10', '2026-11-30 12:25:17'),
('opening_time', '07:00:00', '2026-11-30 12:25:17'),
('reservation_policy', 'Reservations are reviewed by the gym administrator. Approved school events and regular PE classes may be given priority in accordance with university policies. Requests must be submitted at least one day before the activity whenever possible.', '2026-11-30 12:25:17');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `email` varchar(160) NOT NULL,
  `student_id` varchar(50) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('student','teacher','visitor','gym_admin','system_admin') NOT NULL DEFAULT 'student',
  `department` varchar(120) DEFAULT NULL,
  `organization` varchar(160) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `last_login_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `student_id`, `password_hash`, `role`, `department`, `organization`, `phone`, `status`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Maria', 'Santos', 'sysadmin@gymsync.local', NULL, '$2y$10$cfMkQRBg01MaMIoSeTeCAOwKTdDFkcs0mzUOieGL1D5zW5lEG04.C', 'system_admin', 'Information Technology Office', NULL, NULL, 'active', '2026-12-06 10:55:46', '2026-10-23 21:55:54', '2026-12-06 10:55:46'),
(15, 'Megan', 'Dinoy', 'dinoymegan40@gmail.com', 'N/A', '$2y$10$k6GJTxxexjm8J/8CiadQNuGVerbe3y4D9hRG62Bjbx4kKaYQzBeJG', 'student', 'College of Technology', 'Codetech', '09686374161', 'active', '2026-12-04 11:04:33', '2026-10-26 12:01:28', '2026-12-04 11:04:33'),
(16, 'Miggy', 'DEE', 'miggy@ctu.edu.ph', '23455', '$2y$10$41kf9oOg4tTTlurp31u37uraoJoPAvFS5VHGhphckyH.EkDYrbSK2', 'student', 'College of Technology', 'Codetech', '09686374161', 'inactive', '2026-10-26 12:25:17', '2026-10-26 12:25:17', '2026-12-04 11:03:53'),
(17, 'Jane', 'Doe', 'janeuwu@gmal.com', '12344', '$2y$10$jzVsyowsBs0gi5EoNOJJ3.sR0EivrrvPiDHm1N.WwyseoglvroKdS', 'teacher', 'College of Technology', 'N/A', '09686374161', 'active', '2026-11-06 14:03:50', '2026-11-06 13:57:08', '2026-11-06 14:03:50'),
(18, 'Alex', 'Villanueva', 'gymadmin@gymsync.local', NULL, '$2y$10$DtBZxbeFDz1zX0iOYM4MjOM1NhXq3AwD9K.tghMs4nrK3wOscLhqG', 'gym_admin', 'Physical Education Department', 'Gymnasium Office', NULL, 'active', '2026-12-04 11:36:01', '2026-11-07 14:17:39', '2026-12-04 11:36:01'),
(19, 'Bea', 'Stall', 'donutdunkin531@gmail.com', '12345656', '$2y$10$IyUxImyasHEeFiOqLu7.zOlApZMV4lOMtwXBHHPxiUDIGIxUBwtom', 'visitor', 'N/A', NULL, NULL, 'active', '2026-12-05 20:27:05', '2026-11-07 14:21:38', '2026-12-05 20:27:05'),
(20, 'Daniel', 'Mercedes', 'danielceasar@gmail.com', '2026-01', '$2y$10$cxoDZ5jURaGpjU5tEjj6LuRrn.7nrPXoagTEGzq.fdgTSFomLcg6K', 'teacher', 'COTE', NULL, NULL, 'active', '2026-11-07 14:33:50', '2026-11-07 14:33:50', '2026-11-07 14:33:50'),
(21, 'Aya', 'Chu', 'ayachu@gmail.com', NULL, '$2y$10$DaRj.ZXpucvUMG0gSrKD8.8IEDWAyDbmB.5cQG64/m.d1nqiVhwTG', 'visitor', '', NULL, NULL, 'active', '2026-11-30 12:29:52', '2026-11-30 12:05:53', '2026-11-30 12:29:52'),
(22, 'Myles', 'Dinoy', 'dinoymegann@gmail.com', 'N/A', '$2y$10$5YT09wqcGy9qf0X5/57DSu480RsATupRoxar0pgQv5MS4zlZa9OS.', 'student', 'N/A', 'N/A', '09686374161', 'active', '2026-12-04 11:15:49', '2026-12-04 11:15:49', '2026-12-04 11:15:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_audit_user` (`user_id`),
  ADD KEY `idx_audit_action` (`action`),
  ADD KEY `idx_audit_created` (`created_at`),
  ADD KEY `idx_audit_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `blocked_periods`
--
ALTER TABLE `blocked_periods`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_blocks_creator` (`created_by`),
  ADD KEY `idx_blocks_dates` (`start_date`,`end_date`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notifications_user_read` (`user_id`,`is_read`),
  ADD KEY `idx_notifications_created` (`created_at`);

--
-- Indexes for table `reschedule_requests`
--
ALTER TABLE `reschedule_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_reschedule_user` (`user_id`),
  ADD KEY `fk_reschedule_reviewer` (`reviewed_by`),
  ADD KEY `idx_reschedule_reservation` (`reservation_id`,`status`),
  ADD KEY `idx_reschedule_status` (`status`);

--
-- Indexes for table `reservations`
--
ALTER TABLE `reservations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference_no` (`reference_no`),
  ADD KEY `fk_reservations_approver` (`approved_by`),
  ADD KEY `fk_reservations_canceller` (`cancelled_by`),
  ADD KEY `fk_reservations_checkin` (`checked_in_by`),
  ADD KEY `idx_reservations_date_status` (`reservation_date`,`status`),
  ADD KEY `idx_reservations_user` (`user_id`),
  ADD KEY `idx_reservations_status` (`status`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_users_role` (`role`),
  ADD KEY `idx_users_status` (`status`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=320;

--
-- AUTO_INCREMENT for table `blocked_periods`
--
ALTER TABLE `blocked_periods`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=170;

--
-- AUTO_INCREMENT for table `reschedule_requests`
--
ALTER TABLE `reschedule_requests`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `reservations`
--
ALTER TABLE `reservations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blocked_periods`
--
ALTER TABLE `blocked_periods`
  ADD CONSTRAINT `fk_blocks_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reschedule_requests`
--
ALTER TABLE `reschedule_requests`
  ADD CONSTRAINT `fk_reschedule_reservation` FOREIGN KEY (`reservation_id`) REFERENCES `reservations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reschedule_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reschedule_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reservations`
--
ALTER TABLE `reservations`
  ADD CONSTRAINT `fk_reservations_approver` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reservations_canceller` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reservations_checkin` FOREIGN KEY (`checked_in_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reservations_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
