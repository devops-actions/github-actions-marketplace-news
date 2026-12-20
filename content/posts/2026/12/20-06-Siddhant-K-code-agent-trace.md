---
title: agent-trace eval
date: 2026-12-20 06:52:55 +00:00
tags:
  - Siddhant-K-code
  - GitHub Actions
draft: false
repo: https://github.com/Siddhant-K-code/agent-trace
marketplace: https://github.com/marketplace/actions/agent-trace-eval
version: v0.142.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `agent-strace` records a coding agent's session locally and provides three read modes: `review`, which posts findings on the pull request; `share`, which writes a privacy-minimized evidence packet; and `cognitive-debt`, which shows lines merged without review.
---


Version updated for **https://github.com/Siddhant-K-code/agent-trace** to version **v0.142.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-trace-eval) to find the latest changes.

## Action Summary

`agent-strace` records a coding agent's session locally and provides three read modes: `review`, which posts findings on the pull request; `share`, which writes a privacy-minimized evidence packet; and `cognitive-debt`, which shows lines merged without review.

## What's Changed

A test command can exit 0 even when every test was skipped. When a complete summary shows only skips or an empty run, `agent-strace review` keeps the exit code and marks the run `unknown`. If it is the latest run, validation is `partial`. A skipped retry leaves an earlier failure unresolved.

For [background tests](https://github.com/Siddhant-K-code/agent-trace/blob/v0.142.0/docs/capture-matrix.md#background-test-runs), review can now recover a pass or failure from one unambiguous later read of the same log. It names the source and counts edits from the original launch. Both changes can affect checks configured with `--fail-on`.

[Recorded checks](https://github.com/Siddhant-K-code/agent-trace/blob/v0.142.0/docs/review.md#artifacts-tab) link to the last run when it is in the published packet. If the preview opens at the top, search for the step number shown in the row. Minimized labels show the runner, check type and outcome without the original command, arguments or paths.

## What's Changed
* fix(review): keep all-skipped test runs inconclusive even on exit zero by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/791
* feat(review): link recorded checks to their last evidence step by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/792
* fix(review): recover background test outcomes from a later log read by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/793
* release: 0.142.0 by @Siddhant-K-code in https://github.com/Siddhant-K-code/agent-trace/pull/794


**Full Changelog**: https://github.com/Siddhant-K-code/agent-trace/compare/v0.141.2...v0.142.0
