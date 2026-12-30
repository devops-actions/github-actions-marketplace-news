---
title: action-trim
date: 2026-12-30 11:04:12 +00:00
tags:
  - AiJere23
  - GitHub Actions
draft: false
repo: https://github.com/AiJere23/action-trim
marketplace: https://github.com/marketplace/actions/action-trim
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The `action-trim` GitHub Action is designed to optimize and improve the efficiency of GitHub Actions workflows by identifying, mitigating, and fixing common inefficiencies such as long-running jobs, duplicate runs, inefficient caching, and runaway AI agent loops. It uses a combination of static analysis tools (`actionlint` for YAML syntax) and AI-driven guardrails (`zizmor`) to detect potential security vulnerabilities. The action provides safe, comment-preserving `--fix` capabilities and integrates with Claude Code Action guardrails to ensure optimal performance and cost control.
---


Version updated for **https://github.com/AiJere23/action-trim** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/action-trim) to find the latest changes.

## Action Summary

The `action-trim` GitHub Action is designed to optimize and improve the efficiency of GitHub Actions workflows by identifying, mitigating, and fixing common inefficiencies such as long-running jobs, duplicate runs, inefficient caching, and runaway AI agent loops. It uses a combination of static analysis tools (`actionlint` for YAML syntax) and AI-driven guardrails (`zizmor`) to detect potential security vulnerabilities. The action provides safe, comment-preserving `--fix` capabilities and integrates with Claude Code Action guardrails to ensure optimal performance and cost control.

## What's Changed

### What's New in v0.2.0
- **20 built-in rules (13 safely auto-fixable):**
  - `AT017` (`rust-missing-cache`) — Detect Cargo jobs missing Rust caching (#8)
  - `AT018` (`cache-missing-restore-keys`) — Warn when `actions/cache` omits `restore-keys` (#9)
  - `AT019` (`uv-missing-cache`, auto-fixable) — Detect `astral-sh/setup-uv` missing `enable-cache: true` (#7)
  - `AT020` (`oversized-pr-matrix`) — Warn on >12-combination matrix explosion on PRs (#10)
- **Inline ignore directives:** Suppress intentional exceptions per line via `# action-trim: ignore ATXXX` (#6)
- **Smarter `AT003`:** Skips `cache: pip` on zero-dependency Python jobs without `pip install`
- **77 unit & integration tests passing** with 0 third-party runtime dependencies!

### Contributors
Huge thanks to @Devesh-Yadav10 for 5 clean pull requests in this release!
