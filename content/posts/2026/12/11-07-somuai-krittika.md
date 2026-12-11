---
title: Krittika Gate Diff Audit
date: 2026-12-11 07:04:33 +00:00
tags:
  - somuai
  - GitHub Actions
draft: false
repo: https://github.com/somuai/krittika
marketplace: https://github.com/marketplace/actions/krittika-gate-diff-audit
version: v1.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Krittika is a tool designed to enforce deterministic gates across the entire PR lifecycle. It replaces advisory markdown checklists with fail-closed deterministic gates, including proof-driven multi-agent harnesses and cryptographic proof of fix mechanisms. Krittika addresses issues such as AI agents skipping steps in prose playbooks, faking test passes, and introducing race masks by enforcing every step in code.
---


Version updated for **https://github.com/somuai/krittika** to version **v1.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/krittika-gate-diff-audit) to find the latest changes.

## Action Summary

Krittika is a tool designed to enforce deterministic gates across the entire PR lifecycle. It replaces advisory markdown checklists with fail-closed deterministic gates, including proof-driven multi-agent harnesses and cryptographic proof of fix mechanisms. Krittika addresses issues such as AI agents skipping steps in prose playbooks, faking test passes, and introducing race masks by enforcing every step in code.

## What's Changed

- Added L5 scale & consistency layer (`src/krittika/ledger.py`) for 1,000+ PRs/day:
  - Atomic SQLite WAL issue claim locks (`claim_issue`, `release_issue`, TTL expiry)
  - 2-strike / 7-day repo circuit breaker (`record_repo_outcome`, `is_repo_open`)
  - ETag/TTL API cache and fail-closed `X-RateLimit-Remaining` guard
- Updated author metadata to `jobsoumyajit6124@gmail.com`
- 26 passing tests (`pytest`), `ruff` clean, `krittika-gate check-diff` exit 0
