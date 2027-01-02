---
title: "Vector Self-Heal Playwright"
date: 2027-01-02 02:56:03 +00:00
tags:
  - "rufatazizzade"
  - GitHub Actions
draft: false
repo: "https://github.com/rufatazizzade/vector"
marketplace: "https://github.com/marketplace/actions/vector-self-heal-playwright"
version: "v0.7.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "**Summary:**\n\nVector is an AI-native browser runtime in Rust that provides capabilities for agentic browsing and deterministic Playwright test compilation. It allows users to explore, compile, heal, audit, and diagnose web pages using a range of tools and methods. The action supports various browsers and platforms and includes features such as auto-wait, elementFromPoint hit-testing, bbox stability checks, and settlement diffs."
---


Version updated for **https://github.com/rufatazizzade/vector** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vector-self-heal-playwright) to find the latest changes.

## Action Summary

**Summary:**

Vector is an AI-native browser runtime in Rust that provides capabilities for agentic browsing and deterministic Playwright test compilation. It allows users to explore, compile, heal, audit, and diagnose web pages using a range of tools and methods. The action supports various browsers and platforms and includes features such as auto-wait, elementFromPoint hit-testing, bbox stability checks, and settlement diffs.

## What's Changed

## What's New in `v0.7.0`

**Vector `v0.7.0`** hardens healing safety and trace secret redaction, adds snapshot identity/generation validation, exposes CDP event lag counters and off-screen discovery modes, adds per-user install/runtime isolation, and ships **prebuilt Windows `x64` binaries** alongside macOS `arm64` and Linux `x64`.

### Highlights
- **Prebuilt Windows `x64` release binary (`vector-windows-x64.zip`):** added `windows-latest` (`x86_64-pc-windows-msvc`) to `.github/workflows/release.yml`.
- **P0 Heal Ambiguity Guard (#100, [#107](https://github.com/rufatazizzade/vector/pull/107)):** blocks `--apply` on ambiguous candidates by default, adds `--allow-ambiguous` opt-in override, logs a warning, and emits `"applied": false` + `rejected_reason`.
- **P0 Trace Secret Redaction (#101, [#109](https://github.com/rufatazizzade/vector/pull/109)):** adds pattern-based redaction (Bearer/`Authorization`, API key prefixes, session/cookie/query params) across headers, URLs, diffs, operations, and outcome messages, plus `RedactionOptions { strict: bool }` (`${TEST_REDACTED}`).
- **P0 Snapshot ID & Generation Validation (#102, [#108](https://github.com/rufatazizzade/vector/pull/108)):** UUID `last_snapshot_id` + `generation` tracking on `LiveBrowser`, `parse_scoped_ref` (`snap_id:@eN`), and `RuntimeError::StaleSnapshotRef`.
- **P1 CDP Event Lag Observability (#103, [#111](https://github.com/rufatazizzade/vector/pull/111)):** `dropped_events()` / `lag_count()`, `is_critical_event()`, `CdpEventStream` / `recv_event_with_lag()`.
- **P1 Off-Screen Discovery Modes (#104, [#110](https://github.com/rufatazizzade/vector/pull/110)):** `SnapshotMode { Visible, Interactive, Full }` in `vector-dom`.
- **UX & Infra (#83, #98, #99, [#114](https://github.com/rufatazizzade/vector/pull/114), [#115](https://github.com/rufatazizzade/vector/pull/115), [#116](https://github.com/rufatazizzade/vector/pull/116)):** per-user `install.sh` fallback + `mkdir -p`, user-scoped daemon socket & UI defaults, `wait_for_animations()` via `document.getAnimations()`, and redundant inline `fill` text diff suppression.
- **Release, CI & Docs (#105, #106, [#117](https://github.com/rufatazizzade/vector/pull/117), [#119](https://github.com/rufatazizzade/vector/pull/119)–[#124](https://github.com/rufatazizzade/vector/pull/124)):** tag-vs-`Cargo.toml` check in `release.yml`, Browser Compatibility Matrix in `README.md`, explicit `serde_json/raw_value` in `vector-cdp/Cargo.toml`, and automated Jenkins `vector-e2e` / `vector-bench` triggers with inline GitHub Actions summaries.

### Benchmarks (`release/0.7.0`, Linux `x86_64`, 20 iterations, public corpus)
| Tool | Transport | Cold Start (ms) | Controller RSS (MB) | Full Tree RSS (MB) |
| --- | --- | --- | --- | --- |
| **`vector` `v0.7.0`** | `cli` | **448.52** | **64.39** | 1446.90 |
| **`vector-mcp` `v0.7.0`** | `mcp-stdio` | **453.68** | **88.48** | 1468.19 |
| `agent-browser` | `cli` | 1474.65 | — | — |
| `playwright-mcp` | `mcp-stdio` | 343.47 | 180.73 | 1417.59 |

- **Tokens vs `playwright-mcp`:** **−25% to −43%** across all 6 public sites (HN, Wikipedia Rust, `the-internet`, `playwright.dev`, `rust-lang.org`, TodoMVC).
- **Cold start:** **3.3× faster** than `agent-browser`.

### Install
```bash
# macOS / Linux
curl -fsSL https://raw.githubusercontent.com/rufatazizzade/vector/main/install.sh | bash

# Homebrew
brew install rufatazizzade/tap/vector

# Claude Code plugin
claude plugin marketplace add rufatazizzade/vector
claude plugin install vector@vector-marketplace
```

### Checksums
- `vector-linux-x64.tar.gz`: `sha256:b16a8f02c5f5d4177a7b48b318c024c0713458cfd193a82676ee42a43c555f7d`
- `vector-macos-arm64.tar.gz`: `sha256:c291668e1f36ce8c7209644348ee741ad1f61cd90e6d344a0560c050822f325c`
- `vector-windows-x64.zip`: `sha256:428bac10ae92bc017cbee25764315bbd8d495c490a8ffe2589219578be937d6c`

**Full Changelog**: https://github.com/rufatazizzade/vector/compare/v0.6.0...v0.7.0
