---
name: Secrets Policy
description: States that nothing in this repository reads or needs a credential, and how secrets are kept out of it.
tags:
  - agents/domain
  - area/security
related:
  - "[[plugin-layout]]"
source-paths:
  - .gitignore
updated: 2026-12-04
---

# Secrets Policy

No file in this repository reads, stores, or needs a credential. The skill is static Markdown and reaches no external service.

## Rules and Invariants

- Never write a token, key, password, or credential into any file, test fixture, wiki page, commit, or pull request.
- `.env` is ignored by `.gitignore` and stays ignored.
- If a future skill needs a credential, refer to it only by environment variable name and where it is configured, and record that choice as a decision.
