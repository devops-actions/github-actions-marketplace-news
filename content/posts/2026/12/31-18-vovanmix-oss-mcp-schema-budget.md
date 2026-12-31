---
title: MCP Schema & Token Budget CI Gate
date: 2026-12-31 18:15:53 +00:00
tags:
  - vovanmix-oss
  - GitHub Actions
draft: false
repo: https://github.com/vovanmix-oss/mcp-schema-budget
marketplace: https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate
version: v0.1.2
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `mcp-schema-budget` GitHub Action and package are a suite of tools designed to ensure cross-client compatibility in Model Context Protocol (MCP) tool schemas, maintain token budgets for deterministic prompt generation, and validate schema integrity. It helps prevent production regressions by auditing JSON Schemas against specific constraints and measuring the token usage per tool across all MCP clients, ensuring compliance with maximum limits. The action provides both programmatic and command-line interfaces to run these checks and generate reports for integration into CI pipelines.
---


Version updated for **https://github.com/vovanmix-oss/mcp-schema-budget** to version **v0.1.2**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/mcp-schema-token-budget-ci-gate) to find the latest changes.

## Action Summary

The `mcp-schema-budget` GitHub Action and package are a suite of tools designed to ensure cross-client compatibility in Model Context Protocol (MCP) tool schemas, maintain token budgets for deterministic prompt generation, and validate schema integrity. It helps prevent production regressions by auditing JSON Schemas against specific constraints and measuring the token usage per tool across all MCP clients, ensuring compliance with maximum limits. The action provides both programmatic and command-line interfaces to run these checks and generate reports for integration into CI pipelines.

## What's Changed

### Dialect & Zod v4 Normalizer Fixes
- Harden `normalizeSchemaForOpenAiStrict` (verified end-to-end with `zod@4.6.7`): strip OpenAI-rejected validation keywords into `description`, append `null` to widened optional `enum` arrays, wrap optional `const`/`$ref` cleanly without `$ref` siblings, and throw explicit `TypeError` on dynamic `z.record()` maps instead of zeroing them out.
- Align `google-gemini` with modern Gemini JSON Schema (`parametersJsonSchema`) and move legacy OpenAPI 3.0 `parameters` restrictions (`MSB102` / `MSB203`) to `google-gemini-openapi`.
- Complete `openai-strict` and `anthropic-claude` / `anthropic-strict` rejected keyword tables.
- Keep untyped Draft 2020-12 arrays (`MSB008`) as a non-blocking warning under pure `mcp-2026-core` and stop fabricating missing `inputSchema` (`MSB003`).
