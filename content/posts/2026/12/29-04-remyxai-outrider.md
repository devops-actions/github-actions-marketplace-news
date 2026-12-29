---
title: Remyx Outrider
date: 2026-12-29 04:19:22 +00:00
tags:
  - remyxai
  - GitHub Actions
draft: false
repo: https://github.com/remyxai/outrider
marketplace: https://github.com/marketplace/actions/remyx-outrider
version: v1.9.3
dependentsNumber: "2"
actionType: Composite
actionSummary: |
  Outrider is a GitHub Action that automates the discovery, implementation, validation, and decision-making process for adding new features or changes to a repository. It uses AI models like Anthropic Opus and z.ai GLM-5.2 to prioritize and suggest suitable changes based on a user's research interests, search queries, pinned arXiv papers, or brief descriptions of desired features. The action creates draft pull requests that include the necessary implementation, tests, license information, and a summary of what was included and excluded, making it easier for maintainers to review and validate proposed changes.
---


Version updated for **https://github.com/remyxai/outrider** to version **v1.9.3**.

- This action is used across all versions by **2** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/remyx-outrider) to find the latest changes.

## Action Summary

Outrider is a GitHub Action that automates the discovery, implementation, validation, and decision-making process for adding new features or changes to a repository. It uses AI models like Anthropic Opus and z.ai GLM-5.2 to prioritize and suggest suitable changes based on a user's research interests, search queries, pinned arXiv papers, or brief descriptions of desired features. The action creates draft pull requests that include the necessary implementation, tests, license information, and a summary of what was included and excluded, making it easier for maintainers to review and validate proposed changes.

## What's Changed

Producer half of the dispatch-correlation contract (consumer: remyxai-cli#58):

- `client-ref` dispatch input echoed verbatim to outputs, telemetry, and the execution receipt (the dispatch API returns no run id; polling `gh run list` could bind to a stale run)
- `branch`/`base_sha`/`head_sha`/`github_run_id`/`github_run_attempt` outputs — immutable candidate identity
- scope integrity: deletions always flagged pre-publication; optional ```scope fenced block in briefs → SCOPE.txt manifest; complete committed-diff review vs the pinned base; could-not-inspect is never reported as clean
- executed ≠ verified: `test_invocations_observed` (requested commands, not proof of execution) + per-category gate-denial counts (no command text persisted anywhere; actor-session attribution)
- execution receipt artifact uploaded on every outcome path

Installs upgrading: re-provision (`remyxai outrider init --force`) to pick up the client-ref input + receipt upload; older workflows keep working, and trigger --wait refuses unsupported installs before spending.
