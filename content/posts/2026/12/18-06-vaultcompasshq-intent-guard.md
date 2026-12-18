---
title: Intent Guard
date: 2026-12-18 06:59:07 +00:00
tags:
  - vaultcompasshq
  - GitHub Actions
draft: false
repo: https://github.com/vaultcompasshq/intent-guard
marketplace: https://github.com/marketplace/actions/intent-guard
version: v1.12.0
dependentsNumber: "0"
actionType: Composite
actionSummary: |
  This GitHub Action checks that changes in a repository do not touch files outside of the task specified by an approved contract. It ensures compliance with a set of rules defined in the contract, preventing unauthorized modifications and drift out of scope. The action evaluates paths before a commit to ensure they are within the protected or allowed areas and blocks changes if they exceed certain budget limits.
---


Version updated for **https://github.com/vaultcompasshq/intent-guard** to version **v1.12.0**.

- This action is used across all versions by **0** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/intent-guard) to find the latest changes.

## Action Summary

This GitHub Action checks that changes in a repository do not touch files outside of the task specified by an approved contract. It ensures compliance with a set of rules defined in the contract, preventing unauthorized modifications and drift out of scope. The action evaluates paths before a commit to ensure they are within the protected or allowed areas and blocks changes if they exceed certain budget limits.

## What's Changed

Published @vaultcompass/intent-guard packages to npm.
See CHANGELOG.md on main.


## What's Changed
* Move the CI gate pin and the devDependency to intent-guard 1.11.0 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/193
* Add issue templates by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/194
* Move the conductor pin to v1.0.0 by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/195
* CI: run nothing from the pull request before the conductor action by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/197
* Docs: supported versions after 1.11.0, pin the Action by commit SHA by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/196
* CHANGELOG: unlink three files removed from the public tree by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/198
* allow_new_dependencies: false reports more dependency files (audit L1) by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/199
* Prepare the 1.12.0 release by @MelroySaldanha in https://github.com/vaultcompasshq/intent-guard/pull/200


**Full Changelog**: https://github.com/vaultcompasshq/intent-guard/compare/v1.11.0...v1.12.0
