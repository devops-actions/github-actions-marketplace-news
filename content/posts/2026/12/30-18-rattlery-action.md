---
title: Rattlery
date: 2026-12-30 18:03:20 +00:00
tags:
  - rattlery
  - GitHub Actions
draft: false
repo: https://github.com/rattlery/action
marketplace: https://github.com/marketplace/actions/rattlery
version: v0.10.1
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs and configures the Rattle package manager, rtly, to prove pull requests and publish packages from an x86-64 Linux runner. It supports proving and publishing using Docker or a custom toolchain, and can handle large memory and disk requirements by removing preinstalled tools and freeing disk space when necessary.
---


Version updated for **https://github.com/rattlery/action** to version **v0.10.1**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/rattlery) to find the latest changes.

## Action Summary

This GitHub Action installs and configures the Rattle package manager, rtly, to prove pull requests and publish packages from an x86-64 Linux runner. It supports proving and publishing using Docker or a custom toolchain, and can handle large memory and disk requirements by removing preinstalled tools and freeing disk space when necessary.

## What's Changed

Installs rtly v0.23.0 by default.

With it, `test: true` runs your package's tests in the environment of its `.devcontainer/rtly/devcontainer.json`, also with a normal `rattle_test`.

