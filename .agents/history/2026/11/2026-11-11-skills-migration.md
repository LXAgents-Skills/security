---
name: 2026-11-11 Token-Auth Integration and LXAgents-Skills Migration
description: Merged the stale http-token-auth branches into master and moved the repository and package to the LXAgents-Skills organization and Skill MCP terminology.
tags:
  - agents/history
  - area/repository
date: 2026-11-11
---

# 2026-11-11 Token-Auth Integration and LXAgents-Skills Migration

## Summary

Three stacked branches with no release of their own: the record, the merge of the pre-rebase token-auth branches (history only, no content change), and the rename from `LXAgents-MCP` to `LXAgents-Skills`. The rename shipped in `2.0.1`. Converted from the task record `skills-migration` on 2026-12-04.

## Changes

- `src/tools/` renamed `src/instructions/`; internal names moved from tools to instructions.
- Package renamed `@lxagents-skills/security` in `package.json`, lockfile, README, LICENSE, wiki and repository map. Released changelogs kept their old names.

## Verification

- `npm test`: 58 tests, all passing.
