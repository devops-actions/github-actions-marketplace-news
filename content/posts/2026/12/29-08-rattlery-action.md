---
title: Rattlery
date: 2026-12-29 08:29:26 +00:00
tags:
  - rattlery
  - GitHub Actions
draft: false
repo: https://github.com/rattlery/action
marketplace: https://github.com/marketplace/actions/rattlery
version: v0.7.0
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action automates the package management of Rattle, a tool for reproducible and secure software development. It supports proving pull requests and publishing packages directly from CI jobs using rtly, a package manager for Rattle. The action ensures that packages are thoroughly tested and published without requiring tokens or keys to store credentials, making it suitable for private repositories as well.
---


Version updated for **https://github.com/rattlery/action** to version **v0.7.0**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rattlery) to find the latest changes.

## Action Summary

This GitHub Action automates the package management of Rattle, a tool for reproducible and secure software development. It supports proving pull requests and publishing packages directly from CI jobs using rtly, a package manager for Rattle. The action ensures that packages are thoroughly tested and published without requiring tokens or keys to store credentials, making it suitable for private repositories as well.

## What's Changed

The action now installs rtly 0.19.0 by default. What is new in rtly: https://github.com/rattlery/rtly/releases/tag/v0.19.0

- A folder without `MODULE.bazel` now has no proof claims. With `prove: true`, any `min-proved` above 0 fails there.

To upgrade, change your pin to `rattlery/action@v0.7.0`, or to the full commit SHA of this release.

