---
title: Setup Mitts
date: 2026-12-30 10:28:10 +00:00
tags:
  - alex09x
  - GitHub Actions
draft: false
repo: https://github.com/alex09x/mitts
marketplace: https://github.com/marketplace/actions/setup-mitts
version: v0.6.16
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Mitts Build is a Rust build system that optimizes repeat builds by using a shared, content-addressed cache and explicit input tracking. It reads an existing `Cargo.toml` and `Cargo.lock` file to build any Cargo project efficiently, significantly reducing the time required compared to traditional methods like Cargo or other Rust build systems.
---


Version updated for **https://github.com/alex09x/mitts** to version **v0.6.16**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-mitts) to find the latest changes.

## Action Summary

Mitts Build is a Rust build system that optimizes repeat builds by using a shared, content-addressed cache and explicit input tracking. It reads an existing `Cargo.toml` and `Cargo.lock` file to build any Cargo project efficiently, significantly reducing the time required compared to traditional methods like Cargo or other Rust build systems.

## What's Changed

# Mitts v0.6.16

Source commit: [`a28adc4607557c697c3a385f03b5916419f11935`](https://github.com/alex09x/mitts/commit/a28adc4607557c697c3a385f03b5916419f11935).

Thanks to @jgrund for reproducing both problems in small projects and measuring their impact in a workspace with 1,327 compilation units.

## Git dependencies across checkouts (#455)

Mitts now reads the commit pinned in `Cargo.lock` from Cargo's local Git objects when available and checks it out in its own store. Running `git status`, fetching another revision or leaving files such as `target/x/marker.json` in Cargo's checkout no longer makes the dependency and its consumers recompile in each new workspace.

Local edits in Cargo's Git checkout stay out of the shared result. To build modified sources, use a path dependency or a Cargo patch. Git dependencies and their consumers may compile once after this upgrade. You can keep your cache.

When a result cannot be reused, the build names the package that started the chain and gives the reason when available.

## Unchanged builds with warnings denied (#456)

With `build.warnings = "deny"`, Mitts 0.6.15 restored every unit just to check for warnings again. Now a successful `mitts build` or `mitts check` records the warning policy in its fast lock. With the same policy and unchanged inputs, the next run can skip planning and restoration. Switching from `warn` or `allow` to `deny` still checks cached warnings and fails with exit code 101 if it finds any.

<!-- Release notes generated using configuration in .github/release.yml at a28adc4607557c697c3a385f03b5916419f11935 -->

## What's Changed
### Fixes
* Mitts 0.6.16 restores Git dependency reuse and fast builds with warnings denied by @alex09x in https://github.com/alex09x/mitts/pull/457

## Contributors

@alex09x

<details>
<summary>Commits (6 of 6)</summary>

- [`18db64b`](https://github.com/alex09x/mitts/commit/18db64b7fc5c774bafff156f16d0fbc33aed2b8e) Document compiler warnings, package selection, edited copies and macOS wrappers \[skip ci\]
- [`caf07ab`](https://github.com/alex09x/mitts/commit/caf07ab43a0897581ab7d5b0e9af33618e84b24b) Publish the Mitts 0.6.15 command reference
- [`3e075f6`](https://github.com/alex09x/mitts/commit/3e075f68479df192b2521e1e542b8f5c656a4dbc) Bind the fast lock to the successful build’s warning policy (#456)
- [`c7431b4`](https://github.com/alex09x/mitts/commit/c7431b46b9760f4e080eff92a85a967ef4a8a9fd) Build Git dependencies from the pinned tree and report roots of cache misses (#455)
- [`7b6c6fb`](https://github.com/alex09x/mitts/commit/7b6c6fb0c1f71e03f3c611c97a3d91866d31622c) Prepare Mitts and VS Code extension 0.6.16
- [`a28adc4`](https://github.com/alex09x/mitts/commit/a28adc4607557c697c3a385f03b5916419f11935) Merge pull request #457 from alex09x/fix/git-warnings-0616

</details>

**Full Changelog**: https://github.com/alex09x/mitts/compare/v0.6.15...a28adc4607557c697c3a385f03b5916419f11935

<!-- mitts-release-source:a28adc4607557c697c3a385f03b5916419f11935 -->

