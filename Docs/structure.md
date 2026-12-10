# — LibreMesh v2.0

### Structure du dépôt

> **Statut :** proposition de fondation documentaire et technique. Cette arborescence définit une cible de développement, pas une déclaration de compatibilité matérielle ni une image stable prête à flasher. Les composants et profils ne seront considérés comme supportés qu’après tests reproductibles.

## Principes de conception

1. **OpenWrt reste la base système.** Ne pas recopier le dépôt de build OpenWrt dans ce dépôt. Les versions et révisions sont sélectionnées explicitement par les fichiers de build et les workflows.
2. **Compatibilité déclarée par appareil.** Chaque profil indique sa cible, son sous-système, son modèle exact, le type d’image et les résultats de validation. Un appareil simplement compatible OpenWrt n’est pas automatiquement validé pour LibreMesh.
3. **Configuration reproductible et réversible.** Les paramètres réseau sont gérés par UCI et appliqués par étapes contrôlées. Les opérations distantes susceptibles de couper l’accès doivent prévoir une validation et une procédure de récupération.
4. **Privilège minimal.** Aucun secret, clé privée, mot de passe Wi-Fi ou clé SSH personnelle dans Git. Une interface d’administration ne doit pas exposer de commande arbitraire.
5. **Composants séparés.** Le cœur réseau, l’interface d’administration, les profils d’appareils et les outils de build évoluent avec des frontières documentées.
6. **Prêt pour la maintenance.** Chaque fonctionnalité doit avoir des tests, une documentation, une politique de version et une voie de mise à niveau avant d’être annoncée stable.

## Arborescence cible

```text
LibreMeshV2/
├── README.md
├── LICENSE
├── CONTRIBUTING.md
├── SECURITY.md
├── CODE_OF_CONDUCT.md
├── Makefile
├── .gitignore
├── .editorconfig
├── .github/
│   ├── workflows/
│   │   ├── lint.yml
│   │   ├── test.yml
│   │   └── build-images.yml
│   ├── ISSUE_TEMPLATE/
│   └── PULL_REQUEST_TEMPLATE.md
├── Docs/
│   ├── structure.md
│   ├── architecture.md
│   ├── install.md
│   ├── configuration.md
│   ├── device-support.md
│   ├── operations.md
│   ├── security.md
│   ├── upgrade-and-recovery.md
│   └── decisions/
│       └── README.md
├── openwrt/
│   ├── README.md
│   ├── build.config.example
│   ├── feeds.conf.example
│   └── profiles/
│       ├── README.md
│       └── supported-devices.yml
├── packages/
│   ├── README.md
│   ├── lime-core/
│   │   ├── Makefile
│   │   ├── files/
│   │   └── tests/
│   ├── lime-config/
│   │   ├── Makefile
│   │   ├── files/
│   │   └── tests/
│   ├── luci-app-lime/              # Interface LuCI facultative
│   │   ├── Makefile
│   │   ├── htdocs/luci-static/resources/view/
│   │   └── tests/
│   └── lime-monitor/               # Supervision locale, minimale et facultative
│       ├── Makefile
│       ├── files/
│       └── tests/
├── scripts/
│   ├── check-environment.sh
│   ├── build-image.sh
│   ├── validate-profile.py
│   └── verify-artifact.sh
├── tests/
│   ├── config/
│   ├── integration/
│   └── virtual/
└── releases/
    └── README.md
```

Cette structure évolue avec les besoins vérifiés. Les répertoires décrits peuvent être ajoutés au moment où leur premier composant réel est implémenté ; ils ne signifient pas que ces fonctionnalités existent déjà.

## Rôle des zones

| Zone | Responsabilité | Exigences de stabilité |
|---|---|---|
| `openwrt/` | Références de build, feeds et profils de cible ; buildroot récupéré séparément. | Révision amont épinglée et instructions de build reproductibles. |
| `packages/lime-core/` | Services et intégration de base du maillage ; aucune interface d’administration obligatoire. | Installation, démarrage, arrêt, mise à niveau et désinstallation testés. |
| `packages/lime-config/` | Paramètres UCI et validation des réglages réseau locaux. | Valeurs sûres, validation stricte, configuration par défaut explicite. |
| `packages/luci-app-lime/` | Interface LuCI facultative pour les opérations permises. | Contrôles d’accès, protection CSRF et absence d’exécution de commandes arbitraires. |
| `packages/lime-monitor/` | État local et indicateurs de diagnostic utiles à l’opérateur. | Collecte bornée, pas de télémétrie distante implicite. |
| `scripts/` | Vérification de l’environnement, génération des artefacts et contrôles de profil. | Échec explicite, aucune écriture destructive implicite. |
| `tests/` | Tests unitaires, intégration et essais dans une cible virtuelle lorsque possible. | Les validations exécutables en CI sont requises pour accepter les changements. |
| `Docs/` | Guides opérateur, architecture, sécurité et décisions techniques. | Toute modification de configuration ou de comportement met à jour les guides concernés. |
| `releases/` | Processus et métadonnées des versions publiées. | Artefacts identifiables, sommes de contrôle et notes de version ; signature à mettre en place avant une distribution stable. |

## Couches de l’application

```text
Matériel explicitement validé
        │
OpenWrt (cible et version épinglées)
        │
Paquets LibreMesh ── UCI / netifd / procd / ubus
        │
Wi-Fi et interfaces configurés par le système
        │
Routage maillé choisi pour le profil et testé dans cette version
        │
Clients locaux ── nœuds pairs ── passerelle optionnelle
        │
LuCI et diagnostic facultatifs
```

Le choix d’un protocole de routage (par exemple batman-adv ou une autre solution disponible dans la cible OpenWrt) doit être documenté et validé par profil. Ne pas installer ni activer simultanément plusieurs protocoles de routage par défaut sans étude d’interopérabilité. La découverte d’un paquet dans OpenWrt ne vaut ni validation fonctionnelle ni support par le projet.

## Profils d’appareils

Le fichier cible `openwrt/profiles/supported-devices.yml` devra être la source de vérité pour le support. Pour chaque entrée, documenter au minimum :

- fabricant, nom commercial et identifiant OpenWrt exact ;
- cible et sous-cible OpenWrt, version et révision de build ;
- radios/interfaces utilisées et dépendances matérielles ;
- format d’image d’installation et de mise à niveau ;
- état : `planned`, `build-tested`, `boot-tested` ou `community-tested` ;
- méthodes de récupération documentées et limites connues ;
- date et environnement du dernier test.

Aucun modèle ne doit être qualifié de « stable » sur la seule base d’une compilation réussie. Ne publiez pas de procédure de flash générique : les méthodes d’installation et de récupération sont propres à chaque appareil et peuvent rendre un équipement inutilisable si elles sont incorrectes.

## Configuration et sécurité réseau

- Les valeurs communes sont séparées des valeurs propres à un site et à un nœud.
- Les exemples utilisent des domaines d’adresses réservés à la documentation ou clairement signalés comme exemples ; ils ne sont pas imposés aux déploiements.
- Le nom de nœud et les paramètres Wi-Fi sont validés avant application.
- Les interfaces de gestion ne sont accessibles que depuis les zones explicitement configurées par l’opérateur.
- Le pare-feu, l’accès invité, la passerelle Internet et le partage de routes ont des comportements par défaut documentés et restrictifs.
- Le service de configuration ne remplace jamais silencieusement le pare-feu de l’administrateur.
- Les sauvegardes de configuration excluent les clés privées et secrets, sauf mécanisme de chiffrement documenté.
- Les mises à jour sont vérifiées avant installation ; les chemins de retour arrière sont documentés et testés.

## Version 2.0 stable : critères de sortie

La mention **stable 2.0** est réservée à une version satisfaisant tous les critères suivants :

- cible(s) OpenWrt et révision(s) amont officiellement définies et reproductibles ;
- au moins un profil matériel précisément identifié ayant passé les tests de build, démarrage, réseau et récupération ;
- installation, configuration initiale, redémarrage, mise à niveau et restauration documentés ;
- tests automatisés pour les validations UCI, scripts et paquets ;
- CI vérifiant style, tests, construction des paquets et artefacts ;
- revue des permissions, services exposés, pare-feu, dépendances et secrets ;
- manifeste des composants logiciels, licence de chaque composant et notes de version ;
- sommes de contrôle des images et procédure de publication ;
- liste des limites, appareils exclus et risques connus ;
- aucune régression connue empêchant l’usage sur les profils déclarés supportés.

Tant que ces critères ne sont pas vérifiés, le statut public reste **en développement**. Un numéro `2.0.0` ne constitue pas à lui seul une garantie de stabilité.

## Ordre de réalisation recommandé

1. Écrire les décisions d’architecture : version OpenWrt, modèle de paquets, protocole de routage initial et stratégie de configuration.
2. Créer un profil virtuel de test et un premier profil matériel vérifié ; ne pas promettre un support générique.
3. Implémenter le paquet de configuration avec validation, valeurs par défaut prudentes et tests.
4. Ajouter les services de maillage en paquets séparés et vérifier leur comportement dans un environnement isolé.
5. Ajouter l’interface LuCI après définition des rôles et des opérations autorisées.
6. Mettre en place build reproductible, contrôles de sécurité et génération d’artefacts non publiés automatiquement comme versions stables.
7. Publier une préversion pour tests communautaires ; annoncer la stabilité seulement après les critères de sortie.

## Convention de contribution

Toute proposition modifiant les interfaces réseau, la configuration UCI, les règles de pare-feu, la compatibilité des appareils ou le processus de mise à niveau doit inclure : motivation, impact, appareil/cible concernés, risques de perte d’accès, tests exécutés et documentation opérateur. Les opérations de flash et les tests sur matériel doivent être réalisés uniquement sur des appareils appartenant au testeur ou pour lesquels il dispose d’une autorisation explicite.
