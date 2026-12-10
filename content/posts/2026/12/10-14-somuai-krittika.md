---
title: Krittika Gate Diff Audit
date: 2026-12-10 14:50:11 +00:00
tags:
  - somuai
  - GitHub Actions
draft: false
repo: https://github.com/somuai/krittika
marketplace: https://github.com/marketplace/actions/krittika-gate-diff-audit
version: v1.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Krittika is a powerful tool designed to enforce deterministic, evidence-backed engineering gates across PRs. It uses the L5 architecture with separate orchestration, enforcement, and security evaluation components. The action automates proof-driven checks, verifies negative proofs, and performs CI diff auditing. By providing interactive constellation modes for exploration and design, Krittika aims to enhance collaboration and code quality in open-source projects.
---


Version updated for **https://github.com/somuai/krittika** to version **v1.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/krittika-gate-diff-audit) to find the latest changes.

## Action Summary

Krittika is a powerful tool designed to enforce deterministic, evidence-backed engineering gates across PRs. It uses the L5 architecture with separate orchestration, enforcement, and security evaluation components. The action automates proof-driven checks, verifies negative proofs, and performs CI diff auditing. By providing interactive constellation modes for exploration and design, Krittika aims to enhance collaboration and code quality in open-source projects.

## What's Changed

- Added grounded interactive Constellation modes: `krittika-how` (AST `file:line`), `krittika-why` (`git blame` archaeology), `krittika-architect` (blast-radius budget), and `krittika-arena` (proof-scored `/swarm`)
- Registered all 5 skills across `.claude-plugin/plugin.json`, `.cursor-plugin/plugin.json`, and `install.sh`
- Updated `Krittika vs. pstack` comparison table
