# Procès-verbal de recette — LAB 01

Date : 17 décembre 2026. Résultats issus des échanges et des sorties CLI communiquées par l'apprenant ; pas de vérification indépendante des consoles.

| Test | Résultat / état | Preuve |
|---|---|---|
| T01–T03 : comptes, OU, budgets | Configuration réalisée, exports de recette à joindre | P01–P03 |
| T04 : alertes | Adresse vérifiée selon confirmation ; réception d'alerte réelle non démontrée | P04 |
| T05 : moniteurs | Création confirmée ; export à joindre | P05 |
| T06 : exclusion Production du budget LABS | Exigence ; filtre réel à joindre | P06 |
| T07 : clés de tags | Visibilité dans Cost Explorer confirmée | P07 |
| T08 : ventilation par application | Catégorie créée ; coût applicatif attribué non démontré par export | P08 |
| Expert : création Budget Action | Conforme : ACTUAL, 100 %, MANUAL, compte seul, STANDBY | [Extrait](../evidence/budget-action-sanitized.json) |
| Expert : avant SCP | Conforme : DryRunOperation | [Journal](../evidence/scp-tests.txt) |
| Expert : après SCP | Conforme : UnauthorizedOperation, refus SCP explicite | [Journal](../evidence/scp-tests.txt) |
| Expert : rollback | Conforme, confirmé par l'apprenant ; sortie brute à joindre | [Journal](../evidence/scp-tests.txt) |
| Déclenchement budgétaire réel | Non démontré | — |
| Nettoyage final | À confirmer par inventaire / exports | — |

## Méthode de test SCP

Même identité IAM Identity Center disposant d'AdministratorAccess, compte Sanbox, région us-east-1, AMI valide et commande EC2 avec `--dry-run`. Aucun lancement effectif d'instance pendant ces tests. Appliquer la SCP uniquement au compte de test, puis la retirer ; vérifier que la permission initiale est restaurée. L'attachement manuel ne prouve pas l'exécution de l'action par le service Budgets.

```bash
aws ec2 run-instances --image-id "$AMI_ID" --instance-type t3.micro --count 1 --region us-east-1 --dry-run
```

## Conclusion

La configuration ciblée, l'efficacité et la réversibilité de la SCP sont démontrées. Les preuves financières et opérationnelles manquantes doivent être complétées sans inventer de résultat ni générer volontairement de dépenses.
