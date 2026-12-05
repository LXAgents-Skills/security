# lxagents-security

Security best practices for **Python**, **JavaScript/TypeScript**, and **Go**, packaged as a
Claude Code plugin with one Agent Skill.

- **Organization:** `LXAgents-Skills`
- **Repository:** `security`
- **Plugin:** `lxagents-security` (also its own marketplace)
- **Skill:** `security-best-practices`, invoked as `lxagents-security:security-best-practices`

The skill helps an agent write secure-by-default code, flag serious vulnerabilities while it
works, and produce a prioritized security report with fixes. It finds the languages and
frameworks in scope and reads the matching reference guide for each one.

## Install

From the marketplace:

```text
/plugin install lxagents-security --marketplace LXAgents-Skills/security
```

Or from a clone:

```bash
git clone https://github.com/LXAgents-Skills/security
claude --plugin-dir ./security
```

There is nothing to build and nothing to configure. The skill triggers on its own when you
ask for a security review, security best practices, or secure code in a supported stack.

## What is inside

```
.claude-plugin/
  plugin.json                     plugin name, version, description
  marketplace.json                the one-plugin marketplace
skills/security-best-practices/
  SKILL.md                        the workflow and the routing table into references/
  LICENSE.txt                     Apache-2.0, from the upstream package
  references/
    golang-general-backend-security.md
    javascript-express-web-server-security.md
    javascript-general-web-frontend-security.md
    javascript-jquery-web-frontend-security.md
    javascript-typescript-nextjs-web-server-security.md
    javascript-typescript-react-web-frontend-security.md
    javascript-typescript-vue-web-frontend-security.md
    python-django-web-server-security.md
    python-fastapi-web-server-security.md
    python-flask-web-server-security.md
scripts/validate.sh               checks the manifests, the skill, and the agent docs
```

## Validate

```bash
./scripts/validate.sh
claude plugin validate .
```

## Documentation

- [`wiki/information/overview.md`](wiki/information/overview.md): what this project is.
- [`wiki/information/architecture.md`](wiki/information/architecture.md): how the plugin and
  the skill fit together.
- [`wiki/environments/setup.md`](wiki/environments/setup.md): installing, updating, and
  validating.
- [`wiki/logs/`](wiki/logs/): release notes. Versions up to 2.0.5 describe the former Skill
  MCP server.

## Working with agents

Start at [`AGENTS.md`](AGENTS.md).

## License

MIT for the repository: see [`LICENSE`](LICENSE).

The material under `skills/security-best-practices/` is Apache-2.0, redistributed from the
upstream `security-best-practices` package with its licence text intact: see
[`skills/security-best-practices/LICENSE.txt`](skills/security-best-practices/LICENSE.txt).
