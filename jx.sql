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

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_post_tags`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_subscribers`
--

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

-- --------------------------------------------------------

--
-- Table structure for table `cart`
--



-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--



-- --------------------------------------------------------

--
-- Table structure for table `course_contents`
--



-- --------------------------------------------------------

--
-- Table structure for table `customers`
--



-- --------------------------------------------------------

--
-- Table structure for table `ecorders`
--



-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--



-- --------------------------------------------------------

--
-- Table structure for table `email_queue`
--



-- --------------------------------------------------------

--
-- Table structure for table `escrows`
--



-- --------------------------------------------------------

--
-- Table structure for table `estudents`
--



-- --------------------------------------------------------

--
-- Table structure for table `feedbacks`
--



-- --------------------------------------------------------

--
-- Table structure for table `forum_msgs`
--



-- --------------------------------------------------------

--
-- Table structure for table `group_msgs`
--



-- --------------------------------------------------------

--
-- Table structure for table `k_applicants`
--

--
-- Dumping data for table `k_applicants`
--

-- --------------------------------------------------------

--
-- Table structure for table `media`
--



-- --------------------------------------------------------

--
-- Table structure for table `messages`
--



-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--



-- --------------------------------------------------------

--
-- Table structure for table `offers`
--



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



-- --------------------------------------------------------

--
-- Table structure for table `payments`
--



-- --------------------------------------------------------

--
-- Table structure for table `roles`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_currencies`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_downloads`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_licenses`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_orders`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_order_items`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_payments`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_pricing_plans`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_products`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_product_categories`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_settings`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_subscriptions`
--



-- --------------------------------------------------------

--
-- Table structure for table `saas_vendors`
--



-- --------------------------------------------------------

--
-- Table structure for table `subs`
--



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

--
-- Dumping data for table `user_experiences`
--

-- --------------------------------------------------------

--
-- Table structure for table `user_posts`
--



-- --------------------------------------------------------

--
-- Table structure for table `wallets`
--



-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--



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


--
-- Indexes for table `customers`
--


--
-- Indexes for table `email_logs`
--


--
-- Indexes for table `email_queue`
--


--
-- Indexes for table `escrows`
--


--
-- Indexes for table `media`
--


--
-- Indexes for table `messages`
--


--
-- Indexes for table `notifications`
--


--
-- Indexes for table `offers`
--


--
-- Indexes for table `payments`
--


--
-- Indexes for table `saas_currencies`
--


--
-- Indexes for table `saas_downloads`
--


--
-- Indexes for table `saas_licenses`
--


--
-- Indexes for table `saas_orders`
--


--
-- Indexes for table `saas_order_items`
--


--
-- Indexes for table `saas_payments`
--


--
-- Indexes for table `saas_pricing_plans`
--


--
-- Indexes for table `saas_products`
--


--
-- Indexes for table `saas_product_categories`
--


--
-- Indexes for table `saas_settings`
--


--
-- Indexes for table `saas_subscriptions`
--


--
-- Indexes for table `saas_vendors`
--


--
-- Indexes for table `userlist`
--
ALTER TABLE `userlist`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_experiences`
--
--
-- Indexes for table `user_posts`
--


--
-- Indexes for table `wallets`
--


--
-- Indexes for table `wallet_transactions`
--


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


--
-- AUTO_INCREMENT for table `email_queue`
--


--
-- AUTO_INCREMENT for table `escrows`
--


--
-- AUTO_INCREMENT for table `media`
--


--
-- AUTO_INCREMENT for table `messages`
--


--
-- AUTO_INCREMENT for table `notifications`
--


--
-- AUTO_INCREMENT for table `offers`
--


--
-- AUTO_INCREMENT for table `payments`
--


--
-- AUTO_INCREMENT for table `saas_currencies`
--


--
-- AUTO_INCREMENT for table `saas_downloads`
--


--
-- AUTO_INCREMENT for table `saas_licenses`
--


--
-- AUTO_INCREMENT for table `saas_orders`
--


--
-- AUTO_INCREMENT for table `saas_order_items`
--


--
-- AUTO_INCREMENT for table `saas_payments`
--


--
-- AUTO_INCREMENT for table `saas_pricing_plans`
--


--
-- AUTO_INCREMENT for table `saas_products`
--


--
-- AUTO_INCREMENT for table `saas_product_categories`
--


--
-- AUTO_INCREMENT for table `saas_settings`
--


--
-- AUTO_INCREMENT for table `saas_subscriptions`
--


--
-- AUTO_INCREMENT for table `saas_vendors`
--


--
-- AUTO_INCREMENT for table `userlist`
--
ALTER TABLE `userlist`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_experiences`
--
--
-- AUTO_INCREMENT for table `user_posts`
--


--
-- AUTO_INCREMENT for table `wallets`
--


--
-- AUTO_INCREMENT for table `wallet_transactions`
--

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
