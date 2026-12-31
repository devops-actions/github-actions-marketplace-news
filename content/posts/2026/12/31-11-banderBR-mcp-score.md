---
title: MCP Score
date: 2026-12-31 11:00:43 +00:00
tags:
  - banderBR
  - GitHub Actions
draft: false
repo: https://github.com/banderBR/mcp-score
marketplace: https://github.com/marketplace/actions/mcp-score
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the auditing of Model Context Protocol (MCP) servers to provide a quality and security score out of 100. It solves problems related to missing descriptions, untyped parameters, and invisible characters in MCP server documentation, helping agents make informed decisions about trusting or deploying these servers. The action can audit servers via stdio or HTTP, output reports in various formats, and provides recommendations for improving the server's security score.
---


Version updated for **https://github.com/banderBR/mcp-score** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-score) to find the latest changes.

## Action Summary

This GitHub Action automates the auditing of Model Context Protocol (MCP) servers to provide a quality and security score out of 100. It solves problems related to missing descriptions, untyped parameters, and invisible characters in MCP server documentation, helping agents make informed decisions about trusting or deploying these servers. The action can audit servers via stdio or HTTP, output reports in various formats, and provides recommendations for improving the server's security score.

## What's Changed

- Audited 60 popular MCP servers live: 56 scored, only 2 in A, median 72.5. Azure 57/D with 74 tools and ~15.5k context tokens, Firebase 64/D, Atlassian 61/D.
- `mcp-score init` scaffolds config + workflow + badge in one command.
- SARIF and JUnit outputs for CI/code scanning.
- `--watch` re-scoring.
- New schema checks.
- Shareable leaderboard HTML page.
- 92 tests passing; zero dependencies; MIT.
