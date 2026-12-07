# Traçabilité : du diagramme de classes au modèle relationnel

## 1. Héritage Ticket → Incident / Demande

**Stratégie retenue : table unique.** Une seule table `ticket`, avec une colonne `type` (INCIDENT ou DEMANDE).

Justification :
- Incident et Demande partagent presque tous leurs attributs (statut, priorité, dates, demandeur, service) : deux tables dupliqueraient ces colonnes.
- Chacun n'a qu'un ou deux attributs propres (`impact`, `bloque` pour l'incident ; `logiciel_id` pour la demande) : quelques colonnes vides coûtent moins cher qu'une jointure à chaque lecture.
- Le tableau de bord du support affiche tous les tickets mélangés, triés par priorité : une seule table évite un `UNION`.
- Les délais de prise en charge (RG-08) se calculent de la même façon pour les deux types : une seule requête suffit.

Contrepartie : les colonnes propres à un type restent vides pour l'autre. La contrainte `ck_ticket_incident` impose qu'un incident ait un impact et un blocage (test T4).

## 2. Classes → tables

| Classe UML | Table |
|---|---|
| Utilisateur | `utilisateur` |
| Agence | `agence` |
| Equipe | `equipe` |
| Categorie | `categorie` |
| Service | `service` |
| Logiciel | `logiciel` |
| Ticket, Incident, Demande | `ticket` (table unique) |
| PieceJointe | `piece_jointe` |
| EvenementTicket | `evenement_ticket` |
| Validation (classe d'association) | `validation` (table de jonction avec ses attributs) |

## 3. Associations → clés étrangères

| Association UML | Règle | Clé étrangère |
|---|---|---|
| Ticket `*` → `1` Utilisateur : demandeur | FK côté « plusieurs », NOT NULL | `ticket.demandeur_id` |
| Ticket `*` → `0..1` Utilisateur : technicienAffecte | FK côté « plusieurs », nullable | `ticket.technicien_affecte_id` |
| Utilisateur `*` → `0..1` Utilisateur : manager | Réflexive, nullable | `utilisateur.manager_id` |
| Utilisateur `*` → `1` Agence | NOT NULL | `utilisateur.agence_id` |
| Equipe ◇— Utilisateur (agrégation) | Nullable, sans cascade | `utilisateur.equipe_id` |
| Ticket `*` → `1` Service | NOT NULL | `ticket.service_id` |
| Service `*` → `1` Categorie | NOT NULL | `service.categorie_id` |
| Service `*` → `1` Equipe | NOT NULL | `service.equipe_id` |
| Demande `*` → `0..1` Logiciel | Nullable | `ticket.logiciel_id` |
| Ticket ◆— PieceJointe (composition) | NOT NULL + `ON DELETE CASCADE` | `piece_jointe.ticket_id` |
| Ticket ◆— EvenementTicket (composition) | NOT NULL + `ON DELETE CASCADE` | `evenement_ticket.ticket_id` |
| EvenementTicket `*` → `0..1` Utilisateur : auteur | Nullable | `evenement_ticket.auteur_id` |
| Demande `*` — `*` Utilisateur, classe Validation | Table de jonction | `validation.demande_id` (cascade), `validation.validateur_id` |

## 4. Règles de gestion → contraintes et tests

| Règle | Contrainte | Test | Résultat obtenu |
|---|---|---|---|
| RG-01 | `uq_utilisateur_email` | T1 | Refus (unique) |
| RG-02 | `demandeur_id NOT NULL`, `fk_ticket_demandeur` | T2 | Refus (not-null) |
| RG-03 | `service_id NOT NULL`, `fk_ticket_service` | S1 | Accepté avec un service |
| RG-04 | `ck_piece_jointe_taille` | T3, S2 | Refus à 200 Mo, accepté à 2 Mo |
| RG-05 | `ck_ticket_incident` | T4, S1 | Refus sans impact, accepté avec |
| RG-06 | `ck_ticket_priorite` | T5 | Refus de P9 |
| RG-07 | `ck_evenement_motif_priorite` | T6 | Refus sans motif |
| RG-08 | `date_creation DEFAULT NOW()`, `statut DEFAULT 'NOUVEAU'` | S1 | Valeurs remplies automatiquement |

## 5. Vérification

`schema.sql` puis `tests-contraintes.sql` exécutés sur PostgreSQL 16 : les 6 refus et les 2 succès attendus sont obtenus.
