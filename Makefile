.DEFAULT_GOAL := help

.PHONY: lint
lint: ## Run lint
	npx -y @stoplight/spectral-cli@6.15.0 lint $$(find api -type f -name '*.yaml')

.PHONY: help
help:
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'
