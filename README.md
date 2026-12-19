<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/libremesh-banner-dark.svg">
  <img alt="LibreMeshV2 — des réseaux maillés communautaires, libres et résilients" src="assets/libremesh-banner-light.svg" width="100%">
</picture>

### 🌐 Des réseaux maillés communautaires, libres et résilients

**Une fondation ouverte pour imaginer et construire des réseaux communautaires basés sur OpenWrt.**

---

[![OpenWrt](https://img.shields.io/badge/base-OpenWrt-00a8a8?style=for-the-badge&logo=openwrt&logoColor=white)](https://openwrt.org/)
[![Statut](https://img.shields.io/badge/statut-fondation%20%26%20conception-f0a14a?style=for-the-badge)](#-état-du-projet)
[![Licence GPL-3.0](https://img.shields.io/badge/licence-GPL--3.0-536dfe?style=for-the-badge&logo=gnu&logoColor=white)](LICENSE)
[![Actions](https://img.shields.io/github/actions/workflow/status/teremuhamblin/LibreMeshV2/blank.yml?branch=main&label=Actions&style=for-the-badge)](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml)

<br>

---

[Découvrir le projet](#-à-propos) · [Lire la documentation](#-documentation) · [Contribuer](#-contribution)

</div>

> [!IMPORTANT]
> 🧭 **Le projet est en phase de fondation et de conception.** Ce dépôt ne fournit **aucune image firmware prête à flasher**, ne déclare **aucun routeur officiellement pris en charge** et sa CI est un workflow de démarrage — pas une validation de firmware. Les schémas ci-dessous décrivent une **architecture cible**, pas des fonctionnalités déjà livrées.

## 🗺️ Parcours

🌱 [À propos](#-à-propos) · 📍 [État du projet](#-état-du-projet) · 💡 [Principes](#-principes) · 🧱 [Architecture cible](#-architecture-cible) · 📚 [Documentation](#-documentation) · 🛠️ [Démarrage](#-démarrage) · 🤝 [Contribution](#-contribution) · 🔐 [Sécurité](#-sécurité)

## 🌱 À propos

**LibreMeshV2** vise à faciliter la création de réseaux maillés communautaires construits sur **OpenWrt**. Le projet pose les bases d’une architecture modulaire, de configurations prudentes et de critères vérifiables pour évoluer vers un système maintenable.

Notre ambition : donner aux communautés davantage de contrôle sur leur infrastructure de communication, en mettant l’accent sur **l’ouverture**, **la résilience** et **une documentation claire**. 🕸️

## 📍 État du projet

| Domaine | Situation actuelle |
|:--|:--|
| 🚧 Phase | Fondation et conception |
| 📦 Firmware | Aucune image LibreMeshV2 publiée |
| 📡 Matériel | Aucun modèle stable ou officiellement pris en charge |
| 🧭 Architecture | Structure cible décrite dans [`Docs/structure.md`](Docs/structure.md) |
| ⚙️ Automatisation | Workflow de démarrage ; aucune compilation ou suite de tests firmware configurée |

> ⚠️ **N’utilisez pas les exemples comme configuration de production.** Ne flashez aucun artefact sans en vérifier l’origine et l’intégrité. L’installation et la récupération dépendent du modèle exact de l’appareil.

## 💡 Principes

- 🧩 **OpenWrt comme base** — l’amont est récupéré et construit séparément, avec des versions et révisions explicitement sélectionnées.
- 📡 **Compatibilité démontrée** — le support doit être établi appareil par appareil et version OpenWrt par version OpenWrt.
- 🔁 **Configuration réversible** — les changements réseau doivent être documentés, validés et associés à une voie de récupération.
- 🔒 **Privilège minimal** — aucun secret dans Git ; aucune interface d’administration ne doit exposer de commande arbitraire.
- ✅ **Stabilité vérifiable** — une compilation seule ne prouve ni le démarrage, ni le fonctionnement réseau, ni la récupération.

## 🧱 Architecture cible

Le diagramme illustre les **couches envisagées** : les choix de protocole et les profils matériels restent à documenter et à valider avant toute annonce de compatibilité.

<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/mesh-topology-dark.svg">
  <img alt="Illustration d’un réseau maillé communautaire reliant des nœuds pairs, des clients et une passerelle optionnelle" src="assets/mesh-topology-light.svg" width="88%">
</picture>
</div>

```mermaid
flowchart LR
    subgraph SITE["🌍 Réseau communautaire — cible conceptuelle"]
        direction LR
        CLIENTS["📱 Clients locaux"]
        NODE_A["📡 Nœud pair A"]
        NODE_B["📡 Nœud pair B"]
        NODE_C["📡 Nœud pair C"]
        GW["🌐 Passerelle<br/>optionnelle"]
        CLIENTS --- NODE_A
        NODE_A <-. "liaison maillée à valider" .-> NODE_B
        NODE_B <-. "liaison maillée à valider" .-> NODE_C
        NODE_B --- GW
    end

    subgraph STACK["🧩 Couches logicielles envisagées"]
        direction TB
        HW["Matériel<br/>profil à valider"]
        OW["OpenWrt<br/>cible et version épinglées"]
        LM["Paquets LibreMesh<br/>séparés et maintenables"]
        CONFIG["Configuration réseau<br/>UCI · netifd · procd · ubus"]
        ROUTING["Routage maillé<br/>choix à documenter et tester"]
        HW --> OW --> LM --> CONFIG --> ROUTING
    end

    STACK -. "déploiement après validation" .-> SITE

    classDef concept fill:#e8f4f4,stroke:#168b91,color:#123b40,stroke-width:1.5px;
    classDef optional fill:#fff3dd,stroke:#d98a20,color:#583b0b,stroke-width:1.5px;
    classDef client fill:#edf0ff,stroke:#5968c9,color:#202b63,stroke-width:1.5px;
    class HW,OW,LM,CONFIG,ROUTING concept;
    class GW optional;
    class CLIENTS,NODE_A,NODE_B,NODE_C client;
```

Le protocole de routage (par exemple `batman-adv` ou une autre solution disponible dans la cible OpenWrt) reste à choisir selon le profil et les tests. La présence d’un paquet dans OpenWrt ne vaut pas validation fonctionnelle ni support par le projet. 🔬

## 📚 Documentation

| Ressource | Ce que vous y trouverez |
|:--|:--|
| 📖 [Index de la documentation](Docs/README.md) | Point d’entrée vers les documents du projet |
| 🏗️ [Structure cible v2.0](Docs/structure.md) | Architecture envisagée, sécurité, profils matériels et critères de stabilité |
| 🤝 [Guide de contribution](CONTRIBUTING.md) | Flux de travail, contrôles et informations à fournir dans une Pull Request |
| 🛡️ [Politique de sécurité](SECURITY.md) | Signalement privé et recommandations de déploiement prudent |
| 💬 [Code de conduite](CODE_OF_CONDUCT.md) | Engagements et règles de collaboration |
| ⚖️ [Licence](LICENSE) | Texte de la licence GNU GPL-3.0 |

## 🗂️ Structure du dépôt

```text
LibreMeshV2/
├── .github/
│   ├── FUNDING.yml
│   └── workflows/blank.yml
├── Docs/
│   ├── README.md
│   └── structure.md
├── assets/             # Illustrations SVG du README
├── .editorconfig
├── .gitignore
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md
├── LICENSE
├── Makefile            # Contrôles de base
├── README.md
└── SECURITY.md
```

Les répertoires prévus pour les paquets, profils OpenWrt, scripts et tests ne sont pas encore présents : ils sont décrits comme une cible de développement, pas comme des composants implémentés. Consultez [l’arborescence cible](Docs/structure.md#arborescence-cible) pour les détails. 🧭

## 🛠️ Démarrage

Pour le moment, ce dépôt sert à explorer la documentation et à contribuer à la fondation — **ce n’est pas un guide de flashage**.

```bash
git clone https://github.com/teremuhamblin/LibreMeshV2.git
cd LibreMeshV2
make help
```

Les contrôles disponibles sont :

```bash
make check
make test
```

`make test` indique explicitement qu’aucun test firmware n’est configuré pour le moment. Avant tout déploiement matériel, lisez les exigences et avertissements de [`Docs/structure.md`](Docs/structure.md). 🧪

## 🤝 Contribution

Les contributions sont les bienvenues, en particulier pour améliorer la documentation, préciser l’architecture et définir des validations reproductibles. Chaque contribution aide à bâtir une infrastructure plus ouverte. 🌱

1. Consultez [`CONTRIBUTING.md`](CONTRIBUTING.md) et les documents concernés.
2. Pour un changement touchant au réseau, au matériel, au routage ou à la sécurité, décrivez d’abord le besoin et les risques.
3. Faites des changements ciblés et exécutez `make check` et `make test` lorsque c’est pertinent.
4. Ouvrez une [Pull Request](https://github.com/teremuhamblin/LibreMeshV2/compare) vers `main`, en indiquant clairement les contrôles réellement effectués.

🚫 N’incluez jamais de secrets, de clés privées, de mots de passe Wi-Fi ou de données personnelles dans une contribution.

## 🔐 Sécurité

Ne publiez pas de vulnérabilité exploitable dans une issue ou une discussion publique. Consultez [`SECURITY.md`](SECURITY.md) pour les options de signalement privé et les pratiques de déploiement prudent. 🛡️

## 💬 Communauté

- 💡 [Issues et propositions](https://github.com/teremuhamblin/LibreMeshV2/issues)
- 🔀 [Pull Requests](https://github.com/teremuhamblin/LibreMeshV2/pulls)
- 🗣️ [Discussions](https://github.com/teremuhamblin/LibreMeshV2/discussions)

## ⚖️ Licence

Le dépôt est distribué sous licence [GNU GPL-3.0](LICENSE). OpenWrt et les dépendances éventuelles peuvent relever de licences distinctes ; leurs conditions et attributions devront être conservées avec les composants concernés.

---

<div align="center">

**Libre, communautaire et conçu pour évoluer avec soin.** 💚

*Construisons des réseaux qui relient — sans enfermer.*

</div>
