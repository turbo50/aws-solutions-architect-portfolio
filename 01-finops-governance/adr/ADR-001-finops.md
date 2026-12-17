# ADR-001 — Gouvernance financière multidimensionnelle

**Statut :** retenu pour le laboratoire · Décembre 2026

## Contexte et contraintes

Consolidation financière de sept comptes, allocation par OU et par application, conservation des budgets existants, absence de déploiement en production et contrôle du rayon d'impact des restrictions. Des charges réelles sont présentes en Management.

## Décision 1 — Comptes, Cost Categories et tags

Combiner les trois dimensions plutôt que réorganiser les comptes par application. Les comptes définissent l'isolation et une responsabilité financière stable ; la catégorie OrganizationalUnit fournit la vue métier par environnement ; les tags Application, Project et LabId permettent de suivre les applications et les ateliers de façon transverse.

| Alternative | Avantage | Limite |
|---|---|---|
| Compte uniquement | Stable lors d'un changement d'OU | Faible granularité applicative |
| Cost Category seule | Règles métier et défaut Unclassified/Unallocated | Maintenance selon les règles |
| Tags seuls | Résilience organisationnelle et granularité | Dépend de la qualité des tags |
| Combinaison retenue | Vues complémentaires, sans restructuration | Gouvernance et contrôle nécessaires |

Lors du déplacement d'un compte, les tags restent associés aux ressources ; la correspondance manuelle compte–OU doit être revue. Lors d'une migration d'application, les tags doivent être conservés ou réappliqués. Une Cost Category Inherited Value basée sur Application bénéficie de la même résilience. Les dépenses partagées et non taguables doivent être traitées explicitement.

## Décision 2 — Budgets et anomalies

Conserver des budgets mensuels filtrés, avec alertes réelles à 50/80/100 % et prévisionnelle à 100 %, et compléter par Cost Anomaly Detection. Les budgets suivent une enveloppe ; les anomalies détectent une dérive par rapport aux comportements appris. Aucun des deux ne garantit un plafond absolu.

## Décision 3 — Réponse au dépassement

Préférer une approbation manuelle et une SCP temporaire attachée au seul compte Sanbox. Refuser uniquement `ec2:RunInstances` lors du test. Écarter une SCP sur l'OU ou la racine pour limiter le rayon d'impact. Préserver les opérations de nettoyage. L'action Budgets est configurée via CLI, le test fonctionnel de la SCP est distinct du déclenchement budgétaire de bout en bout.

## Conséquences et garde-fous

- Conserver les budgets existants ; ne pas intervenir sur les charges réelles ou la production.
- Vérifier le périmètre du budget global et distinguer Management de la formation ; une exclusion de Management est une option proposée, pas une modification confirmée ici.
- Vérifier la couverture des tags et les catégories non attribuées.
- Durcir le rôle de service en limitant les ARN autorisés et la relation de confiance après validation des permissions requises.
- Ne pas présenter le test SCP comme une preuve du déclenchement AWS Budgets.
