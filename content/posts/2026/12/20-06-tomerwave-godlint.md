---
title: Run Godlint
date: 2026-12-20 06:47:50 +00:00
tags:
  - tomerwave
  - GitHub Actions
draft: false
repo: https://github.com/tomerwave/godlint
marketplace: https://github.com/marketplace/actions/run-godlint
version: v0.16.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  
  Godlint automates code quality checks by enforcing repository-wide standards, including architecture boundaries, restricted imports, centralized configuration, complexity limits, logging practices, and expiring suppressions. It ensures consistency across different programming languages and provides clear feedback directly on pull requests via GitHub annotations. The action can be installed and used in various environments to maintain coding standards locally and in CI pipelines.
---


Version updated for **https://github.com/tomerwave/godlint** to version **v0.16.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-godlint) to find the latest changes.

## Action Summary

**Summary:**

Godlint automates code quality checks by enforcing repository-wide standards, including architecture boundaries, restricted imports, centralized configuration, complexity limits, logging practices, and expiring suppressions. It ensures consistency across different programming languages and provides clear feedback directly on pull requests via GitHub annotations. The action can be installed and used in various environments to maintain coding standards locally and in CI pipelines.

## What's Changed

### Added

- `architecture/forbidden-filename` checks exact source basenames listed by the repository.
- `architecture/reexports-only` checks JavaScript and TypeScript entry points selected by the repository.
- `style/restricted-binding-name` checks configured simple JavaScript and TypeScript binding names.
- `reliability/silent-rejection` flags inline rejection handlers that discard failures.
  This syntax check is opt-in because a fallback can be intentional.

Existing configurations need no changes. The recommended suite supplies no forbidden names
or entry points. Consumers constructing the Rust `Rules` struct directly should use
`..Default::default()` for the additional fields.

