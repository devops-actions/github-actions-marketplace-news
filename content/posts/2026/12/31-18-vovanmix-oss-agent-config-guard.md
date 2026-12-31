---
title: Agent Config Guard (MCP & AI Config Security Scanner)
date: 2026-12-31 18:20:33 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/agent-config-guard
marketplace: https://github.com/marketplace/actions/agent-config-guard-mcp-ai-config-security-scanner
version: v0.1.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action scans AI coding agent configurations for hard-coded secrets, shell-hook injection vulnerabilities, Trojan-Unicode characters, and other security risks, generating OASIS SARIF 2.1.0 reports suitable for GitHub Code Scanning, JUnit XML output, and GitHub Actions workflow annotations. It helps maintain the integrity of AI development environments by identifying potential security issues in configuration files related to CLAUDE, CODEX, CURSOR, MCP settings, and more.
---


Version updated for **https://github.com/vovanmix-oss/agent-config-guard** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/agent-config-guard-mcp-ai-config-security-scanner) to find the latest changes.

## Action Summary

This GitHub Action scans AI coding agent configurations for hard-coded secrets, shell-hook injection vulnerabilities, Trojan-Unicode characters, and other security risks, generating OASIS SARIF 2.1.0 reports suitable for GitHub Code Scanning, JUnit XML output, and GitHub Actions workflow annotations. It helps maintain the integrity of AI development environments by identifying potential security issues in configuration files related to CLAUDE, CODEX, CURSOR, MCP settings, and more.

## What's Changed

### Security Rule Additions & False-Positive Fixes
- Add `ACG106` (`DangerousRuntimeEnvInjection`) detecting execution-hijacking `env` variables (`NODE_OPTIONS --require/--import/--loader/--inspect`, `LD_PRELOAD`, `DYLD_INSERT_LIBRARIES`, `BASH_ENV`, `PYTHONPATH`, `GIT_SSH_COMMAND`) across `.mcp.json`, `.claude/settings.json`, and `.codex/config.toml`.
- Detect inline script interpreter RCE (`node -e`, `python3 -c`, `perl -e`, `ruby -e`, `deno eval`) in hooks and MCP server definitions.
- Extend `ACG202` to non-fenced plaintext prompt-override and credential-exfiltration directives in instruction files.
- Suppress `ACG302` false positives on fenced code blocks, backticked inline literals, and prohibitive/example documentation lines in Markdown instruction files.
