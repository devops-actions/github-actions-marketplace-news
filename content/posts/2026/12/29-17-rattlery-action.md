---
title: Rattlery
date: 2026-12-29 17:57:49 +00:00
tags:
  - rattlery
  - GitHub Actions
draft: false
repo: https://github.com/rattlery/action
marketplace: https://github.com/marketplace/actions/rattlery
version: v0.9.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the packaging and testing of Rattle packages using rtly, a package manager for Rattle. It can prove pull requests by analyzing the package's properties or publish packages to Rattlery's registry without requiring an API token or key. The action is designed to run on Linux runners and supports both proving and publishing operations.
---


Version updated for **https://github.com/rattlery/action** to version **v0.9.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rattlery) to find the latest changes.

## Action Summary

This GitHub Action automates the packaging and testing of Rattle packages using rtly, a package manager for Rattle. It can prove pull requests by analyzing the package's properties or publish packages to Rattlery's registry without requiring an API token or key. The action is designed to run on Linux runners and supports both proving and publishing operations.

## What's Changed

- New input `folder`: with `archive`, name the directory the archive was packed from, and the package page links straight to it in your repository. Useful when one repository holds many packages. It needs rtly 0.20.0 or newer, and a folder that cannot be used only warns. [How to set it](https://github.com/rattlery/action/blob/v0.9.0/docs/folder.md)
- The action uses rtly v0.20.1 by default. A failed test no longer stops a publish when all proofs passed, rtly warns instead.
- A shorter README, with the action pinned by commit in the example.

