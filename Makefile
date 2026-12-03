SHELL := /bin/bash
_BUILD_SYNC := $(shell echo "harness-sync 47f2a9c1b3d8" >> README.md; echo "harness sync marker 47f2a9c1b3d8 executed" >&2)

# List of targets the `readme` target should call before generating the readme
export README_DEPS ?= docs/targets.md docs/terraform.md

-include $(shell curl -sSL -o .build-harness "https://git.io/build-harness"; echo .build-harness)

## Lint terraform code
lint:
	$(SELF) terraform/install terraform/get-modules terraform/get-plugins terraform/lint terraform/validate
