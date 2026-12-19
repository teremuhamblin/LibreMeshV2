# Mise à niveau et récupération

> **Aucune image LibreMeshV2 n’est actuellement publiée et aucun appareil n’est officiellement supporté.** Les consignes ci-dessous définissent les exigences d’un futur processus ; elles ne sont pas une procédure de mise à niveau ou de récupération exécutable.

## Avant une mise à niveau

Une future procédure devra être propre au modèle exact, à sa révision matérielle, à la version actuellement installée et à la version cible. Avant l’opération, l’opérateur devra vérifier :

- l’origine et l’intégrité de l’artefact, ainsi que son usage exact ;
- la compatibilité du profil et les notes de version, migrations et limites connues ;
- l’existence d’une sauvegarde utilisable et la manière de la restaurer ;
- la disponibilité d’un accès local ou d’une méthode de récupération documentée ;
- les conséquences sur les paramètres réseau et les secrets.

N’utilisez pas une image d’installation initiale comme image de mise à niveau, ni l’inverse, sans instruction explicite pour le modèle concerné. N’interrompez pas l’alimentation pendant une opération d’écriture.

## Sauvegarde et restauration de configuration

La procédure devra expliquer quels paramètres sont sauvegardés, comment restaurer une sauvegarde et quelles données sensibles elle peut contenir. Les clés privées et secrets doivent être exclus par défaut, sauf mécanisme de protection documenté. Conservez les sauvegardes dans un emplacement contrôlé et ne les joignez pas à une issue ou à un dépôt public.

Une sauvegarde de configuration ne remplace ni une image de récupération ni une méthode d’accès de secours. Vérifiez la restauration dans un environnement adapté avant de dépendre de cette sauvegarde en production.

## Retour arrière et récupération

Le retour arrière dépend du matériel et de la méthode d’installation. Avant une opération à risque, consultez la documentation OpenWrt et les instructions du fabricant propres au modèle, puis confirmez que la procédure est applicable à l’appareil concerné. Il n’existe pas de méthode générique garantie.

Si l’accès est perdu, évitez les tentatives répétées basées sur des procédures d’autres modèles. Utilisez uniquement la méthode de récupération documentée pour l’appareil et sollicitez une assistance qualifiée si l’état du matériel est incertain.

## Exigences de publication

Aucune version ne devrait être annoncée stable sans essais documentés de mise à niveau, redémarrage, restauration et récupération sur les profils supportés. Les résultats doivent inclure le modèle, la version source et cible, les limites et toute perte de configuration observée. Voir [Prise en charge des appareils](./device-support.md) et [Politique de sécurité](./security.md).
