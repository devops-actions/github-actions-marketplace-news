---
title: Shoten AI Security Scan
date: 2026-12-30 18:47:51 +00:00
tags:
  - shotensec
  - GitHub Actions
draft: false
repo: https://github.com/shotensec/shoten-action
marketplace: https://github.com/marketplace/actions/shoten-ai-security-scan
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks AI-layer files in public repositories for security vulnerabilities using Shoten's hosted `/v1/check` engine. It automates the scanning of agent instructions, MCP server configurations, skills, chat templates, and startup hooks to detect potential risks. The action provides options to fail a workflow based on severity levels and requires complete coverage by default.
---


Version updated for **https://github.com/shotensec/shoten-action** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/shoten-ai-security-scan) to find the latest changes.

## Action Summary

This GitHub Action checks AI-layer files in public repositories for security vulnerabilities using Shoten's hosted `/v1/check` engine. It automates the scanning of agent instructions, MCP server configurations, skills, chat templates, and startup hooks to detect potential risks. The action provides options to fail a workflow based on severity levels and requires complete coverage by default.

## What's Changed

First release of Shoten AI Security Scan (v0.1.0). This Action is a lightweight thin client that sends your public repository URL to Shoten's hosted `/v1/check` deterministic engine.

### What is included
- Calls `https://api.shotensec.com/v1/check` for public GitHub repositories. No API key is needed; an optional `api-key` unlocks exact file and line locations for credential findings.
- Supports default-branch scans and pinned `commit-sha` Pull Request scans.
- Writes local SARIF 2.1.0 (`sarif_file`) and JSON (`report_file`) reports, plus a short GitHub Step Summary.
- Configurable `fail-on` severity gate (`none`, `low`, `medium`, `high`, `critical`) and `require-complete` coverage gate.
- Runs on Python 3.11+ standard library only, with no third-party packages installed on the runner.

### Verified on
- Commit: `b4f4f2fa90bf14de2c4205f7d343f4adef943030` (CI verified on `c7f78e965b7e129443d7c3d67f2772f2835670a5`)
- Runner: `ubuntu-latest` (including `github/codeql-action/upload-sarif` ingestion)
- Verification run: https://github.com/shotensec/shoten-action/actions/runs/52755001934

### Notes and limits
- Public GitHub repositories only. For private repositories, use https://www.shotensec.com/app.
- Deterministic static checks only (no AI Judge). A passing run is not a security certification.
- Privacy policy: https://www.shotensec.com/privacy | Support: support@shotensec.com
