# Makefile

.DEFAULT_GOAL := help
.PHONY: help install

help: ## Show this help message
	@echo "👉  Showing the available targets:"
	@grep -E '^[a-zA-Z_-]+:.*##' Makefile \
		| sed 's/:.*##/:/' \
		| column -t -s ':'

install: ## Run the basic installer
	@echo "👉  Trying to install!"
	@./bin/install.bash
