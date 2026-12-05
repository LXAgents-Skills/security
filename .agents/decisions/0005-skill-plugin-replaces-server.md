---
name: 0005 Skill Plugin Replaces the Server
description: The repository ships the security guides as one Agent Skill in a Claude Code plugin instead of serving them from a Skill MCP server.
tags:
  - agents/decision
date: 2026-12-04
status: accepted
related:
  - "[[2026-12-04-skill-repo-conversion]]"
  - "[[plugin-layout]]"
  - "[[security-skill]]"
---

# 0005 Skill Plugin Replaces the Server

## Context

The repository was a Rust Skill MCP server that published each file in `content/` as a tool, with an `automation.md` hub routing between them. `content/` already was an Agent Skill: a `SKILL.md` that routes to `references/` by language and framework. The organization moved every repository to the agents-memory layout and to plugins of Agent Skills.

## Decision

- Remove the server, its build, tests, and container image.
- Ship one skill, `skills/security-best-practices/`, keeping the upstream skill name. Its `references/` and `LICENSE.txt` sit beside `SKILL.md`. One skill rather than one per guide, because `SKILL.md` already routes to the references.
- Fold the hub's per-guide conditions into a Reference Routing table in `SKILL.md`, and its general trigger into the skill `description`. Delete `automation.md`.
- Package the repository as the `lxagents-security` plugin and its own marketplace; `.claude-plugin/plugin.json` carries the version.

## Consequences

- Supersedes [[0003-http-bearer-token]] and [[0004-axum-for-http-transport]].
- There is no build, no runtime, no environment variable, and no tool ID. The former `lxagents_skills_security_*` names no longer exist; clients use the skill `lxagents-security:security-best-practices`.
- Validation is `scripts/validate.sh` and `claude plugin validate .`.

## Evidence

- [[2026-12-04-skill-repo-conversion]]
