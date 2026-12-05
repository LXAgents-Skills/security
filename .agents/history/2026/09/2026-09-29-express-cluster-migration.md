---
name: 2026-09-29 Express Transport and Cluster Workers
description: Replaced the node:http transport with an express application and added node:cluster workers sharing one PORT, released as 1.1.0.
tags:
  - agents/history
  - area/http
date: 2026-09-29
related:
  - "[[0002-express-for-http-transport]]"
---

# 2026-09-29 Express Transport and Cluster Workers

## Summary

Three stacked branches (`chore/express-cluster-plan`, `feat/express-transport`, `feat/cluster-workers`) moved the HTTP transport to express and forked `MCP_CLUSTER_WORKERS` workers onto one port. The published contract did not change. Released as `1.1.0` on 2026-09-30. Converted from the task record `express-cluster-migration` on 2026-12-04.

## Changes

- `src/app.js`: the express application as a pure factory (`POST /mcp`, `GET /healthz`, JSON-RPC 404 and 405, one 400 / `-32700` for oversized and malformed bodies). The `Host` validation shim was deleted; see [[0002-express-for-http-transport]].
- `src/index.js`: a `node:cluster` primary; `MCP_CLUSTER_WORKERS=1` disables forking; workers exit when the primary disconnects.
- `src/cli.js`: an unbalanced backtick in `--help` fixed.

## Verification

- `npm test`: 30 tests before, 34 after task 2, 42 after task 3, all passing.
