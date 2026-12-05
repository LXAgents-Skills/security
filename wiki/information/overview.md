# Overview

`lxagents-security` is a Claude Code plugin that ships one Agent Skill,
`security-best-practices`. It carries security guidance for Python, JavaScript/TypeScript,
and Go, and tells the agent how to use it.

## What the skill does

The skill works in three modes:

1. **Secure by default.** While writing new code, follow the guides for the stack in use.
2. **Passive detection.** While working on something else, flag critical vulnerabilities.
3. **Security report.** On request, write a prioritized report with numbered findings, then
   offer fixes one finding at a time.

It first identifies every language and framework in scope, then reads the matching guides
from its routing table. A general guide for a language is read before its framework guide.

## Coverage

| Language | Guides |
|---|---|
| Go | standard library and `net/http` backends |
| JavaScript/TypeScript, server | Express, Next.js |
| JavaScript/TypeScript, browser | vanilla frontend, jQuery, React, Vue |
| Python | Django, FastAPI, Flask |

## How it is delivered

The repository is a plugin and its own marketplace, so it installs with one command, or by
cloning it and pointing Claude Code at the clone. The skill is plain Markdown in the open
Agent Skills format, so other agents that read `SKILL.md` folders can use it as well.

Until version 2.0.5 this repository was a Skill MCP server that served each file as a tool.
Version 2.0.6 replaced it with the plugin; the release notes in `wiki/logs/` keep the history.

## Related pages

* [`architecture.md`](architecture.md): how the pieces fit together.
* [`../environments/setup.md`](../environments/setup.md): installing and validating.
