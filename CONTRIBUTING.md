# Contribuer à LibreMeshV2

Merci de consacrer du temps à LibreMeshV2. Le projet est actuellement en phase de fondation et de conception : avant de proposer une implémentation ou d’annoncer une compatibilité, prenez connaissance de la [structure cible](Docs/structure.md) et de l’état réel du dépôt.

> [!NOTE]
> Une compilation réussie ne signifie pas qu’un firmware démarre, fonctionne en réseau ou peut être récupéré sans risque. Décrivez précisément ce que vous avez réellement vérifié.

## Avant de commencer

- Consultez les [issues](https://github.com/teremuhamblin/LibreMeshV2/issues), les [Pull Requests](https://github.com/teremuhamblin/LibreMeshV2/pulls) et les [discussions](https://github.com/teremuhamblin/LibreMeshV2/discussions) pour repérer les travaux similaires.
- Pour une proposition qui modifie l’architecture, le routage, la configuration réseau ou la compatibilité matérielle, présentez d’abord le besoin et les risques dans une discussion ou une issue.
- Ne placez jamais dans Git des secrets, clés privées, mots de passe Wi-Fi, données personnelles ou identifiants d’accès.
- N’annoncez pas un appareil comme pris en charge sans tests documentés portant sur le modèle exact et la version OpenWrt concernée.
- Les contributions doivent respecter le [Code de conduite](CODE_OF_CONDUCT.md) et la [politique de sécurité](SECURITY.md).

## Parcours de contribution

1. Forkez le dépôt, puis clonez votre fork :

   ```bash
   git clone https://github.com/<votre-compte>/LibreMeshV2.git
   cd LibreMeshV2
   ```

2. Créez une branche décrivant le changement :

   ```bash
   git switch -c docs/description-courte
   ```

3. Effectuez des changements ciblés. Mettez à jour la documentation concernée et expliquez les décisions qui influencent le comportement ou la maintenance.
4. Vérifiez le diff et exécutez les contrôles disponibles :

   ```bash
   make check
   make test
   ```

   Ces commandes contrôlent actuellement la cohérence minimale du dépôt ; elles ne compilent pas de firmware et ne valident pas de matériel.
5. Commitez avec un message concis, poussez votre branche et ouvrez une [Pull Request vers `main`](https://github.com/teremuhamblin/LibreMeshV2/compare).
6. Dans la description de la Pull Request, indiquez le contexte, les fichiers concernés, les vérifications effectuées et les limites connues. Si un contrôle n’a pas pu être exécuté, précisez-le.

## Modifications réseau, matériel ou mise à niveau

Toute proposition touchant aux interfaces, au Wi-Fi, au routage, au pare-feu, à l’administration, au flashage ou au processus de mise à niveau doit fournir, selon le cas :

- la cible OpenWrt, sa version et le profil d’appareil exacts ;
- le comportement avant et après le changement, ainsi que ses dépendances ;
- les tests réalisés, leur environnement, leurs résultats et leurs limites ;
- les risques de perte de connectivité et une voie de récupération adaptée au modèle ;
- les mises à jour de documentation, de sécurité et de compatibilité nécessaires.

Ne testez une opération de flashage que sur un appareil que vous possédez ou que vous êtes autorisé à administrer. N’exposez jamais un équipement de production à un changement non validé.

## Qualité attendue

- Privilégiez les changements simples, explicites, réversibles et testables.
- Respectez les conventions du dépôt et conservez les mentions de licence applicables.
- Justifiez toute nouvelle dépendance, sa licence et son impact de maintenance.
- Faites échouer clairement les scripts en cas d’erreur et évitez les actions destructives implicites.
- N’introduisez aucun secret ni donnée sensible dans le code, les exemples ou les journaux.
- Faites relire avec attention tout changement de sécurité ou de comportement réseau.

Les mainteneurs peuvent demander des précisions, des tests ou des changements avant d’accepter une contribution. Merci de contribuer à un projet communautaire documenté, prudent et accueillant.
