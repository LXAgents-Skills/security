---
name: 2026-11-11 TypeScript Migration
description: Moved src/ and test/ to strict TypeScript compiled to dist/, updated every dependency and cleared npm audit, released as 2.0.4.
tags:
  - agents/history
  - area/server
date: 2026-11-11
---

# 2026-11-11 TypeScript Migration

## Summary

Five stacked branches, PRs #17 to #21: `plan/typescript-migration`, `build/dependencies`, `refactor/typescript`, `docs/typescript`, `release/2.0.4`. Tool IDs, transports, routes, and variables were unchanged; the entry point moved to `dist/index.js`. Converted from the task record `typescript-migration` on 2026-12-04.

## Changes

- Dependencies to latest; `npm audit` from 9 vulnerabilities to 0. `typescript`, `@types/node`, `tsx`, `@types/express` added.
- `tsconfig.json` (ES2022, NodeNext, strict, `src` to `dist`); `dist/` built by `prepare` and ignored by git; two-stage `Dockerfile`.
- `wiki/logs/2/0/4/CHANGELOG.md`.

## Verification

- Typecheck clean; `npm test` 69 of 69; `tools` output byte-identical to the JavaScript server. `docker build` could not run in the sandbox.
