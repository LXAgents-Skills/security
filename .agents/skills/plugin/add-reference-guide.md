---
name: Add or Replace a Reference Guide
description: Procedure for adding, replacing, or removing a language or framework guide in the security-best-practices skill. Use it whenever a file under skills/security-best-practices/references/ changes.
tags:
  - agents/skill
  - area/skill
related:
  - "[[security-skill]]"
  - "[[validate-plugin]]"
updated: 2026-12-04
---

# Add or Replace a Reference Guide

Keeps the reference guides, the routing table, and the skill description in step.

## When to Use

- A guide is added, replaced with a newer upstream copy, renamed, or removed.

## Steps

1. Copy the guide from the upstream package into `skills/security-best-practices/references/`, unchanged, named `{language}-{framework}-{stack}-security.md` (or `{language}-general-{stack}-security.md` for a framework-agnostic guide).
2. Add, change, or remove its row in the Reference Routing table in `skills/security-best-practices/SKILL.md`. The row states the condition on the code in scope and links `references/{file}.md`.
3. If the guide adds or removes a language or framework, update the `description` in `skills/security-best-practices/SKILL.md` so it names it, and keep it under 1024 characters with no angle brackets.
4. Update the skill tree in `README.md` and `wiki/information/overview.md` if they list the guide.
5. Run [[validate-plugin]].

## Verification

- Every file in `references/` has one routing row, and every routing link resolves:
  ```bash
  ls skills/security-best-practices/references
  grep -o 'references/[a-z-]*\.md' skills/security-best-practices/SKILL.md | sort -u
  ```
