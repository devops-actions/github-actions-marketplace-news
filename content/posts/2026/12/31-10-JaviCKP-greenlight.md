---
title: Greenlight CI Speed & Test Integrity Gate
date: 2026-12-31 10:03:34 +00:00
tags:
  - JaviCKP
  - GitHub Actions
draft: false
repo: https://github.com/JaviCKP/greenlight
marketplace: https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate
version: v2.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  greenlight is a CI critical-path profiler, test-suite speed auditor, and anti-cheat test guardrail that helps developers measure and improve their CI pipelines. It provides an instant CLI, GitHub Action, and agent plugin to audit repo performance, enforce CI scorecards and integrity gates in PRs, and detect deleted/weakened assertions.
---


Version updated for **https://github.com/JaviCKP/greenlight** to version **v2.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate) to find the latest changes.

## Action Summary

greenlight is a CI critical-path profiler, test-suite speed auditor, and anti-cheat test guardrail that helps developers measure and improve their CI pipelines. It provides an instant CLI, GitHub Action, and agent plugin to audit repo performance, enforce CI scorecards and integrity gates in PRs, and detect deleted/weakened assertions.

## What's Changed

## What's Changed

Huge thanks to our five new community contributors **@joencrypts**, **@itshussainsprojects**, **@techkayacodes**, **@Malekabokhatwa**, and **@sar-kaar** for landing six great improvements in this release!

### Markdown scorecard output (`--format markdown`)
Contributed by **@joencrypts** in #27 (closes #26).
- Added `--format markdown` to `scripts/greenlight.py` for clean GitHub Step Summaries and PR comments.
- Respects `--top N` per section while keeping the overall grade, score, and severity counts computed over all findings after rule filtering.

### Severity exit threshold (`--fail-on {high,medium,low}`)
Contributed by **@itshussainsprojects** in #38 (closes #35).
- Added `--fail-on {high,medium,low}` to `scripts/greenlight.py` so teams can choose the minimum reported CI or test severity that exits with code 1.
- Overrides `--strict` when set explicitly, while keeping `info` findings advisory and preserving full report output.

### GitHub Actions workflow annotations (`--format github`)
Contributed by **@techkayacodes** in #39 (closes #34).
- Added `--format github` to `scripts/greenlight.py` to emit native `::error`, `::warning`, and `::notice` workflow commands with file, line, rule title, and escaped message/fix details.

### Repository-level ignore rules (`.greenlight.toml` / `pyproject.toml`)
Contributed by **@Malekabokhatwa** in #40 (closes #37).
- Added shared config loader (`scripts/greenlight_config.py`) reading `ignore_rules` from `.greenlight.toml` or `[tool.greenlight]` in `pyproject.toml` across `scripts/greenlight.py`, `scripts/audit_ci.py`, and `scripts/audit_tests.py`.
- Merges repository defaults with CLI `--ignore-rule` flags and supports `--no-config` to bypass repository defaults.

### C++ GoogleTest support
Contributed by **@Malekabokhatwa** in #41 (closes #31).
- Added C++ GoogleTest file discovery (`*_test.cc`, `*_test.cpp`, `*_unittest.cc`, `*_unittest.cpp`, `*Test.cpp`) across `scripts/audit_tests.py`, `scripts/guardrail_hook.py`, `scripts/verify_integrity.py`, and remote sparse checkout in `scripts/greenlight.py`.
- Detects `DISABLED_` tests, `GTEST_SKIP()`, fixed waits (`std::this_thread::sleep_for`, `sleep`, `usleep`), and GoogleTest assertion/strict-assertion regressions while handling C++ comments, raw strings, and digit separators.

### File output option (`--output` / `-o`)
Contributed by **@sar-kaar** in #42 (closes #36).
- Added `-o` / `--output PATH` to `scripts/greenlight.py` to write any supported report format (`text`, `json`, `sarif`, `markdown`, `github`) directly to a UTF-8 file.

## Verification
- Self-test suite: **101/101 passing** (`python -m unittest tests/test_greenlight.py`)
- `python scripts/greenlight.py . --strict`: **Grade A (100/100)**
- `python scripts/audit_ci.py . --strict` and `python scripts/audit_tests.py . --strict`: **PASS (0 findings)**
- `python scripts/verify_integrity.py verify . --base origin/main`: **PASS**

**Full Changelog**: https://github.com/JaviCKP/greenlight/compare/v2.8.0...v2.9.0

