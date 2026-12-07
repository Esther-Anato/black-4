CREATE TABLE agence (
  id SERIAL PRIMARY KEY,
  nom VARCHAR NOT NULL
);

CREATE TABLE equipe (
  id SERIAL PRIMARY KEY,
  nom VARCHAR NOT NULL
);

CREATE TABLE utilisateur (
  id SERIAL PRIMARY KEY,
  email VARCHAR NOT NULL,
  nom VARCHAR NOT NULL,
  profil VARCHAR NOT NULL DEFAULT 'COLLABORATEUR',
  agence_id INTEGER NOT NULL,
  manager_id INTEGER,
  equipe_id INTEGER,
  CONSTRAINT uq_utilisateur_email UNIQUE (email),
  CONSTRAINT fk_utilisateur_agence FOREIGN KEY (agence_id) REFERENCES agence (id) ON DELETE RESTRICT,
  CONSTRAINT fk_utilisateur_manager FOREIGN KEY (manager_id) REFERENCES utilisateur (id) ON DELETE SET NULL,
  CONSTRAINT fk_utilisateur_equipe FOREIGN KEY (equipe_id) REFERENCES equipe (id) ON DELETE SET NULL
);

CREATE TABLE categorie (
  id SERIAL PRIMARY KEY,
  libelle VARCHAR NOT NULL
);

CREATE TABLE service (
  id SERIAL PRIMARY KEY,
  libelle VARCHAR NOT NULL,
  niveau_validation VARCHAR NOT NULL DEFAULT 'AUCUNE',
  categorie_id INTEGER NOT NULL,
  equipe_id INTEGER NOT NULL,
  CONSTRAINT fk_service_categorie FOREIGN KEY (categorie_id) REFERENCES categorie (id) ON DELETE RESTRICT,
  CONSTRAINT fk_service_equipe FOREIGN KEY (equipe_id) REFERENCES equipe (id) ON DELETE RESTRICT
);

CREATE TABLE logiciel (
  id SERIAL PRIMARY KEY,
  nom VARCHAR NOT NULL,
  payant BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE ticket (
  id SERIAL PRIMARY KEY,
  type VARCHAR NOT NULL,
  description TEXT NOT NULL,
  statut VARCHAR NOT NULL DEFAULT 'NOUVEAU',
  priorite VARCHAR,
  date_creation TIMESTAMP NOT NULL DEFAULT NOW(),
  impact VARCHAR,
  bloque BOOLEAN,
  demandeur_id INTEGER NOT NULL,
  technicien_affecte_id INTEGER,
  service_id INTEGER NOT NULL,
  logiciel_id INTEGER,
  CONSTRAINT ck_ticket_type CHECK (type IN ('INCIDENT', 'DEMANDE')),
  CONSTRAINT ck_ticket_priorite CHECK (priorite IN ('P1', 'P2', 'P3', 'P4')),
  CONSTRAINT ck_ticket_incident CHECK (type <> 'INCIDENT' OR (impact IS NOT NULL AND bloque IS NOT NULL)),
  CONSTRAINT fk_ticket_demandeur FOREIGN KEY (demandeur_id) REFERENCES utilisateur (id) ON DELETE RESTRICT,
  CONSTRAINT fk_ticket_technicien_affecte FOREIGN KEY (technicien_affecte_id) REFERENCES utilisateur (id) ON DELETE SET NULL,
  CONSTRAINT fk_ticket_service FOREIGN KEY (service_id) REFERENCES service (id) ON DELETE RESTRICT,
  CONSTRAINT fk_ticket_logiciel FOREIGN KEY (logiciel_id) REFERENCES logiciel (id) ON DELETE RESTRICT
);

CREATE TABLE piece_jointe (
  id SERIAL PRIMARY KEY,
  nom_fichier VARCHAR NOT NULL,
  taille_octets INTEGER NOT NULL,
  ticket_id INTEGER NOT NULL,
  CONSTRAINT ck_piece_jointe_taille CHECK (taille_octets <= 5242880),
  CONSTRAINT fk_piece_jointe_ticket FOREIGN KEY (ticket_id) REFERENCES ticket (id) ON DELETE CASCADE
);

CREATE TABLE evenement_ticket (
  id SERIAL PRIMARY KEY,
  date_heure TIMESTAMP NOT NULL DEFAULT NOW(),
  type VARCHAR NOT NULL,
  commentaire TEXT,
  ticket_id INTEGER NOT NULL,
  auteur_id INTEGER,
  CONSTRAINT ck_evenement_motif_priorite CHECK (type <> 'CHANGEMENT_PRIORITE' OR commentaire IS NOT NULL),
  CONSTRAINT fk_evenement_ticket FOREIGN KEY (ticket_id) REFERENCES ticket (id) ON DELETE CASCADE,
  CONSTRAINT fk_evenement_auteur FOREIGN KEY (auteur_id) REFERENCES utilisateur (id) ON DELETE SET NULL
);

CREATE TABLE validation (
  id SERIAL PRIMARY KEY,
  demande_id INTEGER NOT NULL,
  validateur_id INTEGER NOT NULL,
  decision VARCHAR NOT NULL DEFAULT 'EN_ATTENTE',
  motif TEXT,
  CONSTRAINT ck_validation_motif_refus CHECK (decision <> 'REFUSEE' OR motif IS NOT NULL),
  CONSTRAINT fk_validation_demande FOREIGN KEY (demande_id) REFERENCES ticket (id) ON DELETE CASCADE,
  CONSTRAINT fk_validation_validateur FOREIGN KEY (validateur_id) REFERENCES utilisateur (id) ON DELETE RESTRICT
);
