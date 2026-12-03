# UC01 - Déclarer un incident
- Acteur principal : Collaborateur
- Acteurs secondaires : Annuaire Active Directory, Messagerie de l'entreprise, Technicien N1 (quand l'incident est signalé par téléphone)
- Déclencheur : Le collaborateur constate que quelque chose ne fonctionne plus (poste de travail, messagerie, réseau, impression).
- Préconditions : Le collaborateur est authentifié avec son compte de l'annuaire (RG-01).

## Scénario nominal
1. Le collaborateur demande à déclarer un incident.
2. Le système obtient de l'annuaire l'identité, l'agence et le manager du collaborateur (RG-02).
3. Le système présente les services du catalogue de type incident.
4. Le collaborateur choisit le service concerné et décrit le problème constaté.
5. Le collaborateur indique l'impact de l'incident et s'il est bloqué dans son travail (RG-05).
6. Le système calcule la priorité de l'incident (RG-06).
7. Le système enregistre le ticket au statut Nouveau, lui attribue un numéro et le place dans la file de l'équipe prévue par le catalogue (RG-03, RG-11).
8. Le système démarre le décompte du délai de prise en charge correspondant à la priorité (RG-08).
9. Le système notifie le collaborateur de la création du ticket, avec son numéro, sa priorité et l'équipe en charge (RG-10).

## Scénarios alternatifs
- A1 (avant l'étape 1) : le collaborateur ne peut pas accéder au portail (connexion de l'agence coupée). Il signale l'incident par téléphone au support. Le technicien N1 déclare l'incident pour le compte du collaborateur, qui reste le demandeur, et le système enregistre le canal « téléphone » (RG-09). Retour à l'étape 2.
- A2 (à l'étape 4) : le collaborateur joint des fichiers (captures d'écran, journaux). Le système vérifie leur nombre, leur taille et leur format (RG-04), conserve les fichiers conformes et signale ceux qu'il refuse. Le collaborateur peut remplacer un fichier refusé ou continuer sans lui. Retour à l'étape 5.
- A3 (à l'étape 7) : le service choisi relève du réseau (perte de connexion d'un poste ou d'une agence). Le système place directement le ticket dans la file du N2 systèmes et réseaux (RG-11). Retour à l'étape 8.

## Scénarios d'exception
- E1 (à l'étape 4) : le besoin exprimé n'est pas un incident mais une demande de service (par exemple un nouveau logiciel). Le système indique au collaborateur qu'il doit passer par « Demander un service ». Aucun ticket d'incident n'est créé. Fin du cas.
- E2 (à l'étape 7) : la connexion est perdue avant l'enregistrement. Le ticket n'est pas créé et le système informe le collaborateur que sa déclaration n'a pas été transmise. Le collaborateur peut recommencer ou appeler le support (voir A1). Fin du cas.
- E3 (aux étapes 4 à 5) : le collaborateur abandonne la déclaration avant de la soumettre. Aucun ticket n'est créé. Fin du cas.

## Postconditions
- En cas de succès : un ticket d'incident existe au statut Nouveau. Il a un numéro unique, un demandeur identifié par l'annuaire, un service du catalogue, un impact, une priorité calculée et une équipe de traitement. Le décompte du délai de prise en charge a démarré et le demandeur a été notifié.
- Le ticket entre ensuite dans le cycle de traitement décrit par `activite-traiter-incident.puml` :
  - le support peut ajuster la priorité (RG-07) ;
  - un délai dépassé déclenche une alerte (RG-08) ;
  - le ticket peut être escaladé au N2 avec un compte rendu (RG-12) ;
  - une panne d'imprimante est transmise au prestataire (RG-13) ;
  - le technicien passe le ticket au statut Résolu (RG-14) ;
  - le demandeur confirme la résolution ou rouvre le ticket (RG-16) ;
  - sans réponse, le ticket est clôturé automatiquement (RG-15).
- En cas d'échec (E1 à E3) : aucun ticket n'est enregistré.

## Règles de gestion appliquées
- RG-01, RG-02, RG-03, RG-04, RG-05, RG-06, RG-08, RG-09, RG-10, RG-11
- Cycle de traitement qui suit la déclaration : RG-07, RG-12, RG-13, RG-14, RG-15, RG-16
