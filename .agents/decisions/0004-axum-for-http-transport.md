---
name: 0004 Axum for the HTTP Transport
description: The Rust server's HTTP transport was axum around rmcp's stateless StreamableHttpService, with the Host, token, and body checks wrapping the whole route table.
tags:
  - agents/decision
date: 2026-11-15
status: superseded
related:
  - "[[2026-11-14-rust-migration]]"
  - "[[0005-skill-plugin-replaces-server]]"
---

# 0004 Axum for the HTTP Transport

> [!note] Superseded
> Superseded by [[0005-skill-plugin-replaces-server]] on 2026-12-04: the Rust server was removed. This record replaced [[0002-express-for-http-transport]].

## Context

The owner asked for every repository to move from TypeScript to Rust on the official MCP Rust SDK (`rmcp`) with `axum`.

## Decision

`POST /mcp` was rmcp's stateless `StreamableHttpService` with JSON responses. The `Host` allow-list, bearer token, and 4 MB JSON body check were axum middleware wrapping the route table as one `fallback_service`, because per-route layers stamped `Allow:` on a 401. rmcp's own `Host` check was disabled. `MCP_CLUSTER_WORKERS` set tokio worker threads instead of forked processes.

## Consequences

- The HTTP behaviour seen by clients was unchanged from 2.0.4.

## Evidence

- [[2026-11-14-rust-migration]]
