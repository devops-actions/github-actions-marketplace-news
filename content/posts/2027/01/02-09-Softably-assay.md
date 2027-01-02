---
title: "Softably Assay"
date: 2027-01-02 09:39:24 +00:00
tags:
  - "Softably"
  - GitHub Actions
draft: false
repo: "https://github.com/Softably/assay"
marketplace: "https://github.com/marketplace/actions/softably-assay"
version: "v1.6.0"
dependentsNumber: "?"
actionType: "Composite"
actionSummary: "Softably Assay checks AI-written code on your machine before it is saved. It automates the process of compiling C# with the real Roslyn compiler, running type checkers and compilers you already have, scanning for leaked secrets and dangerous calls, and hands errors back to the AI so it can fix them."
---


Version updated for **https://github.com/Softably/assay** to version **v1.6.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/softably-assay) to find the latest changes.

## Action Summary

Softably Assay checks AI-written code on your machine before it is saved. It automates the process of compiling C# with the real Roslyn compiler, running type checkers and compilers you already have, scanning for leaked secrets and dangerous calls, and hands errors back to the AI so it can fix them.

## What's Changed

## Added
- `assay doctor [path]`: lists the languages in a project, which checker each gets (Roslyn or the pattern fallback, mypy/pyright or syntax only, tsc, go, cargo) and what to install when one is missing. `--all`, `--json`.
- `assay synthesize --test-project DIR`: runs your project's own tests on each candidate and sends failing tests back to the model. The file is restored if nothing passes.
- `assay check --fail-on error|warning|never` overrides the policy.
- GitHub Action: writes SARIF and uploads it to code scanning by default (non-fatal without code scanning), new `fail-on` and `python-version` inputs, `passed` and `sarif` outputs.

## Changed
- English-only CLI messages.
- Performance rule codes renamed from `ASTRIX-*` to `ASSAY-*` (update policies that name them).
- `server.json` on MCP Registry schema 2025-12-11.

Install: `pip install softably-assay==1.6.0`

```yaml
- uses: softably/assay@v1
```
