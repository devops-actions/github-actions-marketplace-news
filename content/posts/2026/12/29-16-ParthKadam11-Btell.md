---
title: Btell check
date: 2026-12-29 16:58:53 +00:00
tags:
  - ParthKadam11
  - GitHub Actions
draft: false
repo: https://github.com/ParthKadam11/Btell
marketplace: https://github.com/marketplace/actions/btell-check
version: v1.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Btell is a tool that evaluates AI coding agent telemetry to ensure it meets specific audit criteria. It checks for various aspects such as denied actions, commands using variables, token usage, cost, conversations, retries, and sub-agents. Each check provides feedback on whether the telemetry complies with expected standards or suggests necessary corrections. Btell supports multiple input formats including JSON, JSONL, NDJSON, zip files, and folders of captures.
---


Version updated for **https://github.com/ParthKadam11/Btell** to version **v1.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/btell-check) to find the latest changes.

## Action Summary

Btell is a tool that evaluates AI coding agent telemetry to ensure it meets specific audit criteria. It checks for various aspects such as denied actions, commands using variables, token usage, cost, conversations, retries, and sub-agents. Each check provides feedback on whether the telemetry complies with expected standards or suggests necessary corrections. Btell supports multiple input formats including JSON, JSONL, NDJSON, zip files, and folders of captures.

## What's Changed

Btell now runs 11 checks (`checks_version` 5). This release corrects several wrong results and makes the CLI, the GitHub Action, the browser, and the published matrix use one Go evaluator.

## Changes

- Denials recorded in structured fields such as `error.type=policy_violation` now count.
- `cost-attribute-missing` is replaced by `cost-source-unmarked`. Reporting cost is optional. When cost is reported, it must name its source or be marked as an estimate. Claude Code's `cost_usd` is recognized, and `github.copilot.cost` is excluded because GitHub documents it as a billing multiplier.
- `resolved-command-not-template` accepts the original command when the tool call has enough context to trace it, and fails when a secret is exposed.
- Token checks compare each series with what the local model reported. `gen_ai.usage.input_tokens` must include cached tokens.
- On an ordinary capture, checks that lack evidence stay `NOT-EVALUATED`. When an `otlp.json` sits next to the `meta.json` from `scripts/capture.py`, the CLI uses that ground truth.
- `btell version` reports the release version.

## Removed

- `emitter-off-empty` and `tool-success-did-nothing`.
- The legacy Go test rig and its `smoke` scenario. Use `scripts/capture.py`.

Passing a removed or renamed check to `--check` now returns an error. Record new captures with `scripts/capture.py` to get the full set of results.

## Published matrix

Claude Code 2.1.358, Codex CLI 0.180.0, Gemini CLI 0.74.1, and GitHub Copilot CLI 1.0.129 ran the same five scripted tests on Windows. Of 44 results, 38 passed, 3 failed, and 3 were not scored. See the [limitations](https://github.com/ParthKadam11/Btell/blob/v1.3.0/README.md#limitations).

## Install

```bash
go install github.com/ParthKadam11/Btell/cmd/btell@v1.3.0
```

Or download a binary below and verify it against `checksums.txt`.

Full Changelog: https://github.com/ParthKadam11/Btell/compare/v1.2.0...v1.3.0
