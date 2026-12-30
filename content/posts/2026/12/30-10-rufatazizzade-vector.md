---
title: Vector Self-Heal Playwright
date: 2026-12-30 10:31:12 +00:00
tags:
  - rufatazizzade
  - GitHub Actions
draft: false
repo: https://github.com/rufatazizzade/vector
marketplace: https://github.com/marketplace/actions/vector-self-heal-playwright
version: v0.5.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action is designed to automate the process of creating and running Playwright tests with Vector, an AI-native browser runtime. It provides a simple CLI interface for exploring, compiling, and healing Playwright test scripts. Key features include auto-waiting, element hit testing, bbox stability checks, and locator healing.
---


Version updated for **https://github.com/rufatazizzade/vector** to version **v0.5.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vector-self-heal-playwright) to find the latest changes.

## Action Summary

This GitHub Action is designed to automate the process of creating and running Playwright tests with Vector, an AI-native browser runtime. It provides a simple CLI interface for exploring, compiling, and healing Playwright test scripts. Key features include auto-waiting, element hit testing, bbox stability checks, and locator healing.

## What's Changed

## Highlights in `v0.5.0`

### Deterministic QA & Self-Healing
- **Deterministic action DSL (#40):** `${VAR}` → `process.env.VAR ?? ""` interpolation and executable `NoConsoleErrors` / `NoFailedRequests` Playwright assertions.
- **Redacted traces (#41, #48):** automatic secret redaction to `${TEST_*}` placeholders wired into `DaemonCommand::Compile` before Playwright compilation.
- **Self-healing evidence (#42, #48):** ranked candidate breakdown, score margin, and ambiguity warning included in `vector heal` JSON output.
- **Flake diagnosis (#43, #48):** new `vector diagnose <trace> [--format markdown|json]` command correlating trace failures, console errors, and failed requests.

### MCP & Daemon Ergonomics
- **Lazy daemon auto-start (#51):** `vector mcp` automatically spawns a detached daemon on `Connection refused` / missing socket.
- **Observability (#53, #59):** `vector_telemetry` (HTTP status codes, failed requests, console errors, exceptions) and `http_status` + `redirects` directly on `vector_open`.
- **Visual inspection (#54):** `vector_screenshot` returning native MCP `image/png` content.
- **Core interactions (#55, #62):** `vector_hover`, `vector_select`, `vector_press_key`, `vector_back`, `vector_reload`, and `vector_wait`.
- **Richer snapshots (#60, #61):** compact structural AX tree nesting depth, full AX state flags (`selected`, `expanded`, `required`, `readonly`, `invalid`, `level`), and non-default HTML `type="..."`.
- **Fewer round trips & viewport control (#63, #64):** optional `snapshot: "none" | "diff" | "full"` on MCP action tools, active `viewport` on `Status`/`Snapshot`, and `vector_viewport` resize control.

## Verification
- `cargo fmt --all -- --check`: PASS
- `cargo clippy --workspace --all-targets -- -D warnings`: PASS
- `cargo test --workspace`: PASS
- `vector-e2e` on Jenkins: `17/17 passed` + `8/8 live_chrome` tests
- `vector-bench` (`CORPUS=public`): **25–43% fewer tokens** than `playwright-mcp` across all 6 public sites
