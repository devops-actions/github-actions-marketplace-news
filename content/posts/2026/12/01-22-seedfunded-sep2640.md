---
title: SEP-2640 Skills over MCP Check
date: 2026-12-01 22:50:36 +00:00
tags:
  - seedfunded
  - GitHub Actions
draft: false
repo: https://github.com/seedfunded/sep2640
marketplace: https://github.com/marketplace/actions/sep-2640-skills-over-mcp-check
version: v1.2.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  `sep2640` is a comprehensive Zero-dependency linter, auto-fixer, and security audit tool that enforces the SEP-2640 semantic spec for skills over MCP servers. It checks SHA-256 integrity, byte size, URI-segment vs. `frontmatter.name`, parity between `skills/list` and `skills/get`, cache hints, resource rules, file counts, metadata formatting, tool usage, and injection risks. The action also supports multi-server fleet auditing, in-flight remote security scanning, and SARIF 2.1.0 reporting for CI integration.
---


Version updated for **https://github.com/seedfunded/sep2640** to version **v1.2.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/sep-2640-skills-over-mcp-check) to find the latest changes.

## Action Summary

`sep2640` is a comprehensive Zero-dependency linter, auto-fixer, and security audit tool that enforces the SEP-2640 semantic spec for skills over MCP servers. It checks SHA-256 integrity, byte size, URI-segment vs. `frontmatter.name`, parity between `skills/list` and `skills/get`, cache hints, resource rules, file counts, metadata formatting, tool usage, and injection risks. The action also supports multi-server fleet auditing, in-flight remote security scanning, and SARIF 2.1.0 reporting for CI integration.

## What's Changed

Minor release: multi-server .mcp.json / .vscode/mcp.json fleet auditor (sep2640 audit) with cross-server skill name collision detection, startup metadata token budget, and unified lockfile; in-flight zero-disk remote security scanner in probe (SEC001-SEC004, BUDGET001-003); deep SEP-2640 conformance checks (WIRE021-WIRE028); deterministic lint --fix auto-fixer; 26/26 passing tests.
