---
title: Pi Agent Runner
date: 2026-12-30 10:17:41 +00:00
tags:
  - fezcodev
  - GitHub Actions
draft: false
repo: https://github.com/fezcodev/pi-action
marketplace: https://github.com/marketplace/actions/pi-agent-runner
version: v1.6.1
dependentsNumber: "1"
actionType: Composite
actionSummary: |
  The GitHub Action `fezcodev/pi-action@v1` automates the process of running the Pi coding agent to review pull requests on GitHub. It utilizes a CLIProxyAPI gateway to handle model traffic and processes skills defined in `SKILL.md` files in the calling repository. The action supports reviewing PRs, posting reviews with structured findings, and managing approval states based on the context of the PR. It runs headlessly and never writes directly to GitHub or disk, using read-only tools for execution.
---


Version updated for **https://github.com/fezcodev/pi-action** to version **v1.6.1**.

- This action is used across all versions by **1** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/pi-agent-runner) to find the latest changes.

## Action Summary

The GitHub Action `fezcodev/pi-action@v1` automates the process of running the Pi coding agent to review pull requests on GitHub. It utilizes a CLIProxyAPI gateway to handle model traffic and processes skills defined in `SKILL.md` files in the calling repository. The action supports reviewing PRs, posting reviews with structured findings, and managing approval states based on the context of the PR. It runs headlessly and never writes directly to GitHub or disk, using read-only tools for execution.

## What's Changed

## What's Changed
* Several declines or dismissals in a row: no new review, and none is lost by @hank-warren in https://github.com/fezcodev/pi-action/pull/25


**Full Changelog**: https://github.com/fezcodev/pi-action/compare/v1.6.0...v1.6.1
