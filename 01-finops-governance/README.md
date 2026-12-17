# 01 — FinOps et gouvernance multi-comptes AWS

> Étude de cas personnelle · Gouvernance financière · Décembre 2026

## Résumé exécutif

Concevoir un dispositif centralisé de visibilité et de maîtrise des coûts pour une organisation AWS de sept comptes (un compte de management et six comptes membres). L'objectif est de suivre les dépenses par environnement et par application sans restructurer les comptes, de notifier les dérives et de préparer une intervention ciblée en cas de dépassement.

**Résultats clés :** configuration des budgets et des catégories de coûts, visibilité des clés de tags dans Cost Explorer, configuration d'une Budget Action avec approbation manuelle ciblant un compte membre via CLI, validation d'un refus explicite SCP malgré AdministratorAccess et restauration des permissions, sans création d'instance EC2 pendant les tests.

## Architecture

![Architecture FinOps](architecture/finops.svg)

- Management centralise la facturation, les budgets, Cost Explorer et Cost Anomaly Detection.
- Cinq OU hébergent les six comptes membres : Development (Dev), Infrastructure (Share), Sanbox (Sanbox), Security (Log et Security), Production (prod).
- Production est exclue des déploiements et des actions correctives du laboratoire ; ses dépenses peuvent être surveillées séparément. Management contient également des charges réelles à distinguer du périmètre de formation.
- `OrganizationalUnit` reproduit les OU par une correspondance explicite des comptes ; `Application` hérite de la valeur du tag applicatif.
- Deux moniteurs : AWS Services et Cost Category OrganizationalUnit ; abonnement quotidien avec seuil absolu de 1 USD (configuration de travail à rapprocher de l'export réel).

## Réponse aux exigences

| Exigence | Solution | Limite |
|---|---|---|
| Visibilité financière par OU | Cost Category et budgets filtrés | Règles à maintenir lors des déplacements de comptes |
| Visibilité par application | Tag Application et règle Inherited Value | Dépend de la couverture et des coûts attribuables |
| Alertes anticipées | Budgets 50/80/100 % réel et 100 % prévisionnel | Pas de plafond temps réel |
| Détection de dérive | Cost Anomaly Detection | Historique et délai de facturation |
| Restriction ciblée | Budget Action manuelle + SCP de test | Ne bloque pas toutes les sources de coûts |
| Réversibilité | Détachement SCP et EC2 Dry Run | Exécution du rôle par Budgets non démontrée |

## Dossier technique

- [Décisions d'architecture](adr/ADR-001-finops.md)
- [Configuration versionnée et commandes](configuration/README.md)
- [Recette et preuves](tests/recette.md)
- [Runbook d'exploitation](operations/runbook.md)
- [Procédure de nettoyage](operations/cleanup.md)
- [Bilan financier](costs.md)
- [Captures à ajouter](evidence/README.md)

## Retour d'expérience

La console Budgets observée proposait uniquement le ciblage d'une OU pour l'action SCP. L'utilisation de `create-budget-action` avec l'identifiant du compte dans `TargetIds` a permis de limiter le rayon d'impact. Une erreur CloudShell HTTP 500 liée à la récupération de credentials temporaires a été résolue par reconnexion, sans modifier la politique ni le rôle d'exécution. Le test EC2 a confirmé qu'un refus explicite SCP prime sur une autorisation d'administrateur du compte membre.

## Statut et limites

Atelier déclaré terminé le 17 décembre 2026. La configuration de la Budget Action et les trois tests SCP ont été confirmés. Le déclenchement de bout en bout par dépassement du budget et l'exécution effective du rôle par Budgets ne sont pas démontrés. La visibilité des clés de tags est confirmée, mais la ventilation d'une dépense applicative réelle n'est pas étayée par un export fourni. Le nettoyage final et le coût réel de la session restent à renseigner dans ce dossier à partir des preuves personnelles.
