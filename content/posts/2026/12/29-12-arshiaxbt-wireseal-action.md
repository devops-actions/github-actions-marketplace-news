---
title: Wireseal AI PR Review
date: 2026-12-29 12:03:28 +00:00
tags:
  - arshiaxbt
  - GitHub Actions
draft: false
repo: https://github.com/arshiaxbt/wireseal-action
marketplace: https://github.com/marketplace/actions/wireseal-ai-pr-review
version: v1.1.0
dependentsNumber: "?"
actionType: Node
nodeVersion: 24
actionSummary: |
  The Wireseal AI PR Review Action automates automated code reviews on GitHub using the Wireseal platform for security analysis, providing features such as RAM-only secret scrubbing, optional fail-closed Zero-Data-Retention, 402/429 multi-provider failover, and offline Ed25519 receipt verification. It ensures idempotent sticky comments and is fork-safe, handling secrets correctly on fork PRs.
---


Version updated for **https://github.com/arshiaxbt/wireseal-action** to version **v1.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/wireseal-ai-pr-review) to find the latest changes.

## Action Summary

The Wireseal AI PR Review Action automates automated code reviews on GitHub using the Wireseal platform for security analysis, providing features such as RAM-only secret scrubbing, optional fail-closed Zero-Data-Retention, 402/429 multi-provider failover, and offline Ed25519 receipt verification. It ensures idempotent sticky comments and is fork-safe, handling secrets correctly on fork PRs.

## What's Changed

Non-breaking security and reliability update for `arshiaxbt/wireseal-action@v1`. All existing kebab-case inputs, outputs, and offline Ed25519 JWKS verification remain unchanged.

### Changes
- **Fork-PR safe by default:** `wireseal-api-key` now skips cleanly with exit `0` and a `::notice::` when empty (for external contributor PRs without repository secrets).
- **Sticky comment verification:** Only updates bot-authored comments containing the review marker (preferring `github-actions[bot]`), and falls back to posting a new comment if `PATCH` returns `403` or `404`.
- **Prompt & output sanitization:** Wraps PR title, description, filenames, and diffs in per-run random boundary delimiters, strips nested/unclosed HTML comments and raw `<script>/<style>/<textarea>/<iframe>` tags, closes unbalanced Markdown code fences before the footer on truncation, and breaks `@mentions` outside code spans.
- **More reliable findings & truncation handling:** Raises `max_tokens` to `3072`, ignores fenced code blocks when counting `[CRITICAL]` findings, handles emphasis-wrapped negations (`- **None**`), and warns when `finish_reason === 'length'`.
- **Network & SSRF hardening:** Enforces HTTPS-only URLs with full IPv4/IPv6 special-use and DNS resolution checks, blocks `3xx` redirects (`redirect: 'manual'`), applies end-to-end timeouts and response byte limits, and retries transient `429`/`502`/`503`/`504` responses honoring capped `Retry-After`.
- **Receipt & runner hygiene:** Suppresses `wireseal.dev/verify/<id>` links when `X-Wireseal-Receipt-Persisted: false` or on custom self-hosted gateways, escapes `%`/`\r`/`\n` in `::add-mask::`, uses collision-checked heredoc `GITHUB_OUTPUT` delimiters, expands PR file pagination to 30 pages, uses `realpathSync` for symlinked entrypoints, and SHA-pins Node 24 CI actions.
