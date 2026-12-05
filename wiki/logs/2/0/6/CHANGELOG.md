# 2.0.6

**Released:** 2026-12-04

`lxagents-security` is now a Claude Code plugin with one Agent Skill, `security-best-practices`,
instead of a Skill MCP server. The guidance is the same ten reference guides; there is no
server, binary, build, container image or environment variable any more.

**Clients must:** remove any MCP registration of `lxagents-security-server` (stdio) or of a
deployed `/mcp` URL, then install the plugin:

```text
/plugin install lxagents-security --marketplace LXAgents-Skills/security
```

or clone the repository and run `claude --plugin-dir <clone>`. The former per-file tool names
no longer exist; the skill is `lxagents-security:security-best-practices`.

## Added

- **`.claude-plugin/plugin.json`** and **`.claude-plugin/marketplace.json`**: the plugin and
  its one-plugin marketplace. `plugin.json` now carries the version.
- **`skills/security-best-practices/`**: `SKILL.md`, `references/` and `LICENSE.txt`, moved
  from `content/`. `SKILL.md` gains a Reference Routing table that maps each language and
  framework to its guide, and a description that carries the trigger conditions.
- **`scripts/validate.sh`**: checks the manifests, the skill frontmatter and the agent docs.

## Changed

- **Agent docs**: `AGENTS.md` and `.agents/` follow the agents-memory layout (domain docs,
  skills, state, history, decisions). Old task records are history entries; the server
  decisions are marked superseded.
- **Docs**: `README.md`, `wiki/information/overview.md`, `wiki/information/architecture.md`
  and `wiki/environments/setup.md` describe the plugin.

## Removed

- **The Rust server**: `src/`, `build.rs`, `Cargo.toml`, `Cargo.lock`,
  `rust-toolchain.toml` and `tests/`.
- **The container image**: `Dockerfile` and `.dockerignore`.
- **`content/automation.md`**, the routing hub; its conditions live in the skill.
- **`wiki/environments/docker.md`** and **`wiki/environments/env.md`**.
