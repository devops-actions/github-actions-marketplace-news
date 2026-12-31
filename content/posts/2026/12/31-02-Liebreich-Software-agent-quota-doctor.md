---
title: Agent Quota & Context-Bloat Doctor
date: 2026-12-31 02:16:49 +00:00
tags:
  - Liebreich-Software
  - GitHub Actions
draft: false
repo: https://github.com/Liebreich-Software/agent-quota-doctor
marketplace: https://github.com/marketplace/actions/agent-quota-context-bloat-doctor
version: v1.0.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  The GitHub Action `@v1` of the Agent Quota & Context-Bloat Doctor tool automates the scanning and auditing of agent context files in a repository's pull requests to ensure they do not exceed specific quota limits or contain unnecessary tokens, thus preventing potential security risks and improving development efficiency. The action runs locally on the runner without requiring any external API keys, ensuring zero egress and zero hijacked previews.
---


Version updated for **https://github.com/Liebreich-Software/agent-quota-doctor** to version **v1.0.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-quota-context-bloat-doctor) to find the latest changes.

## Action Summary

The GitHub Action `@v1` of the Agent Quota & Context-Bloat Doctor tool automates the scanning and auditing of agent context files in a repository's pull requests to ensure they do not exceed specific quota limits or contain unnecessary tokens, thus preventing potential security risks and improving development efficiency. The action runs locally on the runner without requiring any external API keys, ensuring zero egress and zero hijacked previews.

## What's Changed

### What's New in `v1.0.1`
- Adds **zero-dependency composite GitHub Action (`action.yml`)** and green public CI workflow (`run #52703799563`).
- Run directly in GitHub Actions (`mode: scan` is free forever & read-only; `mode: ci-gate` emits SARIF 2.1.0 / JUnit XML with offline Ed25519 JWT passed via `env:` only):
```yaml
- uses: Liebreich-Software/agent-quota-doctor@v1
  with:
    mode: scan
    directory: .
```
- Re-attaches identical verified `v1.0.0` CLI, VS Code VSIX, and JetBrains plugin artifacts (`SHA256SUMS.txt` `3/3 OK`).
