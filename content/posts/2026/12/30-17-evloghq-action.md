---
title: evlog map
date: 2026-12-30 17:41:10 +00:00
tags:
  - evloghq
  - GitHub Actions
draft: false
repo: https://github.com/evloghq/action
marketplace: https://github.com/marketplace/actions/evlog-map
version: v1.4.0
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The evlog action automates observability testing of entry points using evlog map by scanning packages in a GitHub workflow. It compares changes between the base branch and pull request and generates annotations, a check run summary, and a comment with findings. The action supports various inputs like package directories, baseline version, minimum score, and output settings, and outputs test scores and findings for further analysis.
---


Version updated for **https://github.com/evloghq/action** to version **v1.4.0**.

- This action is used across all versions by **1** repository.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/evlog-map) to find the latest changes.

## Action Summary

The evlog action automates observability testing of entry points using evlog map by scanning packages in a GitHub workflow. It compares changes between the base branch and pull request and generates annotations, a check run summary, and a comment with findings. The action supports various inputs like package directories, baseline version, minimum score, and output settings, and outputs test scores and findings for further analysis.

## What's Changed

## What's Changed
* fix: report the failure stage and a real version in action telemetry by @evlogai[bot] in https://github.com/evloghq/action/pull/9
* feat: add a summary column for any check the map reports by @HugoRCD in https://github.com/evloghq/action/pull/14
* fix: scan the base with the CLI the project installed by @HugoRCD in https://github.com/evloghq/action/pull/16
* chore(deps): update the pinned @evlog/cli to v0.13.0 by @renovate[bot] in https://github.com/evloghq/action/pull/10
* chore(deps): update dependency @evlog/telemetry to v0.4.0 by @renovate[bot] in https://github.com/evloghq/action/pull/17
* chore(deps): update the pinned @evlog/cli to v0.13.1 by @renovate[bot] in https://github.com/evloghq/action/pull/19
* chore(deps): update the pinned @evlog/cli to v0.14.0 by @renovate[bot] in https://github.com/evloghq/action/pull/20
* feat: report a failed gate as GATE_FAILED, apart from a crashed run by @HugoRCD in https://github.com/evloghq/action/pull/21

## New Contributors
* @evlogai[bot] made their first contribution in https://github.com/evloghq/action/pull/9
* @renovate[bot] made their first contribution in https://github.com/evloghq/action/pull/10

**Full Changelog**: https://github.com/evloghq/action/compare/v1.3.0...v1.4.0
