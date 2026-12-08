---
title: Vault Guard
date: 2026-12-08 22:47:07 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/vault-guard
marketplace: https://github.com/marketplace/actions/vault-guard
version: v1.15.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The vault-guard GitHub Action automates credential detection and blocking in repositories by scanning files as they are now, not past Git history. It detects vendor API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. The tool does not read Git history but provides a pre-commit hook for checking staged diffs and GitHub Actions for CI scanning in SARIF format.
---


Version updated for **https://github.com/vaultcompasshq/vault-guard** to version **v1.15.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vault-guard) to find the latest changes.

## Action Summary

The vault-guard GitHub Action automates credential detection and blocking in repositories by scanning files as they are now, not past Git history. It detects vendor API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. The tool does not read Git history but provides a pre-commit hook for checking staged diffs and GitHub Actions for CI scanning in SARIF format.

## What's Changed

Published `@vaultcompass/vault-guard`, `@vaultcompass/vault-guard-core`, `@vaultcompass/vault-guard-mcp`, and `@vaultcompass/vault-guard-telemetry` to npm (VS Code extension is Marketplace-only, not npm). See [CHANGELOG.md](https://github.com/vaultcompasshq/vault-guard/blob/main/CHANGELOG.md).


## What's Changed
* Move the CI gate pin and the devDependency to vault-guard 1.14.0 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/280
* Document run.placeholder_skips and pin it on a staged JSON scan by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/281
* Baseline file digests use the slow key, and the hook says when the scan could not run by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/282
* Prepare the 1.15.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/285


**Full Changelog**: https://github.com/vaultcompasshq/vault-guard/compare/v1.14.0...v1.15.0
