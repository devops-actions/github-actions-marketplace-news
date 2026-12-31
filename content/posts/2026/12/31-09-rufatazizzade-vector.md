---
title: Vector Self-Heal Playwright
date: 2026-12-31 09:56:18 +00:00
tags:
  - rufatazizzade
  - GitHub Actions
draft: false
repo: https://github.com/rufatazizzade/vector
marketplace: https://github.com/marketplace/actions/vector-self-heal-playwright
version: v0.6.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  Vector is a Rust-based browser runtime designed for agentic browsing and deterministic Playwright test compilation. It measures, benchmarks, and automates the exploration, compilation, healing, audit, and diagnosis of web pages and applications using Chromium, Firefox, and WebKit browsers. The action provides features like auto-waiting, elementFromPoint hit-testing, bbox stability checks, and settlement diffs.
---


Version updated for **https://github.com/rufatazizzade/vector** to version **v0.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vector-self-heal-playwright) to find the latest changes.

## Action Summary

Vector is a Rust-based browser runtime designed for agentic browsing and deterministic Playwright test compilation. It measures, benchmarks, and automates the exploration, compilation, healing, audit, and diagnosis of web pages and applications using Chromium, Firefox, and WebKit browsers. The action provides features like auto-waiting, elementFromPoint hit-testing, bbox stability checks, and settlement diffs.

## What's Changed

## What's New in `v0.6.0`

**Vector `v0.6.0`** expands cross-browser and cross-platform support, cuts large-page controller RSS by **82%**, adds opt-in failure-only CDP screencast recording, polishes the MCP UX based on real-world testing, and ships a self-hosted **Claude Code plugin**.

### Highlights
- **Cross-browser & cross-platform foundation (#49):**
  - Added Firefox, WebKit, and unified `discover_all_browsers()` with **per-user install path discovery** (`~/Applications`, `~/.local/bin`, user Flatpak exports, `%LOCALAPPDATA%`) and Windows system Chrome/Edge/Brave candidates ([#81](https://github.com/rufatazizzade/vector/pull/81)).
  - Gated Unix socket IPC behind `#[cfg(unix)]` with a Windows TCP loopback fallback (`127.0.0.1:4174`) in `vector-daemon` ([#80](https://github.com/rufatazizzade/vector/pull/80)).
  - Added `macos-latest` and `windows-latest` `check-matrix` CI job ([#82](https://github.com/rufatazizzade/vector/pull/82)).
- **Failure-only CDP screencast recording (#50):**
  - Added `Page.startScreencast`, `stopScreencast`, and `screencastFrameAck` helpers in `vector-cdp`, a bounded 80-frame in-memory ring buffer skipping consecutive identical frames, and **`--record-on-failure <DIR>`** on `vector audit` and `vector run` ([#84](https://github.com/rufatazizzade/vector/pull/84)).
  - Zero disk overhead on green runs; flushes `frame-XXXX.jpg` + `manifest.json` on failure.
- **Large-page RSS & latency (#73):**
  - Disabled DOMSnapshot rects, memoized AX depths, eliminated redundant snapshot clones ([#76](https://github.com/rufatazizzade/vector/pull/76)), and deserialized typed CDP responses directly from `Box<RawValue>` ([#78](https://github.com/rufatazizzade/vector/pull/78)).
  - On 50-iteration Wikipedia benchmarks: controller RSS dropped **`351.7 → 62.2 MB` (−82%)** and `snap` p50 improved **`956.9 → 770.5 ms`**.
- **Snapshot tree ordering & structural diffs (#74, #75, #88):**
  - Fixed snapshot AX node ordering using iterative `O(N)` DFS pre-order traversal honoring `child_ids` ([#79](https://github.com/rufatazizzade/vector/pull/79)).
  - Advertised optional `snapshot: "none" | "diff" | "full"` in `inputSchema` for all 8 MCP action tools ([#77](https://github.com/rufatazizzade/vector/pull/77)).
  - Made `snapshot=diff` structural by ignoring shifted `@eN` / `[eN]` ref renumbering while preserving current refs in emitted changes ([#92](https://github.com/rufatazizzade/vector/pull/92)).
- **MCP UX polish (#86, #87, #89, #90, #93, #94):**
  - Changed default viewport from `756×413` to **`1280×720`** ([#91](https://github.com/rufatazizzade/vector/pull/91)).
  - Invalidated stale refs on `vector_reload` with an actionable error message ([#91](https://github.com/rufatazizzade/vector/pull/91)).
  - Added `VECTOR_HEADFUL=1` startup toggle, `"headless": bool` reporting, and **runtime `headful: bool` toggle on `vector_open`** ([#92](https://github.com/rufatazizzade/vector/pull/92), [#95](https://github.com/rufatazizzade/vector/pull/95)).
  - Added optional `settle_ms` (`0..=10_000`) on `vector_screenshot` and `vector_click` (always honored even when `snapshot` is omitted) ([#92](https://github.com/rufatazizzade/vector/pull/92), [#95](https://github.com/rufatazizzade/vector/pull/95)).
- **Claude Code plugin & marketplace (#96):**
  - Added `.claude-plugin/marketplace.json`, `plugins/vector/.claude-plugin/plugin.json`, `.mcp.json`, and `skills/vector/SKILL.md` ([#97](https://github.com/rufatazizzade/vector/pull/97)).
- **Release automation:**
  - Automatically marks tags containing `-` as GitHub Pre-releases.

### Verification
- **E2E (`vector-e2e`, Linux `x86_64`, release tarball):** **`30 passed, 0 failed, 0 skipped`** (`smoke`, `mcp`, `cli`, `audit`, `security`) + **`8/8 live_chrome`** crate tests.
- **Benchmarks (`vector-bench`, Linux `x86_64`, 50 iterations, public corpus):**
  - Controller RSS: **`62.20 MB`** CLI / **`89.59 MB`** MCP (vs `207.18 MB` `playwright-mcp`)
  - Cold start: **`418.75 ms`** MCP (vs `1,575.53 ms` `agent-browser`, **3.8× faster**)
  - Tokens vs `playwright-mcp`: **25–43% fewer tokens** across all 6 public sites (HN, Wikipedia Rust, `the-internet`, `playwright.dev`, `rust-lang.org`, TodoMVC)

### Install
```bash
# Shell installer
curl -fsSL https://raw.githubusercontent.com/rufatazizzade/vector/main/install.sh | bash

# Claude Code plugin
claude plugin marketplace add rufatazizzade/vector
claude plugin install vector@vector-marketplace
```

### Checksums
- `vector-linux-x64.tar.gz`: `sha256:7c5ab2e81cfecf836052fe7bb884a458f69a14e224b5341038fad05a3bc04507`
- `vector-macos-arm64.tar.gz`: `sha256:1a776860380c567784f35988f4ac254666c079a95a9843c1f1115b159ec2df38`

**Full Changelog**: https://github.com/rufatazizzade/vector/compare/v0.5.0...v0.6.0
