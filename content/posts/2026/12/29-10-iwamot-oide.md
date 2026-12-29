---
title: Oide by iwamot
date: 2026-12-29 10:59:35 +00:00
tags:
  - iwamot
  - GitHub Actions
draft: false
repo: https://github.com/iwamot/oide
marketplace: https://github.com/marketplace/actions/oide-by-iwamot
version: v2.1.5
dependentsNumber: "1"
actionType: Node
nodeVersion: 24
actionSummary: |
  Oide is a GitHub Action that automates the process of pulling files from multiple source repositories into a consumer repository. The action solves the problem of maintaining shared configuration files across multiple projects by using an `Oidefile` to list files to pull and a workflow file to schedule the updates. It supports both public and private sources, with options for managing tokens and permissions.
---


Version updated for **https://github.com/iwamot/oide** to version **v2.1.5**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Node** action using Node version **24**.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/oide-by-iwamot) to find the latest changes.

## Action Summary

Oide is a GitHub Action that automates the process of pulling files from multiple source repositories into a consumer repository. The action solves the problem of maintaining shared configuration files across multiple projects by using an `Oidefile` to list files to pull and a workflow file to schedule the updates. It supports both public and private sources, with options for managing tokens and permissions.

## What's Changed

<!-- Release notes generated using configuration in .github/release.yml at v2.1.5 -->

## What's Changed
### 🐛 Bug Fixes
* fix: read a ref that holds an @ by @iwamot in https://github.com/iwamot/oide/pull/350
* fix: recognize a self-listed Oidefile written with ./ by @iwamot in https://github.com/iwamot/oide/pull/351
### 🚜 Maintenance
* chore: split messages and Oidefile candidates into pure functions by @iwamot in https://github.com/iwamot/oide/pull/352
### 👒 Dependencies
* chore(deps): update iwamot/workflows action to v8.26.0 by @iwamot-renovate[bot] in https://github.com/iwamot/oide/pull/348
* chore(deps): update dependency npm:pnpm-override-prune to v2 by @iwamot-renovate[bot] in https://github.com/iwamot/oide/pull/349


**Full Changelog**: https://github.com/iwamot/oide/compare/v2.1.4...v2.1.5
