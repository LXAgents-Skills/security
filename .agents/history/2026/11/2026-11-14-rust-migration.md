---
name: 2026-11-14 Rust Migration
description: Rewrote the server in Rust on rmcp with axum for HTTP, with content/ embedded at compile time, released as 2.0.5.
tags:
  - agents/history
  - area/server
date: 2026-11-14
related:
  - "[[0004-axum-for-http-transport]]"
---

# 2026-11-14 Rust Migration

## Summary

Five stacked branches, PRs #22 to #26, rebase-merged in order: `plan/rust-migration`, `build/cargo`, `refactor/rust`, `docs/rust`, `release/2.0.5`. Every tool ID, description, served byte, CLI command, variable, and HTTP refusal was preserved. Converted from the task record `rust-migration` on 2026-12-04.

## Changes

- `Cargo.toml`, `Cargo.lock`, `rust-toolchain.toml`, `build.rs` embedding `content/**/*.md`; library modules under `src/` and two binaries.
- The TypeScript tree, `package.json`, lockfile and `tsconfig.json` removed; `Dockerfile` rebuilt on `rust:1-slim-bookworm` and `debian:bookworm-slim`.
- Decision [[0004-axum-for-http-transport]]; `wiki/logs/2/0/5/CHANGELOG.md`.

## Verification

- `cargo test`: 78 tests (24 unit, 14 surface, 40 HTTP); clippy with `-D warnings` and `cargo fmt --check` clean. `docker build` could not run: no Docker daemon.

## Follow-ups

- The whole server was removed in [[2026-12-04-skill-repo-conversion]].
