---
title: Vault Guard
date: 2027-01-01 18:32:32 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/vault-guard
marketplace: https://github.com/marketplace/actions/vault-guard
version: v1.17.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The vault-guard GitHub Action scans files in real-time to detect and block sensitive credentials such as vendor API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. It identifies these credentials using predefined rules and does not rely on Git history. The tool provides a command-line interface for initial setup and integrates with AI editors like Claude to prevent the introduction of sensitive information during code development and CI/CD pipelines.
---


Version updated for **https://github.com/vaultcompasshq/vault-guard** to version **v1.17.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vault-guard) to find the latest changes.

## Action Summary

The vault-guard GitHub Action scans files in real-time to detect and block sensitive credentials such as vendor API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. It identifies these credentials using predefined rules and does not rely on Git history. The tool provides a command-line interface for initial setup and integrates with AI editors like Claude to prevent the introduction of sensitive information during code development and CI/CD pipelines.

## What's Changed

Published `@vaultcompass/vault-guard`, `@vaultcompass/vault-guard-core`, `@vaultcompass/vault-guard-mcp`, and `@vaultcompass/vault-guard-telemetry` to npm (VS Code extension is Marketplace-only, not npm). See [CHANGELOG.md](https://github.com/vaultcompasshq/vault-guard/blob/main/CHANGELOG.md).


## What's Changed
* Move the pins to conductor 1.6.0 and the released gates by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/332
* Tests: a linear-time check is measured again before it fails by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/333
* After 1.17.0: the old baseline forms are read throughout 1.17.x by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/334
* Docs: the Action examples pin v1.17.0 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/335
* Release 1.17.1 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/336


**Full Changelog**: https://github.com/vaultcompasshq/vault-guard/compare/v1.17.0...v1.17.1
