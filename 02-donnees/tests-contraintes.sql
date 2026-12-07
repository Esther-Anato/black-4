INSERT INTO agence (nom) VALUES ('Siège');
INSERT INTO equipe (nom) VALUES ('N1');
INSERT INTO categorie (libelle) VALUES ('Poste de travail');
INSERT INTO utilisateur (email, nom, agence_id) VALUES ('kone@sld.ci', 'Koné', 1);
INSERT INTO service (libelle, categorie_id, equipe_id) VALUES ('Poste lent', 1, 1);

-- S1 (RG-05) : incident complet -> doit réussir
INSERT INTO ticket (type, description, priorite, impact, bloque, demandeur_id, service_id)
VALUES ('INCIDENT', 'Poste en panne', 'P3', 'UNE_PERSONNE', true, 1, 1);
-- Obtenu : INSERT 0 1

-- S2 (RG-04) : pièce jointe de 2 Mo -> doit réussir
INSERT INTO piece_jointe (nom_fichier, taille_octets, ticket_id) VALUES ('capture.png', 2097152, 1);
-- Obtenu : INSERT 0 1

-- T1 (RG-01) : e-mail déjà utilisé -> doit échouer
INSERT INTO utilisateur (email, nom, agence_id) VALUES ('kone@sld.ci', 'Autre', 1);
-- Obtenu : ERROR: duplicate key value violates unique constraint "uq_utilisateur_email"

-- T2 (RG-02) : ticket sans demandeur -> doit échouer
INSERT INTO ticket (type, description, priorite, impact, bloque, service_id)
VALUES ('INCIDENT', 'Imprimante', 'P4', 'UNE_PERSONNE', false, 1);
-- Obtenu : ERROR: null value in column "demandeur_id" of relation "ticket" violates not-null constraint

-- T3 (RG-04) : vidéo de 200 Mo -> doit échouer
INSERT INTO piece_jointe (nom_fichier, taille_octets, ticket_id) VALUES ('video.mp4', 209715200, 1);
-- Obtenu : ERROR: new row for relation "piece_jointe" violates check constraint "ck_piece_jointe_taille"

-- T4 (RG-05) : incident sans impact ni blocage -> doit échouer
INSERT INTO ticket (type, description, priorite, demandeur_id, service_id)
VALUES ('INCIDENT', 'Poste lent', 'P4', 1, 1);
-- Obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_incident"

-- T5 (RG-06) : priorité P9 -> doit échouer
INSERT INTO ticket (type, description, priorite, impact, bloque, demandeur_id, service_id)
VALUES ('INCIDENT', 'Poste lent', 'P9', 'UNE_PERSONNE', false, 1, 1);
-- Obtenu : ERROR: new row for relation "ticket" violates check constraint "ck_ticket_priorite"

-- T6 (RG-07) : changement de priorité sans motif -> doit échouer
INSERT INTO evenement_ticket (type, ticket_id) VALUES ('CHANGEMENT_PRIORITE', 1);
-- Obtenu : ERROR: new row for relation "evenement_ticket" violates check constraint "ck_evenement_motif_priorite"
