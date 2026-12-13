---
title: actburn — GitHub Actions Cost, Cache Bleed & Churn Auditor
date: 2026-12-13 14:39:17 +00:00
tags:
  - xudukongju
  - GitHub Actions
draft: false
repo: https://github.com/xudukongju/actburn
marketplace: https://github.com/marketplace/actions/actburn-github-actions-cost-cache-bleed-churn-auditor
version: v0.1.1
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  actburn is a GitHub Action that audits and optimizes CI workflows to reduce resource consumption, particularly in terms of runner time and budget. It provides detailed reports on critical paths, step latencies, and runner quota usage, allowing users to identify inefficiencies and optimize their workflows. The tool runs locally without needing an API or backend, making it useful for auditing and debugging complex workflows.
---


Version updated for **https://github.com/xudukongju/actburn** to version **v0.1.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/actburn-github-actions-cost-cache-bleed-churn-auditor) to find the latest changes.

## Action Summary

actburn is a GitHub Action that audits and optimizes CI workflows to reduce resource consumption, particularly in terms of runner time and budget. It provides detailed reports on critical paths, step latencies, and runner quota usage, allowing users to identify inefficiencies and optimize their workflows. The tool runs locally without needing an API or backend, making it useful for auditing and debugging complex workflows.

## What's Changed

## What's New in actburn v0.1.1

### Bug Fixes
- **Reusable workflow caller jobs (`uses:`)**: Exempt job-level reusable workflow callers from `timeout-minutes` checks so `actburn` no longer suggests invalid YAML syntax, while preserving checks for standard jobs.
- **Multiline flow YAML & BOM handling**: Quote- and comment-aware balanced `{}`/`[]` parsing for multiline `on:` flow blocks, UTF-8 BOM stripping, and quoted `'jobs':` keys.

### New Capabilities
- **`actburn diff <before.json> <after.json>` + Action `baseline-path`**: Track monthly USD, waste %, critical-path p95, and finding deltas across runs with `--fail-on-increase <usd>` budget regression gating (backward-compatible with v0.1.0 JSON reports).
- **Unfiltered `push` + `pull_request` double-trigger detection**: Flags workflows running duplicate CI on PR branches without branch/tag/path filters, with copy-pasteable YAML fixes.
- **Matrix `fail-fast: false` & 10x macOS waste lens**: Groups matrix families, highlights multi-OS USD spend share, and measures post-failure minutes wasted by `fail-fast: false`.
- **`--static-only` zero-API offline scan & Mermaid cost breakdown**: Lint `.github/workflows` with zero GitHub API calls (`--fail-on-high` / `--strict`) and emit sanitized Mermaid cost charts in GitHub Step Summaries.
