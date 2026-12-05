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
| 1 | Record the plan and the minimal memory skeleton | `plan/skill-repo` | |
| 2 | Remove the Rust server, Docker and tests; move `content/` into `skills/`; add `.claude-plugin/` and `scripts/validate.sh` | `refactor/skill-repo` | |
| 3 | Convert `AGENTS.md` and `.agents/` to the memory layout; rewrite `README.md` and `wiki/` for a skill repository | `docs/agents-memory` | |
| 4 | Release 2.0.6 | `release/2.0.6` | |

Branches stack: task 1 from `master`, task k from task k-1.

## Task Entries

### Task 1 — plan/skill-repo

- Added this record, [[history-index]], and [[open-work]] with the in-flight item.
- Nothing else is converted or deleted yet: the old `.agents/index/`, `.agents/memory/`, `.agents/rules/` and `.agents/wiki/` stay until task 3.
