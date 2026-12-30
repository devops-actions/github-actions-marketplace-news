---
title: korsai
date: 2026-12-30 11:30:43 +00:00
tags:
  - PfauLabs
  - GitHub Actions
draft: false
repo: https://github.com/PfauLabs/korsai
marketplace: https://github.com/marketplace/actions/korsai
version: v0.25.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **korsai is a Rust linter that merges call and type graphs across crates to catch bugs missed by single-crate linters like Clippy. It identifies blocking calls made within async functions, dead production code kept alive by tests, and more, helping developers identify and fix issues in complex Rust projects.**
  
  ---
  
  If you have any further questions or need additional details about the action's capabilities, feel free to ask!
---


Version updated for **https://github.com/PfauLabs/korsai** to version **v0.25.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/korsai) to find the latest changes.

## Action Summary

**korsai is a Rust linter that merges call and type graphs across crates to catch bugs missed by single-crate linters like Clippy. It identifies blocking calls made within async functions, dead production code kept alive by tests, and more, helping developers identify and fix issues in complex Rust projects.**

---

If you have any further questions or need additional details about the action's capabilities, feel free to ask!

## What's Changed

### Added

- `korsai check --reuse strict` compiles every crate again that depends on a changed one. It is the default when `CI` is set. `--reuse fast`, the default elsewhere, skips the crates that cannot see the change. `docs/build-cache.md` says what each mode guarantees.

### Changed

- `korsai check` is faster after an edit. Outside CI, a change inside a function no longer compiles again every crate that depends on it: korsai keeps the outputs of each crate in `target/korsai/units` and uses them while nothing that the crate can see changed. An edit in a crate below 330 others takes 7 seconds and not 27. On Windows, a crate that calls a procedural macro is still compiled again.
- `korsai check` does not run the rules again when the facts and the settings are those of the last run.
- `korsai check` no longer waits for Cargo to write the `.d` files of the workspace, which took seconds in a large workspace, and compares the functions for `repeated-logic` on every core.

**Full changelog**: https://github.com/PfauLabs/korsai/compare/v0.24.0...v0.25.0

