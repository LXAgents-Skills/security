---
name: 2026-12-04 Skill Repository Conversion
description: Task record for converting this repository from a Rust Skill MCP server into the lxagents-security Claude Code plugin with one Agent Skill, and releasing 2.0.6.
tags:
  - agents/history
  - area/plugin
date: 2026-12-04
related:
  - "[[open-work]]"
---

# 2026-12-04 Skill Repository Conversion

## Summary

Replaces the Rust Skill MCP server with a Claude Code plugin, `lxagents-security`, that is also its own one-plugin marketplace and ships the security guides as one Agent Skill under `skills/`. The agent docs move to the agents-memory layout. This entry is the task record: task 1 creates it, and each later task appends its own section in the same commit as its work.

## Tasks

| # | Task | Branch | PR |
|---|------|--------|----|
| 1 | Record the plan and the minimal memory skeleton | `plan/skill-repo` | #29 |
| 2 | Remove the Rust server, Docker and tests; move `content/` into `skills/`; add `.claude-plugin/` and `scripts/validate.sh` | `refactor/skill-repo` | #30 |
| 3 | Convert `AGENTS.md` and `.agents/` to the memory layout; rewrite `README.md` and `wiki/` for a skill repository | `docs/agents-memory` | #31 |
| 4 | Release 2.0.6 | `release/2.0.6` | #32 |

Branches stack: task 1 from `master`, task k from task k-1.

## Task Entries

### Task 1 — plan/skill-repo

- Added this record, [[history-index]], and [[open-work]] with the in-flight item.
- Nothing else is converted or deleted yet: the old `.agents/index/`, `.agents/memory/`, `.agents/rules/` and `.agents/wiki/` stay until task 3.

### Task 2 — refactor/skill-repo

- Removed the Rust server and its build: `src/`, `build.rs`, `Cargo.toml`, `Cargo.lock`, `rust-toolchain.toml`, `tests/`, `Dockerfile`, `.dockerignore`.
- Moved `content/` to `skills/security-best-practices/` (`SKILL.md`, `references/`, `LICENSE.txt`) as one skill. The ten reference guides are unchanged.
- Deleted `content/automation.md`. Its per-guide trigger conditions are now the Reference Routing table in `skills/security-best-practices/SKILL.md`, and its general triggers are in that skill's `description`. The frontmatter keeps only `name` and `description`; the upstream `version` and `author` keys were dropped, and `LICENSE.txt` keeps the upstream attribution.
- Added `.claude-plugin/plugin.json` (version `2.0.5`, carried over from `Cargo.toml`), `.claude-plugin/marketplace.json`, and `scripts/validate.sh`.
- `.gitignore` drops `target/`, `coverage/` and `mcps/`; keeps `/.agents/plans/`.
- Verification: `./scripts/validate.sh` prints `OK: 1 skill(s) valid`; `claude plugin validate .` passes with an icon warning and a README install-line advice (README is rewritten in task 3).

### Task 3 — docs/agents-memory

- Rewrote `AGENTS.md` to the agents-memory entry format: frontmatter, summary, map, links, Working Rules. The shared-connector bootstrap, trigger table, routing protocol and discovery-protocol block are removed.
- Deleted `.agents/index/` (six indexes), `.agents/memory/`, `.agents/rules/`, `.agents/wiki/`.
- Rules kept where still true: `repository.md` and `tool-authoring.md` became [[plugin-layout]], [[security-skill]], [Add or Replace a Reference Guide](../../../skills/add-reference-guide/SKILL.md) and [Validate the Plugin](../../../skills/validate-plugin/SKILL.md); `secrets.md` became [[secrets-policy]]. Dropped as server-only: the CLI/server parity rule, the stdout ban, cargo/clippy/unsafe rules, tool-ID derivation and `NAME_OVERRIDES`, the no-argument surface, and the Rust credential-handler contract. `repository-map.md` became the `AGENTS.md` map plus [[plugin-layout]].
- Ten task records became history entries dated from their first commit, listed in [[history-index]].
- Decisions renumbered: [[0001-convention-branches-over-harness-branches]] (accepted), [[0002-express-for-http-transport]], [[0003-http-bearer-token]], [[0004-axum-for-http-transport]] (superseded), and new [[0005-skill-plugin-replaces-server]].
- `repository-state.md` became [[project-status]]; added [[known-issues]], [Cut a Release](../../../skills/cut-release/SKILL.md) and [Maintain Agent Docs](../../../skills/maintain-agent-docs/SKILL.md).
- `README.md`, `wiki/information/overview.md`, `wiki/information/architecture.md` and `wiki/environments/setup.md` rewritten for a skill repository; `wiki/environments/docker.md` and `wiki/environments/env.md` deleted. Released changelogs are unchanged.
- Verification: `./scripts/validate.sh` and `claude plugin validate .` pass; the only warning is [[known-issues#^no-plugin-icon]].

### Task 4 — release/2.0.6

- `.claude-plugin/plugin.json` version `2.0.5` to `2.0.6`, a patch bump as planned; `wiki/logs/2/0/6/CHANGELOG.md` added. No git tag.
- Filled the PR column, removed the in-flight item from [[open-work]], and updated [[project-status]].
- Verification: `./scripts/validate.sh` prints `OK: 1 skill(s) valid`; `claude plugin validate .` passes with the icon warning only.
