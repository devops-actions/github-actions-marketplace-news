---
title: QuorumPulse MCP & AI Skill Audit
date: 2026-12-31 02:04:57 +00:00
tags:
  - quorumpulse
  - GitHub Actions
draft: false
repo: https://github.com/quorumpulse/audit-action
marketplace: https://github.com/marketplace/actions/quorumpulse-mcp-ai-skill-audit
version: v1.0.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action audits a repository for potential security vulnerabilities and misconfigurations related to the MCP (Multi-Country Platform) and AI Skill configurations, ensuring they are secure and compliant. It performs an offline audit using the Quorumpulse CLI and provides detailed reports on findings through inline GitHub PR annotations, which can help prevent security issues during CI processes.
---


Version updated for **https://github.com/quorumpulse/audit-action** to version **v1.0.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/quorumpulse-mcp-ai-skill-audit) to find the latest changes.

## Action Summary

This GitHub Action audits a repository for potential security vulnerabilities and misconfigurations related to the MCP (Multi-Country Platform) and AI Skill configurations, ensuring they are secure and compliant. It performs an offline audit using the Quorumpulse CLI and provides detailed reports on findings through inline GitHub PR annotations, which can help prevent security issues during CI processes.

## What's Changed

Initial release of the official QuorumPulse GitHub Action (`quorumpulse/audit-action@v1`).

### Highlights
- Runs the zero-dependency MIT CLI (`npx --yes quorumpulse@0.1.2 audit`) in CI on every PR touching MCP configs or AI skill files.
- Flags known 2026 MCP supply-chain IOCs, typosquatted packages, hardcoded secrets, shell-wrapper chains, and prompt-injection patterns in skill markdown.
- **100% offline by default** (`offline: true`) — zero network egress, zero telemetry, zero API keys required.
- Outputs structured `findings-count`, `critical-count`, and `json-report` values plus clean GitHub Actions Job Summary.

### Usage
```yaml
- uses: quorumpulse/audit-action@v1
  with:
    path: .
    fail-on: high
```
