-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 20 juin 2024 à 15:55
-- Version du serveur : 10.4.25-MariaDB
-- Version de PHP : 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestion_recette`
--

-- --------------------------------------------------------

--
-- Structure de la table `billet`
--

CREATE TABLE `billet` (
  `num_billet` varchar(30) NOT NULL,
  `prix` int(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `billet`
--

INSERT INTO `billet` (`num_billet`, `prix`) VALUES
('1', 35000),
('10', 100000),
('2', 500000),
('3', 20000),
('6', 30000),
('8', 20000),
('9', 30000);

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `matricule` varchar(30) NOT NULL,
  `nom_client` varchar(100) DEFAULT NULL,
  `prenom_client` varchar(99) DEFAULT NULL,
  `cin` varchar(20) DEFAULT NULL,
  `adresse` varchar(98) DEFAULT NULL,
  `mail` varchar(30) DEFAULT NULL,
  `tel` int(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`matricule`, `nom_client`, `prenom_client`, `cin`, `adresse`, `mail`, `tel`) VALUES
('1', 'marie', 'nirina', '301012652622', 'tanambao', 'mirana@gmail.com', 325641021),
('2', 'fara', 'Anie', '5696468545', 'tanambao', 'ff@gmail.com', 325698569),
('3', 'Anie', 'malala', '45555552365', 'fianar', 'mirana@gmail.com', 325699888),
('4', 'MAMIARISON', 'Nadine', '20501202917', 'Andrainjato', 'nadinemamiarison@gmail.com', 347142310),
('M2', 'faniry', 'nirina', '201012321512', 'andrainjato', 'nadine@gmail.com', 326589625);

-- --------------------------------------------------------

--
-- Structure de la table `login`
--

CREATE TABLE `login` (
  `id` int(11) NOT NULL,
  `login` varchar(20) NOT NULL,
  `password` varchar(8) NOT NULL,
  `mail` varchar(30) NOT NULL,
  `tel` varchar(13) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `login`
--

INSERT INTO `login` (`id`, `login`, `password`, `mail`, `tel`) VALUES
(1, 'admin', 'admin12', '', '0'),
(2, 'malala', 'papa12', 'nirina@gmail.com', '0330478181'),
(3, 'nadine', '123456', 'nadine@gmail.com', '0347142310'),
(4, 'mirana', '23333', 'mirana@gmail.com', '03256987'),
(5, 'mirana', '23333', 'mirana@gmail.com', '03256987'),
(6, 'mirana', '23333', 'mirana@gmail.com', '03256987'),
(7, 'mirana', '23333', 'mirana@gmail.com', '03256987');

-- --------------------------------------------------------

--
-- Structure de la table `payement`
--

CREATE TABLE `payement` (
  `id` int(11) NOT NULL,
  `code_payement` varchar(98) NOT NULL,
  `matricule` varchar(65) NOT NULL,
  `montant_paye` int(30) NOT NULL,
  `reste` varchar(20) NOT NULL,
  `num_billet` varchar(60) NOT NULL,
  `date_payement` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `payement`
--

INSERT INTO `payement` (`id`, `code_payement`, `matricule`, `montant_paye`, `reste`, `num_billet`, `date_payement`) VALUES
(11, '4', '3', 20000, '8000.0', '9', '2024-05-03'),
(15, 'P1', '2', 97700000, '2300000.0', '10', '2024-06-20'),
(17, 'P2', '4', 300000, '-270000.0', '9', '2024-06-17');

-- --------------------------------------------------------

--
-- Structure de la table `transport`
--

CREATE TABLE `transport` (
  `num_transport` varchar(6) NOT NULL,
  `nom_transport` varchar(25) NOT NULL,
  `design_transport` varchar(23) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `transport`
--

INSERT INTO `transport` (`num_transport`, `nom_transport`, `design_transport`) VALUES
('1021', 'sprinter', 'bleu'),
('1214Fe', 'camion', 'bleu'),
('1215FE', 'camion', 'bleu'),
('1223FD', 'mazda', 'blanc'),
('1245FE', 'camion', 'rouge'),
('20', 'sprinter', 'jaune'),
('2325AB', 'sprinter', 'bleu'),
('2356AA', 'taxi', 'jaune'),
('45', 're', 'tr'),
('58', 'mazda', 'bleu');

-- --------------------------------------------------------

--
-- Structure de la table `voyage`
--

CREATE TABLE `voyage` (
  `code_voyage` varchar(40) NOT NULL,
  `lieu_voyage` varchar(40) NOT NULL,
  `date_voyage` date NOT NULL,
  `matricule` varchar(60) NOT NULL,
  `num_transport` varchar(65) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Déchargement des données de la table `voyage`
--

INSERT INTO `voyage` (`code_voyage`, `lieu_voyage`, `date_voyage`, `matricule`, `num_transport`) VALUES
('1', 'tamatave', '2024-05-28', '3', '1215FE'),
('2', 'Toliara', '2024-06-10', '4', '2325AB'),
('V3', 'Fianar', '2024-05-06', '2', '2356AA');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `billet`
--
ALTER TABLE `billet`
  ADD PRIMARY KEY (`num_billet`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`matricule`);

--
-- Index pour la table `login`
--
ALTER TABLE `login`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `payement`
--
ALTER TABLE `payement`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `transport`
--
ALTER TABLE `transport`
  ADD PRIMARY KEY (`num_transport`);

--
-- Index pour la table `voyage`
--
ALTER TABLE `voyage`
  ADD PRIMARY KEY (`code_voyage`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `login`
--
ALTER TABLE `login`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `payement`
--
ALTER TABLE `payement`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
