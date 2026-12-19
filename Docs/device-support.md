# Prise en charge des appareils

> **État actuel : aucun appareil n’est déclaré stable ou officiellement supporté par LibreMeshV2.** La compatibilité générale avec OpenWrt ne suffit pas à établir la compatibilité avec LibreMeshV2.

## Niveaux de validation

Les états proposés pour le registre des profils sont :

- `planned` — appareil envisagé, sans validation publiée ;
- `build-tested` — image construite pour la cible, sans preuve de démarrage ;
- `boot-tested` — démarrage vérifié sur le modèle et la révision indiqués ;
- `community-tested` — essais réseau et d’exploitation rapportés avec leur environnement et leurs limites.

Un niveau décrit uniquement les essais documentés. Il ne garantit pas la disponibilité, les performances, la sécurité ou l’adéquation à un déploiement donné. Le terme « stable » nécessite en plus les critères de sortie de [Structure cible](./structure.md#version-20-stable--critères-de-sortie).

## Informations requises par profil

Lorsqu’un registre de profils sera créé, chaque entrée devra indiquer au minimum :

- fabricant, nom commercial, identifiant OpenWrt exact et révision matérielle testée ;
- cible et sous-cible OpenWrt, version et révision du build ;
- radios, interfaces utilisées et dépendances matérielles ;
- format et usage de l’image (installation initiale ou mise à niveau) ;
- niveau de validation, date, environnement et responsable du test ;
- résultats réseau, limites connues et méthode de récupération documentée.

Les déclarations doivent être reproductibles et spécifiques au couple appareil/version. Un résultat sur un modèle ou une révision ne s’étend pas automatiquement aux variantes voisines.

## Déclaration et retrait du support

Une proposition de support doit inclure des preuves vérifiables pour le niveau revendiqué, les étapes de test non destructives et les risques. Les essais de flashage doivent être effectués uniquement sur un appareil autorisé et selon une méthode propre à ce modèle.

Un profil peut être déclassé ou retiré si les instructions sont inexactes, si la récupération n’est plus possible ou si une régression empêche l’usage annoncé. Les changements de statut doivent être documentés dans le registre et les notes de version éventuelles.

## Registre

La structure cible prévoit `openwrt/profiles/supported-devices.yml`, mais ce fichier n’est pas encore présent dans le dépôt. Cette documentation ne fournit donc aucune liste d’appareils compatibles. Consultez le [README du projet](../README.md) pour connaître l’état réel du dépôt.
