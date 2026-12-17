# Configuration versionnée

Extraits anonymisés et reconstitution des paramètres de travail, pas un export complet ni un déploiement IaC. Les fichiers sont destinés à la revue technique ; ne pas exécuter tels quels. Remplacer les placeholders par des valeurs locales non versionnées. Vérifier les permissions, le compte courant et les limites de portée avant toute modification.

- `organizational-unit.example.json` : règles de classification par comptes, six règles et valeur par défaut.
- `application.json` : règle dynamique basée sur le tag Application.
- `deny-ec2-launch.json` : SCP de test.
- `budget-action.example.json` : représentation anonymisée des paramètres de création de l'action effectivement confirmés.
- `trust-policy.example.json` : relation de confiance proposée pour le rôle de service ; à durcir et vérifier.
- `execution-role-policy.example.json` : politique de travail proposée pour le LAB, non prouvée comme export exact du rôle ni comme configuration minimale de production.
- `verify.sh` : commandes de consultation facultatives ; ne créent ni ne suppriment de ressources. Les exports contiennent des données privées : les anonymiser avant publication.

Tags utilisés : `Project=AtelierCloud`, `LabId=LAB-01`, `Owner`, `Application`, `Environment` ; `ExpiresAt` est un tag de cycle de vie proposé.

## Références officielles

- [Cost Categories](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/manage-cost-categories.html)
- [Cost allocation tags](https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/activating-tags.html)
- [Budget Actions — CLI](https://docs.aws.amazon.com/cli/latest/reference/budgets/create-budget-action.html)
- [SCP — AWS Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies_scps.html)
