---
title: CtxWise — AI Context Firewall, Budget & Drift Guard
date: 2026-12-31 01:51:48 +00:00
tags:
  - FramY2
  - GitHub Actions
draft: false
repo: https://github.com/FramY2/ctxwise
marketplace: https://github.com/marketplace/actions/ctxwise-ai-context-firewall-budget-drift-guard
version: v2.3.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action compares two Git revisions of a project to determine if changes exceed a specified budget, focusing on nested `AGENTS.md` files and MCP tool availability. It checks instruction budgets and configuration changes for Codex, Claude Code, and Cursor. The action automates the process of reviewing changes in terms of impact on instruction budgets and helps identify potential regressions or omissions.
---


Version updated for **https://github.com/FramY2/ctxwise** to version **v2.3.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/ctxwise-ai-context-firewall-budget-drift-guard) to find the latest changes.

## Action Summary

This GitHub Action compares two Git revisions of a project to determine if changes exceed a specified budget, focusing on nested `AGENTS.md` files and MCP tool availability. It checks instruction budgets and configuration changes for Codex, Claude Code, and Cursor. The action automates the process of reviewing changes in terms of impact on instruction budgets and helps identify potential regressions or omissions.

## What's Changed

CtxWise 2.3.0 adds a [Nuxt 3, Vue 3 and TypeScript preset](https://github.com/FramY2/ctxwise/blob/v2.3.0/presets/nuxt-vue.yaml), bringing the total to 26 stack presets. Thanks to @Pybsama for [#89](https://github.com/FramY2/ctxwise/pull/89).

## Try the Nuxt preset

Use Node.js 22.12 or later and choose a **new directory**. The command can overwrite an existing budget or guide.

```sh
npx @framy2/ctxwise@2.3.0 preset nuxt-vue --with-guidance --project ./nuxt-demo
```

- `ctxwise.budget.yaml` sets limits of 2,600 known startup tokens and 950 per contributor. Unknown measurements trigger warnings.
- `AGENTS.md` and `CLAUDE.md` cover typed Vue components, hydration, request-scoped state, private Nitro configuration and project checks. One check asks you to reload the page and verify that hydration reuses the server response without a duplicate request.
- Omit `--with-guidance` to generate only the budget.

## For contributors

CodeQL now scans pull requests from forks directly. Both the JavaScript/TypeScript and GitHub Actions analyses passed on the Nuxt contribution with the existing branch protection rules in place. See [#90](https://github.com/FramY2/ctxwise/pull/90).

[Install from npm](https://www.npmjs.com/package/@framy2/ctxwise/v/2.3.0) · [Changelog](https://github.com/FramY2/ctxwise/blob/v2.3.0/CHANGELOG.md) · [All changes since 2.2.0](https://github.com/FramY2/ctxwise/compare/v2.2.0...v2.3.0)

