---
title: Dep Guard Dependency Gate
date: 2026-12-29 00:41:47 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/dep-guard
marketplace: https://github.com/marketplace/actions/dep-guard-dependency-gate
version: v0.23.1
dependentsNumber: "4"
actionType: Composite
actionSummary: |
  **dep-guard** automates dependency checks before installation, commit, or CI to prevent risky additions. It uses a corpus of real npm package names and online existence checks for Python packages to identify unknown and typosquatting dependencies, ensuring code quality and security. Users can run `dep-guard check` to verify the safety of proposed additions and integrate it into their workflow using a simple command-line interface or API call.
---


Version updated for **https://github.com/vaultcompasshq/dep-guard** to version **v0.23.1**.

- This action is used across all versions by **4** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/dep-guard-dependency-gate) to find the latest changes.

## Action Summary

**dep-guard** automates dependency checks before installation, commit, or CI to prevent risky additions. It uses a corpus of real npm package names and online existence checks for Python packages to identify unknown and typosquatting dependencies, ensuring code quality and security. Users can run `dep-guard check` to verify the safety of proposed additions and integrate it into their workflow using a simple command-line interface or API call.

## What's Changed

Published `@vaultcompass/dep-guard` and `@vaultcompass/dep-guard-core` to npm.


## What's Changed
* Move the CI gate pin, the devDependency and the README Action pin to dep-guard 0.23.0 by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/203
* Dependabot moves @types/node majors by hand by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/204
* dep-guard 0.23.1 fixes: say when only offline name checks ran for Python, and bound the alias key (issue 202) by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/208
* Prepare the 0.23.1 release by @MelroySaldanha in https://github.com/vaultcompasshq/dep-guard/pull/210


**Full Changelog**: https://github.com/vaultcompasshq/dep-guard/compare/v0.23.0...v0.23.1
