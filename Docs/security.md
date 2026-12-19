# Sécurité

> **Statut :** exigences de conception. LibreMeshV2 ne publie actuellement aucune image firmware et ne déclare aucun appareil officiellement supporté. Ce document complète la [politique de sécurité du dépôt](../SECURITY.md), qu’il faut consulter pour le signalement.

## Principes

- **Privilège minimal :** les services et interfaces n’obtiennent que les permissions nécessaires.
- **Administration restreinte :** aucune interface de gestion ne doit être exposée par défaut à des réseaux non fiables.
- **Validation stricte :** les paramètres réseau sont contrôlés avant toute application ; une erreur ne doit pas produire un succès apparent.
- **Pas de commandes arbitraires :** une interface LuCI éventuelle ne doit offrir que des opérations autorisées et contrôlées.
- **Pas de secrets dans Git :** clés privées, mots de passe Wi-Fi, jetons et données personnelles restent hors des sources et des journaux partagés.
- **Défauts prudents :** pare-feu, accès invité, passerelle et partage de routes ont des comportements documentés et restrictifs.
- **Modifications récupérables :** tout changement susceptible de couper l’accès doit prévoir validation et récupération propres au modèle.

## Images et dépendances

N’installez pas un artefact dont l’origine et l’intégrité ne sont pas vérifiées. Avant une distribution stable, les versions et révisions OpenWrt, dépendances, licences, sommes de contrôle et notes de version devront être documentées. Une compilation n’est pas une validation de sécurité.

Les sauvegardes peuvent contenir des identifiants ou des secrets : limitez leur accès, chiffrez-les si elles doivent être conservées et vérifiez leur contenu avant partage. La collecte de diagnostic doit rester bornée et locale, sauf consentement et mécanisme explicitement documentés.

## Signalement

Ne publiez pas de vulnérabilité exploitable dans une issue, une Pull Request ou une discussion. Utilisez le mécanisme privé indiqué dans [SECURITY.md](../SECURITY.md). N’effectuez des essais que sur des systèmes que vous possédez ou êtes autorisé à tester ; privilégiez des tests non destructifs.

## Revue avant une version

Avant toute version distribuée, les mainteneurs devront examiner les permissions des services, les ports et interfaces exposés, le pare-feu, les dépendances, le traitement des entrées, la gestion des secrets, les mécanismes de mise à jour et les procédures de récupération. Les résultats et risques résiduels devront être documentés.
