---
name: Move Repository Skills to Skill Folders
description: Change record for converting this repository's .agents/skills/ procedures to one skill folder each.
tags:
  - agents/history
updated: 2026-12-14
---

# Move Repository Skills to Skill Folders

## Summary

The owner asked that every repository's `.agents/skills/` hold real skill folders, specific to that repository and read only when named. The layout comes from the `repository-skills` skill (plugin `lxagents-shared-instruction` 6.0.9) and the `agents-memory` skill (plugin `lxagents-memory` 0.1.1). Part of a coordinated change across the LXAgents-Skills repositories.

## Changes

- Moved `.agents/skills/{group}/{name}.md` to `.agents/skills/{name}/SKILL.md`, with skill frontmatter (`name`, `description`, `metadata`): `add-reference-guide`, `cut-release`, `maintain-agent-docs`, `validate-plugin`. Each is one procedure that only works in this repository.
- Links to them in `AGENTS.md` and `.agents/**` now use relative paths.
- `scripts/validate.sh` exempts `SKILL.md` from the unique-file-name check.
- The maintenance skill's folder map and link rule describe the new layout.

## Verification

- `scripts/validate.sh`: pass.
