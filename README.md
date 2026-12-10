<!--
##### Vous pouvez aussi le créer en ligne de commande avec la CLI GitHub : ###### mkdir LibreMesh && cd LibreMesh

##### Collez le README ci-dessous dans README.md :
###### git init && git add README.md && git commit -m "Initial commit: README"

###### gh repo create LibreMesh --public --source=. --push
-->

<h1 align="center">LibreMesh</h1>

<p align="center">
  Des réseaux maillés sans fil libres, décentralisés et auto-configurables.
</p>

---

<p align="center">
  <img alt="Licence" src="https://img.shields.io/badge/licence-GPL--3.0-orange">
  <img alt="Statut" src="https://img.shields.io/badge/statut-en%20d%C3%A9veloppement-orange">
  
---
  
  <img alt="PRs" src="https://img.shields.io/badge/PRs-bienvenues-brightgreen">
</p>

---

## Sommaire

- [À propos](#à-propos)
- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Démarrage rapide](#démarrage-rapide)
- [Configuration](#configuration)
- [Feuille de route](#feuille-de-route)
- [Contribuer](#contribuer)
- [Code de conduite](#code-de-conduite)
- [Licence](#licence)
- [Ressources](#ressources)

## À propos

**LibreMesh** regroupe des outils pour déployer des réseaux maillés (*mesh*) libres. Son cœur est un micrologiciel basé sur [OpenWrt](https://openwrt.org/). Il permet de mettre en place simplement des réseaux multi-radio, auto-configurables et polyvalents.

Le projet vise à rendre l'infrastructure de communication accessible aux communautés. Les réseaux communautaires sont indépendants des opérateurs centralisés. Ils restent utiles au quotidien et en situation d'urgence.

## Fonctionnalités

- **Auto-configuration** : les nœuds rejoignent le maillage sans configuration manuelle.
- **Multi-radio** : prise en charge de plusieurs interfaces radio par nœud.
- **Routage maillé** : protocoles dynamiques de type B.A.T.M.A.N. ou OLSR.
- **Basé sur OpenWrt** : large compatibilité matérielle et écosystème de paquets.
- **Décentralisé** : aucun point central de contrôle ou de défaillance.
- **Open source** : code ouvert, modifiable et redistribuable.

## Architecture

```text
┌──────────┐     ┌──────────┐     ┌──────────┐
│  Nœud A  │◄───►│  Nœud B  │◄───►│  Nœud C  │
└────┬─────┘     └────┬─────┘     └────┬─────┘
     │                │                │
  Clients          Clients        Passerelle
  Wi-Fi            Wi-Fi          (Internet)
```

| Composant | Rôle |
|---|---|
| Micrologiciel | Image OpenWrt préconfigurée pour le maillage |
| Paquets | Outils de configuration, de supervision et de routage |
| Scripts | Génération de configuration et déploiement |

## Démarrage rapide

### Prérequis

- Un routeur compatible OpenWrt
- Un poste avec `git` et un accès réseau au routeur
- Des notions de base en réseau (IP, Wi-Fi, SSH)

### Installation

```bash
git clone [https://github.com/](https://github.com/)<votre-utilisateur>/LibreMesh.git
cd LibreMesh
```

### Flashage du routeur

1. Identifiez votre modèle dans la liste du matériel compatible.
2. Téléchargez l'image adaptée.
3. Flashez-la via l'interface du routeur ou en `sysupgrade`.
4. Redémarrez, puis connectez-vous au nœud.

## Configuration

Exemple de paramètres de base :

```ini
# /etc/config/libremesh
config lime 'system'
    option hostname 'lm-nœud-01'

config lime 'network'
    option main_ipv4_address '10.13.0.0/16'
```

Adaptez ces valeurs à votre communauté et à votre plan d'adressage.

## Feuille de route

- [ ] Documentation d'installation complète
- [ ] Liste du matériel testé
- [ ] Interface web de supervision
- [ ] Guide de déploiement communautaire
- [ ] Tests automatisés

## Contribuer

Les contributions sont les bienvenues.

1. Forkez le dépôt.
2. Créez une branche : `git checkout -b feature/ma-fonctionnalite`
3. Committez vos changements : `git commit -m "Ajoute ma fonctionnalité"`
4. Poussez la branche : `git push origin feature/ma-fonctionnalite`
5. Ouvrez une *Pull Request*.

Pour un bug ou une idée, ouvrez une [issue](../../issues).

## Code de conduite

Les participants s'engagent à garder un environnement ouvert, respectueux et bienveillant.

## Licence

Distribué sous licence **GPL-3.0**. Voir le fichier [`LICENSE`](LICENSE).

## Ressources

- [Site officiel de LibreMesh](https://libremesh.org/)
- [OpenWrt](https://openwrt.org/)
- [Freifunk](https://freifunk.net/)
