---
title: WarmStash Cache
date: 2026-12-31 01:43:17 +00:00
tags:
  - warmstash
  - GitHub Actions
draft: false
repo: https://github.com/warmstash/cache
marketplace: https://github.com/marketplace/actions/warmstash-cache
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  This GitHub Action automates remote caching for CI workflows using a fast copy-on-write strategy. It detects and caches dependencies automatically without modifying the repository's codebase. Key capabilities include keyless OIDC authentication, fail-open behavior, fork-PR isolation, secret exclusion, 1-commit revertability, and end-to-end encryption (opt-in).
---


Version updated for **https://github.com/warmstash/cache** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/warmstash-cache) to find the latest changes.

## Action Summary

This GitHub Action automates remote caching for CI workflows using a fast copy-on-write strategy. It detects and caches dependencies automatically without modifying the repository's codebase. Key capabilities include keyless OIDC authentication, fail-open behavior, fork-PR isolation, secret exclusion, 1-commit revertability, and end-to-end encryption (opt-in).

## What's Changed

## What's Changed
- **8 new cache presets**: `terraform`, `opentofu` (opt-in), `pre-commit`, `ruff`, `cypress`, `nx`, `dotnet`, and `bazel` (32 presets total). Automatically initializes `TF_PLUGIN_CACHE_DIR` on cold misses.
- **Monorepo auto-detection & `working-directory`**: bounded subdirectory discovery (up to 2 levels deep) for lockfiles and presets, plus a new `working-directory` input (and per-layer `workingDirectory`) to scope detection, lockfile hashing, and relative cache paths.
- **Accurate error classification & summaries**: separates secret guardrail rejections (`secret-blocked` / `failed_secret`) from HTTP 401/403 auth errors instead of matching bare status-code substrings in error messages.
