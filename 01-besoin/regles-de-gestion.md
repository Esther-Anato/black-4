# Règles de gestion

Chaque règle est une contrainte du métier, vraie quelle que soit l'interface, et formulée de façon vérifiable. La colonne « Citée dans » renvoie aux fiches de cas et au diagramme d'activité.

## Identification et création des tickets

| ID | Règle | Source | Citée dans |
|---|---|---|---|
| RG-01 | Tout utilisateur se connecte avec son compte de l'annuaire Active Directory. Le portail ne crée aucun compte local. | Note de cadrage (contraintes) | UC01, UC02 |
| RG-02 | L'identité, l'agence et le manager du demandeur sont lus dans l'annuaire à la création du ticket. Le demandeur ne les saisit pas. | Note de cadrage ; Mme Bamba (« mon équipe ») | UC01, UC02 |
| RG-03 | Tout ticket est rattaché à exactement un service du catalogue. Ce service détermine le type du ticket (incident ou demande de service), la validation requise et l'équipe qui le traite. | Catalogue (pièce 3) | UC01, UC02 |
| RG-04 | Un ticket accepte au plus 3 pièces jointes de 5 Mo chacune, au format image (PNG, JPG), PDF ou texte. Tout autre fichier est refusé. [HYPOTHÈSE] | M. Kouassi (« pas des vidéos de 200 Mo ») | UC01 |
| RG-05 | À la déclaration d'un incident, le demandeur indique l'impact (une personne, plusieurs personnes, une agence ou un site entier) et s'il est bloqué dans son travail (oui ou non). Il ne choisit pas la priorité. | Mme Adjoua, Mme Bamba, M. Traoré (contradiction C1) | UC01, activité |
| RG-06 | Le portail calcule la priorité de l'incident à partir de l'impact et du blocage : agence bloquée = P1 ; agence non bloquée ou plusieurs personnes bloquées = P2 ; plusieurs personnes non bloquées ou une personne bloquée = P3 ; une personne non bloquée = P4. [HYPOTHÈSE] | M. Traoré (« ça doit passer avant le problème de souris ») | UC01, activité |
| RG-07 | Seuls le responsable du support et les techniciens peuvent modifier la priorité d'un ticket. Chaque modification exige un motif et est historisée. | Mme Adjoua (« La priorité, c'est nous qui la fixons ») | UC01 |
| RG-08 | Un ticket doit être pris en charge dans un délai maximal fixé par sa priorité : P1 30 min, P2 2 h ouvrées, P3 4 h ouvrées, P4 1 jour ouvré. Si ce délai est dépassé, le responsable du support reçoit une alerte par la messagerie. [HYPOTHÈSE pour les durées] | Mme Adjoua (« je veux être alertée automatiquement ») | UC01, activité |