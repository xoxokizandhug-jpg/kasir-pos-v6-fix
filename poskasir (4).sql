-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 28, 2026 at 08:40 AM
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
-- Database: `poskasir`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `action` varchar(255) NOT NULL,
  `module` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `old_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_data`)),
  `new_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_data`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `module`, `description`, `old_data`, `new_data`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 3, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:12:33', '2026-01-27 07:12:33'),
(2, 3, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:13:27', '2026-01-27 07:13:27'),
(3, 3, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:13:37', '2026-01-27 07:13:37'),
(4, 3, 'read', 'pos', 'Mengakses halaman pos', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:13:38', '2026-01-27 07:13:38'),
(5, 3, 'read', 'pos', 'Mengakses halaman pos', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:13:41', '2026-01-27 07:13:41'),
(6, 3, 'read', 'payment_methods', 'Mengakses halaman payment_methods', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:13:44', '2026-01-27 07:13:44'),
(7, 3, 'read', 'settings', 'Mengakses halaman settings', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:15:37', '2026-01-27 07:15:37'),
(8, 3, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:15:41', '2026-01-27 07:15:41'),
(9, 3, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:15:58', '2026-01-27 07:15:58'),
(10, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:16:05', '2026-01-27 07:16:05'),
(11, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:16:32', '2026-01-27 07:16:32'),
(12, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:16:37', '2026-01-27 07:16:37'),
(13, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:16:39', '2026-01-27 07:16:39'),
(14, 3, 'read', 'activity_logs', 'Melihat detail log ID: 12', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:17:33', '2026-01-27 07:17:33'),
(15, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:17:42', '2026-01-27 07:17:42'),
(16, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:17:51', '2026-01-27 07:17:51'),
(17, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:17:54', '2026-01-27 07:17:54'),
(18, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:17:58', '2026-01-27 07:17:58'),
(19, 3, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:03', '2026-01-27 07:18:03'),
(20, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:09', '2026-01-27 07:18:09'),
(21, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: dashboard', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(22, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: users', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(23, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: products', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(24, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: categories', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(25, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: payment_methods', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(26, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(27, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: pos', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(28, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: reports', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(29, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: financial', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(30, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: expenses', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(31, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: settings', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(32, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: menu_access', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(33, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: activity_logs', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(34, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: dashboard', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(35, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: users', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(36, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: products', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(37, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: categories', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(38, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: payment_methods', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(39, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(40, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: pos', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(41, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: reports', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(42, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: financial', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(43, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: expenses', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(44, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: settings', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(45, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: menu_access', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(46, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: activity_logs', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(47, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(48, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(49, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(50, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: reports', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(51, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: financial', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(52, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(53, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(54, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(55, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(56, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: transactions', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(57, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(58, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:18:57', '2026-01-27 07:18:57'),
(59, 3, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:05', '2026-01-27 07:19:05'),
(60, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:08', '2026-01-27 07:19:08'),
(61, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: dashboard', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(62, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: users', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(63, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: products', '{\"can_view\":true,\"can_create\":false,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(64, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: categories', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(65, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: payment_methods', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(66, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(67, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: pos', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(68, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: reports', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(69, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: financial', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(70, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: expenses', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(71, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: settings', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(72, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: menu_access', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(73, 3, 'update', 'menu_access', 'Update hak akses untuk role: superadmin, menu: activity_logs', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(74, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: dashboard', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(75, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: users', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(76, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: products', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(77, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: categories', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(78, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: payment_methods', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(79, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(80, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: pos', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(81, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: reports', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(82, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: financial', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(83, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: expenses', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(84, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: settings', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(85, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: menu_access', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":true}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(86, 3, 'update', 'menu_access', 'Update hak akses untuk role: admin, menu: activity_logs', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(87, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(88, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(89, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(90, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: reports', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(91, 3, 'update', 'menu_access', 'Update hak akses untuk role: manajer, menu: financial', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(92, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(93, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: transactions', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":true,\"can_edit\":true,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(94, 3, 'update', 'menu_access', 'Update hak akses untuk role: kasir, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(95, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: dashboard', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(96, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: transactions', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(97, 3, 'update', 'menu_access', 'Update hak akses untuk role: leader_kasir, menu: pos', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '{\"can_view\":true,\"can_create\":false,\"can_edit\":false,\"can_delete\":false}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(98, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:12', '2026-01-27 07:19:12'),
(99, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:23', '2026-01-27 07:19:23'),
(100, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:25', '2026-01-27 07:19:25'),
(101, 3, 'read', 'settings', 'Mengakses halaman settings', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:27', '2026-01-27 07:19:27'),
(102, 3, 'read', 'users', 'Mengakses halaman users', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:27', '2026-01-27 07:19:27'),
(103, 3, 'unknown', 'unknown', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:29', '2026-01-27 07:19:29'),
(104, 3, 'read', 'pos', 'Mengakses halaman pos', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:30', '2026-01-27 07:19:30'),
(105, 3, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:31', '2026-01-27 07:19:31'),
(106, 3, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:32', '2026-01-27 07:19:32'),
(107, 3, 'read', 'settings', 'Mengakses halaman settings', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:34', '2026-01-27 07:19:34'),
(108, 3, 'read', 'users', 'Mengakses halaman users', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:35', '2026-01-27 07:19:35'),
(109, 3, 'read', 'settings', 'Mengakses halaman settings', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:36', '2026-01-27 07:19:36'),
(110, 3, 'read', 'categories', 'Mengakses halaman categories', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:39', '2026-01-27 07:19:39'),
(111, 3, 'read', 'payment_methods', 'Mengakses halaman payment_methods', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:41', '2026-01-27 07:19:41'),
(112, 3, 'read', 'menu_access', 'Mengakses halaman Hak Akses Menu', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:19:53', '2026-01-27 07:19:53'),
(113, 3, 'read', 'pos', 'Mengakses halaman pos', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:05', '2026-01-27 07:20:05'),
(114, 3, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:12', '2026-01-27 07:20:12'),
(115, 3, 'logout', 'auth', 'User logout', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:14', '2026-01-27 07:20:14'),
(116, 1, 'login', 'auth', 'User login berhasil', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:20', '2026-01-27 07:20:20'),
(117, 1, 'unknown', 'unknown', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:20', '2026-01-27 07:20:20'),
(118, 1, 'read', 'settings', 'Mengakses halaman settings', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:23', '2026-01-27 07:20:23'),
(119, 1, 'read', 'users', 'Mengakses halaman users', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:24', '2026-01-27 07:20:24'),
(120, 1, 'read', 'activity_logs', 'Mengakses halaman Log Aktivitas', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:20:25', '2026-01-27 07:20:25'),
(121, 1, 'read', 'categories', 'Mengakses halaman categories', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:21:23', '2026-01-27 07:21:23'),
(122, 1, 'unknown', 'transactions', NULL, NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:21:25', '2026-01-27 07:21:25'),
(123, 1, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:21:26', '2026-01-27 07:21:26'),
(124, 1, 'read', 'products', 'Mengakses halaman products', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:22:44', '2026-01-27 07:22:44'),
(125, 1, 'read', 'inventory', 'Mengakses halaman inventory', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:22:47', '2026-01-27 07:22:47'),
(126, 3, 'POST', 'Menu-access', '{\"user_id\":\"3\",\"permissions\":[\"pos\",\"products\",\"categories\",\"inventory\",\"reports\",\"financial\",\"users\",\"settings\",\"logs\",\"menu_access\"]}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:48:09', '2026-01-27 07:48:09'),
(127, 3, 'POST', 'Menu-access', '{\"user_id\":\"3\",\"permissions\":[\"dashboard\",\"pos\",\"products\",\"categories\",\"inventory\",\"reports\",\"financial\",\"users\",\"settings\",\"logs\",\"menu_access\"]}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:48:27', '2026-01-27 07:48:27'),
(128, 3, 'POST', 'Menu-access', '{\"user_id\":\"1\",\"permissions\":[\"pos\",\"products\",\"inventory\",\"reports\",\"financial\",\"users\",\"settings\",\"menu_access\"]}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:48:37', '2026-01-27 07:48:37'),
(129, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:48:46', '2026-01-27 07:48:46'),
(130, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:49:02', '2026-01-27 07:49:02'),
(131, 2, 'POST', 'Login', '{\"email\":\"kasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:49:36', '2026-01-27 07:49:36'),
(132, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:50:20', '2026-01-27 07:50:20'),
(133, 3, 'POST', 'Settings', '{\"app_name\":\"Chowe\'s Marketkj\",\"address\":\"Jln. Soutwest Norvegia Selatan Utara\",\"phone\":\"08321545321\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:51:12', '2026-01-27 07:51:12'),
(134, 3, 'POST', 'Settings', '{\"app_name\":\"Chowe\'s Market\",\"address\":\"Jln. Soutwest Norvegia Selatan Utara\",\"phone\":\"08321545321\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:51:16', '2026-01-27 07:51:16'),
(135, 2, 'POST', 'Login', '{\"email\":\"kasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:58:29', '2026-01-27 07:58:29'),
(136, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:58:54', '2026-01-27 07:58:54'),
(137, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 07:59:57', '2026-01-27 07:59:57'),
(138, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:03:03', '2026-01-27 08:03:03'),
(139, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:03:11', '2026-01-27 08:03:11'),
(140, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:03:25', '2026-01-27 08:03:25'),
(141, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:05:07', '2026-01-27 08:05:07'),
(142, 1, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:05:17', '2026-01-27 08:05:17'),
(143, 1, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:05:26', '2026-01-27 08:05:26'),
(144, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:08:53', '2026-01-27 08:08:53');
INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `module`, `description`, `old_data`, `new_data`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(145, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:09:14', '2026-01-27 08:09:14'),
(146, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:09:18', '2026-01-27 08:09:18'),
(147, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:09:25', '2026-01-27 08:09:25'),
(148, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:09:37', '2026-01-27 08:09:37'),
(149, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"dashboard\":\"1\",\"pos\":\"1\",\"log\":\"1\"},\"kasir\":{\"dashboard\":\"1\",\"pos\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:11:00', '2026-01-27 08:11:00'),
(150, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"dashboard\":\"1\",\"pos\":\"1\",\"log\":\"1\"},\"kasir\":{\"dashboard\":\"1\",\"pos\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:12:04', '2026-01-27 08:12:04'),
(151, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:12:12', '2026-01-27 08:12:12'),
(152, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:12:43', '2026-01-27 08:12:43'),
(153, 2, 'POST', 'Login', '{\"email\":\"kasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:12:58', '2026-01-27 08:12:58'),
(154, 2, 'POST', 'Pos', '{\"user_id\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:13:25', '2026-01-27 08:13:25'),
(155, 2, 'POST', 'Pos', '{\"cart\":[{\"id\":\"2\",\"name\":\"Buku Gesture\",\"price\":\"120000\",\"qty\":\"1\"}],\"total_amount\":\"120000\",\"pay_amount\":\"120000\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:13:30', '2026-01-27 08:13:30'),
(156, 2, 'POST', 'Pos', '{\"user_id\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:13:43', '2026-01-27 08:13:43'),
(157, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:13:51', '2026-01-27 08:13:51'),
(158, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:14:40', '2026-01-27 08:14:40'),
(159, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"categories\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:14:49', '2026-01-27 08:14:49'),
(160, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"2\",\"name\":\"Buku Gesture\",\"price\":\"120000\",\"qty\":\"1\"}],\"total_amount\":\"120000\",\"pay_amount\":\"130000\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:15:17', '2026-01-27 08:15:17'),
(161, 3, 'POST', 'Users', '{\"name\":\"teskasir\",\"email\":\"teskasir@gmail.com\",\"role\":\"kasir\",\"photo\":{}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:16:28', '2026-01-27 08:16:28'),
(162, 7, 'POST', 'Login', '{\"email\":\"teskasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:16:38', '2026-01-27 08:16:38'),
(163, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:16:52', '2026-01-27 08:16:52'),
(164, 3, 'POST', 'Products', '{\"name\":\"sda\",\"category_id\":\"4\",\"barcode\":\"sda\",\"stock\":\"22\",\"buy_price\":\"2\",\"price\":\"2\",\"description\":\"2\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:20:57', '2026-01-27 08:20:57'),
(165, 3, 'POST', 'Products', '{\"name\":\"dsa\",\"category_id\":\"4\",\"barcode\":null,\"stock\":\"22\",\"buy_price\":\"2\",\"price\":\"2\",\"description\":\"2d\",\"image\":{}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:21:38', '2026-01-27 08:21:38'),
(166, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:21:42', '2026-01-27 08:21:42'),
(167, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"7\",\"name\":\"dsa\",\"price\":\"2\",\"qty\":\"2\"}],\"total_amount\":\"4\",\"pay_amount\":\"22\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:21:58', '2026-01-27 08:21:58'),
(168, 3, 'POST', 'Products', '{\"name\":\"sa\",\"category_id\":\"4\",\"barcode\":null,\"stock\":\"11\",\"buy_price\":\"1111\",\"price\":\"1\",\"description\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:24:31', '2026-01-27 08:24:31'),
(169, 3, 'PUT', 'Products', '{\"_method\":\"PUT\",\"name\":\"sa\",\"category_id\":\"4\",\"barcode\":\"9LDFACBPMJ\",\"stock\":\"11112\",\"buy_price\":\"1111.00\",\"price\":\"1\",\"description\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:24:38', '2026-01-27 08:24:38'),
(170, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"8\",\"name\":\"sa\",\"price\":\"1\",\"qty\":\"1\"}],\"total_amount\":\"1\",\"pay_amount\":\"2\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:24:49', '2026-01-27 08:24:49'),
(171, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:25:50', '2026-01-27 08:25:50'),
(172, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:25:57', '2026-01-27 08:25:57'),
(173, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:26:33', '2026-01-27 08:26:33'),
(174, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:26:54', '2026-01-27 08:26:54'),
(175, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:27:14', '2026-01-27 08:27:14'),
(176, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:28:17', '2026-01-27 08:28:17'),
(177, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:28:39', '2026-01-27 08:28:39'),
(178, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:32:40', '2026-01-27 08:32:40'),
(179, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:32:50', '2026-01-27 08:32:50'),
(180, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:33:08', '2026-01-27 08:33:08'),
(181, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:40:00', '2026-01-27 08:40:00'),
(182, 3, 'POST', 'Products', '{\"name\":\"tesakhir\",\"category_id\":\"3\",\"barcode\":null,\"stock\":\"12\",\"buy_price\":\"14555\",\"price\":\"15000\",\"description\":\"dsa\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:42:22', '2026-01-27 08:42:22'),
(183, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"9\",\"name\":\"tesakhir\",\"price\":\"15000\",\"qty\":\"2\"}],\"total_amount\":\"30000\",\"pay_amount\":\"30000\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:42:37', '2026-01-27 08:42:37'),
(184, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:43:15', '2026-01-27 08:43:15'),
(185, 2, 'POST', 'Login', '{\"email\":\"kasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:43:28', '2026-01-27 08:43:28'),
(186, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:43:49', '2026-01-27 08:43:49'),
(187, 2, 'POST', 'Login', '{\"email\":\"kasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:44:01', '2026-01-27 08:44:01'),
(188, 2, 'POST', 'Pos', '{\"user_id\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:44:09', '2026-01-27 08:44:09'),
(189, 2, 'POST', 'Pos', '{\"user_id\":\"1\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:44:24', '2026-01-27 08:44:24'),
(190, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:44:39', '2026-01-27 08:44:39'),
(191, 1, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:45:03', '2026-01-27 08:45:03'),
(192, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:45:14', '2026-01-27 08:45:14'),
(193, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:45:32', '2026-01-27 08:45:32'),
(194, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-01-27 08:45:40', '2026-01-27 08:45:40'),
(195, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:06:47', '2026-01-27 19:06:47'),
(196, 3, 'POST', 'Inventory', '{\"product_id\":\"2\",\"quantity\":\"100\",\"note\":\"barang baru masuk\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:11:40', '2026-01-27 19:11:40'),
(197, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"2\",\"name\":\"Buku Gesture\",\"price\":\"120000\",\"qty\":\"3\"}],\"total_amount\":\"360000\",\"pay_amount\":\"400000\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:12:02', '2026-01-27 19:12:02'),
(198, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"2\",\"name\":\"Buku Gesture\",\"price\":\"120000\",\"qty\":\"1\"}],\"total_amount\":\"120000\",\"pay_amount\":\"200000\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:13:48', '2026-01-27 19:13:48'),
(199, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:21:11', '2026-01-27 19:21:11'),
(200, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:21:16', '2026-01-27 19:21:16'),
(201, 3, 'POST', 'Products', 'No data', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:21:18', '2026-01-27 19:21:18'),
(202, 3, 'DELETE', 'Products', '{\"_method\":\"DELETE\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:21:22', '2026-01-27 19:21:22'),
(203, 3, 'PUT', 'Categories', '{\"_method\":\"PUT\",\"name\":\"Alat Rumah Tangga\",\"description\":null}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:22:29', '2026-01-27 19:22:29'),
(204, 3, 'PUT', 'Categories', '{\"_method\":\"PUT\",\"name\":\"Alat Rumah Tangga\",\"description\":null}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:22:29', '2026-01-27 19:22:29'),
(205, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"7\",\"name\":\"dsa\",\"price\":\"2\",\"qty\":\"2\"}],\"total_amount\":\"4\",\"pay_amount\":\"6\",\"payment_method\":\"mandiri\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:22:58', '2026-01-27 19:22:58'),
(206, 3, 'POST', 'Products', '{\"name\":\"stabilo\",\"category_id\":\"5\",\"barcode\":\"4006381333689\",\"stock\":\"250\",\"buy_price\":\"8000\",\"price\":\"10000\",\"description\":\"grosir stabilo original brand luar dollar\",\"image\":{}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:40:12', '2026-01-27 19:40:12'),
(207, 3, 'POST', 'Pos', '{\"cart\":[{\"id\":\"10\",\"name\":\"stabilo\",\"price\":\"10000\",\"qty\":\"3\"}],\"total_amount\":\"30000\",\"pay_amount\":\"50000\",\"payment_method\":\"bca\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 19:40:47', '2026-01-27 19:40:47'),
(208, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 22:46:47', '2026-01-27 22:46:47'),
(209, 3, 'POST', 'Settings', '{\"app_name\":\"Chowe\'s Market\",\"address\":\"Jln. Soutwest Norvegia Selatan Utara\",\"phone\":\"083215453211\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:07:17', '2026-01-27 23:07:17'),
(210, 3, 'POST', 'Inventory', '{\"product_id\":\"10\",\"quantity\":\"3\",\"note\":\"baru masuk dia\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:14:05', '2026-01-27 23:14:05'),
(211, 1, 'POST', 'Login', '{\"email\":\"admin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:36:57', '2026-01-27 23:36:57'),
(212, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:37:32', '2026-01-27 23:37:32'),
(213, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:38:07', '2026-01-27 23:38:07'),
(214, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"products\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"products\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:39:04', '2026-01-27 23:39:04'),
(215, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"products\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"products\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"manajer\":{\"products\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:40:40', '2026-01-27 23:40:40'),
(216, 3, 'POST', 'Users', '{\"name\":\"man1\",\"email\":\"man1@gmail.com\",\"role\":\"manajer\",\"photo\":{}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:41:36', '2026-01-27 23:41:36'),
(217, 8, 'POST', 'Login', '{\"email\":\"man1@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:41:54', '2026-01-27 23:41:54'),
(218, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:42:42', '2026-01-27 23:42:42'),
(219, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:43:01', '2026-01-27 23:43:01'),
(220, 3, 'POST', 'Menu-access', '{\"permissions\":{\"admin\":{\"dashboard\":\"1\",\"pos\":\"1\",\"products\":\"1\",\"products_manage\":\"1\",\"categories\":\"1\",\"payment_methods\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"users\":\"1\",\"settings\":\"1\",\"menu_access\":\"1\",\"log_all\":\"1\",\"log\":\"1\"},\"leader_kasir\":{\"pos\":\"1\",\"products\":\"1\",\"inventory\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"kasir\":{\"pos\":\"1\",\"products\":\"1\",\"transactions_history\":\"1\",\"log\":\"1\"},\"manajer\":{\"inventory\":\"1\",\"transactions_history\":\"1\",\"reports\":\"1\",\"financial\":\"1\",\"log\":\"1\"}}}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:43:26', '2026-01-27 23:43:26'),
(221, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:43:37', '2026-01-27 23:43:37'),
(222, 4, 'POST', 'Login', '{\"email\":\"leaderkasir@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:53:57', '2026-01-27 23:53:57'),
(223, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:54:22', '2026-01-27 23:54:22'),
(224, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-27 23:54:58', '2026-01-27 23:54:58'),
(225, 5, 'POST', 'Login', '{\"email\":\"manajer@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-28 00:19:28', '2026-01-28 00:19:28'),
(226, 3, 'POST', 'Login', '{\"email\":\"superadmin@gmail.com\"}', NULL, NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-01-28 00:19:43', '2026-01-28 00:19:43');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Makanan', NULL, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(2, 'Minuman', NULL, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(3, 'Alat Rumah Tangga', NULL, '2026-01-26 23:26:47', '2026-01-27 19:22:29'),
(4, 'Kebutuhan Rumah Tangga', NULL, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(5, 'Peralatan Sekolah', 'alat alat sekolah siswa', '2026-01-26 23:36:08', '2026-01-26 23:36:08');

-- --------------------------------------------------------

--
-- Table structure for table `expenses`
--

CREATE TABLE `expenses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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
-- Table structure for table `menu_accesses`
--

CREATE TABLE `menu_accesses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `menu_name` varchar(255) NOT NULL,
  `can_view` tinyint(1) NOT NULL DEFAULT 0,
  `can_create` tinyint(1) NOT NULL DEFAULT 0,
  `can_edit` tinyint(1) NOT NULL DEFAULT 0,
  `can_delete` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_accesses`
--

INSERT INTO `menu_accesses` (`id`, `role`, `menu_name`, `can_view`, `can_create`, `can_edit`, `can_delete`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'dashboard', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(2, 'superadmin', 'users', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(3, 'superadmin', 'products', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:19:12'),
(4, 'superadmin', 'categories', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(5, 'superadmin', 'payment_methods', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(6, 'superadmin', 'transactions', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(7, 'superadmin', 'pos', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(8, 'superadmin', 'reports', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(9, 'superadmin', 'financial', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(10, 'superadmin', 'expenses', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(11, 'superadmin', 'inventory', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(12, 'superadmin', 'settings', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(13, 'superadmin', 'menu_access', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(14, 'superadmin', 'activity_logs', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(15, 'admin', 'dashboard', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(16, 'admin', 'users', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(17, 'admin', 'products', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(18, 'admin', 'categories', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(19, 'admin', 'payment_methods', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(20, 'admin', 'transactions', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(21, 'admin', 'pos', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(22, 'admin', 'reports', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(23, 'admin', 'financial', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(24, 'admin', 'expenses', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(25, 'admin', 'inventory', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(26, 'admin', 'settings', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(27, 'admin', 'menu_access', 1, 1, 1, 1, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(28, 'admin', 'activity_logs', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(29, 'manajer', 'dashboard', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(30, 'manajer', 'users', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(31, 'manajer', 'products', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(32, 'manajer', 'categories', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(33, 'manajer', 'payment_methods', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(34, 'manajer', 'transactions', 1, 1, 1, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(35, 'manajer', 'pos', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(36, 'manajer', 'reports', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(37, 'manajer', 'financial', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(38, 'manajer', 'expenses', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(39, 'manajer', 'inventory', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(40, 'manajer', 'settings', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(41, 'manajer', 'menu_access', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(42, 'manajer', 'activity_logs', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(43, 'kasir', 'dashboard', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(44, 'kasir', 'users', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(45, 'kasir', 'products', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(46, 'kasir', 'categories', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(47, 'kasir', 'payment_methods', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(48, 'kasir', 'transactions', 1, 1, 1, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(49, 'kasir', 'pos', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(50, 'kasir', 'reports', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(51, 'kasir', 'financial', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(52, 'kasir', 'expenses', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(53, 'kasir', 'inventory', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(54, 'kasir', 'settings', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(55, 'kasir', 'menu_access', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(56, 'kasir', 'activity_logs', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(57, 'leader_kasir', 'dashboard', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(58, 'leader_kasir', 'users', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(59, 'leader_kasir', 'products', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(60, 'leader_kasir', 'categories', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(61, 'leader_kasir', 'payment_methods', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(62, 'leader_kasir', 'transactions', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(63, 'leader_kasir', 'pos', 1, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(64, 'leader_kasir', 'reports', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(65, 'leader_kasir', 'financial', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(66, 'leader_kasir', 'expenses', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(67, 'leader_kasir', 'inventory', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(68, 'leader_kasir', 'settings', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(69, 'leader_kasir', 'menu_access', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(70, 'leader_kasir', 'activity_logs', 0, 0, 0, 0, '2026-01-27 07:12:36', '2026-01-27 07:12:36'),
(71, 'superadmin', 'user_logs', 1, 1, 1, 1, '2026-01-27 07:22:19', '2026-01-27 07:22:19'),
(72, 'admin', 'user_logs', 1, 1, 1, 1, '2026-01-27 07:22:19', '2026-01-27 07:22:19'),
(73, 'manajer', 'user_logs', 1, 0, 0, 0, '2026-01-27 07:22:19', '2026-01-27 07:22:38'),
(74, 'kasir', 'user_logs', 1, 0, 0, 0, '2026-01-27 07:22:19', '2026-01-27 07:22:38'),
(75, 'leader_kasir', 'user_logs', 1, 0, 0, 0, '2026-01-27 07:22:19', '2026-01-27 07:22:38');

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
(4, '2026_01_22_023847_create_products_table', 1),
(5, '2026_01_22_023848_create_transactions_table', 1),
(6, '2026_01_22_023849_create_transaction_items_table', 1),
(7, '2026_01_22_024905_add_payment_details_to_transactions_table', 2),
(8, '2026_01_22_094640_add_role_photo_permissions_to_users_table', 3),
(9, '2026_01_22_101248_add_buy_price_to_products_table', 4),
(10, '2026_01_22_101249_create_expenses_table', 4),
(11, '2026_01_26_125204_add_soft_deletes_to_tables', 5),
(12, '2026_01_26_125548_create_settings_table', 6),
(13, '2026_01_26_140000_add_buy_price_to_transaction_items', 7),
(14, '2026_01_27_000100_create_categories_table', 8),
(15, '2026_01_27_000200_create_payment_methods_table', 8),
(16, '2026_01_27_000300_create_stock_movements_table', 8),
(17, '2026_01_27_000400_add_category_id_to_products_table', 8),
(18, '2026_01_27_000500_add_buy_price_to_products_table', 8),
(19, '2026_01_27_000510_add_pay_change_to_transactions_table', 8),
(20, '2026_01_27_000520_add_buy_price_to_transaction_items_table', 8),
(21, '2026_01_27_140741_create_menu_accesses_table', 9),
(22, '2026_01_27_140744_create_activity_logs_table', 9),
(23, '2026_01_27_143651_update_activity_logs_table', 10),
(24, '2026_01_27_145043_create_role_permissions_table', 11);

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
-- Table structure for table `payment_methods`
--

CREATE TABLE `payment_methods` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `code` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_methods`
--

INSERT INTO `payment_methods` (`id`, `name`, `code`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Cash', 'cash', 1, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(2, 'QRIS', 'qris', 1, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(3, 'Bank Mandiri', 'mandiri', 1, '2026-01-26 23:26:47', '2026-01-26 23:26:47'),
(4, 'BCA', 'bca', 1, '2026-01-26 23:26:47', '2026-01-26 23:26:47');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` int(11) NOT NULL,
  `buy_price` decimal(15,2) NOT NULL DEFAULT 0.00,
  `stock` int(11) NOT NULL DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `barcode`, `description`, `price`, `buy_price`, `stock`, `image`, `category_id`, `created_at`, `updated_at`, `deleted_at`) VALUES
(2, 'Buku Gesture', '9786025254918', 'Buku Gesture', 120000, 100000.00, 172, 'images/products/1769078344.jpg', NULL, '2026-01-22 02:59:58', '2026-01-27 19:13:48', NULL),
(3, 'testing', 'J4DI7NTSQR', 'dsada', 26666, 25555.00, 24, 'images/products/1769492744.png', NULL, '2026-01-26 22:45:44', '2026-01-26 23:21:18', NULL),
(4, 'sdsa', '2OZTOOMOWA', NULL, 7000, 5000.00, 27, 'images/products/1769495575.png', 4, '2026-01-26 23:32:55', '2026-01-26 23:32:55', NULL),
(5, 'dsd', 'GUU9TARTWV', NULL, 6000, 5000.00, 23, 'images/products/1769497769.png', 5, '2026-01-27 00:09:29', '2026-01-27 00:45:19', '2026-01-27 00:45:19'),
(7, 'dsa', 'AAWQJZTXV4', '2d', 2, 2.00, 18, 'images/products/1769527298.jpg', 4, '2026-01-27 08:21:38', '2026-01-27 19:22:58', NULL),
(8, 'sa', '9LDFACBPMJ', '1', 1, 1111.00, 11111, NULL, 4, '2026-01-27 08:24:31', '2026-01-27 19:21:22', '2026-01-27 19:21:22'),
(10, 'stabilo', '4006381333689', 'grosir stabilo original brand luar dollar', 10000, 8000.00, 250, 'images/products/1769568012.jpg', 5, '2026-01-27 19:40:12', '2026-01-27 23:14:04', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_name` varchar(255) NOT NULL,
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissions`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_name`, `permissions`, `created_at`, `updated_at`) VALUES
(1, 'admin', '[\"dashboard\",\"pos\",\"products\",\"products_manage\",\"categories\",\"payment_methods\",\"inventory\",\"transactions_history\",\"reports\",\"financial\",\"users\",\"settings\",\"menu_access\",\"log_all\",\"log\"]', '2026-01-27 08:03:03', '2026-01-27 08:40:00'),
(2, 'leader_kasir', '[\"pos\",\"products\",\"inventory\",\"transactions_history\",\"log\"]', '2026-01-27 08:03:03', '2026-01-27 23:43:26'),
(3, 'kasir', '[\"pos\",\"products\",\"transactions_history\",\"log\"]', '2026-01-27 08:03:03', '2026-01-27 23:39:04'),
(4, 'manajer', '[\"inventory\",\"transactions_history\",\"reports\",\"financial\",\"log\"]', '2026-01-27 08:03:03', '2026-01-27 23:43:26');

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
('77GMEiRvDvx44VcoJNJCSTOnX6gxgjE1GTvzlMCM', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.7462', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibjNROXJzTW9SZEJVUnNVcmx2YmNsUzREbEpwZGNpMlpSSVJucU52diI7czozOiJ1cmwiO2E6MTp7czo4OiJpbnRlbmRlZCI7czoyMToiaHR0cDovLzEyNy4wLjAuMTo4MDAwIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1769523284),
('GqZwuL8k1dalm4Z8apum1HPkh1Kzi2apM1vH28WT', 5, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiVHpTNUgzU0ZwQjlLQmtJc1B6MGJCajMzbkk0MlJRZ0FlRldBWWdoeSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9teS1sb2dzIjtzOjU6InJvdXRlIjtzOjE2OiJhY3Rpdml0eV9sb2dzLm15Ijt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NTt9', 1769528750);

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `app_name` varchar(255) NOT NULL DEFAULT 'POS Application',
  `app_logo` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `app_name`, `app_logo`, `address`, `phone`, `created_at`, `updated_at`) VALUES
(1, 'Chowe\'s Market', 'images/settings/1769492596.png', 'Jln. Soutwest Norvegia Selatan Utara', '083215453211', '2026-01-26 06:17:52', '2026-01-27 23:07:17');

-- --------------------------------------------------------

--
-- Table structure for table `stock_movements`
--

CREATE TABLE `stock_movements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('in','out') NOT NULL,
  `quantity` int(11) NOT NULL,
  `reference_type` varchar(255) DEFAULT NULL,
  `reference_id` bigint(20) UNSIGNED DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stock_movements`
--

INSERT INTO `stock_movements` (`id`, `product_id`, `type`, `quantity`, `reference_type`, `reference_id`, `note`, `created_at`, `updated_at`) VALUES
(1, 2, 'in', 60, NULL, NULL, 'ok', '2026-01-26 23:33:46', '2026-01-26 23:33:46'),
(2, 2, 'in', 9, NULL, NULL, 'fsdfs', '2026-01-27 00:10:47', '2026-01-27 00:10:47'),
(3, 2, 'out', 1, 'transaction', 15, 'Penjualan TRX-QX8XT2EQUD', '2026-01-27 06:47:10', '2026-01-27 06:47:10'),
(4, 2, 'out', 1, 'transaction', 16, 'Penjualan TRX-6YILV08WUP', '2026-01-27 07:25:30', '2026-01-27 07:25:30'),
(5, 2, 'out', 1, 'transaction', 17, 'Penjualan TRX-M4Y2DBQ6GD', '2026-01-27 08:13:30', '2026-01-27 08:13:30'),
(6, 2, 'out', 1, 'transaction', 18, 'Penjualan TRX-WB3CW63M4T', '2026-01-27 08:15:17', '2026-01-27 08:15:17'),
(7, 7, 'out', 2, 'transaction', 19, 'Penjualan TRX-6IUSGCNDEL', '2026-01-27 08:21:58', '2026-01-27 08:21:58'),
(8, 8, 'out', 1, 'transaction', 20, 'Penjualan TRX-CPX5JFW5S5', '2026-01-27 08:24:49', '2026-01-27 08:24:49'),
(10, 2, 'in', 100, NULL, NULL, 'barang baru masuk', '2026-01-27 19:11:40', '2026-01-27 19:11:40'),
(11, 2, 'out', 3, 'transaction', 22, 'Penjualan TRX-V92Z9M35MN', '2026-01-27 19:12:02', '2026-01-27 19:12:02'),
(12, 2, 'out', 1, 'transaction', 23, 'Penjualan TRX-DGTL1UEPWI', '2026-01-27 19:13:48', '2026-01-27 19:13:48'),
(13, 7, 'out', 2, 'transaction', 24, 'Penjualan TRX-GUXHGQEJA8', '2026-01-27 19:22:58', '2026-01-27 19:22:58'),
(14, 10, 'out', 3, 'transaction', 25, 'Penjualan TRX-ZQSOIGTYMW', '2026-01-27 19:40:47', '2026-01-27 19:40:47'),
(15, 10, 'in', 3, NULL, NULL, 'baru masuk dia', '2026-01-27 23:14:05', '2026-01-27 23:14:05');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_code` varchar(255) NOT NULL,
  `total_amount` int(11) NOT NULL,
  `pay_amount` int(11) NOT NULL DEFAULT 0,
  `change_amount` int(11) NOT NULL DEFAULT 0,
  `payment_method` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `transaction_code`, `total_amount`, `pay_amount`, `change_amount`, `payment_method`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'TRX-QBMWARBS3Q', 2222, 5000, 2778, 'cash', '2026-01-21 20:07:45', '2026-01-21 20:07:45', NULL),
(2, 'TRX-7Q8SEJTCXS', 2222, 50000, 47778, 'cash', '2026-01-21 20:11:17', '2026-01-21 20:11:17', NULL),
(8, 'TRX-GWUEPV9B6T', 17297296, 180000000, 162702704, 'cash', '2026-01-22 03:30:00', '2026-01-22 03:30:00', NULL),
(9, 'TRX-LKRCMMF3DV', 25945944, 300000000, 274054056, 'cash', '2026-01-22 04:12:19', '2026-01-22 04:12:19', NULL),
(10, 'TRX-X1BYOOG27S', 2222, 5000, 2778, 'cash', '2026-01-22 04:15:08', '2026-01-22 04:15:08', NULL),
(11, 'TRX-G2ABP5YJHG', 2222, 5000, 2778, 'cash', '2026-01-22 04:27:54', '2026-01-22 04:27:54', NULL),
(12, 'TRX-XFSNUOIMKJ', 4324324, 5000000, 675676, 'cash', '2026-01-25 04:31:14', '2026-01-25 04:31:14', NULL),
(13, 'TRX-QL0UDJFKJW', 4324324, 5000000, 675676, 'cash', '2026-01-26 06:08:07', '2026-01-26 06:08:07', NULL),
(14, 'TRX-BMQVYP29ID', 4324324, 5000000, 675676, 'cash', '2026-01-26 06:19:49', '2026-01-26 06:19:49', NULL),
(15, 'TRX-QX8XT2EQUD', 120000, 130000, 10000, 'bca', '2026-01-27 06:47:10', '2026-01-27 06:47:10', NULL),
(16, 'TRX-6YILV08WUP', 120000, 130000, 10000, 'mandiri', '2026-01-27 07:25:30', '2026-01-27 07:25:30', NULL),
(17, 'TRX-M4Y2DBQ6GD', 120000, 120000, 0, 'mandiri', '2026-01-27 08:13:30', '2026-01-27 08:13:30', NULL),
(18, 'TRX-WB3CW63M4T', 120000, 130000, 10000, 'mandiri', '2026-01-27 08:15:17', '2026-01-27 08:15:17', NULL),
(19, 'TRX-6IUSGCNDEL', 4, 22, 18, 'mandiri', '2026-01-27 08:21:58', '2026-01-27 08:21:58', NULL),
(20, 'TRX-CPX5JFW5S5', 1, 2, 1, 'mandiri', '2026-01-27 08:24:49', '2026-01-27 08:24:49', NULL),
(21, 'TRX-DV5JXCRYPK', 30000, 30000, 0, 'mandiri', '2026-01-27 08:42:37', '2026-01-27 08:42:37', NULL),
(22, 'TRX-V92Z9M35MN', 360000, 400000, 40000, 'mandiri', '2026-01-27 19:12:02', '2026-01-27 19:12:02', NULL),
(23, 'TRX-DGTL1UEPWI', 120000, 200000, 80000, 'mandiri', '2026-01-27 19:13:48', '2026-01-27 19:13:48', NULL),
(24, 'TRX-GUXHGQEJA8', 4, 6, 2, 'mandiri', '2026-01-27 19:22:58', '2026-01-27 19:22:58', NULL),
(25, 'TRX-ZQSOIGTYMW', 30000, 50000, 20000, 'bca', '2026-01-27 19:40:47', '2026-01-27 19:40:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `transaction_items`
--

CREATE TABLE `transaction_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaction_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL,
  `buy_price` int(11) NOT NULL DEFAULT 0,
  `subtotal` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaction_items`
--

INSERT INTO `transaction_items` (`id`, `transaction_id`, `product_id`, `quantity`, `price`, `buy_price`, `subtotal`, `created_at`, `updated_at`) VALUES
(3, 8, 2, 4, 4324324, 0, 17297296, '2026-01-22 03:30:00', '2026-01-22 03:30:00'),
(4, 9, 2, 6, 4324324, 0, 25945944, '2026-01-22 04:12:19', '2026-01-22 04:12:19'),
(7, 12, 2, 1, 4324324, 0, 4324324, '2026-01-25 04:31:14', '2026-01-25 04:31:14'),
(8, 13, 2, 1, 4324324, 0, 4324324, '2026-01-26 06:08:07', '2026-01-26 06:08:07'),
(9, 14, 2, 1, 4324324, 0, 4324324, '2026-01-26 06:19:49', '2026-01-26 06:19:49'),
(10, 15, 2, 1, 120000, 100000, 120000, '2026-01-27 06:47:10', '2026-01-27 06:47:10'),
(11, 16, 2, 1, 120000, 100000, 120000, '2026-01-27 07:25:30', '2026-01-27 07:25:30'),
(12, 17, 2, 1, 120000, 100000, 120000, '2026-01-27 08:13:30', '2026-01-27 08:13:30'),
(13, 18, 2, 1, 120000, 100000, 120000, '2026-01-27 08:15:17', '2026-01-27 08:15:17'),
(14, 19, 7, 2, 2, 2, 4, '2026-01-27 08:21:58', '2026-01-27 08:21:58'),
(15, 20, 8, 1, 1, 1111, 1, '2026-01-27 08:24:49', '2026-01-27 08:24:49'),
(17, 22, 2, 3, 120000, 100000, 360000, '2026-01-27 19:12:02', '2026-01-27 19:12:02'),
(18, 23, 2, 1, 120000, 100000, 120000, '2026-01-27 19:13:48', '2026-01-27 19:13:48'),
(19, 24, 7, 2, 2, 2, 4, '2026-01-27 19:22:58', '2026-01-27 19:22:58'),
(20, 25, 10, 3, 10000, 8000, 30000, '2026-01-27 19:40:47', '2026-01-27 19:40:47');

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
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'kasir',
  `photo` varchar(255) DEFAULT NULL,
  `permissions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`permissions`)),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `role`, `photo`, `permissions`, `deleted_at`) VALUES
(1, 'Administrator', 'admin@gmail.com', NULL, '$2y$12$SldivZDy0dF.zw.1ElqAxu7zUZiy/Vb6KSp5.PZRo5pykAzWE/Rti', NULL, '2026-01-22 02:47:39', '2026-01-27 08:08:08', 'admin', NULL, NULL, NULL),
(2, 'Kasir', 'kasir@gmail.com', NULL, '$2y$12$5oWtfR40e9ItkRegtQAY8OVnvYLOaYy9Hl.SdJqCnAOxlynJ6bF5S', NULL, '2026-01-22 02:47:39', '2026-01-27 08:08:08', 'kasir', NULL, NULL, NULL),
(3, 'Superadmin', 'superadmin@gmail.com', NULL, '$2y$12$e7QGBnH7WsrFVtv9bruZr.LMvO2J/bqkSREavcrUlrXFKoytm9/VK', NULL, '2026-01-26 05:53:09', '2026-01-27 08:08:08', 'superadmin', NULL, NULL, NULL),
(4, 'Leader Kasir', 'leaderkasir@gmail.com', NULL, '$2y$12$wI/NbiQ.Dxk64iBUVblleuW/6qbdBR0KoE/jF8h7fqFO4PU7uNOca', NULL, '2026-01-26 05:53:10', '2026-01-27 08:08:08', 'leader_kasir', NULL, NULL, NULL),
(5, 'Manajer', 'manajer@gmail.com', NULL, '$2y$12$TB..oxMDjpb9qe/i5E9gTeV96pqbQlbSyQZ3yPernbdPvQYYnl/Yy', NULL, '2026-01-26 05:53:10', '2026-01-27 08:08:08', 'manajer', NULL, NULL, NULL),
(6, 'tes', 'tes@gmail.com', NULL, '$2y$12$gCyBq/lxnG7l.RFfNz06muBayuEf2CCVqEO2WPI6WvEJ/JcLrLAT.', NULL, '2026-01-26 06:34:46', '2026-01-27 08:08:08', 'manajer', 'images/users/1769434486.jpg', NULL, NULL),
(7, 'teskasir', 'teskasir@gmail.com', NULL, '$2y$12$6KMOxCO0yzpHWVrBhEuKIuxULdNACKkUV0o/zaP2ncrUS.sKxHah2', NULL, '2026-01-27 08:16:28', '2026-01-27 08:16:28', 'kasir', 'images/users/1769526988.png', NULL, NULL),
(8, 'man1', 'man1@gmail.com', NULL, '$2y$12$B3mN8UBKUbRjG/IYLFrXdeVD4xEPyCk6Zb504ciDBySNys9dSKLn6', NULL, '2026-01-27 23:41:36', '2026-01-27 23:41:36', 'manajer', 'images/users/1769582496.jpg', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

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
  ADD UNIQUE KEY `categories_name_unique` (`name`);

--
-- Indexes for table `expenses`
--
ALTER TABLE `expenses`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `menu_accesses`
--
ALTER TABLE `menu_accesses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_accesses_role_menu_name_unique` (`role`,`menu_name`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payment_methods`
--
ALTER TABLE `payment_methods`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `payment_methods_name_unique` (`name`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_barcode_unique` (`barcode`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_permissions_role_name_unique` (`role_name`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stock_movements_product_id_foreign` (`product_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transaction_code_unique` (`transaction_code`);

--
-- Indexes for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transaction_items_transaction_id_foreign` (`transaction_id`),
  ADD KEY `transaction_items_product_id_foreign` (`product_id`);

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
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=227;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `expenses`
--
ALTER TABLE `expenses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
-- AUTO_INCREMENT for table `menu_accesses`
--
ALTER TABLE `menu_accesses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `payment_methods`
--
ALTER TABLE `payment_methods`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `stock_movements`
--
ALTER TABLE `stock_movements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `transaction_items`
--
ALTER TABLE `transaction_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `stock_movements`
--
ALTER TABLE `stock_movements`
  ADD CONSTRAINT `stock_movements_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transaction_items`
--
ALTER TABLE `transaction_items`
  ADD CONSTRAINT `transaction_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transaction_items_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
