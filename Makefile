# LibreMeshV2 — commandes du dépôt

.DEFAULT_GOAL := help
.PHONY: help check test

help: ## Affiche les commandes disponibles
	@awk 'BEGIN {FS = ":.*##"} /^[a-zA-Z_-]+:.*##/ {printf "  make %-12s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

check: ## Vérifie les fichiers essentiels et les espaces du diff
	@git diff --check
	@for file in README.md CONTRIBUTING.md SECURITY.md CODE_OF_CONDUCT.md LICENSE Docs/README.md Docs/structure.md; do \
		if [ ! -f "$$file" ]; then \
			echo "Fichier requis manquant : $$file" >&2; \
			exit 1; \
		fi; \
	done
	@echo "Contrôles de base réussis."

test: check ## Lance les contrôles actuellement disponibles
	@echo "Aucun test firmware n’est configuré pour le moment. Voir Docs/structure.md avant tout test matériel."
