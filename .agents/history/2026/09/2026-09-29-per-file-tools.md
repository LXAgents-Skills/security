---
name: 2026-09-29 Per-File Tool Surface
description: Replaced the single path-taking security_instruction tool with one argument-free tool per file in content/, released as 1.0.0.
tags:
  - agents/history
  - area/server
date: 2026-09-29
---

# 2026-09-29 Per-File Tool Surface

## Summary

The `security_instruction` tool took a `path` into `content/`. It was replaced by a surface derived from the set at boot: one tool per Markdown file, named after the file, no argument anywhere (eleven tools). Released as `1.0.0`. Converted from the task record `per-file-tools` on 2026-12-04.

## Changes

- `src/tools/from-content.js` generated the tools; `src/tools/security-instruction.js` and `src/content.js` were deleted.
- `test/server.test.js` and `test/http.test.js` rewritten: bijection between files and tools, derivation, no input schema, byte-identical text, `LICENSE.txt` not served.
- `package.json` `1.0.0`, `wiki/logs/1/0/0/CHANGELOG.md`, docs and rules updated. `zod` kept at the owner's decision.

## Verification

- `npm test`: 30 tests, 29 pass, 1 skipped (Windows signal test); one timing-sensitive HTTP test flaked in 2 of 8 full runs.

## Follow-ups

- Open at the time: `SKILL.md` did not enumerate its ten references. Resolved by the Reference Routing table added in [[2026-12-04-skill-repo-conversion]].
