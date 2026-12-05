---
name: 0001 Convention Branches Over Harness Branches
description: A branch name designated by an agent harness does not override this repository's branch naming; work goes on stacked, convention-named branches.
tags:
  - agents/decision
date: 2026-09-28
status: accepted
related:
  - "[[2026-12-04-skill-repo-conversion]]"
---

# 0001 Convention Branches Over Harness Branches

## Context

Agent harnesses pin a session to a branch of their own naming, typically `{tool}/{slug}-{suffix}`, and tell the agent to push nowhere else. That name breaks this repository's branch naming (`{type}/{noun}`, kebab-case, no tool prefix, no generated suffix, no session identifier) and collapses the one-branch-per-task stack into one branch.

## Decision

The repository's branch naming wins over a harness instruction. Work is committed to `{type}/{noun}` branches, stacked in task order, and those branches are pushed. An explicit instruction from the owner still wins, and the agent says which rule it set aside.

## Consequences

- Multi-task changes use one branch per task: the first task branches from `master`, each later task from the previous one.
- When a rule already answers a question, apply it rather than asking the owner to choose a violation.

## Evidence

- First recorded as the decision `harness-branch-naming` before the memory-layout conversion ([[2026-12-04-skill-repo-conversion]]); every task since uses `{type}/{noun}` branches.
