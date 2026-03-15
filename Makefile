BIN_DIR=~/.local/bin

.PHONY: help
help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-30s\033[0m %s\n", $$1, $$2}'

.PHONY: install
install:  ## Copy pyplay to /usr/local/bin set-up workspace directory
	install pyplay $(BIN_DIR)

.PHONY: uninstall
uninstall:  ## Remove binary and workspace directory
	rm -rf ~/.pyplay
	rm $(BIN_DIR)/pyplay
