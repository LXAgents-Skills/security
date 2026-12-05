---
name: 2026-11-11 Code Structure Cleanup
description: A targeted structural cleanup of the Node.js server - CLI help gap, one JSON-RPC error envelope, one config reader, entry point split - released as 2.0.1.
tags:
  - agents/history
  - area/server
date: 2026-11-11
---

# 2026-11-11 Code Structure Cleanup

## Summary

Six stacked branches with no behaviour change: `plan/code-optimization`, `fix/cli-help-token`, `refactor/rpc-error`, `refactor/config`, `refactor/http-entry`, `release/2.0.1`. The release also shipped the LXAgents-Skills migration. Converted from the task record `code-optimization` on 2026-12-04.

## Changes

- `--help` listed `MCP_AUTH_TOKEN`, with a test that every read variable is documented.
- `src/http/rpc-error.js`: one JSON-RPC error envelope. `src/config.js`: one frozen configuration object.
- `src/index.js` split into `src/run.js`, `src/stdio.js`, `src/http/primary.js`, `src/http/worker.js`.
- `package.json` `2.0.1`, `wiki/logs/2/0/1/CHANGELOG.md`. No git tag.

## Verification

- `npm test`: 63 tests, all passing; HTTP with two workers, the 401, drain, and stdio `tools/list` checked by hand.
