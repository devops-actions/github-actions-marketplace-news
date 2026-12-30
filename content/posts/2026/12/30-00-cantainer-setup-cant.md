---
title: Setup Cantainer
date: 2026-12-30 00:18:44 +00:00
tags:
  - cantainer
  - GitHub Actions
draft: false
repo: https://github.com/cantainer/setup-cant
marketplace: https://github.com/marketplace/actions/setup-cantainer
version: v0.0.62
dependentsNumber: "?"
actionType: Composite
actionSummary: |
  This GitHub Action installs the Cantainer tools (`cant` and `canx`) in a job, allowing them to run as sandboxed capsules with restricted permissions and network access. It supports various installation methods and checks the runner's environment for restrictions before proceeding. The action ensures that cants can only enforce host allow lists on Linux runners, and it verifies downloads using SHA256 sums signed by Cantainer's package key.
---


Version updated for **https://github.com/cantainer/setup-cant** to version **v0.0.62**.

- This action is used across all versions by **?** repositories.

## Action Type
This is a **Composite** action.

Go to the [GitHub Marketplace](https://github.com/marketplace/actions/setup-cantainer) to find the latest changes.

## Action Summary

This GitHub Action installs the Cantainer tools (`cant` and `canx`) in a job, allowing them to run as sandboxed capsules with restricted permissions and network access. It supports various installation methods and checks the runner's environment for restrictions before proceeding. The action ensures that cants can only enforce host allow lists on Linux runners, and it verifies downloads using SHA256 sums signed by Cantainer's package key.

## What's Changed

Installs [Cantainer v0.0.62](https://github.com/cantainer/cantainer/releases/tag/v0.0.62) by default. Use `cantainer/setup-cant@v0` to follow every release, or `@v0.0.62` to stay on this one.
