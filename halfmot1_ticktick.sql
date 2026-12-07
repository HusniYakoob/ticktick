-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 07, 2026 at 05:34 AM
-- Server version: 5.7.44-log-cll-lve
-- PHP Version: 8.1.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `halfmot1_ticktick`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(160) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int(11) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `slug`, `description`, `logo`, `is_featured`, `sort_order`, `created_at`, `updated_at`) VALUES
(10, 'TISSOT', 'tissot', 'Since 1853, Tissot has blended Swiss precision with timeless design, creating watches that stand for innovation, quality, and style. More than a timepiece, Tissot is a legacy of craftsmanship built to mark every second that matters.', 'brands/1777303545_b7e0eb01ff96d66d84fd.png', 1, 1, '2026-04-27 20:55:45', '2026-04-29 00:36:03'),
(11, 'EMPORIO ARMANI', 'emporio-armani', 'Launched in 1981, Emporio Armani serves as Giorgio Armani’s dynamic, youth-focused line. Featuring the iconic eagle logo, it blends high-fashion sophistication with effortless urban style, capturing a modern, spirited elegance for those who define their own trends.', 'brands/1777319128_1bcacc29264d603339e1.png', 1, 2, '2026-04-28 01:15:28', '2026-04-29 00:36:17'),
(12, 'SEIKO', 'seiko', 'Founded in 1881, Seiko is a pioneer in horology, renowned for Japanese precision and innovation. From creating the world’s first quartz watch to mastery in mechanical craftsmanship, the brand embodies a relentless pursuit of excellence and timeless reliability.', 'brands/1777363234_2282577bbc7e2225f0b7.png', 1, 3, '2026-04-28 01:21:00', '2026-04-29 00:35:52'),
(13, 'FOSSIL', 'fossil', 'Since 1984, Fossil has specialized in blending vintage American aesthetics with modern functionality. Known for timeless craftsmanship and iconic tin packaging, the brand delivers high-quality watches and leather goods that celebrate authentic style and creative spirit for every generation.I’m ', 'brands/1777362907_f87d1e13534b3cd469f8.png', 1, 4, '2026-04-28 13:25:07', '2026-04-29 15:10:17'),
(14, 'TAGHEUER', 'tagheuer', 'Founded in 1860, TAG Heuer stands as a titan of Swiss horology, merging avant-garde innovation with motor-racing heritage. Renowned for precision chronographs, the brand captures the high-speed spirit of legends, defining luxury performance for the modern, fearless driver.', 'brands/1777462913_0fff66688c01f4bd7e14.png', 0, 0, '2026-04-29 17:11:53', '2026-04-29 17:11:53'),
(16, 'CITIZEN', 'citizen', 'Founded in 1918, Citizen is a global pioneer in horology, renowned for its \"Better Starts Now\" philosophy. By merging Japanese precision with sustainable Eco-Drive technology, they create world-class timepieces designed to serve and inspire citizens everywhere.', 'brands/1777570586_a3024945ec2b6a757845.png', 0, 0, '2026-04-30 23:06:26', '2026-04-30 23:06:26');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `brand_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(220) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int(11) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `brand_id`, `name`, `slug`, `model`, `description`, `is_featured`, `sort_order`, `created_at`, `updated_at`) VALUES
(12, 10, 'TISSOT PRX 40MM ( GREEN DIAL )', 'tissot-prx-40mm-green-dial-', 'T137.410.11.091.00', 'Weight : 130\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.4\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA F06.115\r\nPower Reserve : Quartz', 1, 0, '2026-04-27 21:35:53', '2026-04-29 13:33:03'),
(13, 10, 'TISSOT PRX 40MM ( BLUE DIAL )', 'tissot-prx-40mm-blue-dial-', 'T137.410.11.041.00', 'Weight : 130\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.4\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA F06.115\r\nPower Reserve : Quartz', 0, 2, '2026-04-28 00:04:56', '2026-04-28 00:04:56'),
(14, 10, 'TISSOT PRX 40MM', 'tissot-prx-40mm', 'T137.410.16.041.00', 'Weight : 130\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.4\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA F06.115\r\nPower Reserve : Quartz', 1, 3, '2026-04-28 00:21:30', '2026-04-28 01:27:23'),
(15, 10, 'TISSOT PRX POWERMATIC 80 40MM ( ICE BLUE DIAL )', 'tissot-prx-powermatic-80-40mm-ice-blue-dial-', 'T137.407.11.351.00', 'Weight : 138\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.9\r\nCrystal : Scratch-resistant sapphire crystal with antireflective coating\r\nCase Option : See-through caseback\r\nMovement : Swiss automatic\r\nModel: Powermatic 80\r\nPower Reserve : Power reserve up to 80 hours', 1, 4, '2026-04-28 00:28:03', '2026-04-28 01:26:55'),
(16, 10, 'TISSOT PRX POWERMATIC 80 40MM ( GREEN DIAL )', 'tissot-prx-powermatic-80-40mm-green-dial-', 'T137.407.11.091.00', 'Weight : 138\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years International\r\nCase Width : 40mm\r\nCase Thickness : 10.9\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :  see through caseback\r\nMovement : Swiss automatic\r\nModel : POWERMATIC 80.111\r\nPower Reserve : 80 hours', 0, 5, '2026-04-28 00:32:36', '2026-04-28 00:32:36'),
(17, 10, 'TISSOT PRX POWERMATIC 80 40MM', 'tissot-prx-powermatic-80-40mm', 'T137.407.21.031.00', 'Weight : 138\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.9\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :  see through caseback\r\nMovement : Swiss automatic\r\nModel : POWERMATIC 80.111\r\nPower Reserve : 80 hours', 0, 3, '2026-04-28 00:38:37', '2026-04-28 01:06:37'),
(18, 10, 'TISSOT SEASTAR 1000 CHRONOGRAPH ', 'tissot-seastar-1000-chronograph--2', 'T120.417.37.051.00', 'Weight : 109\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45mm\r\nCase Thickness : 12.8\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : Standard buckle\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz', 0, 14, '2026-04-28 00:45:30', '2026-05-02 16:13:11'),
(19, 10, 'TISSOT SEASTAR 1000 QUARTZ CHRONOGRAPH ', 'tissot-seastar-1000-quartz-chronograph--1', 'T120.417.11.091.01', 'Weight : 180\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45mm\r\nCase Thickness : 12.8\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz', 0, 15, '2026-04-28 00:52:18', '2026-05-02 16:13:49'),
(20, 10, 'TISSOT SEASTAR 1000 CHRONOGRAPH ', 'tissot-seastar-1000-chronograph-', 'T120.417.11.041.01', 'Weight : 180\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45mm\r\nCase Thickness : 12.8\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz\r\n     ', 1, 17, '2026-04-28 01:00:34', '2026-04-28 10:07:50'),
(21, 10, 'TISSOT SEASTAR 1000 CHRONOGRAPH ', 'tissot-seastar-1000-chronograph--1', 'T120.417.11.051.01', 'Weight : 180\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45mm\r\nCase Thickness : 12.8\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz', 0, 18, '2026-04-28 01:06:16', '2026-04-28 10:08:03'),
(22, 10, 'TISSOT PRX POWERMATIC 80 40MM ', 'tissot-prx-powermatic-80-40mm-', 'T137.407.11.051.01', 'Weight : 138 g\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10.93 mm\r\nCrystal : Scratch-resistant sapphire crystal with antireflective coating\r\nCase Option : See-through caseback\r\nMovement : Swiss automatic\r\nModel : Powermatic 80\r\nPower Reserve : Up to 80 hours', 0, 5, '2026-04-28 09:49:12', '2026-04-28 09:49:12'),
(23, 10, 'TISSOT PRX POWERMATIC 80 40MM ( BLACK DIAL )', 'tissot-prx-powermatic-80-40mm-black-dial-', 'T137.407.11.051.00', 'Weight : 138\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years International\r\nCase Width : 40mm\r\nCase Thickness : 10.9\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :  see through caseback\r\nMovement : Swiss automatic\r\nModel : POWERMATIC 80.111\r\nPower Reserve : 80 hours', 0, 8, '2026-04-28 10:05:45', '2026-04-28 10:08:44'),
(24, 10, 'TISSOT PRX 40MM ( WHITE DIAL )', 'tissot-prx-40mm-white-dial-', 'T137.410.17.011.00', 'Model: F06.115 (Caliber 11 1/2\'\'\')\r\nMovement: Swiss quartz\r\nBattery: Renata 371 (EOL indicator included)\r\nCase Width: 40mm\r\nCase Thickness: 10.4mm\r\nWeight: 86g\r\nCrystal: Scratch-resistant sapphire crystal\r\nCase Options: Tonneau-shaped 316L stainless steel\r\nWater Resistance: 10 bar (100m / 330ft)\r\nWarranty: 2 Years International', 0, 9, '2026-04-28 10:17:12', '2026-04-28 10:17:12'),
(25, 10, 'TISSOT PRX 40MM ( BLACK DIAL )', 'tissot-prx-40mm-black-dial-', 'T137.410.17.051.00', 'Movement: Swiss Quartz\r\nCaliber: ETA F06.115\r\nPower Reserve: Quartz (Long-life battery)\r\nCase Width: 40mm\r\nCase Thickness: 10.4mm\r\nWeight: 130g\r\nCrystal: Scratch-resistant sapphire crystal\r\nCase Option: Screw-down crown and caseback\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nDial: Black sunray with Super-LumiNova® hands and indexes\r\nStrap: Black synthetic rubber with waffle texture', 0, 10, '2026-04-28 10:26:21', '2026-04-28 10:26:21'),
(26, 10, 'TISSOT PRX 35MM ', 'tissot-prx-35mm-', 'T137.210.11.041.00', 'Weight: 97g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 35mm\r\nCase Thickness: 9.6mm\r\nCrystal: Scratch-resistant sapphire crystal\r\nCase Option: See-through caseback\r\nMovement: Swiss quartz\r\nModel: ETA F06.115\r\nPower Reserve: Quartz', 0, 11, '2026-04-28 10:47:20', '2026-04-28 10:47:20'),
(27, 10, 'TISSOT PRX UGO ROBOT GRENDIZER 40MM', 'tissot-prx-ugo-robot-grendizer-40mm', 'T137.407.11.041.02', 'Weight: 130g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 40mm\r\nCase Thickness: 10.9mm\r\nCrystal: Scratch-resistant sapphire crystal\r\nCase Option: See-through caseback\r\nMovement: Swiss automatic\r\nModel: POWERMATIC 80.111\r\nPower Reserve: Up to 80 hours', 0, 13, '2026-04-28 11:24:54', '2026-04-28 11:24:54'),
(28, 10, 'TISSOT SEASTAR 1000 QUARTZ CHRONOGRAPH ', 'tissot-seastar-1000-quartz-chronograph-', 'T120.417.11.421.00', 'Weight : 180g\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45.5mm\r\nCase Thickness : 12.8mm\r\nCrystal : Scratch-resistant sapphire crystal with double-sided antireflective coating\r\nCase Option : Screw-down crown and caseback, Screw-down pushers, Aluminum bezel ring\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz (Battery type Renata 394)', 0, 17, '2026-04-28 11:35:26', '2026-04-28 11:37:49'),
(29, 10, 'TISSOT SEASTAR 1000 QUARTZ CHRONOGRAPH', 'tissot-seastar-1000-quartz-chronograph', 'T120.417.11.041.03', 'Weight : 180\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 45.5mm\r\nCase Thickness : 12.8\r\nCrystal : Scratch-resistant sapphire crystal with antireflective coating\r\nCase Option : Screw-down crown, caseback, and ceramic bezel ring\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : No (Battery EOL indicate )', 1, 18, '2026-04-28 11:48:49', '2026-05-02 16:14:49'),
(30, 10, 'TISSOT SEASTAR 1000 CHRONOGRAPH', 'tissot-seastar-1000-chronograph', 'T120.417.11.051.00', 'Weight: 180g\r\nWater Resistance: Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty: 2 Years\r\nCase Width: 45.5mm\r\nCase Thickness: 12.8mm\r\nCrystal: Scratch-resistant sapphire crystal with double-sided anti-reflective coating\r\nCase Option: Screw-down crown, caseback, and chronograph pushers\r\nMovement: Swiss quartz\r\nModel: ETA G10.212\r\nPower Reserve: Quartz (with EOL / End of Life indicator)', 0, 19, '2026-04-28 11:57:45', '2026-04-28 11:57:45'),
(31, 10, 'TISSOT SEASTAR 1000 40MM', 'tissot-seastar-1000-40mm', ' T120.410.11.051.00', 'Weight: 134g\r\nWater Resistance: Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty: 2 Years\r\nCase Width: 40mm\r\nCase Thickness: 10mm\r\nCrystal: Scratch-resistant sapphire crystal with anti-reflective coating\r\nCase Option: Screw-down crown and caseback\r\nMovement: Swiss quartz\r\nModel: ETA F06.412\r\nPower Reserve: Quartz (with EOL / End of Life indicator)', 0, 20, '2026-04-28 12:04:40', '2026-04-28 12:04:40'),
(32, 10, 'TISSOT SEASTAR 1000 40MM', 'tissot-seastar-1000-40mm-1', 'T120.410.11.041.00', 'Weight : 134\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years international\r\nCase Width : 40mm\r\nCase Thickness : 10\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :Screw-down crown and caseback, Anti-clockwise rotating bezel, Mineral bezel ring\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz', 0, 21, '2026-04-28 12:08:29', '2026-04-28 12:08:29'),
(33, 10, 'TISSOT T-RACE CHRONOGRAPH', 'tissot-t-race-chronograph', 'T141.417.17.011.00', 'Weight : 114\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years international\r\nCase Width : 45mm\r\nCase Thickness : 11.8\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :  see through caseback\r\nMovement : Swiss quartz\r\nPower Reserve : quartz', 0, 22, '2026-04-28 12:28:01', '2026-04-28 12:28:01'),
(34, 10, 'TISSOT GENTLEMAN', 'tissot-gentleman', 'T127.410.11.041.00', 'Weight : 142g\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 8.52mm\r\nCrystal : Domed scratch-resistant sapphire crystal\r\nCase Option : None (Standard push/pull crown and solid caseback)\r\nMovement : Swiss quartz\r\nModel : ETA F06.115\r\nPower Reserve : Quartz (End-of-Life indicator)', 0, 23, '2026-04-28 12:33:34', '2026-04-28 12:33:34'),
(35, 10, 'TISSOT SUPERSPORT', 'tissot-supersport', 'T125.617.11.051.00', 'Weight : 188\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years International\r\nCase Width : 45.50mm\r\nCase Thickness : 11.9\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option :Interchangeable quick release bracelet, Folding clasp with safety and diver\r\nextension\r\nMovement : Swiss quartz\r\nPower Reserve : Quartz', 0, 24, '2026-04-28 12:36:52', '2026-04-28 12:36:52'),
(36, 10, 'T-RACE MOTOGP CHRONOGRAPH 2023 LIMITED EDITION', 't-race-motogp-chronograph-2023-limited-edition', 'T141.417.37.057.01', 'Weight : 134\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 1000 ft)\r\nWarranty : 2 Years\r\nCase Width : 40mm\r\nCase Thickness : 10\r\nCrystal : Scratch-resistant sapphire crystal with double-sided antireflective coating\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz (EOL indicator)', 1, 25, '2026-04-28 12:41:52', '2026-04-29 13:34:04'),
(38, 10, 'TISSOT SUPERSPORT CHRONO BASKETBALL EDITION', 'tissot-supersport-chrono-basketball-edition', 'T125.617.36.081.00', 'Weight : 104\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 45.5mm\r\nCase Thickness : 11.9\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : Aluminium bezel ring\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz (EOL indicator)', 0, 26, '2026-04-28 12:45:45', '2026-04-28 12:45:45'),
(39, 10, 'TISSOT PR 100 CHRONOGRAPH', 'tissot-pr-100-chronograph', 'T101.417.11.041.00', 'Weight : 149\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years\r\nCase Width : 41mm\r\nCase Thickness : 10.7\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : None\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quartz (EOL indicator)', 0, 27, '2026-04-28 12:49:41', '2026-04-28 12:49:41'),
(40, 10, 'TISSOT TRADITION', 'tissot-tradition', 'T063.610.16.047.00', 'Weight : 62\r\nWater Resistance : Water-resistant up to a pressure of 3 bar (30 m / 100 ft)\r\nWarranty : 2 Years\r\nCase Width : 42mm\r\nCase Thickness : 7.5\r\nCrystal : Domed scratch-resistant sapphire crystal\r\nCase Option : None\r\nMovement : Swiss quartz\r\nModel : ETA F06.111\r\nPower Reserve : Quartz (EOL indicator)', 0, 28, '2026-04-28 12:52:58', '2026-04-28 12:52:58'),
(41, 10, 'TISSOT TRADITION', 'tissot-tradition-1', 'T063.610.36.038.00', 'Weight : 62\r\nWater Resistance : Water-resistant up to a pressure of 3 bar (30 m / 100 ft)\r\nWarranty : 2 Years\r\nCase Width : 42mm\r\nCase Thickness : 7.5\r\nCrystal : Domed scratch-resistant sapphire crystal\r\nCase Option : Rose gold PVD coating\r\nMovement : Swiss quartz\r\nModel : ETA F06.111\r\nPower Reserve : Quartz (EOL indicator)', 0, 29, '2026-04-28 12:55:36', '2026-04-28 12:55:36'),
(42, 10, 'TISSOT TRADITION', 'tissot-tradition-2', 'T063.610.16.037.00', 'Weight : 62\r\nWater Resistance : Water-resistant up to a pressure of 3 bar (30 m / 100 ft)\r\nWarranty : 2 Years\r\nCase Width : 42mm\r\nCase Thickness : 7.5\r\nCrystal : Domed scratch-resistant sapphire crystal\r\nCase Option : None\r\nMovement : Swiss quartz\r\nModel : ETA F06.111\r\nPower Reserve : Quartz (EOL indicator)', 0, 30, '2026-04-28 12:58:42', '2026-04-28 12:58:42'),
(43, 11, 'EMPORIO ARMANI PAOLO CHRONOGRAPH ', 'emporio-armani-paolo-chronograph-', 'AR11527', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Paolo\r\nStrap Material: Stainless Steel\r\nStrap Color: Two-Tone (Silver & Gold)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver with Gold Bezel\r\nDial Color: Grey Sunray\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 1, '2026-04-28 14:22:05', '2026-04-29 20:17:39'),
(44, 11, 'EMPORIO ARMANI PAOLO CHRONOGRAPH', 'emporio-armani-paolo-chronograph', 'AR11528', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Paolo\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Color: Blue\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 2, '2026-04-28 14:33:52', '2026-04-28 23:39:00'),
(45, 11, 'EMPORIO ARMANI PAOLO CHRONOGRAPH', 'emporio-armani-paolo-chronograph-1', 'AR11529', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Paolo\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Color: Green\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 3, '2026-04-28 14:40:42', '2026-04-28 23:39:29'),
(46, 11, 'EMPORIO ARMANI  THREE - HAND DATE BLACK LEATHER WATCH', 'emporio-armani-three---hand-date-black-leather-watch', 'AR11516', 'Case Size: 42 mm\r\nMovement: Quartz Chronograph\r\nPlatform: WORLD EXPLORER\r\nStrap Material: Leather\r\nStrap Colour: Black\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Gunmetal\r\nDial Colour: Black,Grey\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 4, '2026-04-28 16:43:45', '2026-04-28 16:43:45'),
(47, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph-', 'AR7009', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Blue\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 5, '2026-04-28 16:53:22', '2026-04-28 23:40:14'),
(48, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--1', 'AR70010', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Ceramic\r\nStrap Colour: Black\r\nWater Resistance: 10 ATM\r\nCase Material: Ceramic\r\nCase Colour: Black\r\nDial Colour: Black\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 6, '2026-04-28 17:01:13', '2026-04-28 23:40:42'),
(49, 11, 'EMPORIO ARMANI MECCANICO AUTOMATIC  ', 'emporio-armani-meccanico-automatic-', 'AR60003', 'Case Size: 43 mm\r\nMovement: Mechanical Automatic\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Black\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Skeleton / Silver\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: N/A (Automatic Movement)', 0, 7, '2026-04-28 17:06:11', '2026-05-22 06:52:08'),
(50, 11, 'EMPORIO ARMANI MECCANICO AUTOMATIC ', 'emporio-armani-meccanico-automatic--1', 'AR60004', 'Case Size: 43 mm\r\nMovement: Mechanical Automatic\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Black\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Rose Gold\r\nDial Colour: Skeleton / Black\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: N/A (Automatic Movement)', 0, 8, '2026-04-28 17:13:25', '2026-05-22 06:52:41'),
(51, 11, 'EMPORIO ARMANI MECCANICO AUTOMATIC ', 'emporio-armani-meccanico-automatic--2', 'AR60005', 'Case Size: 43 mm\r\nMovement: Mechanical Automatic\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Brown\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Rose Gold\r\nDial Colour: Skeleton / Silver\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: N/A (Automatic Movement)', 0, 9, '2026-04-28 17:19:11', '2026-04-28 23:43:42'),
(52, 11, 'EMPORIO ARMANI CHRONOGRAPH  ', 'emporio-armani-chronograph-', 'AR11602', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Black\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 10, '2026-04-28 17:25:33', '2026-04-28 23:44:31'),
(53, 11, 'EMPORIO ARMANI CHRONOGRAPH CHAMPAGNE ', 'emporio-armani-chronograph-champagne-', 'AR11605', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver and Gold)\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Champagne\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 11, '2026-04-28 17:31:58', '2026-04-28 23:45:34'),
(54, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH CHAMPAGNE ', 'emporio-armani-world-explorer-chronograph-champagne-', 'AR11606', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver and Gold)\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Gold Bezel\r\nDial Colour: Champagne\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 12, '2026-04-28 17:36:17', '2026-04-28 23:46:53'),
(55, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--2', 'AR11591', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver and Rose Gold)\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Rose Gold Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 13, '2026-04-28 17:39:39', '2026-04-28 23:47:37'),
(56, 11, 'EMPORIO ARMANI WORLD EXPLORER GMT ', 'emporio-armani-world-explorer-gmt-', 'AR11592', 'Case Size: 43 mm\r\nMovement: Quartz GMT\r\nPlatform: N/A\r\nStrap Material: Silicone\r\nStrap Colour: Blue\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 14, '2026-04-28 17:44:48', '2026-04-28 23:48:32'),
(57, 11, 'EMPORIO ARMANI CHRONOGRAPH ', 'emporio-armani-chronograph--1', 'AR11579', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver and Gold)\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Gold Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 15, '2026-04-28 17:50:11', '2026-04-28 23:49:06'),
(58, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--3', 'AR11586', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver and Gold)\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Gold Bezel\r\nDial Colour: Green\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 16, '2026-04-28 18:09:32', '2026-04-28 23:49:54'),
(59, 11, 'EMPORIO ARMANI WORLD EXPLORER GMT ', 'emporio-armani-world-explorer-gmt--1', 'AR11589', 'Case Size: 43 mm\r\nMovement: Quartz GMT\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Green & Black Bezel\r\nDial Colour: Black\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 17, '2026-04-28 18:12:57', '2026-04-28 23:50:41'),
(60, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--4', 'AR11587', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel Mesh\r\nStrap Colour: Silver\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Blue Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Mesh Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 18, '2026-04-28 18:16:09', '2026-04-28 23:51:34'),
(61, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--5', 'AR11588', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Silicone\r\nStrap Colour: Blue\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Blue Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 19, '2026-04-28 18:32:53', '2026-04-28 23:52:12'),
(62, 11, 'EMPORIO ARMANI WORLD EXPLORER GMT ', 'emporio-armani-world-explorer-gmt--2', 'AR11590', 'Case Size: 43 mm\r\nMovement: Quartz GMT\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Red & Blue Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 20, '2026-04-28 18:36:51', '2026-04-28 23:52:49'),
(63, 11, 'EMPORIO ARMANI CHRONOGRAPH ', 'emporio-armani-chronograph--2', 'AR11549', 'Case Size: 42MM\r\nMovement: Quartz Chronograph\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Color: Brown\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Color: Black\r\nStrap Width: 22MM\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 21, '2026-04-28 18:40:10', '2026-04-28 23:53:20'),
(64, 11, 'EMPORIO ARMANI CHRONOGRAPH ', 'emporio-armani-chronograph--3', 'AR11554', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Brown\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Rose Gold\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 22, '2026-04-28 19:04:57', '2026-04-28 23:54:01'),
(65, 11, 'EMPORIO ARMANI WORLD EXPLORER CHRONOGRAPH ', 'emporio-armani-world-explorer-chronograph--6', 'AR11556', 'Case Size: 43 mm\r\nMovement: Chronograph\r\nPlatform: N/A\r\nStrap Material: Leather\r\nStrap Colour: Brown\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Rose Gold / Blue Bezel\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 23, '2026-04-28 19:08:06', '2026-04-28 23:55:41'),
(67, 11, 'EMPORIO ARMANI CLAUDIO CHRONOGRAPH ', 'emporio-armani-claudio-chronograph-', 'AR11560', 'Technical Specifications\r\nCase Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Claudio\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Color: Black\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 24, '2026-04-28 19:21:30', '2026-04-28 23:56:29'),
(68, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports', 'SRPD51K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 1, '2026-04-29 00:03:35', '2026-04-29 00:03:57'),
(69, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-1', 'SRPD53K1', 'Weight: 170g  \r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)  \r\nWarranty: 2 Years  \r\nCase Width: 42.5mm  \r\nCase Thickness: 13.4mm  \r\nCrystal: Hardlex crystal  \r\nCase Option: See-through screw caseback and push-pull crown  \r\nMovement: Japanese automatic  \r\nModel: Calibre 4R36  \r\nPower Reserve: Approximately 41 hours', 0, 2, '2026-04-29 00:08:10', '2026-04-29 00:08:10'),
(70, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-2', 'SRPD55K1', 'Weight: 170g  \r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)  \r\nWarranty: 2 Years\r\nCase Width: 42.5mm  \r\nCase Thickness: 13.4mm  \r\nCrystal: Hardlex crystal  \r\nCase Option: See-through screw caseback and push-pull crown  \r\nMovement: Japanese automatic  \r\nModel: Calibre 4R36  \r\nPower Reserve: Approximately 41 hours', 0, 3, '2026-04-29 00:11:29', '2026-04-29 00:11:29'),
(71, 12, 'SEIKO 5 SPORT', 'seiko-5-sport', 'SRPD57K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: See-through screw caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 4, '2026-04-29 00:14:36', '2026-04-29 00:14:36'),
(72, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-3', 'SRPD59K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: See-through screw caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 5, '2026-04-29 00:16:56', '2026-04-29 00:16:56'),
(73, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-4', 'SRPD61K1', 'Weight: 170g  \r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)  \r\nWarranty: 2 Years\r\nCase Width: 42.5mm  \r\nCase Thickness: 13.4mm  \r\nCrystal: Hardlex crystal  \r\nCase Option: See-through screw caseback and push-pull crown  \r\nMovement: Japanese automatic  \r\nModel: Calibre 4R36  \r\nPower Reserve: Approximately 41 hours', 0, 6, '2026-04-29 00:20:42', '2026-04-29 00:20:42'),
(74, 12, 'SEIKO 5 SPORTS ', 'seiko-5-sports-', 'SRPD63K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: See-through screw caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hour', 0, 7, '2026-04-29 00:23:42', '2026-04-29 00:23:42'),
(75, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-5', 'SRPD65K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: Hard-coated stainless steel with see-through screw caseback\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 8, '2026-04-29 00:26:29', '2026-04-29 00:26:29'),
(76, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-6', 'SRPD76K1', 'Weight: 100g  \r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)  \r\nWarranty: 2 Years\r\nCase Width: 42.5mm  \r\nCase Thickness: 13.4mm  \r\nCrystal: Hardlex crystal  \r\nCase Option: Rose gold-tone case with see-through screw caseback and push-pull crown  \r\nMovement: Japanese automatic  \r\nModel: Calibre 4R36  \r\nPower Reserve: Approximately 41 hours', 0, 9, '2026-04-29 00:31:20', '2026-04-29 13:39:02'),
(77, 12, 'SEIKO 5 SPORTS', 'seiko-5-sports-7', 'SRPD51K2', 'Weight: 94g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: See-through screw caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 10, '2026-04-29 00:34:12', '2026-04-29 00:34:12'),
(78, 12, 'SEIKO 5 SPORTS AUTOMATIC ', 'seiko-5-sports-automatic-', 'SRPD55K3', 'Weight: 94g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 11, '2026-04-29 08:45:41', '2026-05-22 06:53:16'),
(79, 12, 'SEIKO 5 SPORTS SKELETON STYLE', 'seiko-5-sports-skeleton-style', 'SRPJ45K1', 'Weight: 93g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: Translucent dial and screw-down exhibition caseback\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 12, '2026-04-29 08:53:22', '2026-04-29 08:53:22'),
(80, 12, 'SEIKO 5 SPORTS TIME SONAR', 'seiko-5-sports-time-sonar', 'SRPJ47K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 13, '2026-04-29 09:25:15', '2026-04-29 09:25:15'),
(81, 12, 'SEIKO 5 SPORTS GMT BLACK GRAPE', 'seiko-5-sports-gmt-black-grape', 'SSK001K1', 'Weight: 161g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.6mm\r\nCrystal: Hardlex crystal with Lüpe (magnified date)\r\nCase Option: See-through & screw case back with push-pull crown\r\nMovement: Japanese automatic GMT\r\nModel: Calibre 4R34\r\nPower Reserve: Approximately 41 hours', 0, 14, '2026-04-29 09:28:13', '2026-04-29 09:28:13'),
(82, 12, 'SEIKO 5 SPORTS GMT BLUEBERRY ', 'seiko-5-sports-gmt-blueberry-', 'SSK003K1', 'Weight: 161g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.6mm\r\nCrystal: Hardlex crystal with cyclops (magnified date)\r\nCase Option: See-through & screw case back with push-pull crown\r\nMovement: Japanese automatic GMT\r\nModel: Calibre 4R34\r\nPower Reserve: Approximately 41 hours', 0, 15, '2026-04-29 09:30:49', '2026-04-29 09:30:49'),
(83, 12, 'SEIKO 5 SPORTS GMT MIKAN ORANGE', 'seiko-5-sports-gmt-mikan-orange', 'SSK005K1', 'Weight: 161g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.6mm\r\nCrystal: Hardlex crystal with Cyclops lens\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic (GMT)\r\nModel: Calibre 4R34\r\nPower Reserve: Approximately 41 hours', 0, 16, '2026-04-29 09:43:11', '2026-04-29 09:43:11'),
(84, 12, 'SEIKO THONG SIA EXCLUSIVE ICE BLUE LIMITED ADDITION ', 'seiko-thong-sia-exclusive-ice-blue-limited-addition-', 'SSK029K1', 'Weight: 161g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.6mm\r\nCrystal: Hardlex crystal with Cyclops lens\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic (GMT)\r\nModel: Calibre 4R34\r\nPower Reserve: Approximately 41 hours', 0, 17, '2026-04-29 09:47:48', '2026-04-29 09:47:48'),
(85, 12, 'SEIKO THONG SIA EXCLUSIVE PASSION RED LIMITED ADDITION ', 'seiko-thong-sia-exclusive-passion-red-limited-addition-', 'SSK031K1', 'Weight: 161g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.6mm\r\nCrystal: Hardlex crystal with Cyclops lens\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic (GMT)\r\nModel: Calibre 4R34\r\nPower Reserve: Approximately 41 hours', 0, 18, '2026-04-29 09:51:43', '2026-04-29 09:51:43'),
(86, 12, 'SEIKO SPORT STYLE RALLY DRIVER', 'seiko-sport-style-rally-driver', 'SRPK09K1', 'Weight: 165g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Curved Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 1, 19, '2026-04-29 09:54:45', '2026-04-29 13:38:07'),
(87, 12, 'SEIKO SPORT STYLE ORANGE RALLY', 'seiko-sport-style-orange-rally', 'SRPK11K1', 'Weight: 165g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Curved Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 20, '2026-04-29 09:57:16', '2026-04-29 09:57:16'),
(88, 12, 'SEIKO SPORT STYLE CHECKERED FLAG', 'seiko-sport-style-checkered-flag', 'SRPK13K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Curved Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 21, '2026-04-29 09:59:32', '2026-04-29 09:59:32'),
(89, 12, 'SEIKO SPORT STYLE TEAL/BLUE DIAL', 'seiko-sport-style-teal-blue-dial', 'SRPK65K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Curved Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 22, '2026-04-29 10:03:33', '2026-04-29 10:52:58'),
(90, 12, 'SEIKO SPORTS STYLE NEO-RETRO', 'seiko-sports-style-neo-retro', 'SRPK67K1', 'Weight: 170g\r\nWater Resistance: Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty: 2 Years\r\nCase Width: 42.5mm\r\nCase Thickness: 13.4mm\r\nCrystal: Curved Hardlex crystal\r\nCase Option: Screw-down exhibition caseback and push-pull crown\r\nMovement: Japanese automatic\r\nModel: Calibre 4R36\r\nPower Reserve: Approximately 41 hours', 0, 23, '2026-04-29 10:07:28', '2026-04-29 10:07:28'),
(91, 11, 'EMPORIO ARMANI FEDERICO CHRONOGRAPH ', 'emporio-armani-federico-chronograph-', 'AR11561', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Federico\r\nStrap Material: Stainless Steel\r\nStrap Color: Gunmetal / Dark Grey\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gunmetal / Dark Grey\r\nDial Color: Blue\r\nStrap Width: 20MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 25, '2026-04-29 12:02:36', '2026-04-29 12:02:36'),
(92, 11, 'EMPORIO ARMANI FEDERICO CHRONOGRAPH ', 'emporio-armani-federico-chronograph--1', 'AR11562', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Federico\r\nStrap Material: Stainless Steel\r\nStrap Color: Black\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Color: Green\r\nStrap Width: 20MM\r\nClosure: 2-Push Deployment\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR936SW', 0, 26, '2026-04-29 12:08:20', '2026-04-29 12:08:20'),
(93, 11, 'EMPORIO ARMANI FEDERICO', 'emporio-armani-federico', 'AR11563', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Federico\r\nStrap Material: Leather\r\nStrap Color: Brown\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nDial Color: Blue\r\nStrap Width: 20MM\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR936SW', 0, 27, '2026-04-29 12:11:52', '2026-04-29 12:11:52'),
(94, 11, 'EMPORIO ARMANI WORLD EXPLORER DRIVER CHRONOGRAPH ', 'emporio-armani-world-explorer-driver-chronograph-', 'AR80050', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: World Explorer\r\nStrap Material: Stainless Steel\r\nStrap Color: Black\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Color: Black\r\nStrap Width: 22MM\r\nClosure: Bracelet Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 28, '2026-04-29 12:17:26', '2026-04-29 12:17:26'),
(95, 11, 'EMPORIO ARMANI CLAUDIO CHRONOGRAPH ', 'emporio-armani-claudio-chronograph--1', 'AR11361', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Claudio\r\nStrap Material: Stainless Steel\r\nStrap Color: Two-Tone (Silver and Gold)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Two-Tone (Silver and Gold)\r\nDial Color: Green\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 29, '2026-04-29 12:26:13', '2026-04-29 12:26:13'),
(96, 11, 'EMPORIO ARMANI CLAUDIO CHRONOGRAPH ', 'emporio-armani-claudio-chronograph--2', 'AR11363', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Claudio\r\nStrap Material: Stainless Steel\r\nStrap Color: Black\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Color: Grey\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 30, '2026-04-29 12:30:12', '2026-04-29 12:30:12'),
(97, 11, 'EMPORIO ARMANI WORLD EXPLORER/DRIVER', 'emporio-armani-world-explorer-driver', 'AR11362', 'Case Size: 43 mm\r\nMovement: Quartz Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Two-Tone (Silver / Gold-tone)\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Blue\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 31, '2026-04-29 12:39:14', '2026-04-29 12:39:14'),
(98, 11, 'EMPORIO ARMANI WORLD EXPLORER / DRIVER', 'emporio-armani-world-explorer-driver-1', 'AR11360', 'Case Size: 43 mm\r\nMovement: Quartz Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Black Bezel\r\nDial Colour: Black\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 32, '2026-04-29 12:42:30', '2026-04-29 12:42:30'),
(99, 11, 'EMPORIO ARMANI WORLD EXPLORER ', 'emporio-armani-world-explorer-', 'AR11500', 'Case Size: 43 mm\r\nMovement: Quartz Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver / Green Bezel\r\nDial Colour: Green\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 33, '2026-04-29 12:48:04', '2026-04-29 12:48:04'),
(100, 11, 'EMPORIO ARMANI GIANNI T-BAR', 'emporio-armani-gianni-t-bar', 'AR11480', 'Case Size: 43 mm\r\nMovement: Quartz Chronograph\r\nPlatform: N/A\r\nStrap Material: Stainless Steel\r\nStrap Colour: Silver\r\nWater Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Colour: Silver\r\nDial Colour: Green\r\nStrap Width: 22 mm\r\nClosure: Butterfly Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 34, '2026-04-29 13:04:51', '2026-04-29 13:04:51'),
(101, 11, 'EMPORIO ARMANI WORLD EXPLORER', 'emporio-armani-world-explorer', 'AR11338', 'Case Size: 42MM\r\nMovement: Quartz \r\nPlatform: Diver\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver with Green Bezel\r\nDial Color: Green Sunray\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 35, '2026-04-29 13:10:42', '2026-04-29 13:10:42'),
(102, 11, 'EMPORIO ARMANI WORLD EXPLORER ', 'emporio-armani-world-explorer--1', 'AR11339', 'Case Size: 42MM\r\nMovement: Quartz Three-Hand\r\nPlatform: Diver\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver with Blue & Red (Pepsi) Bezel\r\nDial Color: Blue Sunray\r\nStrap Width: 22MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 36, '2026-04-29 13:14:20', '2026-04-29 13:14:20'),
(103, 11, 'EMPORIO ARMANI SEA EXPLORER', 'emporio-armani-sea-explorer', 'AR11340', 'Case Size: 42MM\r\nMovement: Quartz Three-Hand Date\r\nPlatform: Sea Explorer\r\nStrap Material: Stainless Steel\r\nStrap Color: Two-Tone (Silver & Rose Gold)\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver with Brown Bezel\r\nDial Color: Brown Sunray\r\nStrap Width: 22MM\r\nClosure: Bracelet Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 37, '2026-04-29 13:23:05', '2026-04-29 13:23:05'),
(104, 11, 'EMPORIO ARMANI CLAUDIO', 'emporio-armani-claudio', 'AR11481', 'Case Size: 43MM\r\nMovement: Quartz Chronograph\r\nPlatform: Claudio\r\nStrap Material: Stainless Steel\r\nStrap Color: Gunmetal\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gunmetal\r\nDial Color: Blue Sunray\r\nStrap Width: 20MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 38, '2026-04-29 13:25:29', '2026-04-29 13:25:29'),
(105, 11, 'EMPORIO ARMANI WORLD EXPLORER', 'emporio-armani-world-explorer-1', 'AR11398', 'Case Size: 42MM\r\nMovement: Quartz Three-Hand Date\r\nPlatform: World Explorer\r\nStrap Material: Stainless Steel\r\nStrap Color: Black\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black with Black Bezel\r\nDial Color: Grey Sunray\r\nStrap Width: 22MM\r\nClosure: Bracelet Deployant\r\nStrap Inner Circumference: 200+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 39, '2026-04-29 13:28:39', '2026-04-29 13:28:39'),
(106, 13, 'FOSSIL GRANT CHRONOGRAPH ', 'fossil-grant-chronograph-', 'FS5241', 'Case Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Grant\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel (Black Ion-Plated)\r\nCase Color: Black\r\nDial Colour: Black\r\nStrap Fashion Colour: Brown (Luggage)\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 1, '2026-04-29 15:09:54', '2026-04-29 15:09:54'),
(107, 13, 'FOSSIL EVANSTON', 'fossil-evanston', 'BQ2611', 'Case Size: 45 mm\r\nMovement: Quartz Multifunction\r\nPlatform: Evanston\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold\r\nDial Colour: Black\r\nStrap Fashion Colour: Gold\r\nInterchangeable Compatibility: 24 mm\r\nStrap Width: 24 mm\r\nClosure: 2-Pusher Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 2, '2026-04-29 15:13:46', '2026-04-29 15:13:46'),
(108, 13, 'FOSSIL TOWNSMAN', 'fossil-townsman', 'ME1138', 'Case Size: 44 mm\r\nMovement: Mechanical Twist (Quartz + Automatic)\r\nPlatform: Townsman\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nDial Colour: Blue (Skeleton)\r\nStrap Fashion Colour: Navy Blue\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 1, 3, '2026-04-29 15:16:41', '2026-04-29 15:16:41');
INSERT INTO `products` (`id`, `brand_id`, `name`, `slug`, `model`, `description`, `is_featured`, `sort_order`, `created_at`, `updated_at`) VALUES
(109, 13, 'FOSSIL GRANT TWIST MULTIFUNCTION ', 'fossil-grant-twist-multifunction-', 'ME1144', 'Case Size: 44 mm\r\nMovement: Mechanical Twist (Quartz + Automatic)\r\nPlatform: Townsman\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: White (Skeleton)\r\nStrap Fashion Colour: Dark Brown\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 4, '2026-04-29 15:20:45', '2026-05-22 06:51:38'),
(110, 13, 'FOSSIL GRANT AUTOMATIC ', 'fossil-grant-automatic-', 'ME3122', 'Case Size: 44 mm\r\nMovement: Automatic\r\nPlatform: Grant\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Amber / Cream (Skeleton)\r\nStrap Fashion Colour: Dark Brown\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: None (Automatic/Self-Winding)', 0, 5, '2026-04-29 15:23:35', '2026-04-29 15:23:35'),
(111, 13, 'FOSSIL EVERETT CHRONOGRAPH ', 'fossil-everett-chronograph-', 'FS6105', 'Case Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Everett\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Sky Blue\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: 18 mm (Integrated)\r\nStrap Width: 18 mm\r\nClosure: Single Press Deployant\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 1, 6, '2026-04-29 16:46:42', '2026-04-29 20:19:25'),
(112, 13, 'FOSSIL INSCRIPTION ', 'fossil-inscription-', 'FS6123', 'Case Size: 40 mm\r\nMovement: Three Hand Date\r\nPlatform: Inscription\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver/Gold (Two-Tone)\r\nDial Colour: Grey\r\nStrap Fashion Colour: Silver/Gold (Two-Tone)\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: 2 Pusher Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 7, '2026-04-29 16:49:35', '2026-04-29 16:49:35'),
(114, 13, 'FOSSIL INSCRIPTION ', 'fossil-inscription--2', 'FS6122', 'Movement: Three Hand Date\r\nPlatform: Inscription\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver/Black (Two-Tone)\r\nDial Colour: Grey\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: 2 Pusher Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 8, '2026-04-29 16:52:04', '2026-04-29 16:52:04'),
(115, 13, 'FOSSIL EVERETT', 'fossil-everett', 'FS6106', 'Case Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Everett\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Two-Tone (Silver/Gold)\r\nDial Colour: Green\r\nStrap Fashion Colour: Two-Tone (Silver/Gold)\r\nInterchangeable Compatibility: 18 mm (Integrated)\r\nStrap Width: 18 mm\r\nClosure: Single Press Deployant\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 9, '2026-04-29 16:54:45', '2026-04-29 16:54:45'),
(116, 13, 'FOSSIL BRONSON', 'fossil-bronson', 'FS5898', 'Case Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Bronson\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Green\r\nStrap Fashion Colour: Brown\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 10, '2026-04-29 16:56:34', '2026-04-29 16:56:34'),
(117, 13, 'FOSSIL BANNON', 'fossil-bannon', 'BQ2772', 'Case Size: 45 mm\r\nMovement: Multifunction\r\nPlatform: Bannon\r\nStrap Material: Silicone\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Smoke\r\nDial Colour: Blue\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR927SW', 0, 11, '2026-04-29 16:58:21', '2026-04-29 16:58:21'),
(118, 13, 'FOSSIL EVERETT', 'fossil-everett-1', 'FS6119', 'Case Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Everett\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold\r\nDial Colour: Gold\r\nStrap Fashion Colour: Gold\r\nInterchangeable Compatibility: 18 mm (Integrated)\r\nStrap Width: 18 mm\r\nClosure: Single Press Deployant\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 12, '2026-04-29 17:00:36', '2026-04-29 17:00:36'),
(119, 14, 'TAGHEUER AQUARACER PROFESSIONAL 300 DATE', 'tagheuer-aquaracer-professional-300-date', 'WBP5116.BA0013', 'Water Resistance : 300m\r\nWarranty : 2 Years international\r\nCase Width : 42mm\r\nBezel: Turning Bezel Ceramic\r\nCase Option :Folding Clasp Double-Security - Steel\r\nMovement : Calibre 5 Automatic\r\nPower Reserve : Automatic', 0, 0, '2026-04-29 20:30:04', '2026-04-29 20:30:04'),
(120, 14, 'TAGHEUER AQUARASER PROFESSIONAL 200 SOLARGRAPH', 'tagheuer-aquaraser-professional-200-solargraph', 'WBP1182.BF0000', 'Water Resistance : 200m\r\nWarranty : 2 Years international\r\nCase Width : 40mm\r\nBezel: Turning Bezel Titanium\r\nCase Option :Folding Clasp Push-Buttons - Sand Blasted Titanium grade 2\r\nMovement : TH50-00 Solar Quartz\r\nPower Reserve : Solar Quartz', 0, 0, '2026-04-29 20:34:36', '2026-04-29 20:34:36'),
(121, 13, 'FOSSIL TOWNSMAN', 'fossil-townsman-1', 'ME3136', 'Case Size: 44 mm\r\nMovement: Mechanical Twist (Quartz + Automatic)\r\nPlatform: Townsman\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nDial Color: Blue (Skeleton)\r\nStrap Fashion Color: Navy Blue\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 13, '2026-04-29 21:00:58', '2026-04-29 21:00:58'),
(122, 13, 'FOSSIL EVERETT', 'fossil-everett-2', 'ME3208', 'Case Size: 42 mm\r\nMovement: Automatic\r\nPlatform: EVERETT\r\nStrap Material: Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold\r\nDial Color: Black (Skeleton)\r\nStrap Fashion Color: Black\r\nInterchangeable Compatibility: 18 mm\r\nStrap Width: 18 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: No Battery Required (Mechanical)', 0, 14, '2026-04-29 21:12:15', '2026-04-29 21:12:15'),
(123, 13, 'FOSSIL THE COMMUTER TWIST', 'fossil-the-commuter-twist', 'ME1168', 'Case Size: 42 mm\r\nMovement: Twist (Quartz + Automatic)\r\nPlatform: The Commuter\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nDial Color: Black\r\nStrap Fashion Color: Black\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR920SW (371)', 0, 15, '2026-04-29 21:14:02', '2026-04-29 21:14:02'),
(124, 13, 'FOSSIL INSCRIPTION ', 'fossil-inscription--1', 'BQ2574', 'Case Size: 42 mm\r\nMovement: Automatic\r\nPlatform: Inscription\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Colour: Black Skeleton\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: 2-Push Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: No Battery (Automatic Movement)', 0, 16, '2026-04-29 21:24:46', '2026-04-29 21:24:46'),
(125, 13, 'FOSSIL INSCRIPTION AUTOMATIC ', 'fossil-inscription-automatic-', 'BQ2572', 'Case Size: 42 mm\r\nMovement: Automatic\r\nPlatform: Inscription\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold and Black\r\nDial Colour: Black Skeleton\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Single Prong Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: No Battery (Automatic Movement)', 0, 17, '2026-04-29 21:28:01', '2026-04-29 21:28:01'),
(126, 13, 'FOSSIL MODERN MACHINE AUTOMATIC ', 'fossil-modern-machine-automatic-', 'ME3133', 'Case Size: 45 mm\r\nMovement: Automatic\r\nPlatform: Modern Machine\r\nStrap Material: Stainless Steel and Silicone\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Colour: Blue Skeleton\r\nStrap Fashion Colour: Black and Blue\r\nInterchangeable Compatibility: 24 mm\r\nStrap Width: 24 mm\r\nClosure: Push-Button Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: No Battery (Automatic Movement)', 0, 18, '2026-04-29 21:29:43', '2026-04-29 21:29:43'),
(127, 13, 'FOSSIL MODERN MACHINE AUTOMATIC SKELETON ', 'fossil-modern-machine-automatic-skeleton-', 'ME3081', 'Case Size: 50 mm\r\nMovement: Mechanical Automatic\r\nPlatform: Modern Machine\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Black Skeleton\r\nInterchangeable Compatibility: 24 mm\r\nStrap Width: 24 mm\r\nClosure: Single Press Deployant\r\nStrap Inner Circumference: 200 +/- 5 mm', 0, 19, '2026-04-29 23:44:23', '2026-04-29 23:44:23'),
(128, 13, 'FOSSIL MODERN MACHINE AUTOMATIC SKELETON ', 'fossil-modern-machine-automatic-skeleton--1', 'ME3135', 'Case Size: 44 mm\r\nMovement: Mechanical Automatic\r\nPlatform: Modern Machine\r\nStrap Material: Genuine Leather\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Blue and Silver\r\nDial Colour: Blue Skeleton\r\nStrap Fashion Colour: Brown\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm', 0, 20, '2026-04-29 23:47:36', '2026-04-29 23:47:36'),
(129, 13, 'FOSSIL MACHINE CHRONOGRAPH ', 'fossil-machine-chronograph-', 'FS6099', 'Technical Specifications\r\nCase Size: 44 mm\r\nMovement: Quartz Chronograph\r\nPlatform: Machine\r\nStrap Material: Silicone\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel (Black Ion-Plated)\r\nCase Color: Black\r\nDial Colour: Black\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 21, '2026-04-29 23:50:07', '2026-04-29 23:50:07'),
(130, 10, 'TISSOT T-WAVE', 'tissot-t-wave', 'T112.210.33.051.00 ', 'Weight : 73g\r\nWater Resistance : Water-resistant up to a pressure of 3 bar (30 m / 100 ft)\r\nWarranty : 2 Years\r\nCase Width : 30mm\r\nCase Thickness : 8.7mm\r\nCrystal : Domed scratch-resistant sapphire crystal\r\nCase Option : Standard crown and snap caseback\r\nMovement : Swiss quartz\r\nModel : ETA F04.111\r\nPower Reserve : Quartz (with EOL indicator)', 1, 2, '2026-04-30 11:37:23', '2026-04-30 11:37:23'),
(131, 10, 'TISSOT BELLISSIMA SMALL LADY', 'tissot-bellissima-small-lady', 'T126.010.22.013.01', 'Weight : 59g\r\nWater Resistance : Water-resistant up to a pressure of 5 bar (50 m / 165 ft)\r\nWarranty : 2 Years\r\nCase Width : 26mm\r\nCase Thickness : 6.85mm\r\nCrystal : Domed scratch-resistant sapphire crystal with antireflective coating\r\nCase Option : White ceramic cabochon crown\r\nMovement : Swiss quartz\r\nModel : ETA F03.111\r\nPower Reserve : Quartz (with EOL indicator)', 1, 0, '2026-04-30 11:42:01', '2026-04-30 11:42:01'),
(132, 10, 'TISSOT BALLADE 34MM', 'tissot-ballade-34mm', 'T156.210.22.041.00', 'Weight : 85.00\r\nWater Resistance : Water-resistant up to a pressure of 30 bar (300 m / 100 ft)\r\nWarranty : 2 Years International\r\nCase Width : 34mm\r\nCase Thickness : 8.25\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : screw-down crown and caseback\r\nMovement : Swiss quartz\r\nModel : ETA G10.212\r\nPower Reserve : Quart', 1, 0, '2026-04-30 22:50:10', '2026-04-30 22:50:10'),
(133, 13, 'FOSSIL MACHINE THREE-HAND DATE', 'fossil-machine-three-hand-date', 'ME5971', 'Case Size: 49 mm\r\nMovement: Quartz Three-Hand Date\r\nPlatform: Machine\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 10 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Black\r\nDial Colour: Black (Sunray Textured)\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 24 mm\r\nStrap Width: 24 mm\r\nClosure: Single Pusher Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR927SW', 0, 22, '2026-04-30 22:56:21', '2026-04-30 22:56:21'),
(134, 13, 'FOSSIL EVERETT THREE-HAND DATE', 'fossil-everett-three-hand-date', 'FS6054', 'Case Size: 42 mm\r\nMovement: Quartz Three-Hand Date\r\nPlatform: Everett\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Blue (Sunray Textured)\r\nStrap Fashion Colour: Silver-Tone\r\nInterchangeable Compatibility: 18 mm\r\nStrap Width: 18 mm\r\nClosure: Single Pusher Foldover Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR626SW', 0, 23, '2026-04-30 22:58:54', '2026-04-30 22:58:54'),
(135, 13, 'FOSSIL GRANT AUTOMATIC ', 'fossil-grant-automatic--1', 'ME3055', 'Case Size: 44 mm\r\nMovement: Mechanical Automatic (Self-Winding)\r\nPlatform: Grant\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Black (Skeleton)\r\nStrap Fashion Colour: Silver-Tone\r\nInterchangeable Compatibility: 22 mm\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (No Battery Required )', 0, 24, '2026-04-30 23:01:11', '2026-04-30 23:01:11'),
(136, 16, 'CITIZEN TSUYOSA', 'citizen-tsuyosa', 'NK5010 - 51L', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8322)\r\nPlatform: Tsuyosa Small Second\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Blue (Guilloché Textured with Small Second Subdial)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: 22 mm (Quick-release)\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (60-Hour Power Reserv', 0, 0, '2026-04-30 23:11:05', '2026-05-22 06:50:34'),
(137, 16, 'CITIZEN TSUYOSA ', 'citizen-tsuyosa-', 'NK5010 - 51X', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8322)\r\nPlatform: Tsuyosa Small Second\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Gold (Guilloché Textured with Small Second Subdial)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: 22 mm (Quick-release)\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (60-Hour Power Reserve)', 0, 0, '2026-04-30 23:16:42', '2026-04-30 23:16:42'),
(138, 16, 'CITIZEN TSUYOSA SMALL SECOND AUTOMATIC ', 'citizen-tsuyosa-small-second-automatic-', 'NK5010 - 01H', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8322)\r\nPlatform: Tsuyosa Small Second\r\nStrap Material: Calf Leather (Note: Standard for this model)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Grey (Guilloché Textured with Small Second Subdial)\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: 22 mm (Quick-release)\r\nStrap Width: 22 mm\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (60-Hour Power Reserve)', 0, 0, '2026-05-01 03:59:12', '2026-05-01 04:00:04'),
(139, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic-', 'NJ0151 - 88L', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa Automatic\r\nStrap Material: Stainless Steel (Integrated President-style)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Color: Sand-Blasted Blue (Textured Matte Finish)\r\nStrap Fashion Color: Silver\r\nInterchangeable Compatibility: No (Integrated Design)\r\nStrap Width: 9 mm (Internal lug) / 22 mm (External)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nPower Reserve: 40 Hours', 0, 1, '2026-05-01 04:06:20', '2026-05-22 06:50:57'),
(140, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--1', 'NJ0151 - 88X', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Turquoise (Sunray Finish)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Fold-over Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 2, '2026-05-01 04:23:54', '2026-05-01 04:23:54'),
(141, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--2', 'NJ0154 - 80H', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel (Two-Tone)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel (with Rose Gold Bezel)\r\nCase Color: Silver and Rose Gold\r\nDial Colour: Anthracite Grey (Sunray Finish)\r\nStrap Fashion Colour: Two-Tone Silver and Rose Gold\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Fold-over Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 3, '2026-05-01 04:27:50', '2026-05-01 04:27:50'),
(142, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--3', 'NJ0153 - 82X', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel (Rose Gold Plated)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel (Rose Gold Plated)\r\nCase Color: Rose Gold\r\nDial Colour: Scarlet Red (Sunray Finish)\r\nStrap Fashion Colour: Rose Gold\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 6, '2026-05-01 04:30:23', '2026-05-01 04:30:23'),
(143, 16, 'CITIZEN TSUYOSA AUTOMATIC', 'citizen-tsuyosa-automatic', 'J0155 - 87E', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa Automatic\r\nStrap Material: Stainless Steel (Ion-Plated)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel (Ion-Plated)\r\nCase Color: Black\r\nDial Colour: Black Camouflage (Sunray finish with Date Window)\r\nStrap Fashion Colour: Black\r\nInterchangeable Compatibility: No (Integrated Bracelet)\r\nStrap Width: 9 mm (Lugs) / 22 mm (Widest point of integrated link)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 190 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 0, '2026-05-01 04:41:55', '2026-05-01 04:41:55'),
(144, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--4', 'NJ0150 - 56E ', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa Automatic\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Black (Sunray finish with Date Window)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: No (Integrated Bracelet)\r\nStrap Width: 9 mm (Lugs) / 22 mm (Widest point of integrated link)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 195 +/- 5 mm\r\nBattery Type: N/A (42-Hour Power Reserve)', 0, 0, '2026-05-01 04:43:54', '2026-05-01 04:43:54'),
(145, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--5', 'NJ0151 - 88W', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa Automatic\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Pantone \"Sun-Kissed\" Orange (Sunray finish with Date Window)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: No (Integrated Bracelet)\r\nStrap Width: 9 mm (Lugs) / 22 mm (Widest point of integrated link)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 195 +/- 5 mm\r\nBattery Type: N/A (42-Hour Power Reserve)', 0, 0, '2026-05-01 04:46:07', '2026-05-01 04:46:07'),
(146, 16, 'CITIZEN TSUYOSA TURQUOISE DIAL AUTOMATIC', 'citizen-tsuyosa-turquoise-dial-automatic', 'NJ0151-88Z', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Turquoise (Sunray Finish)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 0, '2026-05-01 04:55:33', '2026-05-01 04:55:33'),
(147, 16, 'CITIZEN TSUYOSA AUTOMATIC', 'citizen-tsuyosa-automatic-1', 'NJ0159-86X', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Deep Green (Sunray Finish)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 0, '2026-05-01 04:57:28', '2026-05-01 04:57:28'),
(148, 16, 'CITIZEN TSUYOSA AUTOMATIC ', 'citizen-tsuyosa-automatic--6', 'NJ0159 - 86Z', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nDial Colour: Mars Red (Sunray Finish)\r\nStrap Fashion Colour: Silver\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 0, '2026-05-01 04:59:18', '2026-05-01 04:59:18'),
(149, 16, 'CITIZEN TSUYOSA AUTOMATIC', 'citizen-tsuyosa-automatic-2', 'NJ0152-51X', 'Case Size: 40 mm\r\nMovement: Automatic (Caliber 8210)\r\nPlatform: Tsuyosa\r\nStrap Material: Stainless Steel (Gold-tone Ion Plating)\r\nCase Water Resistance: 5 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold\r\nDial Colour: Green (Sunray Finish)\r\nStrap Fashion Colour: Gold\r\nInterchangeable Compatibility: Integrated (Non-standard)\r\nStrap Width: 9 mm (Internal link) / 22 mm (Outer lug)\r\nClosure: Deployment Clasp with Push Buttons\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: N/A (40-Hour Power Reserve)', 0, 0, '2026-05-01 16:29:35', '2026-05-01 16:29:35'),
(150, 11, 'EMPORIO ARMANI GIANNI T-BAR', 'emporio-armani-gianni-t-bar-1', 'AR11643', 'Case Size: 32MM\r\nMovement: Quartz Two-Hand\r\nPlatform: Gianni T-Bar\r\nStrap Material: Stainless Steel\r\nStrap Color: Silver/Rose Gold-Tone\r\nCase Water Resistance: 3 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Silver/Rose Gold-Tone\r\nDial Color: Silver (with Pavé Crystal Detail)\r\nStrap Width: 14MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 175+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 1, 0, '2026-05-08 06:24:40', '2026-05-22 06:50:11'),
(151, 11, 'EMPORIO ARMANI GIANNI T-BAR', 'emporio-armani-gianni-t-bar-2', 'AR1907', 'Case Size: 32MM\r\nMovement: Quartz Two-Hand\r\nPlatform: Gianni T-Bar\r\nStrap Material: Stainless Steel\r\nStrap Color: Gold-Tone\r\nCase Water Resistance: 3 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold-Tone\r\nDial Color: White Mother-of-Pearl (with Pavé Crystal Detail)\r\nStrap Width: 14MM\r\nClosure: Bracelet Butterfly Deployant\r\nStrap Inner Circumference: 175+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 0, '2026-05-08 06:26:56', '2026-05-08 06:26:56'),
(152, 11, 'EMPORIO ARMANI GIANNI T-BAR', 'emporio-armani-gianni-t-bar-3', 'AR1957', 'Case Size: 32MM\r\nMovement: Quartz Two-Hand\r\nPlatform: Gianni T-Bar\r\nStrap Material: Stainless Steel (Mesh)\r\nStrap Color: Gold-Tone\r\nCase Water Resistance: 3 ATM\r\nCase Material: Stainless Steel\r\nCase Color: Gold-Tone\r\nDial Color: Champagne/Silver-Tone Sunray\r\nStrap Width: 14MM\r\nClosure: Safety Mesh Buckle\r\nStrap Inner Circumference: 175+/- 5MM\r\nCrystal Type: Mineral\r\nBattery Type: SR621SW', 0, 0, '2026-05-08 06:29:12', '2026-05-08 06:29:12'),
(153, 13, 'FOSSIL JACQUELINE', 'fossil-jacqueline', 'ES4628', 'Platform: Jacqueline\r\nCase Size: 36 mm\r\nMovement: Quartz Three-Hand Date\r\nDial Color: Rose Gold\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nCase Water Resistance: 3 ATM\r\nStrap Material: Stainless Steel Mesh\r\nStrap Color: Rose Gold\r\nStrap Width: 14 mm\r\nInterchangeable Compatibility: 14 mm\r\nClosure: Safety Mesh Buckle\r\nStrap Inner Circumference: 175 +/- 5 mm\r\nBattery Type: SR621SW', 0, 0, '2026-05-17 18:52:40', '2026-05-17 18:52:40'),
(154, 13, 'FOSSIL JACQUELINE', 'fossil-jacqueline-1', 'ES3547', 'Platform: Jacqueline\r\nCase Size: 36 mm\r\nMovement: Quartz Three-Hand Date\r\nDial Color: Gold\r\nCase Material: Stainless Steel\r\nCase Color: Gold\r\nCase Water Resistance: 3 ATM\r\nStrap Material: Stainless Steel\r\nStrap Color: Gold\r\nStrap Width: 14 mm\r\nInterchangeable Compatibility: 14 mm\r\nClosure: Deployant\r\nStrap Inner Circumference: 175 +/- 5 mm\r\nBattery Type: SR621SW', 0, 0, '2026-05-17 18:54:49', '2026-05-17 18:54:49'),
(155, 13, 'FOSSIL GRANT CHRONOGRAPH', 'fossil-grant-chronograph', 'FS4835', 'Platform: Grant\r\nCase Size: 44 mm\r\nMovement: Quartz Chronograph\r\nDial Color: Navy Blue\r\nCase Material: Stainless Steel\r\nCase Color: Rose Gold\r\nCase Water Resistance: 5 ATM\r\nStrap Material: Genuine Leather\r\nStrap Color: Navy Blue\r\nStrap Width: 22 mm\r\nInterchangeable Compatibility: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 0, '2026-05-17 18:57:04', '2026-05-17 18:57:04'),
(156, 13, 'FOSSIL NEUTRA CHRONOGRAPH ', 'fossil-neutra-chronograph-', 'FS5963', 'Platform: Neutra\r\nCase Size: 44 mm\r\nMovement: Quartz Chronograph\r\nDial Color: Green\r\nCase Material: Stainless Steel\r\nCase Color: Silver\r\nCase Water Resistance: 5 ATM\r\nStrap Material: Leather\r\nStrap Color: Brown\r\nStrap Width: 22 mm\r\nInterchangeable Compatibility: 22 mm\r\nClosure: Strap Buckle\r\nStrap Inner Circumference: 200 +/- 5 mm\r\nBattery Type: SR621SW', 0, 0, '2026-05-17 18:59:40', '2026-05-17 18:59:40'),
(157, 10, 'TISSOT CHRONO XL CLASSIC', 'tissot-chrono-xl-classic', 'T116.617.16.047.00', 'Weight : 75\r\nWater Resistance : Water-resistant up to a pressure of 10 bar (100 m / 330 ft)\r\nWarranty : 2 Years warranty \r\nCase Width : 45mm\r\nCase Thickness : 11\r\nCrystal : Scratch-resistant sapphire crystal\r\nCase Option : Interchangeable quick release bracelet, Standard buckle\r\nMovement : Swiss quartz\r\nPower Reserve : Quartz', 1, 0, '2026-05-18 11:58:50', '2026-05-19 13:00:55');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

CREATE TABLE `product_images` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` int(11) NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image_path`, `is_primary`, `sort_order`, `created_at`) VALUES
(5, 12, 'products/1777305953_1d1bd148cd329827019d.jpeg', 1, 0, '2026-04-27 12:05:53'),
(8, 13, 'products/1777314896_f24c593221393ce680f9.jpeg', 1, 0, '2026-04-27 14:34:56'),
(9, 13, 'products/1777314896_17d2cb26df970e512ae3.jpeg', 0, 1, '2026-04-27 14:34:56'),
(10, 13, 'products/1777314896_1459d9d45e6920aa4343.jpeg', 0, 2, '2026-04-27 14:34:56'),
(11, 14, 'products/1777315890_30f68166eb77c5294881.jpeg', 1, 0, '2026-04-27 14:51:30'),
(12, 14, 'products/1777315890_15e841044c8eaf548b62.jpeg', 0, 1, '2026-04-27 14:51:30'),
(13, 14, 'products/1777315890_54f622f5fb8ca6243f97.jpeg', 0, 2, '2026-04-27 14:51:30'),
(14, 14, 'products/1777315890_14e5b3efc0e5e6178d8c.jpeg', 0, 3, '2026-04-27 14:51:30'),
(15, 15, 'products/1777316283_bd295908a49773e80c7b.jpeg', 1, 0, '2026-04-27 14:58:03'),
(16, 15, 'products/1777316283_10bad989f404058445ac.jpeg', 0, 1, '2026-04-27 14:58:03'),
(17, 15, 'products/1777316283_e1097cdf380bc1afecd7.jpeg', 0, 2, '2026-04-27 14:58:03'),
(18, 16, 'products/1777316556_bb85c1e274cdd379dec8.jpeg', 1, 0, '2026-04-27 15:02:36'),
(19, 16, 'products/1777316556_766571573a3cee474028.jpeg', 0, 1, '2026-04-27 15:02:36'),
(20, 16, 'products/1777316556_45247a574ab662e41bf3.jpeg', 0, 2, '2026-04-27 15:02:36'),
(21, 17, 'products/1777316917_e9fe336119b831f23a2f.jpeg', 1, 0, '2026-04-27 15:08:37'),
(22, 17, 'products/1777316917_8cff3217c64abdae0be7.jpeg', 0, 1, '2026-04-27 15:08:37'),
(23, 17, 'products/1777316917_b06854cbdccef04e9a25.jpeg', 0, 2, '2026-04-27 15:08:37'),
(24, 18, 'products/1777317330_35cb3a6915819d99072e.jpeg', 1, 0, '2026-04-27 15:15:30'),
(25, 18, 'products/1777317330_1feeeda345f763f7d23d.jpeg', 0, 1, '2026-04-27 15:15:30'),
(26, 19, 'products/1777317738_eb4fbd3dfa9439ec230b.jpeg', 1, 0, '2026-04-27 15:22:18'),
(27, 19, 'products/1777317738_c135dc8e7a1a7be8d51c.jpeg', 0, 1, '2026-04-27 15:22:18'),
(28, 19, 'products/1777317738_341ca6eff7529de3bddf.jpeg', 0, 2, '2026-04-27 15:22:18'),
(29, 20, 'products/1777318234_7f8a8feaa6828350bc06.jpeg', 1, 0, '2026-04-27 15:30:34'),
(30, 20, 'products/1777318234_e4c9d0b9593e9105a447.jpeg', 0, 1, '2026-04-27 15:30:34'),
(31, 20, 'products/1777318234_bbc036e176028a6ea1c0.jpeg', 0, 2, '2026-04-27 15:30:34'),
(32, 21, 'products/1777318576_a5a11b3d29c9e4f80425.jpeg', 1, 0, '2026-04-27 15:36:16'),
(33, 21, 'products/1777318576_5f01e790534ff3cce5f7.jpeg', 0, 1, '2026-04-27 15:36:16'),
(34, 21, 'products/1777318576_1fa127282f44d6f99ccc.jpeg', 0, 2, '2026-04-27 15:36:16'),
(35, 21, 'products/1777318576_3bd521850fac372d3f9e.jpeg', 0, 3, '2026-04-27 15:36:16'),
(36, 22, 'products/1777349952_d56794d4efa8baf94f58.jpeg', 1, 0, '2026-04-28 00:19:12'),
(37, 22, 'products/1777349952_704535602660eaa69975.jpeg', 0, 1, '2026-04-28 00:19:12'),
(38, 22, 'products/1777349952_497eb976f51b4a117f2b.jpeg', 0, 2, '2026-04-28 00:19:12'),
(39, 23, 'products/1777350945_5661b6ab64ad94a211f9.jpeg', 1, 0, '2026-04-28 00:35:45'),
(40, 23, 'products/1777350945_51b008647e6dec86e427.jpeg', 0, 1, '2026-04-28 00:35:45'),
(41, 23, 'products/1777350945_553ff9847139f1c8b3e3.jpeg', 0, 2, '2026-04-28 00:35:45'),
(42, 24, 'products/1777351632_0fa798b2742b43a0960f.jpeg', 1, 0, '2026-04-28 00:47:12'),
(43, 24, 'products/1777351632_8b7326b0fa53e7e543af.jpeg', 0, 1, '2026-04-28 00:47:12'),
(44, 25, 'products/1777352181_8c5c918b49df2dd96c24.jpeg', 1, 0, '2026-04-28 00:56:21'),
(45, 25, 'products/1777352181_0919d1a243d8843a5c19.jpeg', 0, 1, '2026-04-28 00:56:21'),
(46, 25, 'products/1777352181_7167c5b3d45e24042125.jpeg', 0, 2, '2026-04-28 00:56:21'),
(47, 26, 'products/1777353440_3edae25ab53fcf55c038.jpeg', 1, 0, '2026-04-28 01:17:20'),
(48, 26, 'products/1777353440_9ba8dd6961594e206a05.jpeg', 0, 1, '2026-04-28 01:17:20'),
(49, 27, 'products/1777355694_19ed207fc9e68f63e627.jpeg', 1, 0, '2026-04-28 01:54:54'),
(50, 27, 'products/1777355694_35188b66bfc91e9cbb9c.jpeg', 0, 1, '2026-04-28 01:54:54'),
(51, 27, 'products/1777355694_2494b845d63f7a3bd3a6.jpeg', 0, 2, '2026-04-28 01:54:54'),
(52, 27, 'products/1777355694_b4ddfdd4403c67679000.jpeg', 0, 3, '2026-04-28 01:54:54'),
(53, 28, 'products/1777356326_42695733fa058d369f8b.jpeg', 1, 0, '2026-04-28 02:05:26'),
(55, 29, 'products/1777357129_37c6e96d72195d6d734f.jpeg', 1, 0, '2026-04-28 02:18:49'),
(56, 29, 'products/1777357129_7ee2ea9c827b1e5ab4c1.jpeg', 0, 1, '2026-04-28 02:18:49'),
(57, 29, 'products/1777357129_9ed154ce408b74816c99.jpeg', 0, 2, '2026-04-28 02:18:49'),
(58, 29, 'products/1777357129_aaa783ce8005e4514dd2.jpeg', 0, 3, '2026-04-28 02:18:49'),
(59, 30, 'products/1777357665_e0f374541f1d0b7a9660.jpeg', 1, 0, '2026-04-28 02:27:45'),
(60, 30, 'products/1777357665_0f64c8e85b5cd1502087.jpeg', 0, 1, '2026-04-28 02:27:45'),
(61, 31, 'products/1777358080_ca368c2e87a810e40fd7.jpeg', 1, 0, '2026-04-28 02:34:40'),
(62, 31, 'products/1777358080_73c6053bd04865472e7f.jpeg', 0, 1, '2026-04-28 02:34:40'),
(63, 31, 'products/1777358080_f21e2a02b1345aa87e9b.jpeg', 0, 2, '2026-04-28 02:34:40'),
(64, 32, 'products/1777358309_c7edab7c08f3cc75350a.jpeg', 1, 0, '2026-04-28 02:38:29'),
(65, 32, 'products/1777358309_d874ae606adb035c7d76.jpeg', 0, 1, '2026-04-28 02:38:29'),
(66, 32, 'products/1777358309_3d6fbdd72004576e1ae4.jpeg', 0, 2, '2026-04-28 02:38:29'),
(67, 32, 'products/1777358309_efa12fe57b6adf8b3044.jpeg', 0, 3, '2026-04-28 02:38:29'),
(68, 33, 'products/1777359481_ac3f84ea017292f5a8b3.jpeg', 1, 0, '2026-04-28 02:58:01'),
(69, 33, 'products/1777359481_ab1c34182395bad619be.jpeg', 0, 1, '2026-04-28 02:58:01'),
(70, 33, 'products/1777359481_5c0e1bdeed286d764ff6.jpeg', 0, 2, '2026-04-28 02:58:01'),
(71, 33, 'products/1777359481_fd80338a5983f5e45a92.jpeg', 0, 3, '2026-04-28 02:58:01'),
(72, 34, 'products/1777359814_cc8dc613ca6b1b179ae5.jpeg', 1, 0, '2026-04-28 03:03:34'),
(73, 34, 'products/1777359814_cf44b038818ef4cb189f.jpeg', 0, 1, '2026-04-28 03:03:34'),
(74, 35, 'products/1777360012_c209c82f6cd040c9f274.jpeg', 1, 0, '2026-04-28 03:06:52'),
(75, 35, 'products/1777360012_67b9c85a9b2f5b338614.jpeg', 0, 1, '2026-04-28 03:06:52'),
(76, 35, 'products/1777360012_9e9dc74d9b7233de78ff.jpeg', 0, 2, '2026-04-28 03:06:52'),
(77, 35, 'products/1777360012_85bfc30edb6d71456748.jpeg', 0, 3, '2026-04-28 03:06:52'),
(78, 36, 'products/1777360312_dbd2cd9b4996f991374d.jpeg', 1, 0, '2026-04-28 03:11:52'),
(80, 38, 'products/1777360545_1650a9143166905977c0.jpeg', 1, 0, '2026-04-28 03:15:45'),
(81, 39, 'products/1777360781_0c93c70c0967ca0a8b82.jpeg', 1, 0, '2026-04-28 03:19:41'),
(82, 40, 'products/1777360978_9aaebbdd4022a995a253.jpeg', 1, 0, '2026-04-28 03:22:58'),
(83, 41, 'products/1777361136_5c3c1c9842ce65864a43.jpeg', 1, 0, '2026-04-28 03:25:36'),
(84, 42, 'products/1777361322_652df563a66bdcba490b.jpeg', 1, 0, '2026-04-28 03:28:42'),
(86, 44, 'products/1777367032_2e2aa7f5fa1eee3fe988.jpeg', 1, 0, '2026-04-28 05:03:52'),
(87, 44, 'products/1777367032_619590f077fa2df9fb7d.jpeg', 0, 1, '2026-04-28 05:03:52'),
(88, 45, 'products/1777367442_1c36856cf1b4bd78e48d.jpeg', 1, 0, '2026-04-28 05:10:42'),
(89, 45, 'products/1777367442_dc53a43aa23bac2e37ca.jpeg', 0, 1, '2026-04-28 05:10:42'),
(90, 46, 'products/1777374825_d76adf816ac88e91fe3d.jpeg', 1, 0, '2026-04-28 07:13:45'),
(91, 47, 'products/1777375402_d0cc203d5dfb89b603ab.jpeg', 1, 0, '2026-04-28 07:23:22'),
(92, 48, 'products/1777375873_7d189578f9d5e7827c76.jpeg', 1, 0, '2026-04-28 07:31:13'),
(93, 49, 'products/1777376171_392fc837769d0dfe17dc.jpeg', 1, 0, '2026-04-28 07:36:11'),
(94, 49, 'products/1777376171_fffd663d4814ecb79c33.jpeg', 0, 1, '2026-04-28 07:36:11'),
(95, 49, 'products/1777376171_23996fb8313512ce3b28.jpeg', 0, 2, '2026-04-28 07:36:11'),
(96, 50, 'products/1777376605_1b9343604707a1d3e1a7.jpeg', 1, 0, '2026-04-28 07:43:25'),
(97, 50, 'products/1777376605_ab75f7b066952586c41f.jpeg', 0, 1, '2026-04-28 07:43:25'),
(98, 51, 'products/1777376951_1a2d1a722e26d4572cc1.jpeg', 1, 0, '2026-04-28 07:49:11'),
(99, 51, 'products/1777376951_6b9659c9a33c93804648.jpeg', 0, 1, '2026-04-28 07:49:11'),
(100, 52, 'products/1777377333_66e4b1dff2d2065cce0a.jpeg', 1, 0, '2026-04-28 07:55:33'),
(101, 53, 'products/1777377718_a511af6f1de5c5dd9e66.jpeg', 1, 0, '2026-04-28 08:01:58'),
(102, 54, 'products/1777377977_6aed62f706bac1c92a9c.jpeg', 1, 0, '2026-04-28 08:06:17'),
(103, 54, 'products/1777377977_2b27dd3407f2036a020f.jpeg', 0, 1, '2026-04-28 08:06:17'),
(104, 55, 'products/1777378179_b9120f99df5788bdad70.jpeg', 1, 0, '2026-04-28 08:09:39'),
(105, 55, 'products/1777378179_68162c6b53cb7190071a.jpeg', 0, 1, '2026-04-28 08:09:39'),
(106, 56, 'products/1777378488_a368265fab7e433caef3.jpeg', 1, 0, '2026-04-28 08:14:48'),
(107, 57, 'products/1777378812_3c388d22ccdef873e057.jpeg', 1, 0, '2026-04-28 08:20:12'),
(108, 58, 'products/1777379972_4a1f2136853bf53a598e.jpeg', 1, 0, '2026-04-28 08:39:32'),
(109, 58, 'products/1777379972_8a72ae522744686a9340.jpeg', 0, 1, '2026-04-28 08:39:32'),
(110, 59, 'products/1777380177_5241911923c94765e44f.jpeg', 1, 0, '2026-04-28 08:42:57'),
(111, 59, 'products/1777380177_ead5a9bfc6561e05f156.jpeg', 0, 1, '2026-04-28 08:42:57'),
(112, 60, 'products/1777380369_d2ff432472b7a75c3cce.jpeg', 1, 0, '2026-04-28 08:46:09'),
(113, 60, 'products/1777380369_2db0bc03d92a40ccf6c9.jpeg', 0, 1, '2026-04-28 08:46:09'),
(114, 61, 'products/1777381373_d2f21035e57ae4321fb8.jpeg', 1, 0, '2026-04-28 09:02:53'),
(115, 62, 'products/1777381611_38b65ed62eebb2ec383b.jpeg', 1, 0, '2026-04-28 09:06:51'),
(116, 63, 'products/1777381810_6acf873bb73539edb4cc.jpeg', 1, 0, '2026-04-28 09:10:10'),
(117, 63, 'products/1777381810_689fba60c8d8d4a2d6c0.jpeg', 0, 1, '2026-04-28 09:10:10'),
(118, 64, 'products/1777383297_4dea9fc0691958494e66.jpeg', 1, 0, '2026-04-28 09:34:57'),
(119, 65, 'products/1777383486_bd863f1346b3a44d60bd.jpeg', 1, 0, '2026-04-28 09:38:06'),
(120, 65, 'products/1777383486_8c1c61e84ab1084d4627.jpeg', 0, 1, '2026-04-28 09:38:06'),
(125, 67, 'products/1777384290_175272f61a75536f793c.jpeg', 1, 0, '2026-04-28 09:51:30'),
(126, 67, 'products/1777384290_63a72293350455078b1e.jpeg', 0, 1, '2026-04-28 09:51:30'),
(128, 68, 'products/1777401215_c2267ccd52a9340430a1.jpeg', 1, 0, '2026-04-28 14:33:35'),
(129, 69, 'products/1777401490_047a1c58fda27d0f7d9e.jpeg', 1, 0, '2026-04-28 14:38:10'),
(130, 70, 'products/1777401689_261d2c8d68e04705fef1.jpeg', 1, 0, '2026-04-28 14:41:29'),
(131, 71, 'products/1777401876_3a8d6751e06494a5beda.jpeg', 1, 0, '2026-04-28 14:44:36'),
(132, 72, 'products/1777402016_965221492f87403c8ddc.jpeg', 1, 0, '2026-04-28 14:46:56'),
(133, 73, 'products/1777402242_53dcf51381b65c9b0cd7.jpeg', 1, 0, '2026-04-28 14:50:42'),
(134, 74, 'products/1777402422_6c2dfa8ea77ff85c7663.jpeg', 1, 0, '2026-04-28 14:53:42'),
(135, 75, 'products/1777402589_70bb46a1ca76c4a27734.jpeg', 1, 0, '2026-04-28 14:56:29'),
(136, 76, 'products/1777402880_642ba42d3814d760b78b.jpeg', 1, 0, '2026-04-28 15:01:20'),
(137, 77, 'products/1777403052_f47968c9e8c301bd56a8.jpeg', 1, 0, '2026-04-28 15:04:12'),
(138, 78, 'products/1777432541_d11bf4d6644b5c5336e6.jpeg', 1, 0, '2026-04-28 23:15:41'),
(139, 79, 'products/1777433002_f6b5164e8134d5777875.jpeg', 1, 0, '2026-04-28 23:23:22'),
(140, 80, 'products/1777434915_409d84339c90577fb4db.jpeg', 1, 0, '2026-04-28 23:55:15'),
(141, 81, 'products/1777435093_a4adaf152bc83164a852.jpeg', 1, 0, '2026-04-28 23:58:13'),
(142, 82, 'products/1777435249_079ef70c3c5ea8fdb09e.jpeg', 1, 0, '2026-04-29 00:00:49'),
(143, 83, 'products/1777435991_8472b839017c1263bb41.jpeg', 1, 0, '2026-04-29 00:13:11'),
(144, 84, 'products/1777436268_e46d368be9a358a4a4c0.jpeg', 1, 0, '2026-04-29 00:17:48'),
(145, 85, 'products/1777436503_29c3d52d727fd789b22a.jpeg', 1, 0, '2026-04-29 00:21:43'),
(146, 86, 'products/1777436685_c41fcb448090d7e3ac7f.jpeg', 1, 0, '2026-04-29 00:24:45'),
(147, 87, 'products/1777436836_428d1e26711eb018cc08.jpeg', 1, 0, '2026-04-29 00:27:16'),
(148, 88, 'products/1777436972_d149b52640491300308a.jpeg', 1, 0, '2026-04-29 00:29:32'),
(149, 89, 'products/1777437213_a981c045ad33240e6d9d.jpeg', 1, 0, '2026-04-29 00:33:33'),
(150, 90, 'products/1777437448_076a9e0e4ca459491a77.jpeg', 1, 0, '2026-04-29 00:37:28'),
(151, 89, 'products/1777440161_773532a47ec6c981b052.png', 0, 1, '2026-04-29 01:22:41'),
(152, 91, 'products/1777444356_2a73e836d3fb25ca0edf.jpeg', 1, 0, '2026-04-29 02:32:36'),
(153, 91, 'products/1777444356_2dae445fc76360021179.jpeg', 0, 1, '2026-04-29 02:32:36'),
(154, 92, 'products/1777444700_94d187d8c5e1c6a52321.jpeg', 1, 0, '2026-04-29 02:38:20'),
(155, 92, 'products/1777444700_cbaa4a55a6c44225dffa.jpeg', 0, 1, '2026-04-29 02:38:20'),
(156, 93, 'products/1777444912_a42e04802c88624dfe81.jpeg', 1, 0, '2026-04-29 02:41:52'),
(157, 94, 'products/1777445246_13b2fa06ec8fc933e5b2.jpeg', 1, 0, '2026-04-29 02:47:26'),
(158, 94, 'products/1777445246_976fb6a018430c092ff2.jpeg', 0, 1, '2026-04-29 02:47:26'),
(159, 95, 'products/1777445773_bff34ca0befcbe4e27e1.jpeg', 1, 0, '2026-04-29 02:56:13'),
(160, 96, 'products/1777446012_fb193437abe1a0074a32.jpeg', 1, 0, '2026-04-29 03:00:12'),
(161, 97, 'products/1777446554_5f614097a86ed62aee4c.jpeg', 1, 0, '2026-04-29 03:09:14'),
(162, 98, 'products/1777446750_67c6ed34222941fe8ee7.jpeg', 1, 0, '2026-04-29 03:12:30'),
(163, 99, 'products/1777447084_6878d5f0ae1a042bb337.jpeg', 1, 0, '2026-04-29 03:18:04'),
(164, 100, 'products/1777448091_3ad1dec4e00c384d847c.jpeg', 1, 0, '2026-04-29 03:34:51'),
(165, 100, 'products/1777448091_2992dc4b6519024a61dd.jpeg', 0, 1, '2026-04-29 03:34:51'),
(166, 101, 'products/1777448442_130138715717700be484.jpeg', 1, 0, '2026-04-29 03:40:42'),
(167, 101, 'products/1777448442_3e532e96423ac7693b7a.jpeg', 0, 1, '2026-04-29 03:40:42'),
(168, 102, 'products/1777448660_bec7828baf13ea11a4bc.jpeg', 1, 0, '2026-04-29 03:44:20'),
(169, 103, 'products/1777449185_1a86271a07269b412949.jpeg', 1, 0, '2026-04-29 03:53:05'),
(170, 103, 'products/1777449186_ba84d47831a3d44492c1.jpeg', 0, 1, '2026-04-29 03:53:06'),
(171, 104, 'products/1777449329_f317c249fe797dc4847c.jpeg', 1, 0, '2026-04-29 03:55:29'),
(172, 104, 'products/1777449329_7884cc76f64e02c9d2cb.jpeg', 0, 1, '2026-04-29 03:55:29'),
(173, 105, 'products/1777449519_333a8e18840c1c0e888d.jpeg', 1, 0, '2026-04-29 03:58:39'),
(174, 105, 'products/1777449519_eeee393411da56e98791.jpeg', 0, 1, '2026-04-29 03:58:39'),
(175, 106, 'products/1777455594_986e2946b0db96fc93fa.jpeg', 1, 0, '2026-04-29 05:39:54'),
(176, 106, 'products/1777455594_4e367bae2f0df3cf3180.jpeg', 0, 1, '2026-04-29 05:39:54'),
(177, 107, 'products/1777455826_72c0865655e94415f711.jpeg', 1, 0, '2026-04-29 05:43:46'),
(178, 107, 'products/1777455826_ba920912f5a1e4eb77c3.jpeg', 0, 1, '2026-04-29 05:43:46'),
(179, 108, 'products/1777456001_a997878f947983134bc2.jpeg', 1, 0, '2026-04-29 05:46:41'),
(180, 108, 'products/1777456001_05092a09d87b194a59b0.jpeg', 0, 1, '2026-04-29 05:46:41'),
(181, 109, 'products/1777456245_bf25843dc4f7ec957c25.jpeg', 1, 0, '2026-04-29 05:50:45'),
(182, 110, 'products/1777456415_163cff7af1d4ac5f2c60.jpeg', 1, 0, '2026-04-29 05:53:35'),
(183, 111, 'products/1777461402_918fb836c520125036f1.jpeg', 1, 0, '2026-04-29 07:16:42'),
(184, 112, 'products/1777461575_c454401439ea731e09d1.jpeg', 1, 0, '2026-04-29 07:19:35'),
(187, 114, 'products/1777461724_bc9565fbec671e1978d7.jpeg', 1, 0, '2026-04-29 07:22:04'),
(188, 114, 'products/1777461724_503eaa7d47ab780953be.jpeg', 0, 1, '2026-04-29 07:22:04'),
(189, 115, 'products/1777461885_3c4a64079f0042bd66a9.jpeg', 1, 0, '2026-04-29 07:24:45'),
(190, 115, 'products/1777461885_1e19f4741471adc4e1c4.jpeg', 0, 1, '2026-04-29 07:24:45'),
(191, 116, 'products/1777461994_cd21be1f5525ad8259d9.jpeg', 1, 0, '2026-04-29 07:26:34'),
(192, 116, 'products/1777461994_23358be91884b7d37b07.jpeg', 0, 1, '2026-04-29 07:26:34'),
(193, 117, 'products/1777462101_abb943e34e5403b2461a.jpeg', 1, 0, '2026-04-29 07:28:21'),
(194, 118, 'products/1777462236_78d0d558d6d14b57098c.jpeg', 1, 0, '2026-04-29 07:30:36'),
(195, 43, 'products/1777474059_308c3220bd764cfe8827.jpeg', 1, 0, '2026-04-29 10:47:39'),
(196, 119, 'products/1777474805_a77793f4fd0710bb987e.jpeg', 1, 0, '2026-04-29 11:00:05'),
(197, 119, 'products/1777474805_dbe990777cbfeac2453d.jpeg', 0, 1, '2026-04-29 11:00:05'),
(198, 120, 'products/1777475076_f2cf73c6ddc1def4abb5.jpeg', 1, 0, '2026-04-29 11:04:36'),
(199, 121, 'products/1777476658_ce41d219596e2fa54175.jpeg', 1, 0, '2026-04-29 11:30:58'),
(200, 121, 'products/1777476658_1e84cb5f100ac5acd740.jpeg', 0, 1, '2026-04-29 11:30:58'),
(201, 122, 'products/1777477335_641921e134e66fefbc24.jpeg', 1, 0, '2026-04-29 11:42:15'),
(202, 122, 'products/1777477335_7e0992dfd1eba10a407d.jpeg', 0, 1, '2026-04-29 11:42:15'),
(203, 123, 'products/1777477442_958d407c26e8f16facef.jpeg', 1, 0, '2026-04-29 11:44:02'),
(204, 123, 'products/1777477442_8c595839b41d90344811.jpeg', 0, 1, '2026-04-29 11:44:02'),
(205, 124, 'products/1777478086_50325e8c4df59538847b.jpeg', 1, 0, '2026-04-29 11:54:46'),
(206, 124, 'products/1777478086_eb3d1fd7bd0914e96eb7.jpeg', 0, 1, '2026-04-29 11:54:46'),
(207, 125, 'products/1777478281_93b882dcef4edcbbc00c.jpeg', 1, 0, '2026-04-29 11:58:01'),
(208, 125, 'products/1777478281_f1c4cfe5fec97f450c41.jpeg', 0, 1, '2026-04-29 11:58:01'),
(209, 126, 'products/1777478383_38450ca067908812b6c8.jpeg', 1, 0, '2026-04-29 11:59:43'),
(210, 126, 'products/1777478383_0a10b813be006a9c1e81.jpeg', 0, 1, '2026-04-29 11:59:43'),
(211, 127, 'products/1777486463_057e6fa7e617ef9bc9e7.jpeg', 1, 0, '2026-04-29 14:14:23'),
(212, 128, 'products/1777486656_5a55e78d58e460f492d6.jpeg', 1, 0, '2026-04-29 14:17:36'),
(213, 129, 'products/1777486807_74a0a04bd2469ed56802.jpeg', 1, 0, '2026-04-29 14:20:07'),
(214, 129, 'products/1777486807_95dcad2689ffe9b75088.jpeg', 0, 1, '2026-04-29 14:20:07'),
(215, 130, 'products/1777529243_8db180e57fa5604be4ca.jpeg', 1, 0, '2026-04-30 02:07:23'),
(216, 131, 'products/1777529521_9485098c02a486c7a82b.jpeg', 1, 0, '2026-04-30 02:12:01'),
(217, 132, 'products/1777569610_142d54ea3d8a2a78341b.jpeg', 1, 0, '2026-04-30 13:20:10'),
(218, 132, 'products/1777569610_6227ec6324338005e2a3.jpeg', 0, 1, '2026-04-30 13:20:10'),
(219, 132, 'products/1777569610_df94ff247a8c1a741362.jpeg', 0, 2, '2026-04-30 13:20:10'),
(220, 133, 'products/1777569981_09dc44abbf48e9eb6b2a.jpeg', 1, 0, '2026-04-30 13:26:21'),
(221, 133, 'products/1777569981_bef4426d624b25a709ee.jpeg', 0, 1, '2026-04-30 13:26:21'),
(222, 134, 'products/1777570134_9a4ef3f10d0ba46eceaa.jpeg', 1, 0, '2026-04-30 13:28:54'),
(223, 134, 'products/1777570134_4c653ef4eddd974f7bec.jpeg', 0, 1, '2026-04-30 13:28:54'),
(224, 135, 'products/1777570271_fe0e942040203a076535.jpeg', 1, 0, '2026-04-30 13:31:11'),
(225, 135, 'products/1777570271_11876847f4345e772ceb.jpeg', 0, 1, '2026-04-30 13:31:11'),
(226, 136, 'products/1777570865_34a4704a2e783dea4e3c.jpeg', 1, 0, '2026-04-30 13:41:05'),
(227, 136, 'products/1777570865_490f56f92218369f82aa.jpeg', 0, 1, '2026-04-30 13:41:05'),
(228, 137, 'products/1777571202_3d717411f4c742286ccd.jpeg', 1, 0, '2026-04-30 13:46:42'),
(229, 137, 'products/1777571202_6921974508754d809985.jpeg', 0, 1, '2026-04-30 13:46:42'),
(230, 138, 'products/1777588152_714d94df955fc7cd5534.jpeg', 1, 0, '2026-04-30 18:29:12'),
(231, 138, 'products/1777588152_35982f5e48bed35a8222.jpeg', 0, 1, '2026-04-30 18:29:12'),
(232, 139, 'products/1777588580_3e0ca1957a6a4bb72a7e.jpeg', 1, 0, '2026-04-30 18:36:20'),
(233, 140, 'products/1777589634_de7843bfb30b1e7ac5f2.jpeg', 1, 0, '2026-04-30 18:53:54'),
(234, 141, 'products/1777589870_0978199d3792d8440865.jpeg', 1, 0, '2026-04-30 18:57:50'),
(235, 141, 'products/1777589870_bdecc3d57c199500be49.jpeg', 0, 1, '2026-04-30 18:57:50'),
(236, 142, 'products/1777590023_b1d1233459494684e08f.jpeg', 1, 0, '2026-04-30 19:00:23'),
(237, 143, 'products/1777590715_0a8d7c58f246a50eb5d5.jpeg', 1, 0, '2026-04-30 19:11:55'),
(238, 143, 'products/1777590715_c45059e7fb74c66c10d2.jpeg', 0, 1, '2026-04-30 19:11:55'),
(239, 144, 'products/1777590834_e443c05e7a73135060bf.jpeg', 1, 0, '2026-04-30 19:13:54'),
(240, 145, 'products/1777590967_ae544aca30f56e08d8b6.jpeg', 1, 0, '2026-04-30 19:16:07'),
(241, 145, 'products/1777590967_fd17c953018f533ea0ae.jpeg', 0, 1, '2026-04-30 19:16:07'),
(242, 146, 'products/1777591533_c812df1d49204c4c9dab.jpeg', 1, 0, '2026-04-30 19:25:33'),
(243, 146, 'products/1777591533_da6ca107a646140b153e.jpeg', 0, 1, '2026-04-30 19:25:33'),
(244, 147, 'products/1777591648_c15438acdba1b70bf0e3.jpeg', 1, 0, '2026-04-30 19:27:28'),
(245, 147, 'products/1777591648_6ba19971cb6a14ea9337.jpeg', 0, 1, '2026-04-30 19:27:28'),
(246, 148, 'products/1777591758_5a8fb048c170f9e57ca9.jpeg', 1, 0, '2026-04-30 19:29:18'),
(247, 149, 'products/1777633175_c2330c782c0a3a19d499.jpeg', 1, 0, '2026-05-01 06:59:35'),
(248, 150, 'products/1778201680_89923cb2ace5d5a82226.jpeg', 1, 0, '2026-05-07 20:54:40'),
(249, 151, 'products/1778201816_df75d7432ece69f903c1.jpeg', 1, 0, '2026-05-07 20:56:56'),
(250, 152, 'products/1778201952_e19d0606325208371669.jpeg', 1, 0, '2026-05-07 20:59:12'),
(251, 153, 'products/1779024160_d84d62a3cedf491d5b3e.jpeg', 1, 0, '2026-05-17 09:22:40'),
(252, 154, 'products/1779024289_bb94802e1690bc5a00fc.jpeg', 1, 0, '2026-05-17 09:24:49'),
(253, 155, 'products/1779024424_6d90077b7d5d761b2281.jpeg', 1, 0, '2026-05-17 09:27:04'),
(254, 156, 'products/1779024580_c492e478a34b2c25b06d.jpeg', 1, 0, '2026-05-17 09:29:40'),
(255, 157, 'products/1779085730_f334baa04f4b32ccf902.jpeg', 1, 0, '2026-05-18 02:28:50'),
(256, 157, 'products/1779085730_b2ba3d1936a677279268.jpeg', 0, 1, '2026-05-18 02:28:50');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('superadmin','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `role`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 'superadmin@ticktick.com', '$2y$12$M/u1a6YPsx8ZCVMHikC4Fer86jiLQbw3c.XMx8JmOws.WwUci09kq', 'superadmin', 1, '2026-04-22 16:02:31', '2026-05-02 13:15:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `brand_id` (`brand_id`);

--
-- Indexes for table `product_images`
--
ALTER TABLE `product_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=158;

--
-- AUTO_INCREMENT for table `product_images`
--
ALTER TABLE `product_images`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=257;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_brand` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_images`
--
ALTER TABLE `product_images`
  ADD CONSTRAINT `fk_images_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
