# Architecture de LibreMeshV2

> **Statut :** architecture cible. Le dépôt est actuellement une fondation documentaire et technique ; il ne fournit pas de firmware LibreMeshV2 prêt à installer.

## Objectifs

LibreMeshV2 vise à faciliter la création de réseaux maillés communautaires construits sur OpenWrt. L’architecture doit rester modulaire, reproductible et exploitable sans dépendre d’une interface graphique. OpenWrt fournit le système de base et ses mécanismes réseau ; les composants LibreMesh apportent une configuration et des services clairement délimités.

Les principes directeurs sont décrits dans [la structure cible](./structure.md) : compatibilité par appareil, changements réversibles, privilège minimal, et validation avant toute déclaration de stabilité.

## Couches prévues

```text
Matériel et radios du profil validé
              │
OpenWrt épinglé (cible, version et révision)
              │
Services système OpenWrt : netifd, procd, ubus, UCI, pare-feu
              │
Paquets LibreMesh : cœur réseau et validation de configuration
              │
Protocole(s) de maillage choisis et testés par profil
              │
Clients locaux ── nœuds pairs ── passerelle optionnelle
              │
LuCI et supervision locale facultatives
```

Ce diagramme décrit une séparation de responsabilités, pas des composants déjà livrés. La disponibilité d’un paquet dans OpenWrt ne signifie pas qu’il a été intégré ou validé par LibreMeshV2.

## Responsabilités des composants

- **OpenWrt** fournit le système de base, la prise en charge matérielle et les services réseau retenus pour une version donnée. Le buildroot est récupéré séparément et sa révision doit être épinglée.
- **`lime-core`** est destiné aux services nécessaires au fonctionnement du maillage ; il ne doit pas rendre obligatoire une interface d’administration.
- **`lime-config`** est destiné à la validation et à l’application contrôlée des paramètres UCI, avec des valeurs par défaut explicites et prudentes.
- **`luci-app-lime`**, facultatif, est destiné aux opérations d’administration autorisées. Il ne doit pas exposer l’exécution arbitraire de commandes.
- **`lime-monitor`**, facultatif, est destiné à l’état local et au diagnostic. Aucune télémétrie distante ne doit être implicite.
- **Profils et scripts de build** décrivent les cibles et permettent des contrôles reproductibles ; ils doivent échouer explicitement en cas de configuration invalide.

Les paquets restent séparés afin de limiter les dépendances, de permettre les tests indépendants et de réduire l’impact d’une défaillance d’interface ou de supervision.

## Réseau et routage

Le protocole de routage n’est pas encore déclaré. Une décision doit préciser les candidats, les versions OpenWrt concernées, les exigences radio, les interactions avec les ponts et le routage IP, ainsi que les résultats des tests. Ne pas activer plusieurs protocoles de routage par défaut sans étude d’interopérabilité.

La configuration doit distinguer les paramètres communs, ceux propres à un site et ceux propres à un nœud. Le pare-feu, les interfaces de gestion, l’accès invité et le partage éventuel d’une connexion Internet doivent avoir des comportements par défaut documentés et restrictifs.

## Changements et validation

Un composant qui modifie les interfaces, le Wi-Fi, le routage ou le pare-feu doit prévoir une validation avant application, une stratégie de retour arrière et une récupération adaptée au modèle. Une compilation ne prouve ni le démarrage ni le fonctionnement réseau. Les niveaux de validation attendus sont décrits dans [Prise en charge des appareils](./device-support.md).

Toute décision qui fixe une interface, un protocole, une dépendance ou un comportement durable doit être consignée selon le format de [Décisions techniques](./decisions/README.md).
