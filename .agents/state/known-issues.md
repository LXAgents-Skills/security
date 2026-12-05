---
name: Known Issues
description: Known bugs, limitations, and technical debt currently present in the repository.
tags:
  - agents/state
updated: 2026-12-04
---

# Known Issues

## No Plugin Icon ^no-plugin-icon

- **Where:** `.claude-plugin/`
- **Symptom:** `claude plugin validate .` warns `ICON_MISSING`; validation still passes.
- **Workaround:** none needed; adding a square PNG at `.claude-plugin/icon.png` would clear it.
- **Evidence:** [[2026-12-04-skill-repo-conversion]]
