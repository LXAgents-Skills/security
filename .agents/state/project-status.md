---
name: Project Status
description: Current state of the repository, including implemented capabilities, build and test health, and maturity, as last verified.
tags:
  - agents/state
updated: 2026-12-14
---

# Project Status

> [!abstract] Snapshot
> The repository is the `lxagents-security` Claude Code plugin and marketplace, shipping one skill, `security-best-practices`, with ten reference guides. The Rust Skill MCP server is gone. Version 2.0.6 is the first plugin release.

## Implemented Capabilities

- Skill `security-best-practices`: complete, with a Reference Routing table over ten guides, see [[security-skill]]
- Plugin and marketplace manifests: complete, see [[plugin-layout]]
- Validation script `scripts/validate.sh`: complete, see [Validate the Plugin](../skills/validate-plugin/SKILL.md)

## Build and Test Health

| Check | Command | Last Result | Verified |
|-------|---------|-------------|----------|
| Repository validator | `./scripts/validate.sh` | pass, `OK: 1 skill(s) valid` | 2026-12-04 |
| Plugin validator | `claude plugin validate .` | pass with one warning (no icon) | 2026-12-04 |

## Versions and Environment

- Plugin version `2.0.6`, in `.claude-plugin/plugin.json`; release notes in `wiki/logs/2/0/6/CHANGELOG.md`.
- No runtime, no build, no environment variables.

## Last Change

- [[2026-12-14-repository-skill-folders|Move Repository Skills to Skill Folders]]
