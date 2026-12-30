---
title: specprism check
date: 2026-12-30 11:00:43 +00:00
tags:
  - yamaceay
  - GitHub Actions
draft: false
repo: https://github.com/yamaceay/specprism
marketplace: https://github.com/marketplace/actions/specprism-check
version: v0.15.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  specprism is a GitHub Action that automates API specification compliance and change analysis. It reads API specifications (OpenAPI, Swagger) and code from various frameworks into one tree, compares two versions, and checks for breaking changes with an explanation. The action helps teams understand why changes occur and ensures compatibility between specs and code by identifying discrepancies and missing fields.
---


Version updated for **https://github.com/yamaceay/specprism** to version **v0.15.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/specprism-check) to find the latest changes.

## Action Summary

specprism is a GitHub Action that automates API specification compliance and change analysis. It reads API specifications (OpenAPI, Swagger) and code from various frameworks into one tree, compares two versions, and checks for breaking changes with an explanation. The action helps teams understand why changes occur and ensures compatibility between specs and code by identifying discrepancies and missing fields.

## What's Changed

Release pull request: #99

Install: `uv tool install specprism==0.15.0` ([PyPI](https://pypi.org/project/specprism/0.15.0/))

### Added

- `--format plain`: the `md` report without Markdown, with aligned counts.
- `mirrors: a` on an `equivalence` drift check: impl's changes that exactly
  repeat a linked api change take its verdict and are shown once. So one
  `known_change` on the committed spec explains an intended breaking change
  in a FastAPI or `--export` setup, which before also needed one for the
  code's copy. `init --fastapi` and `init --export` write it, and
  `knowhow lint` suggests it (ADR 0012).
- `same_as` on findings in the `changes`, `json` and `sarif` formats, for a
  copy: the finding it repeats. An added field: every finding is still one
  record, and no existing field changed. `md` shows a copy on the line of
  the finding it repeats, and counts lines.

### Changed

- `check` in a terminal (stdout is a terminal, no `--output`) now prints
  `plain` by default; use `-f md` for the old output. Files, pipes and the
  Action, which passes `--format md`, still get `md` (ADR 0013).
- The `md` report marks an unexplained warning ⚠️ and unexplained info ℹ️
  instead of ❌, so only findings that fail the check get ❌. Anyone
  grepping reports for ❌ now finds only failing ones; the summary table
  and `json` are unchanged.

### Upgrading

- A setup made with `init --fastapi` or `init --export` before this
  release: add `mirrors: a` to both entries in
  `knowhow/drift.knowhow.yaml` (or rerun `init` with `--force`).

### Fixed

- The pull request that adds specprism with `init --fastapi` or
  `init --export` no longer fails: with `--export`, a base revision without
  `specprism.yaml` is not exported or read. That run checks drift only and
  warns "origin/main has no specprism.yaml yet: checking drift only";
  later pull requests are checked against their base as before. Any other
  failure of the export at the base is still an error (ADR 0011).


