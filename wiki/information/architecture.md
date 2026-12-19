# Architecture

The repository has no code that runs. It is a set of files that Claude Code reads as a
plugin.

```
.claude-plugin/plugin.json        the plugin: name lxagents-security, version, description
.claude-plugin/marketplace.json   the marketplace: one entry, source "./"
skills/security-best-practices/   the security skill
skills/auto/                      index of every skill, printed at session start
  SKILL.md                        frontmatter (name, description), workflow, routing table
  references/*.md                 one guide per language and framework
  LICENSE.txt                     Apache-2.0 for the guides
scripts/validate.sh               checks for the manifests, the skill and the agent docs
```

## How a request reaches a guide

1. Claude Code loads the plugin and lists the skill by its `description`, which names the
   languages, frameworks and kinds of request it covers.
2. When a request matches, the agent loads `SKILL.md`.
3. The agent identifies the languages and frameworks in scope and reads only the guides
   whose row in the routing table matches. A Next.js app with a React frontend needs both
   of those guides.

Only `SKILL.md` is loaded when the skill triggers. The guides are read on demand, so a
request pays only for the guides it needs.

## Naming

Guides are named `<language>-<framework>-<stack>-security.md`, or
`<language>-general-<stack>-security.md` for a guide that applies to every framework of that
language.

## Validation

`scripts/validate.sh` checks that both manifests are valid JSON, that every skill folder has
a `SKILL.md` whose `name` equals the folder name in kebab-case, and that its `description`
exists and fits in 1024 characters. It also checks the agent docs under `.agents/`.
`claude plugin validate .` runs Claude Code's own checks.

## Related pages

* [`overview.md`](overview.md): what this project is.
* [`../environments/setup.md`](../environments/setup.md): installing and validating.
