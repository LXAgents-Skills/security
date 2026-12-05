---
name: 0003 HTTP Transport Requires a Bearer Token
description: The HTTP transport required a bearer token from MCP_AUTH_TOKEN and refused to start without one; stdio needed none.
tags:
  - agents/decision
date: 2026-10-09
status: superseded
related:
  - "[[2026-10-09-http-token-auth]]"
  - "[[0005-skill-plugin-replaces-server]]"
---

# 0003 HTTP Transport Requires a Bearer Token

> [!note] Superseded
> Superseded by [[0005-skill-plugin-replaces-server]] on 2026-12-04: there is no HTTP transport and no token.

## Context

The owner wanted a deployed instance to serve only callers it had issued a token to. The set itself is public, so the token gated the service, not the text.

## Decision

Every HTTP route except `GET /healthz` required `Authorization: Bearer` matching `MCP_AUTH_TOKEN` (at least 32 characters), compared in constant time, and the process refused to start without it. stdio never read it. Release 2.0.3 later waived the token for loopback binds behind a localhost `Host` allow-list ([[2026-11-11-local-http-token]]).

## Consequences

- Breaking for deployed instances in 2.0.0. Known limits: one shared token, no TLS, no rate limiting, no OAuth.

## Evidence

- [[2026-10-09-http-token-auth]]
