# Contribution à LibreMeshV2

Merci de contribuer à un projet de réseau communautaire libre. Le dépôt est actuellement en phase de fondation : consultez [`Docs/structure.md`](Docs/structure.md) et vérifiez l’état réel du code avant de proposer une fonctionnalité.

## Avant de commencer

- Recherchez les demandes et discussions existantes pour éviter les doublons.
- Pour un changement d’architecture, de protocole de routage, de configuration réseau ou de compatibilité matérielle, ouvrez d’abord une discussion ou une issue décrivant le besoin et les risques.
- N’incluez jamais de secret, de clé privée, de mot de passe Wi-Fi, d’adresse personnelle ou d’autre donnée sensible.
- Ne présentez pas un appareil comme pris en charge sans tests documentés sur le modèle et la version OpenWrt concernés.

## Flux de travail

1. Forkez le dépôt et créez une branche ciblée depuis `main` :

   ```bash
   git switch -c docs/description-courte
   ```

2. Faites des changements limités, expliquez les décisions et mettez à jour la documentation associée.
3. Vérifiez le diff et exécutez les contrôles disponibles :

   ```bash
   make check
   make test
   ```

   Si un contrôle ne peut pas être exécuté, indiquez-le clairement dans la Pull Request. Ne prétendez pas qu’un firmware ou un appareil a été testé si ce n’est pas le cas.

4. Commitez avec un message concis décrivant l’action, puis ouvrez une Pull Request vers `main`.

## Changements touchant au réseau ou au matériel

Toute modification des interfaces, du Wi-Fi, du routage, des règles de pare-feu, de l’accès d’administration ou de la mise à niveau doit inclure :

- la cible OpenWrt et le profil d’appareil concernés ;
- le comportement avant/après et les dépendances ;
- les tests effectués, leurs limites et les appareils réellement utilisés ;
- les risques de perte de connectivité et une voie de récupération vérifiée ;
- les mises à jour documentaires nécessaires.

Ne testez les opérations de flashage que sur un appareil que vous possédez ou que vous êtes autorisé à administrer. Une compilation réussie ne prouve pas qu’une image démarre ou qu’elle convient à un appareil.

## Qualité attendue

- Préférez des changements simples, réversibles et explicites.
- Conservez les conventions et la licence applicables aux fichiers modifiés.
- N’ajoutez pas de dépendance sans expliquer sa nécessité, sa licence et son impact de maintenance.
- Les scripts doivent échouer clairement en cas d’erreur et éviter les actions destructives implicites.
- Les changements de sécurité ou de comportement réseau nécessitent une revue attentive avant fusion.

Les mainteneurs peuvent demander des précisions, des tests ou des changements avant d’accepter une contribution. La participation au projet est soumise au [`CODE_OF_CONDUCT.md`](CODE_OF_CONDUCT.md).
