---
name: 2026-11-11 No Token for Local HTTP
description: Made MCP_AUTH_TOKEN optional when HTTP binds loopback, behind a localhost Host allow-list, released as 2.0.3.
tags:
  - agents/history
  - area/http
date: 2026-11-11
related:
  - "[[0003-http-bearer-token]]"
---

# 2026-11-11 No Token for Local HTTP

## Summary

The owner asked that a local install need no token and a server install need one. Three stacked branches: `plan/local-http-token`, `feat/local-http-token`, `release/2.0.3`. Converted from the task record `local-http-token` on 2026-12-04.

## Changes

- `src/config.js` gained `isLoopback`; the token was required only off loopback, and a set token was always enforced. Local token-free HTTP mounted the SDK's `localhostHostValidation` unless `MCP_ALLOWED_HOSTS` was set.
- `serve --host` flag; `npm run start:http` bound `127.0.0.1`.
- `wiki/logs/2/0/3/CHANGELOG.md`.

## Verification

- `npm test`: 69 tests, all passing.
