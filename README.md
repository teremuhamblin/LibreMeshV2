[![CI](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml/badge.svg)](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml)

<div align="center">

# LibreMeshV2

### Des réseaux maillés communautaires, libres et résilients

---

**Une fondation ouverte pour imaginer et construire des réseaux communautaires basés sur OpenWrt.**
[![OpenWrt](https://img.shields.io/badge/base-OpenWrt-ff69b4?style=for-the-badge&logo=openwrt&logoColor=white)](https://openwrt.org/)

</div>

---

> [!IMPORTANT]
[![Statut — conception](https://img.shields.io/badge/statut-fondation%20%26%20conception-ff85b2?style=for-the-badge)](#-état-du-projet)
> **LibreMeshV2 est actuellement une fondation documentaire et technique.** Ce dépôt ne fournit pas d’image firmware prête à flasher et ne déclare aucun modèle de routeur stable ou officiellement pris en charge. La CI actuelle est un workflow de démarrage, pas une validation de firmware.

## Sommaire

- [À propos](#-à-propos)
- [État du projet](#-état-du-projet)
- [Principes](#-principes)
- [Documentation](#-documentation)
- [Structure du dépôt](#-structure-du-dépôt)
- [Démarrage](#-démarrage)
- [Contribution](#-contribution)
- [Sécurité](#-sécurité)
- [Communauté](#-communauté)
- [Licence](#-licence)

## 🌐 À propos

LibreMeshV2 vise à faciliter la création de réseaux maillés communautaires construits sur **OpenWrt**. Le projet définit une architecture modulaire, des pratiques de configuration prudentes et des critères vérifiables pour faire évoluer cette fondation vers un système maintenable.

L’objectif est de donner aux communautés davantage de contrôle sur leur infrastructure de communication, tout en privilégiant la transparence, la résilience et la documentation.

## 🧭 État du projet

| Domaine | État actuel |
|---|---|
| Phase | Fondation et conception |
| Firmware | Aucune image LibreMeshV2 publiée par ce dépôt |
| Matériel | Aucun modèle déclaré stable ou officiellement pris en charge |
| Architecture | Structure cible et exigences décrites dans [`Docs/structure.md`](Docs/structure.md) |
| Automatisation | Workflow GitHub Actions de démarrage ; aucune compilation ou suite de tests firmware configurée |

**N’utilisez pas les exemples comme configuration prête pour la production.** Ne flashez pas un routeur avec un artefact dont l’origine et l’intégrité n’ont pas été vérifiées. Les procédures d’installation et de récupération dépendent du modèle exact.

## ✨ Principes

- **OpenWrt comme base** — l’amont est récupéré et construit séparément, avec des versions et révisions explicitement sélectionnées.
- **Compatibilité démontrée** — le support se déclare appareil par appareil et version OpenWrt par version OpenWrt.
- **Configuration réversible** — les changements réseau doivent être documentés, validés et associés à une voie de récupération.
- **Privilège minimal** — aucun secret dans Git et aucune interface d’administration ne doit exposer de commande arbitraire.
- **Stabilité vérifiable** — une compilation seule ne prouve ni le démarrage, ni le fonctionnement réseau, ni la récupération.

## 📚 Documentation

| Document | Contenu |
|---|---|
| [Index de la documentation](Docs/README.md) | Point d’entrée vers les documents du projet |
| [Structure cible v2.0](Docs/structure.md) | Architecture envisagée, principes de sécurité, zones du dépôt, profils matériels et critères de stabilité |
| [Guide de contribution](CONTRIBUTING.md) | Flux de travail, contrôles disponibles et informations à fournir dans une Pull Request |
| [Politique de sécurité](SECURITY.md) | Signalement privé des vulnérabilités et recommandations de déploiement prudent |
| [Code de conduite](CODE_OF_CONDUCT.md) | Engagements et règles de collaboration |
| [Licence](LICENSE) | Texte de la licence GPL-3.0 |

## 🗂️ Structure du dépôt
[![CI](https://img.shields.io/github/actions/workflow/status/teremuhamblin/LibreMeshV2/blank.yml?branch=main&label=Actions&style=for-the-badge&color=ff69b4)](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml)
>>*Voici l’inventaire des fichiers et répertoires actuellement présents à la racine et dans les dossiers documentaires/configuration*

```text
LibreMeshV2/
├── .github/
│   ├── FUNDING.yml
│   └── workflows/
│       └── blank.yml
├── Docs/
│   ├── README.md
│   └── structure.md
├── .editorconfig
├── .gitignore
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── Makefile
├── README.md
└── SECURITY.md
```

Les répertoires prévus pour les paquets, profils OpenWrt, scripts et tests ne sont pas encore présents : ils sont décrits comme une cible de développement, pas comme des composants déjà implémentés. Consultez [l’arborescence cible](Docs/structure.md#arborescence-cible) pour le détail de cette proposition.

## 🚀 Démarrage

Pour l’instant, le dépôt sert à explorer la documentation et à contribuer à la fondation ; il ne s’agit pas d’un guide de flashage.

```bash
git clone https://github.com/teremuhamblin/LibreMeshV2.git
cd LibreMeshV2
make help
```

Les contrôles actuellement disponibles sont :

```bash
make check
make test
```

`make test` indique explicitement qu’aucun test firmware n’est configuré à ce stade. Avant tout déploiement matériel, vérifiez les exigences et avertissements de [`Docs/structure.md`](Docs/structure.md).

## 🤝 Contribution
[![Contributions bienvenues](https://img.shields.io/badge/contributions-bienvenues-ff9ac2?style=for-the-badge&logo=github&logoColor=white)](CONTRIBUTING.md)
Les contributions sont les bienvenues, en particulier pour améliorer la documentation, préciser l’architecture et définir des validations reproductibles.

1. Consultez [`CONTRIBUTING.md`](CONTRIBUTING.md) et les documents concernés.
2. Pour les changements touchant au réseau, au matériel, au routage ou à la sécurité, décrivez d’abord le besoin et les risques.
3. Faites des changements ciblés et exécutez `make check` et `make test` lorsque c’est pertinent.
4. Ouvrez une [Pull Request](https://github.com/teremuhamblin/LibreMeshV2/compare) vers `main` en indiquant clairement les contrôles réellement effectués.

N’incluez jamais de secrets, de clés privées, de mots de passe Wi-Fi ou de données personnelles dans une contribution.

## 🔐 Sécurité

Ne publiez pas de vulnérabilité exploitable dans une issue ou une discussion publique. Consultez [`SECURITY.md`](SECURITY.md) pour les options de signalement privé et les pratiques de déploiement prudent.

## 💬 Communauté

- [Issues et propositions](https://github.com/teremuhamblin/LibreMeshV2/issues)
- [Pull Requests](https://github.com/teremuhamblin/LibreMeshV2/pulls)
- [Discussions](https://github.com/teremuhamblin/LibreMeshV2/discussions)

## 📄 Licence

[![Licence GPL-3.0](https://img.shields.io/badge/licence-GPL--3.0-ff69b4?style=for-the-badge&logo=gnu&logoColor=white)](LICENSE)

Le dépôt est distribué sous licence [GNU GPL-3.0](LICENSE). OpenWrt et les dépendances éventuelles peuvent relever de licences distinctes ; leurs conditions et attributions devront être conservées avec les composants concernés.

---

<div align="center">

*Libre, communautaire et conçu pour évoluer avec soin.*

</div>
