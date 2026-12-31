---
title: RigLock Guardrails
date: 2026-12-31 10:28:10 +00:00
tags:
  - Wilson1030
  - GitHub Actions
draft: false
repo: https://github.com/Wilson1030/riglock
marketplace: https://github.com/marketplace/actions/riglock-guardrails
version: v0.6.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  RigLock is an open-source tool that helps prevent coding agents from approving their own edits. It uses a three-tier trust model to ensure that work can only be approved by someone else, preventing abuse and ensuring the integrity of code reviews. RigLock also provides 0-token static checks for guarding against self-approved edits without relying on Git hooks or external dependencies.
---


Version updated for **https://github.com/Wilson1030/riglock** to version **v0.6.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/riglock-guardrails) to find the latest changes.

## Action Summary

RigLock is an open-source tool that helps prevent coding agents from approving their own edits. It uses a three-tier trust model to ensure that work can only be approved by someone else, preventing abuse and ensuring the integrity of code reviews. RigLock also provides 0-token static checks for guarding against self-approved edits without relying on Git hooks or external dependencies.

## What's Changed

## RigLock v0.6.0

Stage 3 release: host bridge SPI, async MCP coordination with single-writer merge queue, and the first-party zero-dependency Orca plugin.

### Highlights
- **Dual-Mode Orchestrator Bridge SPI (`riglock/bridge.py`)**: 3-level zero-config host self-discovery, Bot mount bundle, and fail-closed verification hooks.
- **Async MCP, Scope Claim & 0-Token `riglock land` (`riglock/tasks/mcp_server.py`, `claims.py`, `lander.py`)**: Async JSON-RPC cancellation, repo/issue-level Scope Claim registry, FIFO single-writer merge queue, and degraded profile-lookup fallback when SQLite is locked during `initialize`.
- **First-Party `orca-riglock` Thin-Shell Plugin (`plugins/orca-riglock/`)**: Zero external runtime npm dependencies, status chip, 4 right-panel cards, bounded-timeout silent lifecycle refresh, and strict TypeScript + Node test coverage.
- **Canonical 8-Tier Defaults & Neutral Media/Docs**: Updated built-in 8-tier defaults in `riglock/solver.py`, regenerated dark/light routing diagrams and demo assets with role-neutral labels, and updated `README.md` / `README.zh-CN.md` for Stage 3.
- **Community & Maintenance Fixes**: Includes PRs #34–#40 (shadow-gate root commits & NUL-delimited parsing, failure pack enforcement, wizard & MCP improvements).

### Verification
- Cross-platform CI (`ubuntu-latest`, `macos-latest`, `windows-latest`): 7/7 checks passing (`verify`, `action-smoke`, `CodeRabbit`), 722 stdlib `unittest` tests, zero runtime dependencies beyond Python stdlib.

