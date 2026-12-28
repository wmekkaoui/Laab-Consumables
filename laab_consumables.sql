-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 28 déc. 2026 à 15:17
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `laab_consumables`
--

-- --------------------------------------------------------

--
-- Structure de la table `app_user`
--

CREATE TABLE `app_user` (
  `id` int(11) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` char(64) NOT NULL,
  `role` enum('ENGINEER','TECHNICIAN') NOT NULL,
  `lab_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `app_user`
--

INSERT INTO `app_user` (`id`, `full_name`, `username`, `password_hash`, `role`, `lab_id`) VALUES
(1, 'Lab Engineer', 'engineer', '80ca306ac6e68366dd0a26125c9647e0c61fac6668cec6016f5fe30fb12e99bd', 'ENGINEER', 1),
(2, 'Lab Technician', 'tech', '3ac40463b419a7de590185c7121f0bfbe411d6168699e8014f521b050b1d6653', 'TECHNICIAN', 1);

-- --------------------------------------------------------

--
-- Structure de la table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(100) NOT NULL,
  `faculty_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `faculty_id`) VALUES
(1, 'Computer Science', 1),
(2, 'Chemistry', 1);

-- --------------------------------------------------------

--
-- Structure de la table `faculties`
--

CREATE TABLE `faculties` (
  `faculty_id` int(11) NOT NULL,
  `faculty_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `faculties`
--

INSERT INTO `faculties` (`faculty_id`, `faculty_name`) VALUES
(2, 'biology'),
(1, 'Faculty of Science');

-- --------------------------------------------------------

--
-- Structure de la table `laboratories`
--

CREATE TABLE `laboratories` (
  `lab_id` int(11) NOT NULL,
  `lab_name` varchar(120) NOT NULL,
  `department_id` int(11) NOT NULL,
  `location` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `laboratories`
--

INSERT INTO `laboratories` (`lab_id`, `lab_name`, `department_id`, `location`) VALUES
(1, 'Chemistry Lab 1', 2, NULL);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `laboratory`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `laboratory` (
`id` int(11)
,`name` varchar(120)
,`faculty_id` int(11)
,`department_id` int(11)
);

-- --------------------------------------------------------

--
-- Structure de la table `opened_package`
--

CREATE TABLE `opened_package` (
  `id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `remaining_qty` decimal(12,3) NOT NULL,
  `finished` tinyint(1) NOT NULL DEFAULT 0,
  `opened_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `package_usage`
--

CREATE TABLE `package_usage` (
  `id` int(11) NOT NULL,
  `session_product_id` int(11) NOT NULL,
  `opened_package_id` int(11) NOT NULL,
  `previous_remaining` decimal(12,3) NOT NULL,
  `new_remaining` decimal(12,3) DEFAULT NULL,
  `consumed_qty` decimal(12,3) DEFAULT NULL,
  `finished` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `package_usages`
--

CREATE TABLE `package_usages` (
  `usage_id` int(11) NOT NULL,
  `session_product_id` int(11) NOT NULL,
  `package_id` int(11) NOT NULL,
  `allocated_quantity` decimal(10,2) NOT NULL,
  `remaining_quantity` decimal(10,2) NOT NULL,
  `consumed_quantity` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `product`
--

CREATE TABLE `product` (
  `id` int(11) NOT NULL,
  `lab_id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `packaging_type` enum('NONE','BOTTLE','BOX','BAG') NOT NULL DEFAULT 'NONE',
  `content_per_package` decimal(12,3) NOT NULL DEFAULT 1.000,
  `unit` varchar(20) NOT NULL DEFAULT 'g',
  `sealed_count` int(11) NOT NULL DEFAULT 0,
  `loose_quantity` decimal(12,3) NOT NULL DEFAULT 0.000,
  `reception_date` date NOT NULL,
  `expiration_date` date NOT NULL,
  `min_threshold` decimal(12,3) NOT NULL DEFAULT 0.000,
  `archived` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `product`
--

INSERT INTO `product` (`id`, `lab_id`, `name`, `packaging_type`, `content_per_package`, `unit`, `sealed_count`, `loose_quantity`, `reception_date`, `expiration_date`, `min_threshold`, `archived`) VALUES
(1, 1, 'Sodium chloride', 'BOTTLE', 500.000, 'g', 3, 0.000, '2026-11-27', '2028-11-27', 400.000, 0),
(2, 1, 'Nitrile gloves', 'BOX', 100.000, 'pcs', 5, 0.000, '2026-11-27', '2029-11-27', 150.000, 0),
(3, 1, 'Filter paper', 'NONE', 1.000, 'sheet', 0, 200.000, '2026-11-27', '2031-11-27', 50.000, 0);

-- --------------------------------------------------------

--
-- Structure de la table `room`
--

CREATE TABLE `room` (
  `id` int(11) NOT NULL,
  `lab_id` int(11) NOT NULL,
  `name` varchar(80) NOT NULL,
  `capacity` int(11) NOT NULL DEFAULT 0,
  `equipment` varchar(255) DEFAULT NULL,
  `desks` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `room`
--

INSERT INTO `room` (`id`, `lab_id`, `name`, `capacity`, `equipment`, `desks`) VALUES
(1, 1, 'TP Room A', 24, 'Fume hood, balances', 12),
(2, 1, 'TP Room B', 20, 'Burners, glassware', 10);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `rooms`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `rooms` (
`room_id` int(11)
,`room_name` varchar(80)
,`lab_id` int(11)
,`capacity` int(11)
,`equipment` varchar(255)
,`desks` int(11)
);

-- --------------------------------------------------------

--
-- Structure de la table `session_product`
--

CREATE TABLE `session_product` (
  `id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `allocated_qty` decimal(12,3) NOT NULL,
  `returned_qty` decimal(12,3) DEFAULT NULL,
  `consumed_qty` decimal(12,3) DEFAULT NULL,
  `finished` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `session_products`
--

CREATE TABLE `session_products` (
  `session_product_id` int(11) NOT NULL,
  `session_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `allocated_quantity` decimal(10,2) NOT NULL,
  `returned_quantity` decimal(10,2) NOT NULL,
  `consumed_quantity` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `student_groups`
--

CREATE TABLE `student_groups` (
  `group_id` int(11) NOT NULL,
  `group_name` varchar(100) NOT NULL,
  `level` varchar(50) NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `faculty` varchar(100) DEFAULT NULL,
  `department` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `teachers`
--

CREATE TABLE `teachers` (
  `teacher_id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `teachers`
--

INSERT INTO `teachers` (`teacher_id`, `full_name`, `email`, `phone`) VALUES
(6, 'Chenafi Meriem', 'meriem@gmail.com', '0787654567');

-- --------------------------------------------------------

--
-- Structure de la table `tp_session`
--

CREATE TABLE `tp_session` (
  `id` int(11) NOT NULL,
  `lab_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `technician_id` int(11) NOT NULL,
  `teacher` varchar(120) NOT NULL,
  `student_group` varchar(60) NOT NULL,
  `start_datetime` datetime NOT NULL,
  `status` enum('OPEN','CLOSED') NOT NULL DEFAULT 'OPEN',
  `closed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `tp_sessions`
--

CREATE TABLE `tp_sessions` (
  `session_id` int(11) NOT NULL,
  `laboratory_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  `start_datetime` datetime NOT NULL,
  `end_datetime` datetime DEFAULT NULL,
  `status` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('ENGINEER','TECHNICIAN') NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_consumption`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `v_consumption` (
`id` int(11)
,`lab_id` int(11)
,`product` varchar(150)
,`unit` varchar(20)
,`teacher` varchar(120)
,`student_group` varchar(60)
,`room` varchar(80)
,`start_datetime` datetime
,`consumed_qty` decimal(12,3)
);

-- --------------------------------------------------------

--
-- Doublure de structure pour la vue `v_product_stock`
-- (Voir ci-dessous la vue réelle)
--
CREATE TABLE `v_product_stock` (
`id` int(11)
,`lab_id` int(11)
,`name` varchar(150)
,`packaging_type` enum('NONE','BOTTLE','BOX','BAG')
,`content_per_package` decimal(12,3)
,`unit` varchar(20)
,`sealed_count` int(11)
,`loose_quantity` decimal(12,3)
,`reception_date` date
,`expiration_date` date
,`min_threshold` decimal(12,3)
,`archived` tinyint(1)
,`total_stock` decimal(35,3)
);

-- --------------------------------------------------------

--
-- Structure de la vue `laboratory`
--
DROP TABLE IF EXISTS `laboratory`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `laboratory`  AS SELECT `l`.`lab_id` AS `id`, `l`.`lab_name` AS `name`, `d`.`faculty_id` AS `faculty_id`, `l`.`department_id` AS `department_id` FROM (`laboratories` `l` join `departments` `d` on(`d`.`department_id` = `l`.`department_id`)) ;

-- --------------------------------------------------------

--
-- Structure de la vue `rooms`
--
DROP TABLE IF EXISTS `rooms`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `rooms`  AS SELECT `room`.`id` AS `room_id`, `room`.`name` AS `room_name`, `room`.`lab_id` AS `lab_id`, `room`.`capacity` AS `capacity`, `room`.`equipment` AS `equipment`, `room`.`desks` AS `desks` FROM `room` ;

-- --------------------------------------------------------

--
-- Structure de la vue `v_consumption`
--
DROP TABLE IF EXISTS `v_consumption`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_consumption`  AS SELECT `sp`.`id` AS `id`, `s`.`lab_id` AS `lab_id`, `p`.`name` AS `product`, `p`.`unit` AS `unit`, `s`.`teacher` AS `teacher`, `s`.`student_group` AS `student_group`, `r`.`name` AS `room`, `s`.`start_datetime` AS `start_datetime`, `sp`.`consumed_qty` AS `consumed_qty` FROM (((`session_product` `sp` join `tp_session` `s` on(`s`.`id` = `sp`.`session_id`)) join `product` `p` on(`p`.`id` = `sp`.`product_id`)) join `room` `r` on(`r`.`id` = `s`.`room_id`)) WHERE `s`.`status` = 'CLOSED' ;

-- --------------------------------------------------------

--
-- Structure de la vue `v_product_stock`
--
DROP TABLE IF EXISTS `v_product_stock`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_product_stock`  AS SELECT `p`.`id` AS `id`, `p`.`lab_id` AS `lab_id`, `p`.`name` AS `name`, `p`.`packaging_type` AS `packaging_type`, `p`.`content_per_package` AS `content_per_package`, `p`.`unit` AS `unit`, `p`.`sealed_count` AS `sealed_count`, `p`.`loose_quantity` AS `loose_quantity`, `p`.`reception_date` AS `reception_date`, `p`.`expiration_date` AS `expiration_date`, `p`.`min_threshold` AS `min_threshold`, `p`.`archived` AS `archived`, CASE WHEN `p`.`packaging_type` = 'NONE' THEN `p`.`loose_quantity` ELSE `p`.`sealed_count`* `p`.`content_per_package` + coalesce((select sum(`o`.`remaining_qty`) from `opened_package` `o` where `o`.`product_id` = `p`.`id` and `o`.`finished` = 0),0) END AS `total_stock` FROM `product` AS `p` ;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `app_user`
--
ALTER TABLE `app_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `lab_id` (`lab_id`);

--
-- Index pour la table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`),
  ADD KEY `faculty_id` (`faculty_id`);

--
-- Index pour la table `faculties`
--
ALTER TABLE `faculties`
  ADD PRIMARY KEY (`faculty_id`),
  ADD UNIQUE KEY `faculty_name` (`faculty_name`);

--
-- Index pour la table `laboratories`
--
ALTER TABLE `laboratories`
  ADD PRIMARY KEY (`lab_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Index pour la table `opened_package`
--
ALTER TABLE `opened_package`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`);

--
-- Index pour la table `package_usage`
--
ALTER TABLE `package_usage`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_product_id` (`session_product_id`),
  ADD KEY `opened_package_id` (`opened_package_id`);

--
-- Index pour la table `package_usages`
--
ALTER TABLE `package_usages`
  ADD PRIMARY KEY (`usage_id`),
  ADD KEY `session_product_id` (`session_product_id`);

--
-- Index pour la table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lab_id` (`lab_id`);

--
-- Index pour la table `room`
--
ALTER TABLE `room`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lab_id` (`lab_id`);

--
-- Index pour la table `session_product`
--
ALTER TABLE `session_product`
  ADD PRIMARY KEY (`id`),
  ADD KEY `session_id` (`session_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Index pour la table `session_products`
--
ALTER TABLE `session_products`
  ADD PRIMARY KEY (`session_product_id`),
  ADD KEY `session_id` (`session_id`);

--
-- Index pour la table `student_groups`
--
ALTER TABLE `student_groups`
  ADD PRIMARY KEY (`group_id`);

--
-- Index pour la table `teachers`
--
ALTER TABLE `teachers`
  ADD PRIMARY KEY (`teacher_id`);

--
-- Index pour la table `tp_session`
--
ALTER TABLE `tp_session`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lab_id` (`lab_id`),
  ADD KEY `room_id` (`room_id`),
  ADD KEY `technician_id` (`technician_id`);

--
-- Index pour la table `tp_sessions`
--
ALTER TABLE `tp_sessions`
  ADD PRIMARY KEY (`session_id`),
  ADD KEY `teacher_id` (`teacher_id`),
  ADD KEY `groop_id` (`group_id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `app_user`
--
ALTER TABLE `app_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `faculties`
--
ALTER TABLE `faculties`
  MODIFY `faculty_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `laboratories`
--
ALTER TABLE `laboratories`
  MODIFY `lab_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `opened_package`
--
ALTER TABLE `opened_package`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `package_usage`
--
ALTER TABLE `package_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `package_usages`
--
ALTER TABLE `package_usages`
  MODIFY `usage_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `product`
--
ALTER TABLE `product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `room`
--
ALTER TABLE `room`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pour la table `session_product`
--
ALTER TABLE `session_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `session_products`
--
ALTER TABLE `session_products`
  MODIFY `session_product_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `student_groups`
--
ALTER TABLE `student_groups`
  MODIFY `group_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `teachers`
--
ALTER TABLE `teachers`
  MODIFY `teacher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `tp_session`
--
ALTER TABLE `tp_session`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `tp_sessions`
--
ALTER TABLE `tp_sessions`
  MODIFY `session_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `app_user`
--
ALTER TABLE `app_user`
  ADD CONSTRAINT `app_user_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `laboratories` (`lab_id`);

--
-- Contraintes pour la table `departments`
--
ALTER TABLE `departments`
  ADD CONSTRAINT `departments_ibfk_1` FOREIGN KEY (`faculty_id`) REFERENCES `faculties` (`faculty_id`);

--
-- Contraintes pour la table `laboratories`
--
ALTER TABLE `laboratories`
  ADD CONSTRAINT `laboratories_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`);

--
-- Contraintes pour la table `opened_package`
--
ALTER TABLE `opened_package`
  ADD CONSTRAINT `opened_package_ibfk_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`);

--
-- Contraintes pour la table `package_usage`
--
ALTER TABLE `package_usage`
  ADD CONSTRAINT `package_usage_ibfk_1` FOREIGN KEY (`session_product_id`) REFERENCES `session_product` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `package_usage_ibfk_2` FOREIGN KEY (`opened_package_id`) REFERENCES `opened_package` (`id`);

--
-- Contraintes pour la table `package_usages`
--
ALTER TABLE `package_usages`
  ADD CONSTRAINT `package_usages_ibfk_1` FOREIGN KEY (`session_product_id`) REFERENCES `session_products` (`session_product_id`);

--
-- Contraintes pour la table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `laboratories` (`lab_id`);

--
-- Contraintes pour la table `room`
--
ALTER TABLE `room`
  ADD CONSTRAINT `room_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `laboratories` (`lab_id`);

--
-- Contraintes pour la table `session_product`
--
ALTER TABLE `session_product`
  ADD CONSTRAINT `session_product_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `tp_session` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `session_product_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`);

--
-- Contraintes pour la table `session_products`
--
ALTER TABLE `session_products`
  ADD CONSTRAINT `session_products_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `tp_sessions` (`session_id`);

--
-- Contraintes pour la table `tp_session`
--
ALTER TABLE `tp_session`
  ADD CONSTRAINT `tp_session_ibfk_1` FOREIGN KEY (`lab_id`) REFERENCES `laboratories` (`lab_id`),
  ADD CONSTRAINT `tp_session_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `room` (`id`),
  ADD CONSTRAINT `tp_session_ibfk_3` FOREIGN KEY (`technician_id`) REFERENCES `app_user` (`id`);

--
-- Contraintes pour la table `tp_sessions`
--
ALTER TABLE `tp_sessions`
  ADD CONSTRAINT `tp_sessions_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `teachers` (`teacher_id`),
  ADD CONSTRAINT `tp_sessions_ibfk_2` FOREIGN KEY (`group_id`) REFERENCES `student_groups` (`group_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
