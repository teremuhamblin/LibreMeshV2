# Décisions techniques

Ce répertoire conserve les décisions d’architecture qui influencent durablement les interfaces, les dépendances, la sécurité, le support matériel ou l’exploitation de LibreMeshV2. Les documents sont des ADR (Architecture Decision Records) : ils expliquent le contexte et le raisonnement, sans remplacer la documentation opérationnelle.

## Quand consigner une décision

Créez un ADR lorsqu’un choix est difficile à inverser ou affecte plusieurs composants, par exemple le choix d’un protocole de routage, la stratégie de configuration, le modèle de paquets, les versions OpenWrt ciblées ou le processus de mise à niveau. Les détails d’implémentation locaux et temporaires n’ont pas besoin d’un ADR.

## Format recommandé

Utilisez un nom séquentiel et descriptif, par exemple `0001-choix-du-protocole-de-routage.md`, avec les sections suivantes :

```markdown
# ADR-NNNN : Titre

- Statut : proposé | accepté | remplacé | rejeté
- Date : AAAA-MM-JJ

## Contexte
Quel besoin et quelles contraintes motivent cette décision ?

## Décision
Quel choix est retenu, et dans quel périmètre ?

## Options considérées
Quelles alternatives ont été évaluées et pourquoi ne sont-elles pas retenues ?

## Conséquences
Quels sont les impacts, risques, coûts de maintenance et validations nécessaires ?
```

Un ADR accepté doit être mis à jour lorsqu’il est remplacé, plutôt que réécrit silencieusement. Référencez les décisions concernées depuis l’architecture, les guides opérateur et les changements qui les mettent en œuvre.

## État actuel

Aucun ADR n’est encore enregistré. Les choix mentionnés dans [Structure cible](../structure.md) restent des exigences ou pistes de conception tant qu’ils ne sont pas explicitement décidés et validés.
