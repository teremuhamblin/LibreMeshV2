# Politique de sécurité

## État et versions prises en charge

LibreMeshV2 est en phase de fondation. Aucune image firmware ni aucun modèle matériel n’est déclaré stable ou officiellement pris en charge par ce dépôt à ce stade. Consultez `Docs/structure.md` avant tout essai sur du matériel.

## Signaler une vulnérabilité

**Ne publiez pas de vulnérabilité exploitable dans une issue ou une discussion publique.**

Utilisez la fonction **Report a vulnerability** de l’onglet **Security** de ce dépôt pour transmettre un signalement privé, si elle est activée. Si cette fonction n’est pas disponible, contactez le propriétaire du dépôt par les moyens de contact indiqués sur son profil GitHub et demandez un canal privé. N’envoyez pas de secrets réels, de clés privées ni de données d’utilisateurs dans le signalement.

Merci d’inclure, dans la mesure du possible :

- les composants et révisions concernés ;
- les conditions nécessaires pour observer le problème ;
- son impact potentiel et les étapes de reproduction non destructives ;
- une suggestion de mesure d’atténuation, si vous en avez une.

Les mainteneurs accuseront réception et coordonneront la vérification et la divulgation avec le déclarant. Les délais de réponse peuvent varier ; aucune échéance de correction n’est garantie. Merci de laisser le temps à une correction coordonnée avant de rendre le problème public.

## Déploiement prudent

- N’exposez pas l’administration d’un routeur à des réseaux non fiables.
- N’installez pas d’image dont l’origine et l’intégrité n’ont pas été vérifiées.
- Gardez un accès de récupération propre au modèle et sauvegardez la configuration sans divulguer de secrets.
- Les plugins et scripts exécutés sur un routeur peuvent agir avec les privilèges du système : n’utilisez que du code examiné et digne de confiance.
