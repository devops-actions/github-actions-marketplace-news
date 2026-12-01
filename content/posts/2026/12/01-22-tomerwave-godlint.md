---
title: Run Godlint
date: 2026-12-01 22:38:38 +00:00
tags:
  - tomerwave
  - GitHub Actions
draft: false
repo: https://github.com/tomerwave/godlint
marketplace: https://github.com/marketplace/actions/run-godlint
version: v0.14.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  Godlint is an executable engineering constitution for repositories that automates code quality checks across multiple programming languages using deterministic policy. It helps maintain architecture, security boundaries, and engineering standards by enforcing rules locally and in CI. The action supports various ecosystems and provides a range of rule types to ensure consistent coding practices throughout the repository.
---


Version updated for **https://github.com/tomerwave/godlint** to version **v0.14.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-godlint) to find the latest changes.

## Action Summary

**Summary:**
Godlint is an executable engineering constitution for repositories that automates code quality checks across multiple programming languages using deterministic policy. It helps maintain architecture, security boundaries, and engineering standards by enforcing rules locally and in CI. The action supports various ecosystems and provides a range of rule types to ensure consistent coding practices throughout the repository.

## What's Changed

### Changed

- `repository/line-length` and `ci/line-length` allow a line that holds one value nothing can break:
  an encrypted secret, a digest, a URL or a pinned action, optionally after a list `-` and a `key:`
  and before a one-word comment such as `# v6.1.0`. Pulumi rewrites its encrypted stack values on
  every update, so wrapping them by hand never sticks, and a pinned action cannot be split at all.

