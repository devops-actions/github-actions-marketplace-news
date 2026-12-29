---
title: Novus Rag Review
date: 2026-12-29 11:17:05 +00:00
tags:
  - JSNavas
  - GitHub Actions
draft: false
repo: https://github.com/JSNavas/novus-rag
marketplace: https://github.com/marketplace/actions/novus-rag-review
version: v11.9.253
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the creation of a Semantic Retrieval Agent (SRA) named Novus Rag, which helps AI agents understand and plan changes in codebases by indexing their knowledge across multiple repositories. It provides features like context-aware planning with `path:line` references, detecting regressions by reviewing changes against existing patterns and conventions, and checking for breaking project rules before making edits. The action simplifies the process of integrating a powerful semantic search agent into an AI development workflow.
---


Version updated for **https://github.com/JSNavas/novus-rag** to version **v11.9.253**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/novus-rag-review) to find the latest changes.

## Action Summary

This GitHub Action automates the creation of a Semantic Retrieval Agent (SRA) named Novus Rag, which helps AI agents understand and plan changes in codebases by indexing their knowledge across multiple repositories. It provides features like context-aware planning with `path:line` references, detecting regressions by reviewing changes against existing patterns and conventions, and checking for breaking project rules before making edits. The action simplifies the process of integrating a powerful semantic search agent into an AI development workflow.

## What's Changed

- **`review`, `review_change` and the GitHub Action no longer block correct code.** These were reported as ❌ and are not errors:
  - Code written inside a string (a generator, a demo, a template): its routes, tables and columns are not the ones of this file, and its SQL is not run here. The SQL your program does run from a string is still checked.
  - Names in test files: a test double carries the name of what it replaces, and a test may create any table. The compiler, the debug leftovers and the rest of the checks still run on tests.
  - Names whose last word is a noun (`storage_change`, `order_list`) or that already start with another verb (`merge_insert`, `prepare_review`). `order_update` is still reported where the project writes the verb first.
  - `emit`, `publish`, `notify` and `send` are four actions, so none is suggested in place of another.
- **The server starts from the MCP registry.** `novus-rag mcp` runs it over stdio and the registry entry uses it. Before, a client that installed Novus Rag from the registry ran `novus-rag` alone, which prints the help. Clients configured with `mcp-config` were not affected and need no change.
- [PRIVACY.md](https://github.com/JSNavas/novus-rag/blob/main/PRIVACY.md) says what stays on your machine, what is sent and to whom, and how to delete it.
- The README shows the command that connects each agent, including Pi and Gentle Shell.
