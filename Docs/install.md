# Installation

> **Aucune image firmware LibreMeshV2 n’est publiée par ce dépôt.** Le projet est en phase de fondation et de conception ; aucun modèle n’est actuellement déclaré stable ou officiellement supporté. Ce document n’est pas une procédure de flashage.

## État actuel

Le dépôt contient la documentation de la cible envisagée, mais ne fournit pas encore de processus de build LibreMeshV2 ni d’artefact installable. Les procédures OpenWrt génériques ne doivent pas être interprétées comme une méthode d’installation de LibreMeshV2.

Pour consulter le dépôt et exécuter les contrôles documentaires disponibles :

```sh
git clone https://github.com/teremuhamblin/LibreMeshV2.git
cd LibreMeshV2
make help
make check
make test
```

Ces commandes ne construisent pas de firmware, ne flashent aucun appareil et ne valident pas de matériel. `make test` indique qu’aucun test firmware n’est configuré à ce stade.

## Conditions préalables à une future installation

Avant qu’une image soit proposée, le projet devra publier et vérifier au minimum :

- la version et la révision OpenWrt utilisées, ainsi que la cible exacte ;
- le modèle précis et le format d’image correspondant (installation initiale ou mise à niveau) ;
- la provenance de l’artefact, sa somme de contrôle et les instructions de vérification ;
- les prérequis, limites connues et étapes de validation après installation ;
- une procédure de sauvegarde et une méthode de récupération éprouvée pour l’appareil.

## Prudence matérielle

Les méthodes d’installation dépendent du modèle, de sa révision matérielle et parfois de son état logiciel. Une image incorrecte peut rendre l’appareil inutilisable ou couper l’accès au réseau. N’utilisez pas une image non vérifiée, ne transposez pas une procédure d’un autre modèle et ne testez une opération de flashage que sur un appareil que vous possédez ou êtes autorisé à administrer.

Consultez [Prise en charge des appareils](./device-support.md), [Mise à niveau et récupération](./upgrade-and-recovery.md) et la [politique de sécurité](../SECURITY.md) avant tout déploiement futur.
