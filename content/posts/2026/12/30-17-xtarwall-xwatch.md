---
title: XWatch by Xtarwall
date: 2026-12-30 17:56:48 +00:00
tags:
  - xtarwall
  - GitHub Actions
draft: false
repo: https://github.com/xtarwall/xwatch
marketplace: https://github.com/marketplace/actions/xwatch-by-xtarwall
version: v0.2.13
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  XWatch is an open-source security check that maps your app's architecture, identifies potential vulnerabilities without triggering alerts on false positives, and offers a fix for any confirmed issues. It runs locally on your laptop, in CI, or within coding agents that support MCP servers, including Claude Code, Codex, and Cursor. The client is free to use but its AI-driven brain relies on a subscription service for certain features and has daily limits.
---


Version updated for **https://github.com/xtarwall/xwatch** to version **v0.2.13**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/xwatch-by-xtarwall) to find the latest changes.

## Action Summary

XWatch is an open-source security check that maps your app's architecture, identifies potential vulnerabilities without triggering alerts on false positives, and offers a fix for any confirmed issues. It runs locally on your laptop, in CI, or within coding agents that support MCP servers, including Claude Code, Codex, and Cursor. The client is free to use but its AI-driven brain relies on a subscription service for certain features and has daily limits.

## What's Changed

- `xwatch scan` now runs the local code checks on the routes touched by the change (detected, not proven; never the exit
  code; SARIF only with --include-detected, which now adds `xwatch-code/*` note results). The MCP/A2A scan `notes` text
  "change summary only, nothing assessed" is now "no candidate assessed; the local code checks still read the changed
  routes (see code: detected, not proven)".
- The MCP `xtarwall_scan_changes` tool runs the same local code checks and returns them as `code` (detected, not
  proven). Both say when part of the change was not read or the checks failed, so 0 never reads as clean when it is not.
- CI templates: the GitLab CI, CircleCI and Bitbucket Pipelines setups in `ci/` were tested on those hosted services with
  image 0.2.11. The GitLab template now drops the `include` and `credential` settings the runner writes into the
  checkout's git config, which made the scan stop with `repo_config_refused`.

