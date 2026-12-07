# UC02 - Demander l'accès à un logiciel
- Acteur principal : Collaborateur
- Acteurs secondaires : Manager, DSI, Annuaire Active Directory, Messagerie de l'entreprise
- Déclencheur : Le collaborateur a besoin d'un logiciel installé sur son poste ou d'un accès à une application métier (ERP, CRM).
- Préconditions : Le collaborateur est authentifié avec son compte de l'annuaire (RG-01).

> Sur le diagramme, ce cas est une spécialisation de « Demander un service ». C'est la demande la plus contrainte du catalogue, à cause de ses validations.

## Scénario nominal
1. Le collaborateur demande l'accès à un logiciel.
2. Le système obtient de l'annuaire l'identité, l'agence et le manager du collaborateur (RG-02).
3. Le système présente les services d'installation et d'accès du catalogue.
4. Le collaborateur choisit le service et le logiciel ou l'application voulus, puis justifie son besoin.
5. Le système enregistre la demande au statut En attente de validation. Il détermine son circuit de validation à partir du service choisi (RG-03) : manager pour un logiciel gratuit ou une application métier, manager puis DSI pour un logiciel payant.
6. Le système demande la validation au manager du collaborateur inscrit dans l'annuaire et le notifie par la messagerie.
7. Le manager examine la demande et l'approuve.
8. Le système constate que toutes les validations requises sont obtenues. Il passe la demande au statut Nouveau et la place dans la file de l'équipe prévue par le catalogue (RG-03).
9. Le système notifie le collaborateur par la messagerie que sa demande est validée et transmise pour traitement.

## Scénarios alternatifs
- A1 (à l'étape 7) : le logiciel demandé est payant. Après l'approbation du manager, le système demande la validation au DSI, qui approuve. Retour à l'étape 8.
- A2 (à l'étape 7) : le manager ne répond pas. Le système le relance après 2 jours ouvrés. Après 3 jours ouvrés, il transmet la demande au suppléant désigné ou, à défaut, au DSI, qui l'approuve. Une demande n'est jamais approuvée automatiquement. [HYPOTHÈSE] Retour à l'étape 8.
- A3 (à l'étape 1) : le bénéficiaire est un stagiaire ou un prestataire sans compte dans l'annuaire. Son manager crée la demande pour son compte et le désigne comme bénéficiaire. La validation du manager est réputée acquise. [HYPOTHÈSE] Retour à l'étape 5, l'étape 7 étant considérée comme réalisée.
- A4 (à l'étape 5) : le service choisi n'exige aucune validation dans le catalogue (réinitialisation d'un mot de passe, RG-03). Retour à l'étape 8.
- A5 (à l'étape 6) : le demandeur est lui-même manager et demande un accès pour lui. Il ne peut pas valider sa propre demande : le système la soumet à son propre manager, inscrit dans l'annuaire. Retour à l'étape 7.

## Scénarios d'exception
- E1 (à l'étape 7) : le manager refuse la demande et donne obligatoirement un motif. Le système passe la demande au statut Refusée et notifie le collaborateur avec ce motif. Fin du cas.
- E2 (dans A1) : le DSI refuse la demande de logiciel payant et donne obligatoirement un motif. Le système passe la demande au statut Refusée et notifie le collaborateur avec ce motif. Fin du cas.
- E3 (aux étapes 3 à 4) : le collaborateur abandonne avant de soumettre sa demande. Aucune demande n'est enregistrée. Fin du cas.

## Postconditions
- En cas de succès : la demande a obtenu toutes les validations requises par son service. Elle est au statut Nouveau, dans la file de l'équipe de traitement. Le demandeur a été notifié. L'historique conserve chaque validation (qui, quand).
- En cas de refus : la demande est au statut Refusée, avec le motif du refus. Le demandeur a été notifié et la demande n'entre dans aucune file de traitement.

## Règles de gestion appliquées
- RG-01, RG-02, RG-03
