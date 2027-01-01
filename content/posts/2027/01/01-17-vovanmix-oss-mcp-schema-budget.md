---
title: MCP Schema & Token Budget CI Gate
date: 2027-01-01 17:33:12 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/mcp-schema-budget
marketplace: https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate
version: v0.1.3
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  This GitHub Action, `mcp-schema-budget`, checks for silent schema rejections and context-token budget violations in a set of tools. It uses the `@standard-schema/spec` v1 adapter to ensure compatibility across different dialects and frameworks like Claude, OpenAI, Gemini, and Google's MCP server. The action also helps prevent token-bloat by measuring prompt footprint compliance against a committed budget file.
---


Version updated for **https://github.com/vovanmix-oss/mcp-schema-budget** to version **v0.1.3**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate) to find the latest changes.

## Action Summary

This GitHub Action, `mcp-schema-budget`, checks for silent schema rejections and context-token budget violations in a set of tools. It uses the `@standard-schema/spec` v1 adapter to ensure compatibility across different dialects and frameworks like Claude, OpenAI, Gemini, and Google's MCP server. The action also helps prevent token-bloat by measuring prompt footprint compliance against a committed budget file.

## What's Changed

Adds zero-config `--stdio "<cmd>"` and `--url "<http-url>"` live MCP server introspection plus `$GITHUB_STEP_SUMMARY` scorecard.
