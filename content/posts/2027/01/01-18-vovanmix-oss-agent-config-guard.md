---
title: Agent Config Guard (MCP & AI Config Security Scanner)
date: 2027-01-01 18:31:23 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/agent-config-guard
marketplace: https://github.com/marketplace/actions/agent-config-guard-mcp-ai-config-security-scanner
version: v0.1.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The GitHub Action `agent-config-guard` scans AI coding agent configurations to detect and report security vulnerabilities, execution risks, and potential OPSEC issues using rules such as hardcoded secrets, shell hook injection, Trojan-Unicode, and OPSEC scanner. It outputs OASIS SARIF 2.1.0 reports for GitHub Code Scanning, JUnit XML, and GitHub Actions workflow annotations, helping developers ensure the safety and security of their agent configurations.
---


Version updated for **https://github.com/vovanmix-oss/agent-config-guard** to version **v0.1.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-config-guard-mcp-ai-config-security-scanner) to find the latest changes.

## Action Summary

The GitHub Action `agent-config-guard` scans AI coding agent configurations to detect and report security vulnerabilities, execution risks, and potential OPSEC issues using rules such as hardcoded secrets, shell hook injection, Trojan-Unicode, and OPSEC scanner. It outputs OASIS SARIF 2.1.0 reports for GitHub Code Scanning, JUnit XML, and GitHub Actions workflow annotations, helping developers ensure the safety and security of their agent configurations.

## What's Changed

Adds `npx agent-config-guard fix [--dry-run]` auto-remediation (`npx -y`, `http://` -> `https://`) and GitHub PR Markdown scorecard (`$GITHUB_STEP_SUMMARY`).
