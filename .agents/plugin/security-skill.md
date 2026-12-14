---
name: Security Best Practices Skill
description: Structure and invariants of skills/security-best-practices, the repository's product - its SKILL.md, the reference routing table, the ten reference guides, and the upstream licence.
tags:
  - agents/domain
  - area/skill
related:
  - "[[plugin-layout]]"
  - "[Add or Replace a Reference Guide](../skills/add-reference-guide/SKILL.md)"
source-paths:
  - skills/security-best-practices/
updated: 2026-12-04
---

# Security Best Practices Skill

`skills/security-best-practices/` is the product: one Agent Skill that routes a security request to the reference guide for each language and framework in scope.

## Structure

| Path | Role |
|------|------|
| `skills/security-best-practices/SKILL.md` | Frontmatter (`name`, `description`), the workflow, the Reference Routing table, report format, fixes guidance |
| `skills/security-best-practices/references/` | Ten guides named `{language}-{framework}-{stack}-security.md` or `{language}-general-{stack}-security.md`, covering Go, JavaScript/TypeScript (Express, Next.js, React, Vue, jQuery, vanilla frontend) and Python (Django, FastAPI, Flask) |
| `skills/security-best-practices/LICENSE.txt` | Apache-2.0 text from the upstream `security-best-practices` package |

## Rules and Invariants

- `name` in `SKILL.md` equals the folder name, `security-best-practices`, in lowercase kebab-case, at most 64 characters. `scripts/validate.sh` enforces it.
- The `description` is one line, at most 1024 characters, with no angle brackets. It carries the trigger conditions (languages, frameworks, review and secure-coding requests) because nothing else routes to the skill.
- Every file in `references/` has exactly one row in the Reference Routing table of `SKILL.md`, and every row points at an existing file.
- The reference guides and the body of `SKILL.md` outside the routing table are copied from the upstream package. Do not edit their guidance here; a change to it belongs upstream and is copied in.
- The reference files keep their upstream frontmatter (`name`, `description`, `version`, `author`). Only `SKILL.md` frontmatter is limited to `name` and `description`.
- Keep `LICENSE.txt` beside the skill. The guides are Apache-2.0; the repository is MIT.

## Related

- [Add or Replace a Reference Guide](../skills/add-reference-guide/SKILL.md): procedure for adding or replacing a guide
