---
title: Greenlight CI Speed & Test Integrity Gate
date: 2026-12-30 11:34:01 +00:00
tags:
  - JaviCKP
  - GitHub Actions
draft: false
repo: https://github.com/JaviCKP/greenlight
marketplace: https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate
version: v2.8.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  greenlight (`greenlight-ci`) is a zero-dependency CI critical-path profiler, test-suite speed auditor, and anti-cheat test guardrail that provides real-time insights into CI performance. It helps identify slow fixtures, queries, and setup overheads, and enforces rule #2 by preventing deleted tests, weakened assertions, skips, exclusions, or inflated retries in GitHub Actions workflows.
---


Version updated for **https://github.com/JaviCKP/greenlight** to version **v2.8.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/greenlight-ci-speed-test-integrity-gate) to find the latest changes.

## Action Summary

greenlight (`greenlight-ci`) is a zero-dependency CI critical-path profiler, test-suite speed auditor, and anti-cheat test guardrail that provides real-time insights into CI performance. It helps identify slow fixtures, queries, and setup overheads, and enforces rule #2 by preventing deleted tests, weakened assertions, skips, exclusions, or inflated retries in GitHub Actions workflows.

## What's Changed

## What's Changed

Huge thanks to our community contributors **@Faizan-Ahmed07**, **@THEclaudi1**, **@theworker02**, and **@Pybsama** for landing four great improvements in this release!

### SARIF 2.1.0 report output (`--format sarif`)
Contributed by **@THEclaudi1** in #13 (closes #10).
- Added `--format {text,json,sarif}` to `scripts/greenlight.py` while keeping `--json` as an alias for `--format json`.
- Emits SARIF 2.1.0 JSON with deduplicated rule metadata, severity mapping (`high` -> `error`, `medium` -> `warning`, `low`/`info` -> `note`), percent-encoded repository-relative URIs under `%SRCROOT%`, and 1-based line locations for GitHub Code Scanning.

### Repeatable `--ignore-rule` flag
Contributed by **@theworker02** in #14 (closes #11).
- Added repeatable and comma-separated `--ignore-rule RULE` support to `scripts/greenlight.py`, `scripts/audit_ci.py`, and `scripts/audit_tests.py`.
- Filters suppressed rule IDs before severity totals, scorecard penalties, and `--strict` exit codes are computed.

### Kotlin `*Test.kt` discovery and JUnit 4 `@Ignore` detection
Contributed by **@Faizan-Ahmed07** in #12 (closes #8).
- Updated `scripts/audit_tests.py` to scan Kotlin `*Test.kt` files alongside `*Test.java`.
- Detects both JUnit 5 `@Disabled` and JUnit 4 `@Ignore` annotations while ignoring commented-out annotations.

### C# / .NET test support (xUnit, NUnit, MSTest, Fluent Assertions)
Contributed by **@Pybsama** in #18 (closes #6).
- Added `*Test.cs` and `*Tests.cs` support across `scripts/audit_tests.py`, `scripts/guardrail_hook.py`, `scripts/verify_integrity.py`, and remote sparse checkout in `scripts/greenlight.py`.
- Detects xUnit/NUnit/MSTest attributes, skips (`[Fact(Skip = ...)]`, `[Theory(Skip = ...)]`, `[Ignore]`, `Assert.Skip`, `Assert.Ignore`), fixed waits (`Thread.Sleep`, `Task.Delay`), and assertion/strict-assertion regressions while blanking comments and string literals.

## Verification
- Self-test suite: **86/86 passing** (`python -m unittest tests/test_greenlight.py`)
- `python scripts/greenlight.py . --strict`: **Grade A (100/100)**
- `python scripts/verify_integrity.py verify . --base HEAD~1`: **PASS**

**Full Changelog**: https://github.com/JaviCKP/greenlight/compare/v2.7.1...v2.8.0

