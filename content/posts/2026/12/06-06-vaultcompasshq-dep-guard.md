---
title: Dep Guard Dependency Gate
date: 2026-12-06 06:26:57 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/dep-guard
marketplace: https://github.com/marketplace/actions/dep-guard-dependency-gate
version: v0.21.0
dependentsNumber: "3"
actionType: Composite
actionSummary: |
  The dep-guard action checks the names of new dependencies before they are added to a project's package.json, ensuring that they do not resemble known typosquatted or unknown packages. It uses an online existence check for Python dependencies and runs offline checks for npm dependencies using a corpus of real npm package names. The tool helps prevent risky dependency changes by identifying potential security threats early in the development process.
---


Version updated for **https://github.com/vaultcompasshq/dep-guard** to version **v0.21.0**.

- This action is used across all versions by **3** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dep-guard-dependency-gate) to find the latest changes.

## Action Summary

The dep-guard action checks the names of new dependencies before they are added to a project's package.json, ensuring that they do not resemble known typosquatted or unknown packages. It uses an online existence check for Python dependencies and runs offline checks for npm dependencies using a corpus of real npm package names. The tool helps prevent risky dependency changes by identifying potential security threats early in the development process.

## What's Changed

Published `@vaultcompass/dep-guard` and `@vaultcompass/dep-guard-core` to npm.


## What's Changed
* Move the conductor pin to 0.19.0 with the gate devDependencies it expects by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/165
* Move the conductor pin to v0.19.1 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/167
* Override cross-spawn to 7.1.2 (critical, development-only) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/171
* Never send a locally defined name to a public registry by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/172
* Prepare the 0.21.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/173


**Full Changelog**: https://github.com/vaultcompasshq/dep-guard/compare/v0.20.1...v0.21.0
