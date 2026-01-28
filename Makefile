SHELL := /bin/sh

SKILL_SRC_DIR := skills
SKILL_OUT_DIR := mindm/skills
SKILL_DIRS := $(sort $(patsubst %/,%,$(dir $(wildcard $(SKILL_SRC_DIR)/*/SKILL.md))))
SKILLS := $(notdir $(SKILL_DIRS))

.PHONY: all package list clean validate checksums

all: package

list:
	@for skill in $(SKILLS); do echo $$skill; done

package:
	@mkdir -p $(SKILL_OUT_DIR)
	@set -e; \
	for skill in $(SKILLS); do \
		out="$(SKILL_OUT_DIR)/$$skill.skill"; \
		rm -f "$$out"; \
		(cd $(SKILL_SRC_DIR) && zip -r -X "../$$out" "$$skill" -x "*.DS_Store" -x "__MACOSX" > /dev/null); \
		echo "Packed $$out"; \
	done

clean:
	@rm -f $(SKILL_OUT_DIR)/*.skill

validate:
	@errors=0; \
	for skill in $(SKILLS); do \
		file="$(SKILL_SRC_DIR)/$$skill/SKILL.md"; \
		if ! grep -q '^name:' "$$file"; then \
			echo "ERROR: $$skill missing 'name' in frontmatter"; errors=1; \
		fi; \
		if ! grep -q '^description:' "$$file"; then \
			echo "ERROR: $$skill missing 'description' in frontmatter"; errors=1; \
		fi; \
		if ! grep -q '^version:' "$$file"; then \
			echo "WARNING: $$skill missing 'version' in frontmatter"; \
		fi; \
	done; \
	if [ $$errors -eq 0 ]; then echo "All skills valid"; else exit 1; fi

checksums:
	@if [ -d "$(SKILL_OUT_DIR)" ] && ls $(SKILL_OUT_DIR)/*.skill 1>/dev/null 2>&1; then \
		cd $(SKILL_OUT_DIR) && shasum -a 256 *.skill; \
	else \
		echo "No skill bundles found. Run 'make package' first."; \
	fi
