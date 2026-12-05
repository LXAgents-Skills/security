---
name: Validate the Plugin
description: Checks the plugin manifests, the skill frontmatter, and the agent docs. Use it before every commit that touches .claude-plugin/, skills/, AGENTS.md, or .agents/.
tags:
  - agents/skill
  - area/plugin
related:
  - "[[plugin-layout]]"
updated: 2026-12-04
---

# Validate the Plugin

Confirms that the plugin loads and every agent file is well formed.

## When to Use

- Before committing a change to `.claude-plugin/`, `skills/`, `AGENTS.md`, or `.agents/`.

## Prerequisites

- `bash` and `python3` (used by `scripts/validate.sh` to parse JSON).
- The `claude` CLI, for the plugin validator.

## Steps

1. From the repository root, run the repository validator.
   ```bash
   ./scripts/validate.sh
   ```
2. Run the Claude Code plugin validator.
   ```bash
   claude plugin validate .
   ```
3. Check that no wikilink under `.agents/` points at a missing file.
   ```bash
   grep -rhoE '[[]{2}[^]|#\\]+' .agents | sed 's/^..//' | sort -u
   find .agents -name '*.md' -exec basename {} .md \; | sort -u
   ```

## Verification

- `./scripts/validate.sh` prints `OK: 1 skill(s) valid` and exits 0.
- `claude plugin validate .` ends with `Validation passed`. The only expected warning is the missing plugin icon; see [[known-issues]].
- Every name printed by the first command in step 3 appears in the second.
