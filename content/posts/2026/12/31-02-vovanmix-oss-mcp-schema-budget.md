---
title: MCP Schema & Token Budget CI Gate
date: 2026-12-31 02:41:21 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/mcp-schema-budget
marketplace: https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate
version: v0.1.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action validates the compatibility of tool schemas across different client dialects and ensures that they do not exceed token budgets set by a `.mcp-budget.json` file. It helps prevent silent schema rejections and context-window token bloat, ensuring that MCP production deployments are stable and within expected limits.
---


Version updated for **https://github.com/vovanmix-oss/mcp-schema-budget** to version **v0.1.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate) to find the latest changes.

## Action Summary

This GitHub Action validates the compatibility of tool schemas across different client dialects and ensures that they do not exceed token budgets set by a `.mcp-budget.json` file. It helps prevent silent schema rejections and context-window token bloat, ensuring that MCP production deployments are stable and within expected limits.

## What's Changed

Initial GitHub Marketplace release of `mcp-schema-budget` (`v0.1.0`).

- Deterministic cross-client MCP tool-schema validator and prompt-token budget regression gate
- Runs locally inside GitHub Actions with composite `action/cli.mjs` / `dist/cli.js` execution
- Designed to catch oversized or incompatible tool schemas in CI before merge
- MIT licensed, zero telemetry
