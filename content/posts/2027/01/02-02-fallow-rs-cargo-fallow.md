---
title: "cargo-fallow"
date: 2027-01-02 02:15:53 +00:00
tags:
  - "fallow-rs"
  - GitHub Actions
draft: false
repo: "https://github.com/fallow-rs/cargo-fallow"
marketplace: "https://github.com/marketplace/actions/cargo-fallow"
version: "v0.10.0"
dependentsNumber: "0"
actionType: "Composite"
actionSummary: "cargo-fallow is a Rust tool that automatically identifies and reports on various issues in codebases, including unused dependencies, visibility leaks, duplication, cyclomatic complexity, and more. It uses `ra_ap_syntax` to parse the source and generate a module graph, allowing it to perform static checks without compiling the workspace. The tool provides an auto-fix feature for removing unused items and files while maintaining `Cargo.toml` formatting."
---


Version updated for **https://github.com/fallow-rs/cargo-fallow** to version **v0.10.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cargo-fallow) to find the latest changes.

## Action Summary

cargo-fallow is a Rust tool that automatically identifies and reports on various issues in codebases, including unused dependencies, visibility leaks, duplication, cyclomatic complexity, and more. It uses `ra_ap_syntax` to parse the source and generate a module graph, allowing it to perform static checks without compiling the workspace. The tool provides an auto-fix feature for removing unused items and files while maintaining `Cargo.toml` formatting.

## What's Changed

## Security and feature flag checks

- Run `cargo fallow security` to report weak password hashes in web services. Pass `--candidates` to include hardcoded secrets, broken ciphers, predictable random secrets, `http://` requests, shell script interpolation, unchecked C calls, and unnamed weak password hashes with `confidence: high`.
- Run `cargo fallow flags` to list Cargo features and environment toggles and find undeclared, unused, always-on, or unreachable flags.
- `cargo fallow security` reduces false positives on refused-password lists, data-selected hashes, re-hashed digests, token comparisons, handshake files, and replacement text after `mem::take` or `mem::replace`, and speeds up blocks with many `&mut` bindings.

## GitHub Action audit mode

- Set `command: audit` in the GitHub Action to diff findings against the pull request base commit or default branch.
- The job summary, annotations, and SARIF output mark inherited findings, and the new `pr-comment` and `review` outputs expose report paths without posting them.

## Stable finding IDs (breaking)

- Finding IDs for boundary, complexity, `code-duplication`, `stale-suppression`, `security`, `flags`, coverage gaps, test integrity, and visibility checks changed so IDs stay stable across edits and separate `cfg` twins (#461, #484).
- Re-save existing baselines with `--save-baseline <PATH>`. Dependency, file, size, and clone group IDs did not change. Review comments on older findings may appear once more because their fingerprints changed.

## Visibility, graph resolution, and mutation accuracy

- `cargo fallow dead-code` combines shared-file findings into one entry per item and keeps items `pub` when required by variant re-exports, module re-exports, `pub use` macros, `impl` headers, `use`/`type` aliases, non-library shared-file signatures, or manual public findings (#483, #487, #490, #491, #495, #497, #499, #504, #506, #509, #511).
- `cargo fallow dead-code --precise` preserves non-test uses from macro tokens and shared-file copies when deciding between `#[cfg(test)]` and a smaller visibility keyword (#494, #503).
- Module resolution now handles Edition 2015 `::` and root glob imports, depth-limited glob chains, function-local inline and file modules, and `#[cfg(test)]` mock files (#498, #505, #507, #508, #510).
- `cargo fallow mutation` preserves operand drop order, line breaks, source line numbers in multiline schema switches, and the oldest target edition on shared files, and skips rebuilding `return-value` mutants when the type has no `Default` (#480, #489, #492, #500, #501).
- Output flags (`--output-file`, `--json-file`, `--sarif-file`, `--save-baseline`, `--save-snapshot`, and `tests map --out`) now exit 2 before writing if a path points to a workspace input file (#474).

Thanks to @Beehtrix for fixing module re-export visibility in #513.

https://github.com/fallow-rs/cargo-fallow/compare/v0.9.0...v0.10.0

