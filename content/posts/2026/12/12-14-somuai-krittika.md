---
title: Krittika Gate Diff Audit
date: 2026-12-12 14:59:28 +00:00
tags:
  - somuai
  - GitHub Actions
draft: false
repo: https://github.com/somuai/krittika
marketplace: https://github.com/marketplace/actions/krittika-gate-diff-audit
version: v1.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Krittika is an AI-driven automated tool designed to enforce deterministic gates across the PR lifecycle by integrating with Codex agents and GitHub Actions. It addresses issues such as missing steps in prose playbooks, fake test passes, and competing PRs by enforcing every step in code through various checks, including AST call-graph analysis, blast-radius budgeting, cryptographic proof of fix, and full-file AST inspection. Krittika also provides features like a SQLite WAL ledger for tracking and enforcing resource usage limits, and an idempotent pre-push hook to enforce `krittika-gate` before commits are pushed.
---


Version updated for **https://github.com/somuai/krittika** to version **v1.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/krittika-gate-diff-audit) to find the latest changes.

## Action Summary

Krittika is an AI-driven automated tool designed to enforce deterministic gates across the PR lifecycle by integrating with Codex agents and GitHub Actions. It addresses issues such as missing steps in prose playbooks, fake test passes, and competing PRs by enforcing every step in code through various checks, including AST call-graph analysis, blast-radius budgeting, cryptographic proof of fix, and full-file AST inspection. Krittika also provides features like a SQLite WAL ledger for tracking and enforcing resource usage limits, and an idempotent pre-push hook to enforce `krittika-gate` before commits are pushed.

## What's Changed

Startup Q&A, Performance Playbooks & Continuous Feedback Release:
- `krittika setup` & `krittika feedback` backed by SQLite `user_profiles` and `feedback_events` tables
- New `krittika-onboard` skill (14 total skills) enforcing 6 critical startup questions (identity, blast-radius budget, performance/latency constraints, proof command, env/proxy rules, and feedback loop)
- Performance-grounded L5 playbooks (`krittika-principles`, `krittika-blast-radius`, `krittika`) enforcing O(n)/memory/hot-path I/O discipline
