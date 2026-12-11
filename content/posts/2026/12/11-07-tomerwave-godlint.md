---
title: Run Godlint
date: 2026-12-11 07:01:53 +00:00
tags:
  - tomerwave
  - GitHub Actions
draft: false
repo: https://github.com/tomerwave/godlint
marketplace: https://github.com/marketplace/actions/run-godlint
version: v0.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  Godlint is an executable engineering constitution designed to ensure that repositories are maintained by humans and coding agents in line with established rules. It automates code review processes, enforcing architecture boundaries, restricted imports, centralized configuration, and other engineering standards across multiple programming languages. The action enforces policies locally and in CI, providing clear feedback on violations and facilitating deterministic enforcement of rules.
---


Version updated for **https://github.com/tomerwave/godlint** to version **v0.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/run-godlint) to find the latest changes.

## Action Summary

**Summary:**
Godlint is an executable engineering constitution designed to ensure that repositories are maintained by humans and coding agents in line with established rules. It automates code review processes, enforcing architecture boundaries, restricted imports, centralized configuration, and other engineering standards across multiple programming languages. The action enforces policies locally and in CI, providing clear feedback on violations and facilitating deterministic enforcement of rules.

## What's Changed

### Added

- `architecture/restricted-call` scopes each entry under `calls` on its own: `only-in` and
  `allow-in` mean there what they mean on a rule, and `without-arguments: true` restricts only the
  call that takes no arguments. One policy can now restrict callees that belong in different trees,
  and can separate reading a clock, `new Date()`, from parsing a timestamp, `new Date(issuedAt)`,
  which the shared callee name made indistinguishable before.
- `architecture/restricted-call` takes a `reason` per entry and appends it to the finding, so the
  failure can name the call to use instead of the one it refuses. Without it the message says only
  that a callee is restricted, which leaves the replacement in a configuration comment the reader
  never sees.

