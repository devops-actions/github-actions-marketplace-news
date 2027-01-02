---
title: "rust-symbol-audit"
date: 2027-01-01 22:59:10 +00:00
tags:
  - "Booyaka101"
  - GitHub Actions
draft: false
repo: "https://github.com/Booyaka101/rust-symbol-audit"
marketplace: "https://github.com/marketplace/actions/rust-symbol-audit"
version: "v3.11.0"
dependentsNumber: "1"
actionType: "Composite"
actionSummary: "A GitHub Action that audits Rust dependency bumps in a Linux kernel build sandbox to prevent capability-creep, by running five checks on each crate with a changed version number, and posting a sticky PR comment with the results. It flags crates that have increased capabilities or exposed new vulnerabilities and only alerts again on the unreviewed delta."
---


Version updated for **https://github.com/Booyaka101/rust-symbol-audit** to version **v3.11.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rust-symbol-audit) to find the latest changes.

## Action Summary

A GitHub Action that audits Rust dependency bumps in a Linux kernel build sandbox to prevent capability-creep, by running five checks on each crate with a changed version number, and posting a sticky PR comment with the results. It flags crates that have increased capabilities or exposed new vulnerabilities and only alerts again on the unreviewed delta.

## What's Changed

Filters non-crates.io entries from `Cargo.lock` PR diffs, adds precompiled binary and non-Rust build-input diffing via `rust-symbol-audit source-diff`, preserves Rust 2021 C-string literals in `code-scan`, and detects HTTP 404 crate removals in provenance checks.

### Highlights

- **Workspace and non-crates.io lockfile filtering (`scripts/parse_lockdiff.sh`).** Tracks `source = "..."` inside `[[package]]` blocks (flushing at block boundaries and EOF) so only crates.io entries (`registry+https://github.com/rust-lang/crates.io-index`) enter `lockdiff.tsv`. Skipped workspace/path, `git+...`, and alternate registry bumps are recorded in `skipped_non_registry.tsv` and logged cleanly. `base_pkgs.tsv` retains all pre-PR `<name>\t<ver>` entries for typosquat and new-dependency checks.
- **Precompiled binary and non-Rust build-input diffing (`source-diff`).** Flags added or modified precompiled binaries (`.so`, `.dll`, `.exe`, `.dylib`, `.wasm`, `.a`, `.lib`, `.o`) as `high` `binary-added` / `binary-changed` via raw SHA-256 and exact byte size. When a crate has a build script or `include_bytes!`/`include_str!`/`include!` literal references outside doc attributes and string literals, added or modified non-Rust build inputs (`.c`, `.cc`, `.cpp`, `.h`, `.hpp`, `.s`, `.S`, `.sh`, `.ps1`, `.py`, `.bat`, `.cmd`) and included files emit `high` `build-input-changed` (CRLF-normalized for text, raw bytes for binaries). Adds SARIF rules `RSA/binary-added`, `RSA/binary-changed`, and `RSA/build-input-changed`.
- **Rust 2021 C-string literal lexing (`src/code_scan.rs`).** Unifies comment stripping and string-literal collection into `lex_rust()`, preserving `c"..."` and `cr#"..."#` literals verbatim (including `//` and `/*`) with identifier-boundary guards.
- **HTTP 404 crate-removal detection (`scripts/provenance.sh`).** Captures HTTP status with `curl -w '%{http_code}'` so genuine HTTP 404 responses emit unsuppressible `high` `crate-not-on-registry` findings (`provenance_status=checked`, SARIF `RSA/crate-not-on-registry`), while 5xx, 429, and network errors stay `provenance-unknown` / `unavailable`. Adds offline `RSA_CRATESIO_FIXTURE/<crate>.404` sentinel support.
- **Cleanup.** Removes unused `export PYTHONUTF8=1` lines from `scripts/*.sh` and updates `TESTING.md` prerequisites and test counts. All `action.yml` inputs and outputs remain backwards compatible for `@v3` consumers.

### Verification

- `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, `cargo test --locked` (3 unit + 8 CLI tests), and `cargo build --release --locked` pass.
- `bash test/run_local.sh`: `RESULT: 169 passed, 0 failed / ALL GREEN` (includes 37 Python regression cases, 2 Linux-only skipped on Windows, plus TEST AO, AP, and AQ).
- Linux CI (`test`, `guards`, `ShellCheck`, `CodeQL`, `Analyze (actions|python|rust)`) passed on PR #35 and `main` (`dc9eb6e`).

