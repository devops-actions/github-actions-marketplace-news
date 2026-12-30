---
title: cargo-fallow
date: 2026-12-30 18:08:14 +00:00
tags:
  - fallow-rs
  - GitHub Actions
draft: false
repo: https://github.com/fallow-rs/cargo-fallow
marketplace: https://github.com/marketplace/actions/cargo-fallow
version: v0.9.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  **Summary:**
  Cargo-fallow is an automated tool that helps maintain clean Rust workspaces by identifying and fixing various code issues, such as unused dependencies, visibility leaks, duplicated code, complex functions, and boundary violations. It automates tasks like dependency management, code duplication detection, function complexity analysis, and more, without requiring the workspace to be compiled first. The tool provides an interactive way to review and fix identified issues directly in your terminal or editor, enhancing development efficiency by catching potential problems before they cause issues downstream.
---


Version updated for **https://github.com/fallow-rs/cargo-fallow** to version **v0.9.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cargo-fallow) to find the latest changes.

## Action Summary

**Summary:**
Cargo-fallow is an automated tool that helps maintain clean Rust workspaces by identifying and fixing various code issues, such as unused dependencies, visibility leaks, duplicated code, complex functions, and boundary violations. It automates tasks like dependency management, code duplication detection, function complexity analysis, and more, without requiring the workspace to be compiled first. The tool provides an interactive way to review and fix identified issues directly in your terminal or editor, enhancing development efficiency by catching potential problems before they cause issues downstream.

## What's Changed

`cargo-fallow` v0.9.0 aligns the CLI, report protocol, and CI integrations with `fallow` v4, adds change-focused `audit`, live editor/agent integration (`watch`, `lsp`, `mcp`), coverage gaps, `similar-code`, `viz`, and `report --from`, and delivers major mutation testing and memory improvements.

## Breaking changes

- **Combined default run**: bare `cargo fallow` now runs the combined analysis (`dead-code`, `duplication`, `health`, and `architecture`) and emits JSON with `"kind": "combined"`. The old `check` subcommand returns an error with a replacement hint.
- **Renamed commands**:
  - `deps`, `files`, and `visibility` -> `cargo fallow dead-code` (use `--only-rules` or `--skip-rules` to select rules)
  - `boundaries` -> `cargo fallow architecture`
  - `dupes` -> `cargo fallow duplication`
  - `size` and `complexity` -> `cargo fallow health`
  - `mutants` -> `cargo fallow mutation`
  - `hooks`, `agent`, and `ci-template` -> `cargo fallow setup hooks`, `cargo fallow setup agent`, and `cargo fallow setup ci-template`
- **Renamed flags and modes**:
  - `--only` / `--skip` -> `--only-analyses` / `--skip-analyses` on combined runs
  - Duplication modes renamed to `exact`, `structural`, and `loose` (legacy names return an error with replacement hints)
  - Error-severity findings are enforced by default on every output format. Use `--report-only` to report without failing, `--fail-on-findings` to fail on warnings too, and `--ci` for `--format sarif --fail-on-findings --quiet`.
- **Configuration keys**: `[workspace.metadata.fallow.dupes]` moved to `[workspace.metadata.fallow.duplication]`; `[workspace.metadata.fallow.size]` and `[workspace.metadata.fallow.complexity]` moved under `[workspace.metadata.fallow.health]`.
- **Report header**: every JSON report now includes `protocol_version`, `schema_version`, and `type_aware` (matching `fallow-report-protocol` 4.1).

## New capabilities

- **Change-focused auditing (`cargo fallow audit`)**: compare the working tree against `--base <REF>` and fail only on introduced findings (including newly unused items in untouched files). Add `--brief` for a review summary, `--decisions` for decision points only, or comment/review output formats.
- **Watch, LSP, and MCP**: re-run analysis on file changes with `cargo fallow watch`, surface diagnostics and quick fixes in VS Code, Neovim, Zed, and JetBrains IDEs with `cargo fallow lsp`, and expose `analyze`, `inspect`, `guard`, `trace`, and `explain` over MCP with `cargo fallow mcp`.
- **Exploration and reporting**: inspect a file or symbol with `cargo fallow inspect`, list architecture rules with `cargo fallow guard`, trace import paths with `cargo fallow trace --path`, open an offline HTML dependency and hotspot map with `cargo fallow viz`, save multiple formats in one pass (`--json-file`, `--sarif-file`, `-o`, `--lean`, `--pretty`), and re-render saved reports or PR reviews with `cargo fallow report --from` (plus `--mutation-report`).
- **Health and similarity**: detect untested files and public exports with `cargo fallow health --coverage-gaps` (from LCOV or static graph reachability) and find structurally similar functions locally with `cargo fallow similar-code`.
- **Mutation testing depth**:
  - Two mutants per arithmetic and bitwise operator (existing mutant IDs stay stable)
  - `--fail-on-timeout`, `--fail-on-no-coverage`, and `--allow-no-coverage <ID>` gates
  - `--plan --skipped` to list skipped mutants and reasons, `--typecheck` / `--typecheck=all` to classify uncompilable mutants via `cargo check`, and per-mutant `item` paths in JSON output
  - Faster schema probing, parallel bisection across test targets, streaming coverage conversion, and full Windows coverage and process-tree support
- **Release SBOMs**: every release binary ships with a CycloneDX SBOM (`cargo-fallow-<version>-<target>.cdx.json`) and a build provenance attestation.

## Precision, performance, and security

- **Dead-code and architecture precision**: respects `cargo hakari` workspace-hack packages, build scripts as production code, proc-macro folder-declared modules, `include!` files and aliases, struct-update type aliases, attribute type paths, `write!`/`writeln!` `write_fmt`, and `cfg`-gated paths through re-exports. Fixes infinite loops on mutual glob re-exports (such as Helix).
- **Memory and speed**: shared `cfg` lists, cached file facts, single-pass parsing, and streaming `git archive` reduce memory and runtime across `dead-code`, `architecture`, `health`, and `api`.
- **Security hardening**: validates file types and sizes on baselines, snapshots, coverage files, and mutation reports, blocks out-of-workspace baseline symlinks, and uses unique temp files for caches and test maps.

https://github.com/fallow-rs/cargo-fallow/compare/v0.8.0...v0.9.0

