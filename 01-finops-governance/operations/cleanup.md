# Procédure de nettoyage — Budget Action de test

Procédure documentée ; exécution finale non confirmée dans les preuves reçues. Exécuter uniquement dans Management et uniquement pour les ressources temporaires dédiées au LAB 01. Ne pas toucher aux budgets permanents ni à FullAWSAccess.

1. Vérifier le compte courant avec `aws sts get-caller-identity` et le statut de la Budget Action.
2. Si Budgets a attaché la SCP, inverser l'action via Budgets ; si elle a été attachée manuellement, la détacher depuis Organizations. Vérifier la liste des cibles et le Dry Run dans Sanbox.
3. Après avoir sauvegardé les preuves, supprimer l'action de test puis le budget temporaire de 1 USD.
4. Supprimer la SCP uniquement si elle n'a plus aucune cible et aucune dépendance.
5. Vérifier que le rôle IAM est exclusivement dédié à l'exercice ; retirer les politiques dédiées et supprimer le rôle si inutilisé.
6. Si un bucket S3 de test a été créé, vérifier qu'il est exclusivement dédié et vide avant suppression. Conserver les clés de tags activées.
7. Vérifier l'inventaire et les dépenses résiduelles après actualisation de la facturation.

## Ressources permanentes

Conserver les budgets par OU et Management, le budget global, les Cost Categories, les tags de facturation, les moniteurs et les politiques de sécurité existantes. Aucune intervention sur Production-OU.
