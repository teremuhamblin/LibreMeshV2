# Configuration

> **Statut :** principes de configuration visés, pas une configuration prête à déployer. Le dépôt ne fournit actuellement aucun firmware LibreMeshV2 ni profil matériel validé.

## Principes

Toute configuration future doit être explicite, validée et réversible. Les paramètres communs doivent être séparés des valeurs propres à un site et à un nœud. Une configuration d’exemple n’est pas une valeur par défaut recommandée pour un réseau réel.

Les composants prévus s’appuieront sur les mécanismes OpenWrt, notamment UCI, netifd, procd et le pare-feu de la version retenue. Les changements doivent être limités aux paramètres gérés par LibreMesh ; ils ne doivent pas remplacer silencieusement les règles de l’opérateur.

## Paramètres à définir pour un déploiement

Une future configuration documentera, selon le profil choisi :

- l’identifiant du nœud et les interfaces réseau concernées ;
- les paramètres radio et Wi-Fi, y compris les exigences de chiffrement ;
- le protocole de routage et les interfaces auxquelles il s’applique ;
- les réseaux locaux, le rôle éventuel de passerelle et le partage de routes ;
- les zones autorisées à accéder à l’administration ;
- les journaux et indicateurs locaux nécessaires à l’exploitation.

Les adresses d’exemple doivent utiliser des plages réservées à la documentation ou être clairement présentées comme fictives. Les secrets, mots de passe Wi-Fi, clés privées et identifiants ne doivent jamais être enregistrés dans Git, les rapports de test ou les journaux partagés.

## Application des changements

Avant d’appliquer un changement réseau, l’implémentation devra :

1. vérifier les valeurs et refuser explicitement les entrées invalides ;
2. préserver une copie de la configuration précédente selon une méthode documentée ;
3. appliquer les changements de façon contrôlée et confirmer le maintien de l’accès ;
4. revenir à l’état précédent ou guider vers une récupération documentée en cas d’échec.

Les changements distants qui peuvent interrompre l’accès d’administration ne doivent pas être considérés comme sûrs sans une voie de récupération adaptée au modèle. Aucun exemple de commande UCI ne constitue ici une configuration testée ou une recommandation pour un appareil donné.

## Validation

Les tests futurs doivent couvrir les valeurs valides et invalides, les valeurs par défaut, les mises à niveau de configuration et les interactions avec le pare-feu. Les résultats doivent préciser la version OpenWrt, le profil matériel ou l’environnement virtuel et les limites observées. Voir [Architecture](./architecture.md) et [Exploitation](./operations.md).
