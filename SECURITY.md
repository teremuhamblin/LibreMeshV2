# Politique de sécurité

LibreMeshV2 est en phase de fondation et de conception. À ce stade, le dépôt ne publie aucune image firmware et ne déclare aucun modèle matériel stable ou officiellement pris en charge. La [structure cible](Docs/structure.md) décrit les critères qui devront être satisfaits avant toute déclaration de stabilité.

## Signaler une vulnérabilité

**Ne publiez pas de vulnérabilité exploitable dans une issue, une Pull Request ou une discussion publique.**

Si le signalement privé est activé pour ce dépôt, utilisez **Report a vulnerability** dans l’onglet **Security** ou rendez-vous sur [le formulaire de signalement privé](https://github.com/teremuhamblin/LibreMeshV2/security/advisories/new). Si cette option n’est pas disponible, contactez le propriétaire du dépôt par un canal privé indiqué sur son profil GitHub. N’envoyez pas de détails sensibles par un canal public.

Dans la mesure du possible, communiquez de façon privée :

- les composants et révisions concernés ;
- les conditions nécessaires pour observer le problème ;
- l’impact potentiel et des étapes de reproduction non destructives ;
- une mesure d’atténuation possible, si vous en connaissez une.

Les mainteneurs coordonneront la vérification et la divulgation avec la personne qui a effectué le signalement. Les délais de réponse peuvent varier ; aucune échéance de correction n’est garantie.

## Déploiement prudent

- N’exposez pas l’interface d’administration d’un routeur à des réseaux non fiables.
- N’installez pas d’image dont l’origine et l’intégrité n’ont pas été vérifiées.
- Consultez les consignes de récupération propres au modèle et préservez un accès de secours documenté.
- Sauvegardez la configuration avec précaution et ne divulguez aucun secret.
- N’exécutez sur un routeur que du code examiné et digne de confiance : les scripts et extensions peuvent disposer de privilèges système.
- Ne considérez pas un exemple de configuration ou une compilation comme une validation de sécurité ou de compatibilité.
