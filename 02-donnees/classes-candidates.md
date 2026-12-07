 Classes candidates


 1. Noms relevés (surlignés) et verbes relevés (soulignés)

Noms : collaborateur, demandeur, bénéficiaire, manager, validateur, suppléant, technicien, DSI, responsable du support, stagiaire, prestataire, agence, annuaire, compte, identité, ticket, incident, demande de service, numéro, statut, priorité, impact, blocage, description, canal, catalogue, service, catégorie, type, équipe, file, pièce jointe, fichier, taille, format, logiciel, application métier, licence, validation, circuit de validation, décision, motif, délai, échéance, date, compte rendu de diagnostic, notification, messagerie, historique, portail, système.

Verbes : déclarer, identifier, calculer (la priorité), enregistrer, placer (dans une file), joindre, vérifier (un fichier), notifier, prendre en charge, affecter, modifier (la priorité), escalader, transmettre, résoudre, confirmer, rouvrir, clôturer, demander (un accès), justifier, valider, approuver, refuser, relancer, déléguer.

2. Classement des noms

 Classes retenues

| Classe | Justification (phrase d'une fiche ou d'une règle) |
|---|---|
| Utilisateur | RG-02 : « L'identité, l'agence et le manager du demandeur sont lus dans l'annuaire. » Une seule classe pour tous les rôles humains : demandeur, bénéficiaire, validateur, technicien sont des rôles joués dans des associations, pas des classes séparées. Le lien « manager » est une association réflexive Utilisateur → Utilisateur. |
| Agence| RG-02 : « l'agence […] du demandeur » ; RG-05 : impact « une agence ou un site entier ». Une agence regroupe plusieurs utilisateurs et a son propre nom et sa ville. |
| Ticket | UC01, étape 7 : « Le système enregistre le ticket au statut Nouveau, lui attribue un numéro. » C'est la classe centrale du portail. |
| Incident| RG-05 : seul un incident porte un impact et un blocage, à partir desquels on calcule la priorité (RG-06). |
|DemandeService| UC02 étape 5 : seule une demande a un circuit de validation et passe par le « statut En attente de validation ». |
| Service | RG-03 : « Tout ticket est rattaché à exactement un service du catalogue, qui détermine son type, la validation requise et l'équipe qui le traite. » |
|Categorie| Catalogue (pièce 3) : plusieurs services partagent une même catégorie (Poste de travail, Accès, Réseau…). En faire une classe évite de répéter le libellé. |
| Equipe | RG-03 : le service « détermine […] l'équipe qui le traite » ; UC01 étape 7 : le système « le place dans la file de l'équipe prévue par le catalogue ». |
| Logiciel | UC02 étape 4 : « choisit […] le logiciel ou l'application voulus » ; UC02 étape 5 : « manager puis DSI pour un logiciel payant ». |
| PieceJointe | RG-04 : « au plus 3 pièces jointes de 5 Mo chacune, au format image, PDF ou texte. » Plusieurs par ticket, chacune avec sa taille et son format. |
| Validation | UC02 étapes 5 à 7 et E1 : chaque validation a un validateur, un ordre (manager puis DSI), une décision et un motif en cas de refus. UC02 postcondition : « L'historique conserve chaque validation (qui, quand). » |
| EvenementTicket (classe exigée par l'audit du DSI)* | RG-07 : « Chaque modification exige un motif et est historisée. » UC02 postcondition : « qui, quand ». Voir section 4. |

Attributs

| Nom | Devient | Justification |
|---|---|---|
| numéro | `Ticket.numero` | Une valeur simple, unique par ticket (UC01 étape 7). |
| statut | `Ticket.statut` | Une valeur parmi une liste fermée : Nouveau, En attente de validation, En cours, Résolu, Clos, Refusée (énumération `StatutTicket`). |
| priorité | `Ticket.priorite` | Une valeur parmi P1 à P4 (RG-06), énumération `Priorite`. |
| description | `Ticket.description` | Un texte libre (UC01 étape 4). |
| canal | `Ticket.canal` | Portail ou téléphone (UC01 A1), énumération `Canal`. |
| date de création, date de résolution, date de clôture | `Ticket.dateCreation`, `dateResolution`, `dateCloture` | De simples dates, nécessaires pour RG-08 et pour la clôture automatique (UC01, postconditions). |
| impact | `Incident.impact` | Une valeur parmi trois : une personne, plusieurs, agence entière (RG-05), énumération `Impact`. |
| blocage | `Incident.bloque` | Oui ou non (RG-05), booléen. |
| justification du besoin | `DemandeService.justification` | Un texte libre (UC02 étape 4). |
| type (incident ou demande) | `Service.type` | Il est porté par le service du catalogue (RG-03). |
| validation requise | `Service.niveauValidation` | Aucune, manager, manager puis DSI (RG-03, UC02 étape 5), énumération. |
| payant | `Logiciel.payant` | Booléen qui déclenche la validation du DSI (UC02 A1). |
| taille, format, nom de fichier | `PieceJointe.taille`, `format`, `nomFichier` | Caractéristiques d'une pièce jointe (RG-04). |
| décision, motif, ordre, date de décision | `Validation.decision`, `motif`, `ordre`, `dateDecision` | Caractéristiques d'une validation (UC02 étapes 5 à 7, E1). |
| délai de prise en charge | `Priorite.delaiPriseEnCharge` | Une durée qui dépend seulement de la priorité (RG-08). |
| compte rendu de diagnostic | `EvenementTicket.commentaire` (événement « Escalade ») | Un texte attaché à l'escalade (UC01, postconditions), conservé dans l'historique. |
| nom, prénom, e-mail, identifiant AD | `Utilisateur.nom`, `prenom`, `email`, `loginAD` | Données lues dans l'annuaire (RG-01, RG-02). |
| profil (collaborateur, technicien N1, N2, responsable, DSI) | `Utilisateur.profil` | Un rôle dans le portail, énumération `Profil`. |
| suppléant | Association réflexive `Utilisateur.suppleant` | UC02 A2 : la demande est transmise « au suppléant désigné », qui est un autre utilisateur. |

Noms rejetés

| Nom | Justification du rejet |
|---|---|
| portail, système | C'est le système lui-même, pas une donnée qu'il gère. |
| annuaire, messagerie | Systèmes externes (acteurs secondaires) : le portail ne stocke pas leurs données, il les interroge. |
| collaborateur, demandeur, bénéficiaire, validateur, manager, technicien, DSI | Ce sont des **rôles** joués par un Utilisateur dans une association (demandeur d'un ticket, validateur d'une validation…). En faire des classes dupliquerait les mêmes attributs. |
| stagiaire, prestataire | Ce sont des Utilisateurs sans compte AD (UC02 A3), représentés par `Utilisateur.loginAD` vide : pas de classe dédiée. |
| catalogue | C'est l'ensemble des Services : une collection, pas un objet avec ses propres données. |
| file | C'est l'ensemble des tickets d'une Equipe au statut Nouveau : on l'obtient par une requête. |
| circuit de validation | C'est la suite des Validations d'une demande, dans l'ordre : on l'obtient à partir de la classe Validation. |
| notification | C'est un message envoyé par la messagerie, pas conservé tel quel. La trace de l'envoi est gardée dans EvenementTicket. |
| échéance | Valeur calculée à partir de `dateCreation` et de la priorité (RG-08) : on ne la stocke pas. |
| licence | Hors périmètre de la version 1 : c'est la raison de la validation du DSI, pas une donnée gérée par le portail. |
| compte, identité | Couverts par les attributs de Utilisateur. |

3. Opérations (verbes rattachés aux classes)

Règle suivie : l'opération va dans la classe qui possède les données dont elle a besoin.

| Classe | Opération | Verbe d'origine | Pourquoi cette classe |
|---|---|---|---|
| Incident | `calculerPriorite()` | calculer (UC01 étape 6, RG-06) | Elle utilise `impact` et `bloque`, deux attributs d'Incident. |
| Ticket | `prendreEnCharge(technicien)` | prendre en charge | Elle change le statut et le technicien du ticket. |
| Ticket | `affecter(technicien)` | affecter | Elle modifie le technicien assigné au ticket. |
| Ticket | `modifierPriorite(priorite, motif)` | modifier (RG-07) | La priorité est un attribut du ticket. Elle crée un EvenementTicket. |
| Ticket | `escalader(compteRendu)` | escalader (UC01, postconditions) | Elle change l'équipe du ticket. Elle refuse si le compte rendu est vide. |
| Ticket | `resoudre()` | résoudre (UC01, postconditions) | Elle passe le statut à Résolu et fixe `dateResolution`. |
| Ticket | `confirmerResolution()` | confirmer | Elle passe le statut à Clos. |
| Ticket | `rouvrir(motif)` | rouvrir (UC01, postconditions) | Elle vérifie que le statut est Résolu avant de repasser à En cours. |
| Ticket | `cloturer()` | clôturer (UC01, postconditions) | Elle passe le statut à Clos et fixe `dateCloture`. |
| Ticket | `delaiPriseEnChargeDepasse() : booléen` | alerter (RG-08) | Elle compare `dateCreation`, `priorite` et le statut. |
| Ticket | `ajouterPieceJointe(fichier)` | joindre (RG-04) | Le ticket connaît le nombre de pièces déjà jointes (3 au maximum). |
| PieceJointe | `estConforme() : booléen` | vérifier (RG-04) | Elle utilise `taille` et `format`. |
| DemandeService | `soumettreAValidation()` | demander, enregistrer (UC02 étape 5) | Elle crée les Validations à partir du Service et du Logiciel. |
| DemandeService | `toutesValidationsObtenues() : booléen` | constater (UC02 étape 8) | Elle parcourt les Validations de la demande. |
| Validation | `approuver()` | valider, approuver | Elle fixe `decision` et `dateDecision`. |
| Validation | `refuser(motif)` | refuser (UC02 E1) | Elle refuse si le motif est vide. |
| Validation | `transmettreAuSuppleant()` | relancer, déléguer (UC02 A2) | Elle change le validateur après 3 jours ouvrés. |
| Service | `exigeValidation(logiciel) : NiveauValidation` | déterminer (RG-03, UC02 étape 5) | Elle utilise `niveauValidation` et `Logiciel.payant`. |
| Utilisateur | `peutValider(demande) : booléen` | valider (UC02 A5) | Elle compare l'utilisateur au bénéficiaire et à son manager. |

 4. La classe exigée par l'audit du DSI : EvenementTicket

Le DSI doit pouvoir retrouver qui a fait quoi, et quand, sur chaque ticket : changement de statut, de priorité, affectation, escalade, validation, réouverture, clôture automatique. Aucune autre classe ne garde cette trace : le statut du ticket ne montre que l'état actuel, pas le chemin parcouru.

| Attribut | Rôle |
|---|---|
| `dateHeure` | Quand. |
| `auteur` (association vers Utilisateur, vide si l'action est automatique) | Qui. Vide pour les actions déclenchées par le Temps (alerte, clôture automatique). |
| `type` (énumération : Création, ChangementStatut, ChangementPriorite, Affectation, Escalade, Validation, Reouverture, ClotureAuto, Notification) | Quoi. |
| `ancienneValeur`, `nouvelleValeur` | Le détail du changement. |
| `commentaire` | Le motif ou le compte rendu (RG-07, UC01 postconditions, UC02 E1). 
5. Bilan

12 classes retenues (Utilisateur, Agence, Ticket, Incident, DemandeService, Service, Categorie, Equipe, Logiciel, PieceJointe, Validation, EvenementTicket), chacune justifiée par une phrase d'une fiche ou d'une règle. Le minimum demandé est de 6.