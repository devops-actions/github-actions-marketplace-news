---
title: OWNERS Check
date: 2026-12-29 10:45:07 +00:00
tags:
  - ludocrata
  - GitHub Actions
draft: false
repo: https://github.com/ludocrata/owners_check
marketplace: https://github.com/marketplace/actions/owners-check
version: v1.0.0
dependentsNumber: "0"
actionType: Node
nodeVersion: 24
actionSummary: |
  The `owners_check` GitHub Action automates the verification of approvals for pull requests in monorepos, replacing GitHub's native `CODEOWNERS` to avoid noisy auto-review notifications and reduce clutter. It supports hierarchical ownership aggregation, directory-specific overrides, and multiple user types (users, teams, bots), making it a lightweight solution for managing permissions efficiently in large projects.
---


Version updated for **https://github.com/ludocrata/owners_check** to version **v1.0.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/owners-check) to find the latest changes.

## Action Summary

The `owners_check` GitHub Action automates the verification of approvals for pull requests in monorepos, replacing GitHub's native `CODEOWNERS` to avoid noisy auto-review notifications and reduce clutter. It supports hierarchical ownership aggregation, directory-specific overrides, and multiple user types (users, teams, bots), making it a lightweight solution for managing permissions efficiently in large projects.

## What's Changed

Initial stable release of **owners_check** — a lightweight, hierarchical, minimal-permission replacement for GitHub `CODEOWNERS` targeting Node.js 24.

### Highlights
- **Hierarchical `OWNERS` files**: directory inheritance by default, `set noparent` to stop inheritance, `include /abs` and `include ../rel` (direct owners + transitive includes only), and circular dependency detection.
- **Users, teams & bots**: supports `@user`, `@org/team`, and `name[bot]` with least-privilege `GITHUB_TOKEN` defaults (and optional `org-token` for team expansion).
- **Reusable workflow (`ludocrata/owners_check/.github/workflows/reusable-owners-check.yml@v1`)**: runs on `ubuntu-slim` with sparse checkouts of authoritative default-branch `OWNERS` and PR-head `OWNERS`, concurrency control, and a single deduplicated `owners-check` commit status (`statuses: write`).
- **PR action (`ludocrata/owners_check@v1`)**: `simple`, `per-directory`, and `validate-only` modes; configurable `min-approvals`, `author-counts-as-owner`, `require-owners-for-all-files`, `merge-group-behavior` (`noop` by default), and compact notification-free PR alert comments with redundant-superset elimination and unique-folder collapsing.
- **Repository audit sub-action (`ludocrata/owners_check/validate@v1`)**: audits every `OWNERS` file in a repository for syntax, cycles, and live repository access.
- **Pre-commit hook & CLI (`rev: v1.0.0`)**: bundled Node hook (`dist/pre-commit.cjs`) with identical validation locally and in CI.
