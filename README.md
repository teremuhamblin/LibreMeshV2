[![CI](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml/badge.svg)](https://github.com/teremuhamblin/LibreMeshV2/actions/workflows/blank.yml)

# LibreMeshV2


LibreMesh vise à faciliter la création de réseaux maillés communautaires construits sur OpenWrt. Le dépôt définit actuellement une **structure cible v2.0** ; il ne fournit pas encore d’images firmware validées.

## État du projet

- **Phase :** fondation et conception.
- **Compatibilité :** aucun modèle matériel n’est déclaré stable par cette structure seule.
- **Sécurité :** ne flashez pas un routeur à partir d’artefacts non vérifiés et ne configurez pas un équipement de production avec des exemples non adaptés à votre réseau.

Voir [Docs/structure.md](Docs/structure.md) pour l’architecture proposée, le découpage des composants, les exigences de profil et les critères de sortie de LibreMesh 2.0 stable.

## Principes

- OpenWrt reste une dépendance amont, épinglée et buildée séparément.
- Le support est déclaré par modèle exact et par version OpenWrt testée.
- Les changements réseau sont explicites, documentés et accompagnés d’une voie de récupération.
- La compatibilité et le statut stable ne sont annoncés qu’après tests reproductibles.

## Contribution

Les propositions sont bienvenues. Pour les évolutions touchant au routage, aux radios, au pare-feu, à l’accès d’administration ou au flashage, documentez les cibles, les risques et les procédures de récupération. Toute expérimentation sur du matériel doit être faite avec autorisation et en acceptant les risques propres à l’appareil.

## Licence

Consultez [LICENSE](LICENSE). Les composants OpenWrt et les dépendances éventuelles peuvent être soumis à des licences distinctes ; leur attribution devra être conservée dans chaque paquet distribué.
