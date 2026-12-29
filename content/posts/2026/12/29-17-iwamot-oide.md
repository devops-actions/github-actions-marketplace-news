---
title: Oide by iwamot
date: 2026-12-29 17:13:52 +00:00
tags:
  - iwamot
  - GitHub Actions
draft: false
repo: https://github.com/iwamot/oide
marketplace: https://github.com/marketplace/actions/oide-by-iwamot
version: v2.1.7
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  The GitHub Action `Oide` automates the process of pulling files listed in an `Oidefile` from source repositories into a consumer repository. It solves the problem of shared configuration across multiple repositories by allowing a template repository to maintain and distribute files, which are then pulled by other repositories on demand. The action supports both public and private sources, requiring authentication tokens for access to private repositories.
---


Version updated for **https://github.com/iwamot/oide** to version **v2.1.7**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oide-by-iwamot) to find the latest changes.

## Action Summary

The GitHub Action `Oide` automates the process of pulling files listed in an `Oidefile` from source repositories into a consumer repository. It solves the problem of shared configuration across multiple repositories by allowing a template repository to maintain and distribute files, which are then pulled by other repositories on demand. The action supports both public and private sources, requiring authentication tokens for access to private repositories.

## What's Changed

<!-- Release notes generated using configuration in .github/release.yml at v2.1.7 -->

## What's Changed
### 🐛 Bug Fixes
* fix: tell which file could not be read and why by @iwamot in https://github.com/iwamot/oide/pull/358
* fix: name the Oidefile that cannot be read by @iwamot in https://github.com/iwamot/oide/pull/359
### 🚜 Maintenance
* chore: test the error for a source line by itself by @iwamot in https://github.com/iwamot/oide/pull/357
### 👒 Dependencies
* chore(deps): update dependency npm:pnpm-override-prune to v2.0.2 by @iwamot-renovate[bot] in https://github.com/iwamot/oide/pull/356


**Full Changelog**: https://github.com/iwamot/oide/compare/v2.1.6...v2.1.7
