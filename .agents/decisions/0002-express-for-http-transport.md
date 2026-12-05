---
name: 0002 Express for the HTTP Transport
description: The Node.js HTTP transport moved from node:http to an express application with the SDK's Host validation mounted natively.
tags:
  - agents/decision
date: 2026-09-29
status: superseded
related:
  - "[[0004-axum-for-http-transport]]"
  - "[[2026-09-29-express-cluster-migration]]"
---

# 0002 Express for the HTTP Transport

> [!note] Superseded
> Superseded by [[0004-axum-for-http-transport]] on 2026-11-15, and the server itself was removed by [[0005-skill-plugin-replaces-server]].

## Context

The HTTP transport was a `node:http` server with a hand-written body reader, a JSON-RPC error helper, and a response shim that imitated two express methods for the SDK's `hostHeaderValidation`.

## Decision

`src/app.js` built an express application and did not listen; `src/index.js` owned the port. `hostHeaderValidation` was mounted natively and the shim deleted. The `Host` guard stayed off, and announced as off, when `MCP_ALLOWED_HOSTS` was unset. An oversized body and a malformed one both answered 400 / `-32700`.

## Consequences

- `X-Powered-By` was disabled; unknown paths got a JSON-RPC 404 and non-`POST` on `/mcp` a JSON-RPC 405.

## Evidence

- [[2026-09-29-express-cluster-migration]]
