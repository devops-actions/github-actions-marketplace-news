---
title: Vault Guard
date: 2026-12-31 18:22:15 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/vault-guard
marketplace: https://github.com/marketplace/actions/vault-guard
version: v1.17.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The `vault-guard` GitHub Action automates the detection and blocking of credentials, including vendor API keys, database URLs with passwords, and private keys, in code changes. It scans files as they are now, not git history, and provides a tool for AI editors to check edits before applying them. The action can integrate with MCP servers and pre-commit hooks to enforce security policies on commit times.
---


Version updated for **https://github.com/vaultcompasshq/vault-guard** to version **v1.17.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vault-guard) to find the latest changes.

## Action Summary

The `vault-guard` GitHub Action automates the detection and blocking of credentials, including vendor API keys, database URLs with passwords, and private keys, in code changes. It scans files as they are now, not git history, and provides a tool for AI editors to check edits before applying them. The action can integrate with MCP servers and pre-commit hooks to enforce security policies on commit times.

## What's Changed

Published `@vaultcompass/vault-guard`, `@vaultcompass/vault-guard-core`, `@vaultcompass/vault-guard-mcp`, and `@vaultcompass/vault-guard-telemetry` to npm (VS Code extension is Marketplace-only, not npm). See [CHANGELOG.md](https://github.com/vaultcompasshq/vault-guard/blob/main/CHANGELOG.md).


## What's Changed
* Move the conductor pin to 1.5.0 with the gate versions it expects by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/330
* Release 1.17.0: typed assignments and placeholder phrases by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/331
* api-key-generic and secret-generic: a value that says in listed words it is not a credential is lowered to low (issue 230) by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/324


**Full Changelog**: https://github.com/vaultcompasshq/vault-guard/compare/v1.16.0...v1.17.0
