PACKAGE_PATH := .

# Usage: make test-01-a
test-%:
	@swift run --package-path "$(PACKAGE_PATH)" task_check "$*"

list-test-commands:
	@for NUMBER in 01 02 03 04 05 06 07 08 09 10; do \
		for LETTER in a b c d; do \
			echo "make test-$$NUMBER-$$LETTER"; \
		done; \
	done
