---
name: 2026-09-29 HTTP Transport Configuration and Container Image
description: Configured the existing Streamable HTTP transport (Host allow-list, explicit host binding, drain on shutdown) and added a Dockerfile, with no version change.
tags:
  - agents/history
  - area/http
date: 2026-09-29
---

# 2026-09-29 HTTP Transport Configuration and Container Image

## Summary

Kept and configured the Node.js server's existing Streamable HTTP transport on `POST /mcp` instead of adding SSE, and added a container image. Converted from the task record `http-transport-and-docker` on 2026-12-04.

## Changes

- `HOST` binding (default `0.0.0.0`), `MCP_ALLOWED_HOSTS` `Host` allow-list (off unless set, announced on startup), stderr-only logging, drain on `SIGINT`/`SIGTERM`.
- `npm run start:http` without an env-var prefix.
- `Dockerfile`, `.dockerignore`, `wiki/environments/docker.md`; README and wiki pages updated.

## Verification

- `npm test`: 12 tests before, 29 pass after. `docker build` was not run.

## Follow-ups

- Open at the time: a guard for `0.0.0.0` without an allow-list; two wiki links one level too high to `.agents/rules/secrets.md`. Both are moot since [[2026-12-04-skill-repo-conversion]].
