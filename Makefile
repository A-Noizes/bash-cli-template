SHELL := /bin/bash
PROJECT_ROOT := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

.PHONY: help install test lint

help:
	@echo "Available targets:"
	@echo "  install  - make the main script executable"
	@echo "  test     - run the test harness (tests/run_tests.sh)"
	@echo "  lint     - run shellcheck if available"

install:
	@chmod +x $(PROJECT_ROOT)/bin/template.sh
	@echo "Installed: made bin/template.sh executable"

test:
	@bash $(PROJECT_ROOT)/tests/run_tests.sh

lint:
	@command -v shellcheck >/dev/null 2>&1 || { echo "shellcheck not found, skipping lint"; exit 0; }
	@shellcheck $(PROJECT_ROOT)/bin/*.sh $(PROJECT_ROOT)/lib/*.sh
