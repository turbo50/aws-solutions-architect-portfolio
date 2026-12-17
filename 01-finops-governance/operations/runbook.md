# Runbook — Exploitation FinOps

Responsable : architecte / Cloud Operations / FinOps (même personne dans ce laboratoire). Périmètre : comptes de formation autorisés ; production et charges réelles de Management hors interventions de laboratoire.

| Quand | Qui | Quoi / outil |
|---|---|---|
| Quotidien ou avant atelier | Cloud Operations | Alertes Budgets, anomalies, budget restant |
| Après chaque atelier | Cloud Operations | Inventaire et nettoyage via console / CLI ; tags obligatoires |
| Hebdomadaire — 15 min | Architecte / FinOps | Anomalies, cinq premiers postes, écart budget/réel, coûts non attribués via Cost Explorer |
| Mensuel | FinOps | Bilan budgétaire, prévisions, optimisations |

## Traitement d'une alerte

1. Identifier compte, service, région, période et coût ; déterminer si la dépense est attendue.
2. À 50 %, contrôler ; à 80 %, suspendre les nouveaux déploiements non indispensables ; à 100 % ou prévision de dépassement, revoir le plan d'ateliers et arbitrer les actions.
3. En cas d'anomalie, comparer le coût historique et identifier la ressource si possible. Examiner les dépendances avant toute suppression.
4. Ne jamais corriger les charges réelles ou de production dans le cadre du LAB. Si une action Budgets est en attente d'approbation, vérifier cible, politique, rôle et rollback avant approbation.
5. Vérifier l'effet après actualisation de la facturation et consigner la cause, l'action et la prévention.

Indicateurs : dépenses globales des LABS, écart budget/réel, coûts par OU et application, coûts non attribués, anomalies et ressources oubliées. Les alertes ne sont pas un plafond garanti.
