---
title: Vault Guard
date: 2026-12-06 06:26:07 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/vault-guard
marketplace: https://github.com/marketplace/actions/vault-guard
version: v1.13.6
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action, vault-guard, protects repositories by blocking commits or pull requests containing credentials such as API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. It scans files in their current state without examining Git history to catch secrets at various stages before they are applied.
---


Version updated for **https://github.com/vaultcompasshq/vault-guard** to version **v1.13.6**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/vault-guard) to find the latest changes.

## Action Summary

This GitHub Action, vault-guard, protects repositories by blocking commits or pull requests containing credentials such as API keys, database URLs with passwords, private keys, JWTs, and generic `api_key` or `secret` assignments. It scans files in their current state without examining Git history to catch secrets at various stages before they are applied.

## What's Changed

Published `@vaultcompass/vault-guard`, `@vaultcompass/vault-guard-core`, `@vaultcompass/vault-guard-mcp`, and `@vaultcompass/vault-guard-telemetry` to npm (VS Code extension is Marketplace-only, not npm). See [CHANGELOG.md](https://github.com/vaultcompasshq/vault-guard/blob/main/CHANGELOG.md).


## What's Changed
* Move the CI gate pin and the devDependency to vault-guard 1.13.5 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/255
* Move the conductor pin to v0.19.1 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/256
* Ignore the picomatch advisory in the audit until a patched version exists by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/257
* Override cross-spawn to 7.1.2 and minimatch to 11.0.10 by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/269
* Detect a private key folded at any width and a URL with an empty user by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/258
* Prepare the 1.13.6 release by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/270
* Declare the MIT license in the CLI package.json by @MelroySaldanha in https://github.com/vaultcompasshq/vault-guard/pull/271


**Full Changelog**: https://github.com/vaultcompasshq/vault-guard/compare/v1.13.5...v1.13.6
