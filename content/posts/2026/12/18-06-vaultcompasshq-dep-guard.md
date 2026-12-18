---
title: Dep Guard Dependency Gate
date: 2026-12-18 06:59:58 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/dep-guard
marketplace: https://github.com/marketplace/actions/dep-guard-dependency-gate
version: v0.22.2
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The dep-guard GitHub Action checks new dependencies before adding them to `package.json` or `requirements.txt`, preventing risky package names. It uses a corpus of real npm and Python package names to identify unknown packages and typosquatting attempts, providing a robust safeguard against malicious dependency additions. The action is useful for developers who want to ensure their projects do not install potentially dangerous dependencies.
---


Version updated for **https://github.com/vaultcompasshq/dep-guard** to version **v0.22.2**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dep-guard-dependency-gate) to find the latest changes.

## Action Summary

The dep-guard GitHub Action checks new dependencies before adding them to `package.json` or `requirements.txt`, preventing risky package names. It uses a corpus of real npm and Python package names to identify unknown packages and typosquatting attempts, providing a robust safeguard against malicious dependency additions. The action is useful for developers who want to ensure their projects do not install potentially dangerous dependencies.

## What's Changed

Published `@vaultcompass/dep-guard` and `@vaultcompass/dep-guard-core` to npm.


## What's Changed
* Move the CI gate pin and the devDependency to dep-guard 0.22.1 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/188
* Add issue templates by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/189
* Move the conductor pin to v1.0.0 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/190
* LICENSE: name the holder as Vault & Compass LLC by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/191
* CI: run nothing from the pull request before the conductor action by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/193
* Docs: pin the Action by commit SHA in the README by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/192
* Hook text without a bypass hint, a pointer from --json to --format json, one stale comment by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/194
* Prepare the 0.22.2 release by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/195


**Full Changelog**: https://github.com/vaultcompasshq/dep-guard/compare/v0.22.1...v0.22.2
