# Agent Notes

## Key Rules

- Source of truth is `skills/`. Do not edit `mindm/skills/*.skill` by hand.
- After any skill change, run `make package` to regenerate bundles.
- Use `make list` to verify which skills will be packaged.
- Keep skill folders lean (SKILL.md plus needed references/assets only).

## Build Commands

```bash
make package     # Build all skill bundles
make list        # List available skills
make validate    # Validate skill definitions
make checksums   # Generate SHA256 checksums
make clean       # Remove packaged bundles
```

Packaging uses `zip -r -X` for stable bundles and excludes `*.DS_Store` and `__MACOSX`.

## Adding a Skill

1. Create a folder at `skills/<name>/` with `SKILL.md`
2. Add optional assets or references under that folder
3. Run `make validate` to check the skill definition
4. Run `make package` to generate `mindm/skills/<name>.skill`

## SKILL.md Format

Each skill requires a `SKILL.md` with YAML frontmatter:

```yaml
---
name: my-skill
description: One-line description of what the skill does.
version: 1.0.0
requires:
  - package-name
platforms:
  - macos
  - windows
---

# Skill Title

Markdown content with usage instructions...
```

Required fields: `name`, `description`
Recommended fields: `version`, `requires`, `platforms`

## Directory Structure

```
skills/              # Source skill definitions (editable)
  mindm-mindmap/
    SKILL.md
    references/
  mindm-export/
    SKILL.md
    references/
mindm/skills/        # Packaged .skill bundles (generated)
```
