---
title: CmdProof
date: 2027-01-01 09:42:43 +00:00
tags:
  - MajidAsghariTabrizi
  - GitHub Actions
draft: false
repo: https://github.com/MajidAsghariTabrizi/cmdproof
marketplace: https://github.com/marketplace/actions/cmdproof
version: v0.3.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, CmdProof, checks proposed CLI commands against evidence-backed command specifications to prevent invalid or unsupported commands before they execute. It returns findings, evidence, and a correction plan to help developers catch mistakes early.
---


Version updated for **https://github.com/MajidAsghariTabrizi/cmdproof** to version **v0.3.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/cmdproof) to find the latest changes.

## Action Summary

This GitHub Action, CmdProof, checks proposed CLI commands against evidence-backed command specifications to prevent invalid or unsupported commands before they execute. It returns findings, evidence, and a correction plan to help developers catch mistakes early.

## What's Changed

# CmdProof v0.3.1

Correction API, in-memory scanning, and refreshed documentation.

## Highlights

- **Correction API:** `cmdproof.build_correction(command)` returns a typed
  `CorrectionPlan` (`correction_schema: "cmdproof-correction-v1"`). It applies
  only high-confidence single-token suggestions, re-validates every step with
  the same static engine, keeps medium/low-confidence or ambiguous suggestions
  as review-only options, preserves the original command and reports
  `original_command_executed: false`. Schema:
  `schemas/correction-plan.schema.json`.
- **In-memory scanning:** `cmdproof.scan_text(text, filename="README.md",
  policy="warn")` runs the same Markdown/shell/YAML/Dockerfile extractors and
  validator as `cmdproof scan` on text in memory, without touching disk. It
  powers the browser Report card through Pyodide.
- **Playground correction plan:** the live Playground now shows the original
  command, the changed token as a diff, the confidence and specification
  version, the revalidated corrected command with a copy button, and
  review-only options that are never applied automatically.
- **Fixes and docs:** `cmdproof explain` catalog examples now reproduce their
  finding codes (PR #18 by @cdszz); `docs/PYTHON_API.md` documents the public
  Python API; the PyPI long description was refreshed from the current README;
  action references and install examples use v0.3.1.

## Upgrade

```bash
uv tool install --upgrade "cmdproof[mcp]"
# or: pipx upgrade cmdproof ; pip install --upgrade "cmdproof[mcp]"
```

GitHub Action users: `uses: MajidAsghariTabrizi/cmdproof@v0.3.1`.

## Compatibility

- `schema_version: "1"` for `ValidationResult`, `ScanResult` and `CommandSpec`
  is unchanged; the correction representation is additive and versioned
  separately.
- `VALID` remains static validation only — CmdProof never executes a command
  and `VALID` is not execution approval.

