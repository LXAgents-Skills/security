---
name: 2026-10-09 Bearer Token on the HTTP Transport
description: Required MCP_AUTH_TOKEN as a bearer token on every HTTP route except GET /healthz, released as the breaking 2.0.0.
tags:
  - agents/history
  - area/http
date: 2026-10-09
related:
  - "[[0003-http-bearer-token]]"
---

# 2026-10-09 Bearer Token on the HTTP Transport

## Summary

The HTTP transport began refusing every request except `GET /healthz` without `Authorization: Bearer` matching `MCP_AUTH_TOKEN`, and refused to start without a token of at least 32 characters. stdio was unchanged. Released as `2.0.0`, approved by the owner. PRs #8, #9, #10 (in the former `LXAgents-MCP` organization), rebase-merged in order. Converted from the task record `http-token-auth` on 2026-12-04.

## Changes

- `src/auth.js` new; `src/app.js` mounted it after the `Host` allow-list and before the body parser; `src/index.js` checked the token in the cluster primary before forking.
- Docs, Dockerfile comments, `wiki/logs/2/0/0/CHANGELOG.md`; decision [[0003-http-bearer-token]].

## Verification

- `npm test`: 42 tests before, 58 after, all passing. Four controls were broken on purpose and the matching tests failed. The Docker image was not built.
