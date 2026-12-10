---
title: ctxlock
date: 2026-12-10 14:54:32 +00:00
tags:
  - SatyamSingh-Git
  - GitHub Actions
draft: false
repo: https://github.com/SatyamSingh-Git/ctxlock
marketplace: https://github.com/marketplace/actions/ctxlock
version: v0.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, ctxlock, is a CI tool designed to monitor and enforce the context shared across multiple coding agents (Claude Code and Codex). It performs various checks, including scanning, linting, budgeting, and diffing to ensure that each agent's behavior aligns with the specified context. The action also provides behavioral checks through probes, dependency graph analysis, and reporting on unit loads, propagation, missed sessions, and outcomes of fixes. It helps catch issues early by analyzing changes to the shared context and ensures consistency across repositories.
---


Version updated for **https://github.com/SatyamSingh-Git/ctxlock** to version **v0.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ctxlock) to find the latest changes.

## Action Summary

This GitHub Action, ctxlock, is a CI tool designed to monitor and enforce the context shared across multiple coding agents (Claude Code and Codex). It performs various checks, including scanning, linting, budgeting, and diffing to ensure that each agent's behavior aligns with the specified context. The action also provides behavioral checks through probes, dependency graph analysis, and reporting on unit loads, propagation, missed sessions, and outcomes of fixes. It helps catch issues early by analyzing changes to the shared context and ensures consistency across repositories.

## What's Changed

ctxlock is still pre-alpha: it runs, it is tested on Linux and Windows, and few people outside the project have used it yet. Issues are very welcome.

This release is on npm (`npx ctxlock`), and the Action's `@v0` runs it.

## Start

```sh
npx ctxlock init --pr
```

This opens one pull request with the workflow and a starting `ctxlock.yaml`, every value commented with where it came from ([init](https://github.com/SatyamSingh-Git/ctxlock/blob/main/the-guide/commands.md#ctxlock-init)).

## New since 0.1.0

- **`ctxlock check <folder-or-git-url>`** says whether a repository or skill someone else wrote is safe to open in an agent: what runs code when it is opened, and what is hidden. It needs no setup and ignores the target's own settings ([check](https://github.com/SatyamSingh-Git/ctxlock/blob/main/the-guide/check.md)).
- **Suppressions with a reason.** A `ctxlock-ignore` comment quiets a quality rule; any rule can be excepted in `ctxlock.yaml` with an owner, a reason and an end date. The safety rules can't be quieted inline, and every suppression shows up as an `L18` finding that quotes its reason ([quieting a finding](https://github.com/SatyamSingh-Git/ctxlock/blob/main/the-guide/rules.md#quieting-a-finding)).
- **Code scanning.** `lint --format sarif` writes SARIF 2.1.0, and the Action's `sarif: 'true'` uploads it, so findings appear as code-scanning alerts ([code scanning](https://github.com/SatyamSingh-Git/ctxlock/blob/main/the-guide/github-action.md#code-scanning)).
- **Safety checks on nine more agents' files**, Copilot, Cursor, Gemini and others: hidden text, and every hook, MCP server and auto-approval in their config ([other agents](https://github.com/SatyamSingh-Git/ctxlock/blob/main/the-guide/other-agents.md)).
- **Honest eval verdicts.** `improved` and `regressed` need a one-sided Fisher p ≤ 0.05; a close result is `uncertain`, flaky probes never gate, and `--extend` gives a close call a second round of runs.

## Limits

- Loading is predicted for Claude Code and Codex only. The other agents get the safety checks, not predictions.
- The behavioral check proves that a context change flips what an agent does, not that it lifts task success.

Apache-2.0.

