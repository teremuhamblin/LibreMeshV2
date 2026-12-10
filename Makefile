# LibreMeshV2 root helpers

.PHONY: help check test

.DEFAULT_GOAL := help

help: ## Affiche les commandes disponibles
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ {printf "  make %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

check: ## Vérifie la cohérence minimale des fichiers suivis
	@git diff --check
	@test -f README.md
	@test -f Docs/structure.md
	@echo "Contrôles de base réussis."

test: check ## Lance les contrôles disponibles dans cette fondation
	@echo "Aucun test firmware n’est configuré pour le moment. Voir Docs/structure.md avant tout test matériel."
