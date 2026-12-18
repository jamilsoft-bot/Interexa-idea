-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 12:25 AM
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
-- Database: `jx`
--

-- --------------------------------------------------------

--
-- Table structure for table `apps`
--

CREATE TABLE `apps` (
  `id` int(11) NOT NULL,
  `app_id` int(11) NOT NULL,
  `app_name` varchar(255) NOT NULL,
  `app_fullname` varchar(255) NOT NULL,
  `app_summary` longtext NOT NULL,
  `app_category` varchar(255) DEFAULT 'Uncatigorized',
  `app_tags` longtext DEFAULT NULL,
  `Date_install` datetime NOT NULL DEFAULT current_timestamp(),
  `Date_updated` datetime DEFAULT NULL,
  `app_authur` varchar(255) DEFAULT 'Unknown',
  `app_email` varchar(255) DEFAULT NULL,
  `app_website` varchar(255) DEFAULT NULL,
  `app_others` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `apps`
--

INSERT INTO `apps` (`id`, `app_id`, `app_name`, `app_fullname`, `app_summary`, `app_category`, `app_tags`, `Date_install`, `Date_updated`, `app_authur`, `app_email`, `app_website`, `app_others`) VALUES
(7, 0, 'marketplace', 'Third-Party Marketplace', 'Software marketplace for third-party vendors and licenses.', 'E-Commerce', 'marketplace, vendors, third-party', '2026-09-26 15:08:23', NULL, 'Jamilsoft', '', '', ''),
(8, 0, 'blog', 'Personal Blog', 'Professional personal and company-author blog platform.', 'Publishing', 'blog, cms, publishing', '2026-09-26 15:48:09', NULL, 'Jamilsoft', '', '', ''),
(9, 0, 'blog', 'Personal Blog', 'Professional personal and company-author blog platform.', 'Publishing', 'blog, cms, publishing', '2026-09-26 15:53:06', NULL, 'Jamilsoft', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` varchar(100) NOT NULL DEFAULT 'blog',
  `category` varchar(100) NOT NULL DEFAULT 'uncatigorized',
  `url` varchar(100) NOT NULL,
  `owner` varchar(100) NOT NULL,
  `author` varchar(100) NOT NULL,
  `logo` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `summary` varchar(255) DEFAULT NULL,
  `keywords` varchar(255) DEFAULT 'jamilsoft, blog, jamilpress',
  `theme` longtext DEFAULT NULL,
  `data` longtext NOT NULL,
  `date_reg` datetime NOT NULL DEFAULT current_timestamp(),
  `date_update` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'draft',
  `featured_image` varchar(255) DEFAULT NULL,
  `seo_title` varchar(255) DEFAULT NULL,
  `seo_description` varchar(255) DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `author_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_post_tags`
--

CREATE TABLE `blog_post_tags` (
  `post_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_subscribers`
--

CREATE TABLE `blog_subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

CREATE TABLE `blog_tags` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--

CREATE TABLE `cart` (
  `id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `amount` int(11) NOT NULL,
  `status` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `other` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `summary` varchar(255) NOT NULL DEFAULT 'Summary of the Category',
  `parent` varchar(100) NOT NULL,
  `owner` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `updated` datetime DEFAULT NULL,
  `privacy` varchar(100) NOT NULL DEFAULT 'public',
  `status` varchar(100) NOT NULL DEFAULT 'published',
  `author` int(11) NOT NULL,
  `image` varchar(100) NOT NULL,
  `keywords` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` int(11) NOT NULL,
  `author` varchar(100) NOT NULL,
  `message` longtext NOT NULL,
  `email` varchar(100) NOT NULL,
  `post_id` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `json` longtext DEFAULT NULL,
  `owner` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_contents`
--

CREATE TABLE `course_contents` (
  `id` int(11) NOT NULL,
  `from_id` int(11) NOT NULL,
  `to_id` int(11) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `content` longtext NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(100) NOT NULL DEFAULT 'unread',
  `visibility` varchar(100) NOT NULL DEFAULT 'sent',
  `scope` varchar(100) NOT NULL DEFAULT 'all'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `refcode` varchar(500) NOT NULL,
  `email` varchar(500) NOT NULL,
  `country` varchar(500) NOT NULL,
  `address` varchar(500) NOT NULL,
  `phone` varchar(300) NOT NULL,
  `username` varchar(300) NOT NULL,
  `city` varchar(300) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(100) NOT NULL DEFAULT 'active',
  `others` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ecorders`
--

CREATE TABLE `ecorders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `cid` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `orderby` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `quantity` varchar(100) NOT NULL,
  `period` varchar(100) NOT NULL,
  `orderkey` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `cname` varchar(500) NOT NULL,
  `cowner` varchar(100) NOT NULL,
  `pshop` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--

CREATE TABLE `email_logs` (
  `id` int(11) NOT NULL,
  `recipient` text NOT NULL,
  `subject` varchar(255) NOT NULL,
  `template` varchar(120) DEFAULT NULL,
  `driver` varchar(40) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `error_message` text DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `email_queue`
--

CREATE TABLE `email_queue` (
  `id` int(11) NOT NULL,
  `recipient` text NOT NULL,
  `subject` varchar(255) NOT NULL,
  `html` longtext DEFAULT NULL,
  `text` longtext DEFAULT NULL,
  `options` longtext DEFAULT NULL,
  `template` varchar(120) DEFAULT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'pending',
  `attempts` int(11) NOT NULL DEFAULT 0,
  `last_error` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `sent_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `escrows`
--

CREATE TABLE `escrows` (
  `id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `employer_id` int(11) NOT NULL,
  `freelancer_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT 'NGN',
  `status` enum('pending','funded','released','refunded','disputed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `estudents`
--

CREATE TABLE `estudents` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `email` varchar(500) NOT NULL,
  `password` varchar(500) NOT NULL,
  `address` varchar(500) NOT NULL,
  `passport` varchar(110) NOT NULL,
  `qualification` varchar(100) NOT NULL,
  `gender` varchar(50) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `interest` longtext NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'pending',
  `code` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--

CREATE TABLE `feedbacks` (
  `id` int(11) NOT NULL,
  `sender` varchar(100) NOT NULL,
  `to_id` varchar(110) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `email` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `data` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `forum_msgs`
--

CREATE TABLE `forum_msgs` (
  `msg_id` int(11) NOT NULL,
  `message` longtext NOT NULL,
  `owner_id` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `group_msgs`
--

CREATE TABLE `group_msgs` (
  `msg_id` int(11) NOT NULL,
  `message` longtext NOT NULL,
  `owner_id` int(11) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `k_applicants`
--

CREATE TABLE `k_applicants` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `class` varchar(100) NOT NULL,
  `dob` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `gender` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `picture` varchar(100) DEFAULT NULL,
  `parent` longtext NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `k_applicants`
--

INSERT INTO `k_applicants` (`id`, `name`, `class`, `dob`, `phone`, `gender`, `address`, `picture`, `parent`, `date`) VALUES
(1, 'Muhammad Jamil', 'H1A', '2022-01-06', '+2349011050365', 'Male', 'Gwallaga Street', '204-2047214_download-free-png-quran-png-download-png-image.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-01-30 13:25:30'),
(2, 'Jamilsoft Dynamic', 'P1A', '1997-07-08', '09011050365', 'Male', 'Gwallaga street', 'kamallogo.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-09 21:00:06'),
(3, 'Hamza Idris', 'P6C', '2022-05-13', '+2349011050365', 'Male', 'Gwallaga Street', 'kamallogo.png', '{\"Name\":\"Jamilsoft Dynamic\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga street\",\"Phone\":\"09011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-11 12:56:24'),
(4, 'Muhammad Jamil', 'P3C', '2022-05-19', '+2349011050365', 'Male', 'Gwallaga Street', '43-430880_al-quran-png-transparent-png.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-15 12:05:18'),
(5, 'Shukra khalid', 'P5D', '2022-05-20', '+2349011050365', 'Male', 'Gwallaga Street', '43-430880_al-quran-png-transparent-png.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-16 09:32:28'),
(6, 'Maryam Musa Lele', 'P2C', '2022-05-28', '09011050365', 'Male', 'Gwallaga street', '204-2047214_download-free-png-quran-png-download-png-image.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-17 11:59:28'),
(7, 'Riyad Auwal', 'P2B', '2022-05-19', '+2349011050365', 'Male', 'Gwallaga Street', '358215-middle.png', '{\"Name\":\"Muhammad Jamil\",\"Job\":\"driver\",\"Relation\":\"Father\",\"Address\":\"Gwallaga Street\",\"Phone\":\"+2349011050365\",\"City\":\"Bauchi\",\"Gender\":\"Male\",\"State\":\"Bauchi\"}', '2022-05-17 18:18:58');

-- --------------------------------------------------------

--
-- Table structure for table `media`
--

CREATE TABLE `media` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `size` varchar(100) NOT NULL,
  `summary` varchar(500) NOT NULL,
  `type` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL DEFAULT 'approve',
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `owner` varchar(110) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_deleted` tinyint(1) DEFAULT 0,
  `deleted_by` int(11) DEFAULT NULL,
  `message_type` enum('text','file','system') DEFAULT 'text',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `application_id` int(11) DEFAULT NULL,
  `message_id` int(11) DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `body` text NOT NULL,
  `type` enum('message','application','status_update','payment','system') NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `is_seen` tinyint(1) DEFAULT 0,
  `action_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `type` varchar(200) NOT NULL,
  `brand` varchar(500) NOT NULL,
  `link` varchar(500) NOT NULL,
  `image` varchar(300) NOT NULL,
  `owner` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(100) NOT NULL DEFAULT 'approve'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `value` longtext NOT NULL,
  `others` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `options`
--

INSERT INTO `options` (`id`, `name`, `value`, `others`) VALUES
(1, 'cprofile', '{\"name\":\"Jamilsoft Technologies\",\"summary\":\"Jamilsoft Technologies\",\"industry\":\"Jamilsoft Technologies\",\"country\":\"Nigeria\",\"city\":\"Bauchi\",\"street\":\"Gwallaga Street\",\"website\":\"Jamilsoft Technologies\",\"email\":\"myakububauchi@gmail.com\",\"phone\":\"+2349011050365\",\"rc\":\"877\"}', NULL),
(0, 'cprofile', '{\"action\":\"save_company\",\"name\":\"Jamilsoft Technologies\",\"summary\":\"Jamilsoft Technologies\",\"industry\":\"Fintech, E-commerce\",\"country\":\"Nigeria\",\"city\":\"Bauchi\",\"street\":\"Gwallaga Street\",\"website\":\"https:\\/\\/jamilsoft.com.ng\",\"email\":\"myakububauchi@gmail.com\",\"phone\":\"+2349011050365\",\"rc\":\"877\"}', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `pid` varchar(100) NOT NULL,
  `price` varchar(100) NOT NULL,
  `orderby` varchar(100) NOT NULL,
  `phone` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `quantity` varchar(100) NOT NULL,
  `shipping` varchar(100) NOT NULL,
  `orderkey` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `pname` varchar(500) NOT NULL,
  `powner` varchar(100) NOT NULL,
  `pshop` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `escrow_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) DEFAULT 'NGN',
  `payment_type` enum('fund','release','refund') NOT NULL,
  `payment_method` enum('wallet','card','bank_transfer') NOT NULL,
  `status` enum('pending','successful','failed') DEFAULT 'pending',
  `reference` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `summary` varchar(50) DEFAULT NULL,
  `category` varchar(50) DEFAULT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_currencies`
--

CREATE TABLE `saas_currencies` (
  `id` int(11) NOT NULL,
  `code` varchar(10) NOT NULL,
  `symbol` varchar(10) NOT NULL,
  `exchange_rate` decimal(12,4) NOT NULL DEFAULT 1.0000,
  `is_default` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_downloads`
--

CREATE TABLE `saas_downloads` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `version` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_licenses`
--

CREATE TABLE `saas_licenses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `order_item_id` int(11) DEFAULT NULL,
  `license_key` varchar(255) NOT NULL,
  `license_type` varchar(50) NOT NULL DEFAULT 'standard',
  `issue_date` datetime NOT NULL DEFAULT current_timestamp(),
  `expiry_date` datetime DEFAULT NULL,
  `activation_count` int(11) NOT NULL DEFAULT 0,
  `max_activations` int(11) NOT NULL DEFAULT 1,
  `status` varchar(50) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_orders`
--

CREATE TABLE `saas_orders` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_number` varchar(100) NOT NULL,
  `total_amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `currency_id` int(11) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `payment_method` varchar(50) NOT NULL DEFAULT 'flutterwave',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_order_items`
--

CREATE TABLE `saas_order_items` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `plan_id` int(11) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `unit_price` decimal(12,2) NOT NULL DEFAULT 0.00,
  `line_total` decimal(12,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_payments`
--

CREATE TABLE `saas_payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `transaction_reference` varchar(255) NOT NULL,
  `gateway` varchar(50) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `verified_at` datetime DEFAULT NULL,
  `raw_response` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_pricing_plans`
--

CREATE TABLE `saas_pricing_plans` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `amount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `currency_id` int(11) NOT NULL,
  `billing_cycle` varchar(50) NOT NULL DEFAULT 'lifetime',
  `trial_days` int(11) NOT NULL DEFAULT 0,
  `status` varchar(50) NOT NULL DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_products`
--

CREATE TABLE `saas_products` (
  `id` int(11) NOT NULL,
  `vendor_id` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `features` text DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `version` varchar(50) DEFAULT NULL,
  `is_subscription` tinyint(1) NOT NULL DEFAULT 0,
  `status` varchar(50) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_product_categories`
--

CREATE TABLE `saas_product_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL,
  `description` text DEFAULT NULL,
  `type` varchar(50) NOT NULL DEFAULT 'jamilsoft'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_settings`
--

CREATE TABLE `saas_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(150) NOT NULL,
  `setting_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_subscriptions`
--

CREATE TABLE `saas_subscriptions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'pending',
  `start_date` datetime DEFAULT NULL,
  `next_billing_date` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `saas_vendors`
--

CREATE TABLE `saas_vendors` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subs`
--

CREATE TABLE `subs` (
  `id` int(11) NOT NULL,
  `name` varchar(500) NOT NULL,
  `package` varchar(1100) NOT NULL,
  `price` varchar(1100) NOT NULL,
  `circle` varchar(110) NOT NULL,
  `renewal_date` varchar(600) NOT NULL,
  `starting_date` varchar(1100) NOT NULL,
  `user_id` varchar(110) NOT NULL,
  `date_reg` datetime NOT NULL DEFAULT current_timestamp(),
  `status` varchar(1100) NOT NULL DEFAULT 'pending',
  `code` varchar(1100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `userlist`
--

CREATE TABLE `userlist` (
  `user_id` int(11) NOT NULL,
  `email` varchar(500) NOT NULL,
  `password` varchar(500) NOT NULL,
  `account_type` varchar(500) DEFAULT NULL,
  `fullname` varchar(500) DEFAULT NULL,
  `country` varchar(500) DEFAULT NULL,
  `company_name` varchar(500) DEFAULT NULL,
  `reset_id` varchar(500) DEFAULT NULL,
  `category` varchar(500) DEFAULT NULL,
  `year_experience` varchar(500) DEFAULT NULL,
  `portfolio` longtext DEFAULT NULL,
  `bio` longtext DEFAULT NULL,
  `price_rate` varchar(500) DEFAULT NULL,
  `availability` varchar(500) DEFAULT NULL,
  `project_type` varchar(500) DEFAULT NULL,
  `industry` varchar(500) DEFAULT NULL,
  `commitment` varchar(500) DEFAULT NULL,
  `budget` varchar(500) DEFAULT NULL,
  `start_date` varchar(500) DEFAULT NULL,
  `description` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(110) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'user',
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `gender` varchar(15) NOT NULL,
  `address` varchar(255) NOT NULL,
  `state` varchar(255) NOT NULL,
  `bio` longtext DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `date_reg` datetime NOT NULL DEFAULT current_timestamp(),
  `date_updated` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `city`, `country`, `email`, `phone`, `gender`, `address`, `state`, `bio`, `avatar`, `name`, `dob`, `date_reg`, `date_updated`) VALUES
(1, 'myakububauchi@gmail.com', '$2y$10$S6Za9w1iTK88JioezhNCpOALXAs3n98GwwFjZscPkUZ7tt6LRtjwi', 'admin', 'Bauchi', '', 'myakububauchi@gmail.com', '+2349011050365', 'Male', 'Gwallaga Street', 'Bauchi', '', 'jx.jpg', 'Muhammad Jamil', '2023-10-17', '2023-10-07 07:25:30', NULL),
(2, 'jamilsoft.dynamic@gmail.com', '$2y$10$Uj3MdNBKFSe4lCQHkODKR.wHkPFExJLNCvC53ClXLshCS5iNkUA6S', 'admin', 'Bauchi', 'Nigeria', 'jamilsoft.dynamic@gmail.com', '', 'Male', 'Gwallaga street', 'Bauchi', '', '', 'Jamilsoft Dynamic', '2023-10-18', '2023-10-27 18:18:22', NULL),
(0, 'admin', '$2y$10$D2cvBiTUqCJYrMoLRdOMAes5aDT2aedCZSE8ZxDw2goHrwcj2CQIy', 'admin', 'Bauchi', 'Nigeria', 'myakububauchi@gmail.com', '+2349011050365', 'Male', 'Wuntin Dada Bauchi', 'Bauchi', NULL, NULL, 'Muhammad Jamil', '2026-09-10', '2026-09-10 18:11:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_experiences`
--

CREATE TABLE `user_experiences` (
  `id` int(11) NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `company_name` varchar(255) NOT NULL,
  `location` varchar(100) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_experiences`
--

INSERT INTO `user_experiences` (`id`, `user_id`, `title`, `company_name`, `location`, `start_date`, `end_date`, `is_current`, `description`, `created_at`, `updated_at`) VALUES
(1, 0, 'manager', 'Jamilsoft Technologies', 'gwallaga', '2025-12-05', '2025-12-10', 0, 'hgfhgfh', '2025-12-08 09:25:07', '2025-12-08 09:25:07');

-- --------------------------------------------------------

--
-- Table structure for table `user_posts`
--

CREATE TABLE `user_posts` (
  `post_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(400) NOT NULL,
  `skills` text DEFAULT NULL,
  `minbudget` varchar(300) DEFAULT NULL,
  `maxbudget` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `user_id` varchar(500) NOT NULL,
  `duration` varchar(110) NOT NULL,
  `type` varchar(500) NOT NULL DEFAULT 'project',
  `location` varchar(500) NOT NULL,
  `files` varchar(500) NOT NULL,
  `image` varchar(1100) NOT NULL,
  `jobtype` varchar(500) NOT NULL DEFAULT 'Full-time',
  `keywords` varchar(500) NOT NULL,
  `date` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--

CREATE TABLE `wallets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `balance` decimal(12,2) DEFAULT 0.00,
  `currency` varchar(10) DEFAULT 'NGN',
  `status` enum('active','frozen') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` int(11) NOT NULL,
  `wallet_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `balance_before` decimal(12,2) NOT NULL,
  `balance_after` decimal(12,2) NOT NULL,
  `transaction_type` enum('credit','debit') NOT NULL,
  `reason` enum('escrow_release','escrow_fund','refund','withdrawal','commission','manual_adjustment') NOT NULL,
  `reference` varchar(100) DEFAULT NULL,
  `meta` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `apps`
--
ALTER TABLE `apps`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_categories_slug_unique` (`slug`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_posts_slug_unique` (`slug`),
  ADD KEY `blog_posts_category_idx` (`category_id`);

--
-- Indexes for table `blog_post_tags`
--
ALTER TABLE `blog_post_tags`
  ADD PRIMARY KEY (`post_id`,`tag_id`),
  ADD KEY `blog_post_tags_tag_idx` (`tag_id`);

--
-- Indexes for table `blog_subscribers`
--
ALTER TABLE `blog_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_subscribers_email_unique` (`email`);

--
-- Indexes for table `blog_tags`
--
ALTER TABLE `blog_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tags_slug_unique` (`slug`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `refcode` (`refcode`);

--
-- Indexes for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `email_queue`
--
ALTER TABLE `email_queue`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `escrows`
--
ALTER TABLE `escrows`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_application` (`application_id`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `media`
--
ALTER TABLE `media`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_application` (`application_id`),
  ADD KEY `idx_sender` (`sender_id`),
  ADD KEY `idx_receiver` (`receiver_id`),
  ADD KEY `idx_read` (`is_read`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_read` (`is_read`),
  ADD KEY `idx_type` (`type`),
  ADD KEY `fk_notification_application` (`application_id`),
  ADD KEY `fk_notification_message` (`message_id`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_escrow` (`escrow_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `saas_currencies`
--
ALTER TABLE `saas_currencies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_currencies_code_unique` (`code`);

--
-- Indexes for table `saas_downloads`
--
ALTER TABLE `saas_downloads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `saas_downloads_product_idx` (`product_id`);

--
-- Indexes for table `saas_licenses`
--
ALTER TABLE `saas_licenses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_licenses_key_unique` (`license_key`),
  ADD KEY `saas_licenses_user_idx` (`user_id`);

--
-- Indexes for table `saas_orders`
--
ALTER TABLE `saas_orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_orders_number_unique` (`order_number`),
  ADD KEY `saas_orders_user_idx` (`user_id`);

--
-- Indexes for table `saas_order_items`
--
ALTER TABLE `saas_order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `saas_order_items_order_idx` (`order_id`);

--
-- Indexes for table `saas_payments`
--
ALTER TABLE `saas_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `saas_payments_order_idx` (`order_id`),
  ADD KEY `saas_payments_ref_idx` (`transaction_reference`);

--
-- Indexes for table `saas_pricing_plans`
--
ALTER TABLE `saas_pricing_plans`
  ADD PRIMARY KEY (`id`),
  ADD KEY `saas_pricing_product_idx` (`product_id`);

--
-- Indexes for table `saas_products`
--
ALTER TABLE `saas_products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_products_slug_unique` (`slug`),
  ADD KEY `saas_products_vendor_idx` (`vendor_id`);

--
-- Indexes for table `saas_product_categories`
--
ALTER TABLE `saas_product_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_categories_slug_unique` (`slug`);

--
-- Indexes for table `saas_settings`
--
ALTER TABLE `saas_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_settings_key_unique` (`setting_key`);

--
-- Indexes for table `saas_subscriptions`
--
ALTER TABLE `saas_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `saas_subscriptions_user_idx` (`user_id`);

--
-- Indexes for table `saas_vendors`
--
ALTER TABLE `saas_vendors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `saas_vendors_slug_unique` (`slug`),
  ADD KEY `saas_vendors_user_idx` (`user_id`);

--
-- Indexes for table `userlist`
--
ALTER TABLE `userlist`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_experiences`
--
ALTER TABLE `user_experiences`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_posts`
--
ALTER TABLE `user_posts`
  ADD PRIMARY KEY (`post_id`);

--
-- Indexes for table `wallets`
--
ALTER TABLE `wallets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`),
  ADD KEY `idx_wallet` (`wallet_id`),
  ADD KEY `idx_user` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `apps`
--
ALTER TABLE `apps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_subscribers`
--
ALTER TABLE `blog_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_tags`
--
ALTER TABLE `blog_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_logs`
--
ALTER TABLE `email_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_queue`
--
ALTER TABLE `email_queue`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `escrows`
--
ALTER TABLE `escrows`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `media`
--
ALTER TABLE `media`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_currencies`
--
ALTER TABLE `saas_currencies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_downloads`
--
ALTER TABLE `saas_downloads`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_licenses`
--
ALTER TABLE `saas_licenses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_orders`
--
ALTER TABLE `saas_orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_order_items`
--
ALTER TABLE `saas_order_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_payments`
--
ALTER TABLE `saas_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_pricing_plans`
--
ALTER TABLE `saas_pricing_plans`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_products`
--
ALTER TABLE `saas_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_product_categories`
--
ALTER TABLE `saas_product_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_settings`
--
ALTER TABLE `saas_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_subscriptions`
--
ALTER TABLE `saas_subscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `saas_vendors`
--
ALTER TABLE `saas_vendors`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `userlist`
--
ALTER TABLE `userlist`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_experiences`
--
ALTER TABLE `user_experiences`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `user_posts`
--
ALTER TABLE `user_posts`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallets`
--
ALTER TABLE `wallets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
