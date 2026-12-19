---
name: Plugin Layout
description: How this repository is packaged as the lxagents-security Claude Code plugin and one-plugin marketplace, which files carry the identity and version, and what must not be reintroduced.
tags:
  - agents/domain
  - area/plugin
related:
  - "[[security-skill]]"
  - "[Validate the Plugin](../skills/validate-plugin/SKILL.md)"
source-paths:
  - .claude-plugin/
  - skills/
  - scripts/validate.sh
  - .gitignore
updated: 2026-12-04
---

# Plugin Layout

The repository is a Claude Code plugin named `lxagents-security` that is also its own marketplace. It has no build step and no runtime code.

## Structure

| Path | Role |
|------|------|
| `.claude-plugin/plugin.json` | Plugin manifest: `name`, `displayName`, `version`, `description`, `author`, `repository`, `license` (`MIT`), `keywords` |
| `.claude-plugin/marketplace.json` | Marketplace manifest named `lxagents-security` with one plugin entry, `source: "./"` |
| `skills/security-best-practices/` | The security skill; see [[security-skill]] |
| `skills/auto/SKILL.md` | Index of every skill with its trigger and untrigger; `scripts/validate.sh` checks it against each skill |
| `hooks/hooks.json` | SessionStart hook that prints `skills/auto/SKILL.md` so every session reads the index |
| `scripts/validate.sh` | Checks the manifests, every `skills/*/SKILL.md`, and the agent docs |
| `wiki/` | Human docs; `wiki/logs/{Major}/{Minor}/{Patch}/CHANGELOG.md` holds release notes |
| `LICENSE` | MIT, for the repository |

## Key Concepts

- The plugin namespaces its skills: clients see `lxagents-security:security-best-practices` and `lxagents-security:auto`. Only `auto` lists skills; no other skill names a skill.
- Install routes documented in `README.md`: `/plugin install lxagents-security --marketplace LXAgents-Skills/security`, or a clone run with `claude --plugin-dir <clone>`.
- `version` in `.claude-plugin/plugin.json` is the only version carrier. `wiki/logs/` holds one directory per released version.

## Rules and Invariants

- Do not reintroduce a server, a build tool, or build output: no `src/`, `Cargo.toml`, `package.json`, `Dockerfile`, or `target/`. The conversion that removed them is [[0005-skill-plugin-replaces-server]].
- Keep `name` in both manifests equal to `lxagents-security`.
- Keep `/.agents/plans/` ignored in `.gitignore`; working plans are never committed.
- Change `version` only with the owner's approval; see [Cut a Release](../skills/cut-release/SKILL.md).

## Related

- [[secrets-policy]]: no credential is read or stored here
