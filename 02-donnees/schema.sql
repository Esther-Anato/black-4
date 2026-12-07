CREATE TABLE `agence` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL
);

CREATE TABLE `equipe` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL
);

CREATE TABLE `utilisateur` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `email` varchar(255) UNIQUE NOT NULL,
  `nom` varchar(255) NOT NULL,
  `profil` varchar(255) NOT NULL,
  `agence_id` integer NOT NULL,
  `manager_id` integer,
  `equipe_id` integer
);

CREATE TABLE `categorie` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL
);

CREATE TABLE `service` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `libelle` varchar(255) NOT NULL,
  `niveau_validation` varchar(255) NOT NULL,
  `categorie_id` integer NOT NULL,
  `equipe_id` integer NOT NULL
);

CREATE TABLE `logiciel` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nom` varchar(255) NOT NULL,
  `payant` boolean NOT NULL
);

CREATE TABLE `ticket` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `type` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `statut` varchar(255) NOT NULL,
  `priorite` varchar(255),
  `date_creation` timestamp NOT NULL,
  `impact` varchar(255),
  `bloque` boolean,
  `demandeur_id` integer NOT NULL,
  `technicien_affecte_id` integer,
  `service_id` integer NOT NULL,
  `logiciel_id` integer
);

CREATE TABLE `piece_jointe` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `nom_fichier` varchar(255) NOT NULL,
  `taille_octets` integer NOT NULL,
  `ticket_id` integer NOT NULL
);

CREATE TABLE `evenement_ticket` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `date_heure` timestamp NOT NULL,
  `type` varchar(255) NOT NULL,
  `commentaire` text,
  `ticket_id` integer NOT NULL,
  `auteur_id` integer
);

CREATE TABLE `validation` (
  `id` integer PRIMARY KEY AUTO_INCREMENT,
  `demande_id` integer NOT NULL,
  `validateur_id` integer NOT NULL,
  `decision` varchar(255) NOT NULL,
  `motif` text
);

ALTER TABLE `utilisateur` ADD FOREIGN KEY (`agence_id`) REFERENCES `agence` (`id`);

ALTER TABLE `utilisateur` ADD FOREIGN KEY (`manager_id`) REFERENCES `utilisateur` (`id`);

ALTER TABLE `service` ADD FOREIGN KEY (`categorie_id`) REFERENCES `categorie` (`id`);

ALTER TABLE `service` ADD FOREIGN KEY (`equipe_id`) REFERENCES `equipe` (`id`);

ALTER TABLE `ticket` ADD FOREIGN KEY (`demandeur_id`) REFERENCES `utilisateur` (`id`);

ALTER TABLE `ticket` ADD FOREIGN KEY (`technicien_affecte_id`) REFERENCES `utilisateur` (`id`);

ALTER TABLE `ticket` ADD FOREIGN KEY (`service_id`) REFERENCES `service` (`id`);

ALTER TABLE `ticket` ADD FOREIGN KEY (`logiciel_id`) REFERENCES `logiciel` (`id`);

ALTER TABLE `evenement_ticket` ADD FOREIGN KEY (`auteur_id`) REFERENCES `utilisateur` (`id`);

ALTER TABLE `validation` ADD FOREIGN KEY (`validateur_id`) REFERENCES `utilisateur` (`id`);
