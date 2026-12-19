# Documentation LibreMesh

LibreMeshV2 est en phase de fondation et de conception. Les documents ci-dessous décrivent l’architecture visée et les pratiques à établir ; ils ne constituent ni une image firmware, ni une procédure de flashage prête à l’emploi.

## Architecture et conception

- [Structure cible v2.0](./structure.md) — organisation, principes de sécurité, profils matériels et critères de stabilité.
- [Architecture](./architecture.md) — composants prévus, responsabilités et flux du système.
- [Décisions techniques](./decisions/README.md) — format et suivi des décisions d’architecture.

## Utilisation et exploitation

- [Installation](./install.md) — état actuel et prérequis avant toute installation future.
- [Configuration](./configuration.md) — principes attendus pour une configuration réseau prudente.
- [Prise en charge des appareils](./device-support.md) — niveaux de validation et informations requises pour déclarer un appareil supporté.
- [Exploitation](./operations.md) — contrôles et pratiques d’exploitation à prévoir.
- [Mise à niveau et récupération](./upgrade-and-recovery.md) — exigences de sauvegarde, mise à niveau et récupération propres à chaque appareil.

## Sécurité

- [Sécurité](./security.md) — recommandations spécifiques au projet et signalement des vulnérabilités.
- [Politique de sécurité du dépôt](../SECURITY.md) — procédure de signalement et consignes générales.

Les répertoires et fonctionnalités décrits comme cibles ne sont pas nécessairement implémentés. Les appareils supportés seront publiés uniquement après validation documentée. Ne flashez pas un appareil à partir d’exemples génériques ou d’un artefact dont l’origine et l’intégrité n’ont pas été vérifiées.
