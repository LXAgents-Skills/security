---
name: cut-release
description: Procedure for releasing a new version of the lxagents-security plugin - the version bump, the changelog, and the state updates. Use it only when the owner has approved a version.
metadata:
  tags: agents/skill area/release
  updated: "2026-12-04"
---

# Cut a Release

Publishes a new plugin version with its release notes.

## When to Use

- The owner has approved a version. Never change the version without that approval. A release is a patch bump unless the owner asks for more.

## Steps

1. Set `version` in `.claude-plugin/plugin.json`.
2. Add `wiki/logs/{Major}/{Minor}/{Patch}/CHANGELOG.md`: a `# {version}` heading, a `**Released:** {YYYY-MM-DD}` line, a short summary with any steps clients must take, then `## Added`, `## Changed`, and `## Removed` sections as needed. Released changelogs are never edited.
3. Do not create a git tag unless the owner asks for one.
4. Update [[project-status]] and close the item in [[open-work]], and add a history entry.
5. Run [Validate the Plugin](../validate-plugin/SKILL.md).

## Verification

- `python3 -c 'import json; print(json.load(open(".claude-plugin/plugin.json"))["version"])'` prints the new version.
- The new `wiki/logs/` directory matches it.
