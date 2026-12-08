---
title: E2E Skills static scan
date: 2026-12-08 22:45:05 +00:00
tags:
  - voidmatcha
  - GitHub Actions
draft: false
repo: https://github.com/voidmatcha/e2e-skills
marketplace: https://github.com/marketplace/actions/e2e-skills-static-scan
version: v3.10.2
dependentsNumber: "0"
actionSummary: |
  This GitHub Action uses Claude Code, Codex, and other coding agents to find false-green tests (end-to-end tests that pass even when the expected behavior is broken) in Playwright and Cypress E2E suites. It helps identify these issues by providing each finding with a line number, evidence, and suggested fix for your agent to act on. The tool has been used to locate and fix over 16 false-green test cases across various projects.
---


Version updated for **https://github.com/voidmatcha/e2e-skills** to version **v3.10.2**.

- This action is used across all versions by **0** repositories.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/e2e-skills-static-scan) to find the latest changes.

## Action Summary

This GitHub Action uses Claude Code, Codex, and other coding agents to find false-green tests (end-to-end tests that pass even when the expected behavior is broken) in Playwright and Cypress E2E suites. It helps identify these issues by providing each finding with a line number, evidence, and suggested fix for your agent to act on. The tool has been used to locate and fix over 16 false-green test cases across various projects.

## What's Changed

### Fixed

- The scanner confirms nested Playwright OR fallbacks such as `expect((value || true) || fallback).toBeTruthy()` as P0 `#4a`. The proof follows only OR expressions to a truthy literal with a bounded depth; intervening AND, unresolved leaves, negated matchers and strict-Boolean mismatches stay outside this new proof. Positive and precision guards cover the development regression; historical holdout accuracy is not remeasured.
- `doctor` reports observed Codex skill enable/disable rules and Claude plugin switches, with exact configuration paths and unreadable/invalid states. File readiness remains separate from effective session readiness; explicit runtime probes remain `NOT_RUN` until performed in the host.

- `doctor` separates scanner, review and generation file readiness, with named blockers and session readiness still `UNKNOWN`. A verified reviewer no longer inherits missing generation setup. Same-version plugin content and conflicting reviewer copies are checked, and restart guidance applies only when needed. Executable tests cover both hosts, missing runtimes, modified copies and unchanged project files.
- The scanner confirms Cypress literal-arithmetic sleeps such as `cy.wait(2 * 1000)` and `cy.wait(1000 + 500)` as P1 `#9b`. It proves only bounded, finite numeric-literal addition and multiplication; unresolved values, alias waits and mutated Cypress receivers are not promoted. This closes a development regression case, not a measured improvement on the historical holdouts.

### Repository tooling

- The full release gate runs the twelve independent frozen shell-oracle suite invocations with at most two processes, preserving their test inventory, original arguments and ordered logs. Every suite is awaited and any failure fails the stage; the frozen oracle is unchanged.

- A repeatable opt-in first-use smoke retains actual Codex/Claude tool evidence, frozen candidate inputs and before/after hashes for a targeted review and an unavailable-runtime case. Offline regressions guard the scorer and failure paths. A source-copy smoke does not claim installer or global-session certification.

- The CLI versus frozen-shell policy differential overlaps at most two independent fixture roots. All four scenarios, four policies, fresh oracle and CLI executions, and original assertions remain; no release-gate coverage was moved or removed for this change.

- The reviewer holdout runner computes the disclosure-window word sets of each skill file once instead of once per corpus label. Leak verdicts are unchanged; a new harness test compares every verdict with the previous per-label scan over the built-in corpus, the skill surface and synthetic disclosures swept across the window edge. A fake-runner call went from 13.7 s to 4.5 s. The runner's bytes changed, so reports now record a new `evaluator_sha256`. `compare-reviewer-holdouts.py` accepts only reports whose `evaluator_sha256` matches the runner in the same checkout, so reports made before this change cannot be compared from this checkout: rerun every arm, or compare old reports from the commit that produced them. Published results are unaffected because they replay from the archived source.
- The Node scanner suite in `ci-local.sh` runs test files with one worker fewer than the CPU cores, between 2 and 4, instead of always 2. `E2E_NODE_TEST_CONCURRENCY` (1 to 16) overrides it on a loaded host. On a 10-core Mac the suite went from 385 s to 200-215 s in three runs, each with 1,409 passed and 2 skipped tests.
- `ci-local.sh --all` adds two groups that guard no shipped behavior and leave the default `--full` run: `legacy` (the mechanism suites of the frozen 2026-10-22 shell scanner oracle, plus the legacy half of the rule-cap suite) and `experimental` (the `scripts/rotten-green/` assertion flip and the fixed-fault pilot). Hosted CI runs `--all` on main pushes, on a new weekly schedule and on manual runs; `--all` is the release gate. A scoped run selects either group when its own paths change. The current `scan.sh` checks that sat in the frozen stage (try/catch detection, scanning with network denied) stay in the product groups. Measured directly, the moved suites take 354 s (legacy 188 s, legacy rule cap 80 s, experimental 86 s).
- `review.sh --only=SECTION[,SECTION...]` runs just the named sections and labels its summary as partial. The parity drift smoke test uses it so each mutation case runs only the section that owns its check; a case mapped to the wrong section fails because its expected message is missing, and unmapped cases still run the full review. `ci-local.sh` and the pre-push hook always run every section, and a security-gate test pins that. `review.sh` now rejects unknown arguments. The drift smoke test went from 122 s to 46 s.

### Correction

- The 3.10.1 notes said the HOL Plugin Scanner runs its Cisco skill scan on every push and pull request. It never ran: the workflow left `install_cisco` false, so the action reported the sub-check as unavailable. Since `65277eab` the workflow sets `cisco_skill_scan: "off"`, because that location-less result made GitHub code scanning reject the SARIF upload; turning it on needs `install_cisco` and a review of its findings. Since `b75af2c7` the workflow sets `trust_repository_policy: "true"`, which action v1.2.821 requires before the reviewed exceptions in `.plugin-scanner.toml` affect the verdict.

### Documentation

- Agent setup now distinguishes generation-only gaps from review blockers, continues after confirmed scanner findings, preserves incomplete coverage, carries the original review request forward without another approval, and provides a concrete continuation prompt when a new session is needed.

- `SETUP.md`: step-by-step setup written for a coding agent to follow (detect the host, install the pinned skills, verify with `e2e-skills doctor`, run the read-only scan, offer a review), asking before anything that writes project files.
- README: the install section opens with a one-line prompt that points a coding agent at `SETUP.md` (all four languages).
- README: the definition paragraph says findings are written for the agent to act on (line, evidence and fix).
- README: the top image is now a real finding on `examples/locator-truthiness` (the line, why it always passes, the fix) rendered from scanner and reviewer output; it replaces the 1.5 MB banner with a 77 KB PNG.
- README image weight: the GIF download link is dropped (the inline short GIF and the MP4 cover it); the Kimi screenshot is resized and recompressed (238 KB to 45 KB) and the inline demo GIF is re-optimized (969 KB to 681 KB, same 71 frames and 7.2 s).

### Validation

- Full local release CI, security gate and Linux shipped-script checks passed on `cc554065`.
- Codex first-use workflow passed the targeted finding and unavailable-runtime cases.
- Claude live execution remains unverified due to a usage limit. Global installation/restart and browser readiness are not certified by this release smoke.

### npm publication verification

- `@voidmatcha/e2e-skills-scanner@3.10.2` is available on npm. Registry integrity matches the prepared release tarball.
- A fresh project-local npm installation passed a nested OR P0 detection smoke and the setup CLI help check.

### Post-release checks

- All E2E Skills CI jobs passed on the release commit after retrying the macOS runner allocation failure.
- Post-release CI policy correction `71280484` recognizes the synthetic doctor redaction-test value; the hosted HOL Plugin Scanner passed on that follow-up commit. The v3.10.2 tag and npm package are unchanged.

