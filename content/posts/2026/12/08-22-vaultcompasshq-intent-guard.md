---
title: Intent Guard
date: 2026-12-08 22:47:59 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/intent-guard
marketplace: https://github.com/marketplace/actions/intent-guard
version: v1.11.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action enforces intent-based access control by comparing the paths affected by changes against approved scopes defined in task contracts. It prevents unauthorized modifications to files outside these scopes and reports any drift or budget violations as issues. The action is designed to work globally or per project, with options for specifying allowed and protected paths, maximum file changes, and dependency management.
---


Version updated for **https://github.com/vaultcompasshq/intent-guard** to version **v1.11.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/intent-guard) to find the latest changes.

## Action Summary

This GitHub Action enforces intent-based access control by comparing the paths affected by changes against approved scopes defined in task contracts. It prevents unauthorized modifications to files outside these scopes and reports any drift or budget violations as issues. The action is designed to work globally or per project, with options for specifying allowed and protected paths, maximum file changes, and dependency management.

## What's Changed

Published @vaultcompass/intent-guard packages to npm.
See CHANGELOG.md on main.


## What's Changed
* Move the CI gate pin and the devDependency to intent-guard 1.10.6 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/178
* Move the conductor pin to 0.18.1 with the gate devDependencies it expects by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/182
* Pin the vault-guard sample workflow to 1.13.3 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/183
* Move the conductor pin to 0.19.0 with the gate devDependencies it expects by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/184
* Move the conductor pin to v0.19.1 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/185
* Move the conductor pin to v0.19.2 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/189
* Bump the codeql group across 1 directory with 3 updates by @dependabot[bot] in https://github.com/vaultcompasshq/intent-guard/pull/179
* allow_new_dependencies: cover the manifests and lockfiles it missed, and pin the base-only contract by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/191
* Prepare the 1.11.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/192


**Full Changelog**: https://github.com/vaultcompasshq/intent-guard/compare/v1.10.6...v1.11.0
