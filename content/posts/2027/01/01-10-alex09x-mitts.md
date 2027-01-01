---
title: Setup Mitts
date: 2027-01-01 10:51:42 +00:00
tags:
  - alex09x
  - GitHub Actions
draft: false
repo: https://github.com/alex09x/mitts
marketplace: https://github.com/marketplace/actions/setup-mitts
version: v0.6.17
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The Mitts Build action is a Rust build system that utilizes a shared, content-addressed build cache and explicit input tracking to speed up repeat builds. It reads an existing Cargo.toml and Cargo.lock file, simplifying the process of building Rust projects efficiently without recompiling unchanged dependencies.
---


Version updated for **https://github.com/alex09x/mitts** to version **v0.6.17**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-mitts) to find the latest changes.

## Action Summary

The Mitts Build action is a Rust build system that utilizes a shared, content-addressed build cache and explicit input tracking to speed up repeat builds. It reads an existing Cargo.toml and Cargo.lock file, simplifying the process of building Rust projects efficiently without recompiling unchanged dependencies.

## What's Changed

# Mitts v0.6.17

Source commit: [`3f9ea1ab15f4fb51047db047069039627a0420cf`](https://github.com/alex09x/mitts/commit/3f9ea1ab15f4fb51047db047069039627a0420cf).

Thanks to @DamoyY for reporting all four issues and showing how to reproduce them.

## Clippy and tool versions (#458, #460)

`mitts clippy --fix` now shows download progress in the terminal while it collects suggestions. The first pass often downloads every dependency, so the final pass had nothing left to show. Use `--quiet` to hide progress.

`mitts clippy --version` and `mitts clippy -V` print the selected Clippy driver's version, even outside a project. `mitts fmt --version` prints the rustfmt version. `mitts tree --version` and `mitts tree -V` print the Mitts version.

## Workspace README (#459)

When a member sets `readme.workspace = true` and the workspace omits `workspace.package.readme`, Mitts looks for `README.md`, `README.txt`, then `README` at the workspace root. Both `mitts metadata` and `CARGO_PKG_README` report the path relative to the member.

## Update output (#461)

`mitts update` now colors status labels such as `Updating` and `Locking`. The message stays plain. Use `--color never` to disable color or `--quiet` to hide status lines.

<!-- Release notes generated using configuration in .github/release.yml at 3f9ea1ab15f4fb51047db047069039627a0420cf -->

## What's Changed
### Fixes
* Mitts 0.6.17 fixes Clippy progress, workspace READMEs, version flags and update colors by @alex09x in https://github.com/alex09x/mitts/pull/462

## Contributors

@alex09x

<details>
<summary>Commits (4 of 4)</summary>

- [`166b76e`](https://github.com/alex09x/mitts/commit/166b76e6d2d588701c001fe7074932f530d2d1a6) Document Git checkout reuse and fast locks under build.warnings \[skip ci\]
- [`4fba9cc`](https://github.com/alex09x/mitts/commit/4fba9cc848f023c81d2583245b316cefa7bf5fc1) Publish the Mitts 0.6.16 command reference
- [`e626ff7`](https://github.com/alex09x/mitts/commit/e626ff79044d63ea0ecd85c484e5b1b49e8a21c8) Fix Clippy progress, workspace README inheritance, version probes and status colors for 0.6.17
- [`3f9ea1a`](https://github.com/alex09x/mitts/commit/3f9ea1ab15f4fb51047db047069039627a0420cf) Merge PR #462 for Mitts 0.6.17

</details>

**Full Changelog**: https://github.com/alex09x/mitts/compare/v0.6.16...3f9ea1ab15f4fb51047db047069039627a0420cf

<!-- mitts-release-source:3f9ea1ab15f4fb51047db047069039627a0420cf -->

