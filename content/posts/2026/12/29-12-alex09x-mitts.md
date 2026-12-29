---
title: Setup Mitts
date: 2026-12-29 12:15:26 +00:00
tags:
  - alex09x
  - GitHub Actions
draft: false
repo: https://github.com/alex09x/mitts
marketplace: https://github.com/marketplace/actions/setup-mitts
version: v0.6.15
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Mitts Build is a Rust build system that uses a shared, content-addressed build cache to speed up repeat builds. It reads an existing Cargo.toml and Cargo.lock files, enabling faster compilation by only rebuilding what has changed. This tool aims to reduce the time spent on repetitive Rust project builds, improving efficiency for developers.
---


Version updated for **https://github.com/alex09x/mitts** to version **v0.6.15**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-mitts) to find the latest changes.

## Action Summary

Mitts Build is a Rust build system that uses a shared, content-addressed build cache to speed up repeat builds. It reads an existing Cargo.toml and Cargo.lock files, enabling faster compilation by only rebuilding what has changed. This tool aims to reduce the time spent on repetitive Rust project builds, improving efficiency for developers.

## What's Changed

# Mitts v0.6.15

Source commit: [`012e008ec12a3ecfa36c90e7a660ad4d9fc6582c`](https://github.com/alex09x/mitts/commit/012e008ec12a3ecfa36c90e7a660ad4d9fc6582c).

Thanks to @jgrund for three reports with small reproductions and measurements from a large workspace.

- **Compiler warnings (#451).** With `build.warnings = "deny"` or `CARGO_BUILD_WARNINGS=deny`, a compiler warning now fails the build with exit code 101. Mitts checks warnings from cached crates too. A message printed by a build script with `cargo:warning` stays informational.
- **Package selection (#452).** `mitts build -p itoa` and `mitts check -p itoa` now select the dependency itself. Previously Mitts could report a 100% cache hit without doing any work, even with an empty cache.
- **Registry copies (#453).** When the only addition to Cargo's unpacked crate is a top-level `target/` directory, Mitts can build from the verified package in its source store. The extra files never enter the shared result. For an actual edit, the build and `mitts explain` identify the edited copy and show a differing path when available.

On **macOS** (#449), the signed Mitts executable now accepts `DYLD_*` environment variables. Compiler wrappers that load `librustc_driver` can receive `DYLD_FALLBACK_LIBRARY_PATH`. The release checks this with a native wrapper after notarization. The linker keeps its previous signing settings.

<!-- Release notes generated using configuration in .github/release.yml at 012e008ec12a3ecfa36c90e7a660ad4d9fc6582c -->

## What's Changed
### Fixes
* Mitts 0.6.15 fixes warning enforcement, package selection, registry reuse and macOS wrappers by @alex09x in https://github.com/alex09x/mitts/pull/454

## Contributors

@alex09x

<details>
<summary>Commits (6 of 6)</summary>

- [`9cf7d54`](https://github.com/alex09x/mitts/commit/9cf7d54b39599f4ae68103bdaeaf104c7d780819) Explain metadata dependency kinds and upgrades to Mitts 0.6.14 \[skip ci\]
- [`f47052e`](https://github.com/alex09x/mitts/commit/f47052e7fe82b46e0d7bd4042378759a2d9b28c9) Publish the Mitts 0.6.14 command reference
- [`e1f9385`](https://github.com/alex09x/mitts/commit/e1f9385ce3af21e6dae3ea4776a81a90f8d8dab0) Pass DYLD paths to compiler wrappers and verify the signed macOS CLI (#449)
- [`7291503`](https://github.com/alex09x/mitts/commit/7291503ea6696db3a6e0fd341fb6e248eb11b35a) Enforce build.warnings, select dependency roots and isolate registry build output (#451–453)
- [`82e249b`](https://github.com/alex09x/mitts/commit/82e249b8c0b800ed737d1480340042a4c639b8de) Prepare Mitts 0.6.15 and the matching VS Code extension
- [`012e008`](https://github.com/alex09x/mitts/commit/012e008ec12a3ecfa36c90e7a660ad4d9fc6582c) Merge pull request #454 from alex09x/fix/metadata-followup-0615

</details>

**Full Changelog**: https://github.com/alex09x/mitts/compare/v0.6.14...012e008ec12a3ecfa36c90e7a660ad4d9fc6582c

<!-- mitts-release-source:012e008ec12a3ecfa36c90e7a660ad4d9fc6582c -->

