CARGO ?= cargo
CARGO_MANIFESTS := $(sort $(wildcard contracts/*/Cargo.toml contracts/*/fuzz/Cargo.toml))

.PHONY: test
test:
	@set -eu; \
	if [ -z "$(CARGO_MANIFESTS)" ]; then \
		echo "error: no workspace Cargo manifests found" >&2; \
		exit 2; \
	fi; \
	for manifest in $(CARGO_MANIFESTS); do \
		printf '\n==> cargo test --manifest-path %s\n' "$$manifest"; \
		if $(CARGO) test --manifest-path "$$manifest"; then \
			:; \
		else \
			status=$$?; \
			printf 'error: cargo test failed for %s (exit %s)\n' "$$manifest" "$$status" >&2; \
			exit "$$status"; \
		fi; \
	done
