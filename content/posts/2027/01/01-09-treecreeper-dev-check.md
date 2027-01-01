---
title: Treecreeper check
date: 2027-01-01 09:16:22 +00:00
tags:
  - treecreeper-dev
  - GitHub Actions
draft: false
repo: https://github.com/treecreeper-dev/check
marketplace: https://github.com/marketplace/actions/treecreeper-check
version: v1.2.7
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action checks and verifies agent skills and MCP servers in a repository against Treecreeper's records. It identifies any changes or new servers that might pose risks, such as flagged or malicious entities, and provides detailed reports on each component. The action requires an identity token to authenticate with the Treecreeper API for accurate monitoring and reporting.
---


Version updated for **https://github.com/treecreeper-dev/check** to version **v1.2.7**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/treecreeper-check) to find the latest changes.

## Action Summary

This GitHub Action checks and verifies agent skills and MCP servers in a repository against Treecreeper's records. It identifies any changes or new servers that might pose risks, such as flagged or malicious entities, and provides detailed reports on each component. The action requires an identity token to authenticate with the Treecreeper API for accurate monitoring and reporting.

## What's Changed

The check now reads MCP servers set up for Codex (`.codex/config.toml`) and OpenCode (`opencode.json`, `opencode.jsonc`). `--user` adds the ones set up for your account.

- **Code scanning.** Set `sarif-file` in the Action, or run `treecreeper check --sarif FILE`, to get the findings as a SARIF file that GitHub can show as alerts.
- **pre-commit.** The repository now works as a pre-commit hook. Being offline or not signed in does not stop a commit.
- **Files that can't be read.** A settings file with a mistake in it is listed as `not read`. Before, it was passed over without a word. `--strict` fails on it.
- **Comments.** Comments and trailing commas in files such as `.vscode/mcp.json` are now accepted.

**If you use a lock file:** servers in `.codex/config.toml` or `opencode.json` were not read before, so they show as `NEW` until you approve them.

The README has the steps for each.

