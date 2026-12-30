---
title: Watchtower Eval — AI Agent Security & Anti-Reward-Hacking Scanner
date: 2026-12-30 09:38:45 +00:00
tags:
  - B-Nischal
  - GitHub Actions
draft: false
repo: https://github.com/B-Nischal/watchtower-eval
marketplace: https://github.com/marketplace/actions/watchtower-eval-ai-agent-security-anti-reward-hacking-scanner
version: v0.2.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action, `watchtower-eval`, is a lightweight and deterministic Python CI scanner designed to detect potential security vulnerabilities in AI-agent and MCP repositories. It automates the identification of indirect prompt injection, tool poisoning, selected OWASP security rules, SHA-256 schema rug-pull or manifest drift, GPL/AGPL license blockers, and AI coding-agent pytest reward hacking. The action outputs SARIF 2.1.0 format for easy integration with GitHub Code Scanning, allowing developers to quickly identify and address potential vulnerabilities in their repositories.
---


Version updated for **https://github.com/B-Nischal/watchtower-eval** to version **v0.2.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/watchtower-eval-ai-agent-security-anti-reward-hacking-scanner) to find the latest changes.

## Action Summary

This GitHub Action, `watchtower-eval`, is a lightweight and deterministic Python CI scanner designed to detect potential security vulnerabilities in AI-agent and MCP repositories. It automates the identification of indirect prompt injection, tool poisoning, selected OWASP security rules, SHA-256 schema rug-pull or manifest drift, GPL/AGPL license blockers, and AI coding-agent pytest reward hacking. The action outputs SARIF 2.1.0 format for easy integration with GitHub Code Scanning, allowing developers to quickly identify and address potential vulnerabilities in their repositories.

## What's Changed

## Watchtower Eval v0.2.0

- **MCP Static Security Auditor (`watchtower-eval mcp-audit`):** Checks MCP configurations and server definitions against selected OWASP MCP rules (`MCP01`, `MCP02`, `MCP03`, `MCP05`, `MCP06`, `MCP07`, `MCP08`), including `MCP03:2025-UNPINNED` (`HIGH`) rug-pull / unpinned version detection.
- **SARIF 2.1.0 Output:** Both `scan` and `mcp-audit` support `--format sarif` for GitHub Code Scanning uploads.
- **AST Skip-Masking:** Class-level `@pytest.mark.skip`, `@unittest.skip`, and `unittest.skipUnless` detection in `watchtower-eval scan`.
- **GitHub Action:** Automated scan, MCP audit, SARIF upload, and severity gating.
