---
title: Intent Guard
date: 2026-12-29 00:40:54 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/intent-guard
marketplace: https://github.com/marketplace/actions/intent-guard
version: v1.13.1
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  The intent-guard GitHub Action checks that changes made to source files within a project are consistent with the approved task scope defined in a contract file. It prevents commits or pull requests from modifying protected paths outside the intended boundaries and reports drift in changes that exceed predefined constraints or budget limits. The action is used to ensure that all code changes adhere to documented requirements and maintain a clean, scoped development environment.
---


Version updated for **https://github.com/vaultcompasshq/intent-guard** to version **v1.13.1**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/intent-guard) to find the latest changes.

## Action Summary

The intent-guard GitHub Action checks that changes made to source files within a project are consistent with the approved task scope defined in a contract file. It prevents commits or pull requests from modifying protected paths outside the intended boundaries and reports drift in changes that exceed predefined constraints or budget limits. The action is used to ensure that all code changes adhere to documented requirements and maintain a clean, scoped development environment.

## What's Changed

Published @vaultcompass/intent-guard packages to npm.
See CHANGELOG.md on main.


## What's Changed
* Move the CI gate pin, the devDependency and the README Action pin to intent-guard 1.13.0 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/209
* Make the match-strength tests that looped over nothing assert something by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/211
* Name every unknown config key, and the fix, in one message by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/210
* Deprecate drift.hard_block_on_critical_constraints, with a notice when set by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/212
* Prepare the 1.13.1 release by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/213


**Full Changelog**: https://github.com/vaultcompasshq/intent-guard/compare/v1.13.0...v1.13.1
