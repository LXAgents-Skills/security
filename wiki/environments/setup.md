# Setup

There is nothing to build, no runtime, and no environment variable. Installing the plugin
is the whole setup.

## Install from the marketplace

```text
/plugin install lxagents-security --marketplace LXAgents-Skills/security
```

Updates arrive through the marketplace.

## Install from a clone

```bash
git clone https://github.com/LXAgents-Skills/security
claude --plugin-dir ./security
```

Run `git pull` in the clone to update. Claude Code reads the files directly, so a change is
picked up the next time a session starts.

## Check that it loaded

In a session, ask for a security review of a project in a supported stack. The agent should
use the `lxagents-security:security-best-practices` skill and name the guides it read.

## Validate a change

From the repository root:

```bash
./scripts/validate.sh        # needs bash and python3
claude plugin validate .
```

`validate.sh` prints `OK: 1 skill(s) valid` when everything passes. The plugin validator
warns that the plugin has no icon; that warning is expected.

## Moving from the server

Versions up to 2.0.5 were a Skill MCP server. Remove any MCP registration that ran
`lxagents-security-server` (stdio) or pointed at its `/mcp` URL, then install the plugin as
above. The former per-file tool names no longer exist.
