---
title: korsai
date: 2026-12-30 01:18:46 +00:00
tags:
  - PfauLabs
  - GitHub Actions
draft: false
repo: https://github.com/PfauLabs/korsai
marketplace: https://github.com/marketplace/actions/korsai
version: v0.24.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  korsai is a Rust linter that extends Clippy by analyzing call graphs across multiple crates to catch issues like blocking operations in asynchronous code and dead production code. It integrates with `rustc` to merge call graphs and detect hidden problems not caught by standard linting tools, particularly useful for large or multi-crate projects where dependencies can introduce unexpected behavior.
---


Version updated for **https://github.com/PfauLabs/korsai** to version **v0.24.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/korsai) to find the latest changes.

## Action Summary

korsai is a Rust linter that extends Clippy by analyzing call graphs across multiple crates to catch issues like blocking operations in asynchronous code and dead production code. It integrates with `rustc` to merge call graphs and detect hidden problems not caught by standard linting tools, particularly useful for large or multi-crate projects where dependencies can introduce unexpected behavior.

## What's Changed

### Added

- New rule `wide-file` reports files that define more than 15 visible functions, types, traits, constants and statics. Set another limit with `max_items`. It is off by default.

### Changed

- `long-file` and `wide-directory` are off by default, also with `--profile all`. To keep one on, add `enabled = true` to its table in the settings, such as `[workspace.metadata.korsai.rules.long-file]`. A rule with an option of its own set, such as `max_lines`, stays on.

### Fixed

- `unwired-code` no longer reports an item that only code left out of this build uses, such as code for another platform or feature. No setting is needed, and a suppression for such an item can go.
- `blocking-in-async` no longer reports blocking calls in a closure, function or future that goes to a workspace function which only hands it on to `thread::spawn`, `spawn_blocking` or another offloader.

**Full changelog**: https://github.com/PfauLabs/korsai/compare/v0.23.1...v0.24.0

