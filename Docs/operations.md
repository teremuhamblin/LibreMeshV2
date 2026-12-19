# Exploitation

> **Statut :** recommandations de conception. Aucun service LibreMeshV2 déployable ni firmware publié n’est actuellement disponible.

## Avant tout déploiement futur

L’opérateur devra confirmer que le modèle exact et la version OpenWrt figurent dans le registre de support, consulter les limites connues et préparer un accès de secours. Les accès d’administration doivent être restreints aux réseaux de confiance et les secrets conservés hors du dépôt.

Ne déployez pas une configuration d’exemple comme configuration de production. Une compilation réussie ou un démarrage ponctuel ne prouve pas le fonctionnement du maillage, la résilience ou la récupérabilité.

## Contrôles opérationnels à définir

Les guides propres à une version devront préciser comment vérifier, sans exposer de secrets :

- l’état du système et des services gérés ;
- les interfaces, radios et liens de maillage attendus ;
- la connectivité locale et, si elle est prévue, le chemin vers une passerelle ;
- l’état du pare-feu et l’accessibilité des interfaces d’administration ;
- les journaux pertinents, leur rétention et la collecte minimale nécessaire.

Les commandes exactes dépendront des services effectivement retenus et ne sont donc pas prescrites ici.

## Changements en exploitation

Avant une modification du Wi-Fi, du routage, du pare-feu ou de l’adressage, consignez l’état attendu, vérifiez l’accès de secours et planifiez une fenêtre de maintenance. Pour toute opération distante susceptible de couper la connexion, la procédure doit prévoir une validation et un retour arrière adaptés à l’appareil.

Après un changement, vérifiez les fonctions concernées et surveillez les symptômes documentés avant de considérer l’opération terminée. Si les résultats diffèrent, évitez les modifications successives non diagnostiquées et utilisez la procédure de récupération propre au modèle.

## Diagnostic et données

La supervision prévue est locale et minimale. Aucune télémétrie distante ne doit être activée sans consentement, documentation et contrôle explicite. Avant de partager un journal ou une sauvegarde, retirez les adresses sensibles, identifiants, clés et autres données personnelles.

Pour les mises à niveau et les retours à l’état précédent, voir [Mise à niveau et récupération](./upgrade-and-recovery.md). Pour signaler une vulnérabilité, suivez la [politique de sécurité](../SECURITY.md) sans publier de détails exploitables.
