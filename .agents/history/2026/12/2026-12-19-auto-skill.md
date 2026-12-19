---
name: Add the auto Skill and Make Skills Independent
description: Change record for the auto index skill printed at session start and for skills that no longer name other skills.
tags:
  - agents/history
updated: 2026-12-19
---

# Add the auto Skill and Make Skills Independent

## Summary

The owner asked for an `auto` skill in every skill repository that lists every skill with title, id, description, trigger, and untrigger; for the session hook to print it; and for every skill to stand alone.

## Plan

| # | Title | Branch | PR |
|---|-------|--------|----|
| 1 | Add `auto`, print it at session start, make skills independent | `feat/auto-skill` | |

## Changes

- Added `skills/auto/SKILL.md`; `hooks/hooks.json` now prints it.
- No skill other than `auto` names another skill; `scripts/validate.sh` checks that `auto` matches each skill and that no other skill names one.
- The `security-best-practices` skill already named no other skill and is unchanged.
- Added `hooks/hooks.json`: this plugin had no hook before.
- Updated `AGENTS.md` and [[plugin-layout]].
- No version change.
