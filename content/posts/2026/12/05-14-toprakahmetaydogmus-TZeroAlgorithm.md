---
title: T-Zero Architecture & Quality Guard
date: 2026-12-05 14:22:40 +00:00
tags:
  - toprakahmetaydogmus
  - GitHub Actions
draft: false
repo: https://github.com/toprakahmetaydogmus/TZeroAlgorithm
marketplace: https://github.com/marketplace/actions/t-zero-architecture-quality-guard
version: v12.4.3
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  T-Zero is a free, open-source tool that reduces code noise and improves security by preparing a clean package of only relevant files for AI coding assistants like Cursor or Claude. It keeps essential files intact while removing irrelevant ones and scanning for sensitive information before sending them to the AI. This helps extend plan limits and ensures safer usage of APIs and other sensitive data.
---


Version updated for **https://github.com/toprakahmetaydogmus/TZeroAlgorithm** to version **v12.4.3**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/t-zero-architecture-quality-guard) to find the latest changes.

## Action Summary

T-Zero is a free, open-source tool that reduces code noise and improves security by preparing a clean package of only relevant files for AI coding assistants like Cursor or Claude. It keeps essential files intact while removing irrelevant ones and scanning for sensitive information before sending them to the AI. This helps extend plan limits and ensures safer usage of APIs and other sensitive data.

## What's Changed

> **Support address correction:** Use [v12.4.4 or later](https://github.com/toprakahmetaydogmus/TZeroAlgorithm/releases/tag/v12.4.4). This historical build may show legacy payment destinations. The maintainer accepts native ETH on Ethereum mainnet at the address listed in the [current support section](https://tzero-indol.vercel.app/#support).

## C# context pruning

- Parse C# with Tree-sitter and preserve properties, accessor declarations, and multi-line method signatures.
- Prune method and accessor bodies, expression bodies, and field and property initializers from the generated context.
- Include C# files in offline CLI workspace context and share the parser with the MCP pruning tool.
- Cover both entry points with synthetic C# tests. Avalonia `.axaml` files are outside this change.

