SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;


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

































CREATE TABLE `options` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `value` longtext NOT NULL,
  `others` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `options` (`id`, `name`, `value`, `others`) VALUES
(1, 'cprofile', '{\"name\":\"Jamilsoft Technologies\",\"summary\":\"Jamilsoft Technologies\",\"industry\":\"Jamilsoft Technologies\",\"country\":\"Nigeria\",\"city\":\"Bauchi\",\"street\":\"Gwallaga Street\",\"website\":\"Jamilsoft Technologies\",\"email\":\"myakububauchi@gmail.com\",\"phone\":\"+2349011050365\",\"rc\":\"877\"}', NULL);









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

INSERT INTO `users` (`id`, `username`, `password`, `role`, `city`, `country`, `email`, `phone`, `gender`, `address`, `state`, `bio`, `avatar`, `name`, `dob`, `date_reg`, `date_updated`) VALUES
(1, 'myakububauchi@gmail.com', '$2y$10$S6Za9w1iTK88JioezhNCpOALXAs3n98GwwFjZscPkUZ7tt6LRtjwi', 'admin', 'Bauchi', '', 'myakububauchi@gmail.com', '+2349011050365', 'Male', 'Gwallaga Street', 'Bauchi', '', 'jx.jpg', 'Muhammad Jamil', '2023-10-17', '2023-10-07 07:25:30', NULL),
(2, 'jamilsoft.dynamic@gmail.com', '$2y$10$Uj3MdNBKFSe4lCQHkODKR.wHkPFExJLNCvC53ClXLshCS5iNkUA6S', 'admin', 'Bauchi', 'Nigeria', 'jamilsoft.dynamic@gmail.com', '', 'Male', 'Gwallaga street', 'Bauchi', '', '', 'Jamilsoft Dynamic', '2023-10-18', '2023-10-27 18:18:22', NULL);








ALTER TABLE `apps`
  ADD PRIMARY KEY (`id`);

ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_categories_slug_unique` (`slug`);

ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_posts_slug_unique` (`slug`),
  ADD KEY `blog_posts_category_idx` (`category_id`);

ALTER TABLE `blog_post_tags`
  ADD PRIMARY KEY (`post_id`,`tag_id`),
  ADD KEY `blog_post_tags_tag_idx` (`tag_id`);

ALTER TABLE `blog_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_subscribers_email_unique` (`email`);

ALTER TABLE `blog_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tags_slug_unique` (`slug`);

ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);





















ALTER TABLE `userlist`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);








ALTER TABLE `apps`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `blog_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `blog_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

ALTER TABLE `blog_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

















ALTER TABLE `userlist`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

















CREATE TABLE `user_passkeys` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `credential_id` varchar(512) NOT NULL,
  `public_key_cose` mediumtext NOT NULL,
  `sign_count` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `transports` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`transports`)),
  `aaguid` varchar(64) DEFAULT NULL,
  `device_name` varchar(255) DEFAULT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `user_passkeys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_passkeys_credential_id_unique` (`credential_id`),
  ADD KEY `user_passkeys_user_id_index` (`user_id`);

ALTER TABLE `user_passkeys`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;


CREATE TABLE `webauthn_challenges` (
  `id` int(11) NOT NULL,
  `session_id` varchar(255) NOT NULL,
  `challenge` varchar(255) NOT NULL,
  `challenge_type` varchar(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

ALTER TABLE `webauthn_challenges`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `webauthn_challenges_challenge_unique` (`challenge`),
  ADD KEY `webauthn_challenges_type_index` (`challenge_type`),
  ADD KEY `webauthn_challenges_user_id_index` (`user_id`),
  ADD KEY `webauthn_challenges_expires_at_index` (`expires_at`);

ALTER TABLE `webauthn_challenges`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
