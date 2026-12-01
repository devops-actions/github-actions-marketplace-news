---
title: clawleak — AI Agent Secret Scanner
date: 2026-12-01 22:35:52 +00:00
tags:
  - tranhoangtu-it
  - GitHub Actions
draft: false
repo: https://github.com/tranhoangtu-it/clawleak
marketplace: https://github.com/marketplace/actions/clawleak-ai-agent-secret-scanner
version: v1.28.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  Clawleak is a command-line utility that scans and cleans up plaintext secrets, such as database URIs and API keys, found in hidden local files used by Claude Code, Cursor, Codex, Gemini CLI, Cline, Continue, Zed, Aider & MCP. It uses zero runtime dependencies and can scan 14 different stores for leaks, including `.claude/settings.local.json` for Bash command rules. The tool can losslessly redact JSON/JSONL records by parsing them and replacing sensitive information with placeholders without breaking syntax.
---


Version updated for **https://github.com/tranhoangtu-it/clawleak** to version **v1.28.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/clawleak-ai-agent-secret-scanner) to find the latest changes.

## Action Summary

Clawleak is a command-line utility that scans and cleans up plaintext secrets, such as database URIs and API keys, found in hidden local files used by Claude Code, Cursor, Codex, Gemini CLI, Cline, Continue, Zed, Aider & MCP. It uses zero runtime dependencies and can scan 14 different stores for leaks, including `.claude/settings.local.json` for Bash command rules. The tool can losslessly redact JSON/JSONL records by parsing them and replacing sensitive information with placeholders without breaking syntax.

## What's Changed

## clawleak v1.28.1 — CI Reliability & Playground Verification
- Streamlined `.github/workflows/ci.yml` across `ubuntu-latest` & `windows-latest` with automated `npm run build:web` browser bundle checks.
- Synced `v1.28.1` across CLI, SDK, Playground metadata, and docs (`137/137` Vitest tests passed, `0` skipped).

