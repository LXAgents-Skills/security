---
name: 2026-11-11 Automation Hub and Prefixed Tool IDs
description: Added content/automation.md as the routing hub and prefixed every tool ID with lxagents_skills_security_, released as 2.0.2.
tags:
  - agents/history
  - area/server
date: 2026-11-11
---

# 2026-11-11 Automation Hub and Prefixed Tool IDs

## Summary

Four stacked branches: `plan/automation-hub`, `feat/automation-hub`, `feat/prefixed-tool-ids`, `release/2.0.2`. The hub listed every other tool with the condition that activated it. Converted from the task record `automation-hub` on 2026-12-04.

## Changes

- `content/automation.md` new, with a test that the hub and the served names agree.
- Tool IDs became `lxagents_skills_security_{base}`. The owner chose to keep every ID within 64 characters by shortening only the base name: `javascript_general` to `js_general` and `javascript_typescript` to `js_ts` (Next.js, React, Vue).
- `package.json` `2.0.2`, `wiki/logs/2/0/2/CHANGELOG.md` with the rename table. No git tag.

## Verification

- `npm test`: 64 tests, all passing.

## Follow-ups

- The hub and the tool IDs were removed in [[2026-12-04-skill-repo-conversion]]; the hub's conditions live on in the skill's Reference Routing table.
