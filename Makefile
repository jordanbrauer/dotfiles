.DEFAULT_GOAL := help
.PHONY: help bootstrap install sync sync-check secrets check-secrets

CLI := janet bin/dotfiles.janet

help: ## Show this help message
	@printf "\033[33mUsage:\033[0m\n  make [target] [arg=\"val\"...]\n\n\033[33mTargets:\033[0m\n"
	@grep -E '^[-a-zA-Z0-9_\.\/]+:.*?## .*$$' $(firstword $(MAKEFILE_LIST)) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[32m%-15s\033[0m %s\n", $$1, $$2}'

bootstrap: ## Fresh machine: install Homebrew + Janet, then janet deps (POSIX sh)
	@sh bin/bootstrap.sh

install: ## Attempt to install dependencies. Typically only used for new computers
	@$(CLI) install

sync: ## Sync all symlinks for the configurations
	@$(CLI) sync

sync-check: ## Preview symlink changes without modifying files
	@$(CLI) sync-check

secrets: ## Prompt for and write untracked secret files (idempotent; SECRETS_FLAGS=--force to overwrite)
	@$(CLI) secrets $(SECRETS_FLAGS)

check-secrets: ## Sweep git history for leaked local secrets before pushing
	@$(CLI) check-secrets
