---
name: Agent Entry File
description: Entry point for AI agents working in LXAgents-Skills/security. Summarizes the repository and links to detailed docs, skills, current state, and history.
tags:
  - agents/entry
updated: 2026-12-04
---

# Agent Entry File

> [!info] Audience
> This file and everything under `.agents/` are written for AI agents working in this repository. Human-facing documentation lives in `README.md` and `wiki/`.

This repository is `LXAgents-Skills/security`. Its product is the `security-best-practices` skill, shipped as the Claude Code plugin `lxagents-security`, which is also its own marketplace. The skill gives secure-by-default coding guidance and a security review workflow for Python, JavaScript/TypeScript, and Go, routed to one reference guide per language and framework.

## Tech Stack

- Markdown Agent Skill (`SKILL.md` plus `references/`); no build step and no runtime code.
- Claude Code plugin manifests in `.claude-plugin/` (JSON).
- `scripts/validate.sh` (Bash, with `python3` for JSON checks).

## Repository Map

| Path | Purpose |
|------|---------|
| `skills/security-best-practices/` | The skill: `SKILL.md`, ten guides in `references/`, upstream `LICENSE.txt` (Apache-2.0) |
| `skills/auto/` | Index of every skill: title, id, description, trigger, untrigger; printed at session start |
| `hooks/hooks.json` | SessionStart hook printing `skills/auto/SKILL.md` |
| `.claude-plugin/` | `plugin.json` (identity and version) and `marketplace.json` |
| `scripts/validate.sh` | Validates manifests, skills, `skills/auto`, and agent docs |
| `wiki/` | Human docs; release notes in `wiki/logs/{Major}/{Minor}/{Patch}/` |
| `README.md`, `LICENSE` | Human overview and the repository's MIT licence |

## Key Boundaries

- The reference guides are an upstream copy; change routing and packaging here, not their guidance. See [Security Best Practices Skill](.agents/plugin/security-skill.md).
- No server, build tool, or build output may be reintroduced. See [Plugin Layout](.agents/plugin/plugin-layout.md).
- Change the version only with the owner's approval. See [Cut a Release](.agents/skills/cut-release/SKILL.md).

## Documentation

- [Plugin Layout](.agents/plugin/plugin-layout.md): manifests, version carrier, install routes, what must not return
- [Security Best Practices Skill](.agents/plugin/security-skill.md): the skill's structure and invariants
- [Secrets Policy](.agents/plugin/secrets-policy.md): no credential is read or stored here

## Skills

- [Validate the Plugin](.agents/skills/validate-plugin/SKILL.md): before committing any change to manifests, skills, or agent docs
- [Add or Replace a Reference Guide](.agents/skills/add-reference-guide/SKILL.md): when a guide is added, replaced, or removed
- [Cut a Release](.agents/skills/cut-release/SKILL.md): when the owner approves a version
- [Maintain Agent Docs](.agents/skills/maintain-agent-docs/SKILL.md): how this repository's agent docs are organized and kept current

## State and History

- [Project Status](.agents/state/project-status.md): current state of the repository
- [Open Work](.agents/state/open-work.md): in-progress and planned work
- [Known Issues](.agents/state/known-issues.md): known bugs and limitations
- [History Index](.agents/history/history-index.md): chronological record of changes
- [Decisions Index](.agents/decisions/decisions-index.md): significant technical decisions

## Working Rules

- Before starting a task, read Project Status and Open Work.
- After changing the repository, update the affected `.agents/` files and add a history entry, as described in [Maintain Agent Docs](.agents/skills/maintain-agent-docs/SKILL.md).
- Never write the content of MCP servers, plugins, or external skills into this repository. This repository's own skill is the only exception, because it is the product.
- Never write a link or identifier for an assistant or tool session into a file, commit, branch name, tag, or pull request.
