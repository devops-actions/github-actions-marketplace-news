---
title: korsai
date: 2026-12-31 01:25:44 +00:00
tags:
  - PfauLabs
  - GitHub Actions
draft: false
repo: https://github.com/PfauLabs/korsai
marketplace: https://github.com/marketplace/actions/korsai
version: v0.25.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  korsai is a Rust linter that merges call and type graphs across crates to detect blocking calls hidden behind other crates, dead code kept alive by tests, and more. It complements Clippy by catching issues that Clippy misses and improves the robustness of Rust codebases.
---


Version updated for **https://github.com/PfauLabs/korsai** to version **v0.25.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/korsai) to find the latest changes.

## Action Summary

korsai is a Rust linter that merges call and type graphs across crates to detect blocking calls hidden behind other crates, dead code kept alive by tests, and more. It complements Clippy by catching issues that Clippy misses and improves the robustness of Rust codebases.

## What's Changed

### Changed

- `korsai check` is faster after an edit when crates call procedural macros such as `#[derive(Serialize)]`. korsai now runs the macros of such a crate, compares the code they give with that of the last run, and skips the rest when it is the same. Before, it did this only for macros of a few reviewed versions, so most projects compiled these crates again after each edit. It works for every macro, also on Windows and with `--reuse strict`.
- An edit in a function that has an attribute in its body, which `matches!` writes too, no longer compiles again every crate that depends on it, and neither does a new run of a build script whose output is the same.

### Fixed

- `korsai check --reuse fast`, the default outside CI, could report wrong findings after an edit in a file that also has a `#[macro_export]` macro: rustc did not give korsai the text of the macro any more. `panic-reachable-from-pub` then reported code under `if cfg!(debug_assertions)`, and `accessor-beside-pub-field` missed the `pub` fields that the macro writes.

**Full changelog**: https://github.com/PfauLabs/korsai/compare/v0.25.0...v0.25.1

