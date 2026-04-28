-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mar. 28 avr. 2026 à 18:20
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
-- Base de données : `ecole2`
--

-- --------------------------------------------------------

--
-- Structure de la table `eleves`
--

CREATE TABLE `eleves` (
  `id` int(11) NOT NULL,
  `nom` varchar(50) DEFAULT NULL,
  `postnom` varchar(50) NOT NULL,
  `prenom` varchar(50) DEFAULT NULL,
  `nom_du_pere` varchar(50) NOT NULL,
  `nom_de_la_mere` varchar(50) NOT NULL,
  `sexe` varchar(10) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  `lieu_naissance` varchar(100) DEFAULT NULL,
  `adresse` text DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `classe` varchar(50) DEFAULT NULL,
  `matricule` varchar(50) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `eleves`
--

INSERT INTO `eleves` (`id`, `nom`, `postnom`, `prenom`, `nom_du_pere`, `nom_de_la_mere`, `sexe`, `date_naissance`, `lieu_naissance`, `adresse`, `telephone`, `email`, `classe`, `matricule`, `photo`, `date_inscription`) VALUES
(2, 'KAHILU KABEDI', 'KABANGE', 'Paul', 'NGONGO', 'ILUNGA', 'F', '1999-05-20', 'LUENA', 'GOLF PLATEAU', '0819418558', 'kahilu@gmail.com', '1', '000596', '1', '2026-04-14 18:23:59'),
(3, 'ILUNGA MANDE', 'NGOY', 'PAPY', 'MAMBA', 'KASONGO', 'M', '1986-11-06', 'KAMINA', 'LUENA 1536', '0819418532', 'apitasib@gmail.com', '5', '000598', NULL, '2026-04-14 15:49:16'),
(4, 'APITASI', 'BILI', 'Billy', 'Apitasi', 'KABEYA', '', '0000-00-00', '', 'KINKOLE GOMBE 2650', '', 'apitasib@gmail.com', '4', '', 'Image1.jpg', '2026-04-20 16:05:06'),
(5, 'MUJINGA', 'MWEPU', 'Mireille', 'KABAMBA', 'BEYA', '', '0000-00-00', '', 'DES MANGUIERS 213', '', 'apitasi123@yahoo.fr', '7', '', 'PHOTO BL.jpg', '2026-04-20 16:18:04'),
(6, 'MONGA', 'KANKU NKULU', 'DESIRE', 'KABILA', 'MUJINGA', '', '0000-00-00', '', '', '', '', '2', '', '', '2026-04-20 16:27:51'),
(7, 'NDONDJI', 'KABANGE', 'NGONGO', 'PAUL', 'MARTH', '', '0000-00-00', '', 'GECAMINES KOLWEZI', '0816526534', 'apitasib@gmail.com', '8', '000485', 'armoirie-430x461.png', '2026-04-20 16:31:54'),
(11, 'TSHISEKEDI', 'WA MULUMBA', 'Joseph', 'Claude', 'MARTH', '', '2009-04-20', 'LIKASI', 'DES PINS 1925', '0816526534', 'apitasib@gmail.com', '5', '0006580', 'image4.jpg', '2026-04-23 17:21:06'),
(12, 'TSOPMO', 'NONDO', 'Cheilla', 'GLOIRE', 'IRENE', 'feminin', '2021-03-25', 'WAGADUNGU', 'MARIAPOLIS, C/MANIKA', '0816526570', 'apitasib@gmail.com', '8', '0006580', 'Diapositive1.JPG', '2026-04-28 15:59:32');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `eleves`
--
ALTER TABLE `eleves`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `eleves`
--
ALTER TABLE `eleves`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
